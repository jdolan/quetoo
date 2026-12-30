"""What the seasons of one picture share. The four seasons of a ground are painted one after the other in a process, and a good part of the work of
each is the same: the road and river edge distances, the craters, and the noise fields that the same generator, in the same state, draws again. `shared`
keeps such a result by what it was made from, within a budget of memory, and gives it back to the next season that asks for the same. What a key names
is all that the result depends on, so what comes back is byte for byte what the call would have made."""
import hashlib
import threading
import time

import numpy as np

MIN_SECONDS_PER_MB = 0.002  # a result is kept only if it cost this much a megabyte: what is quicker to make again is made again


class Share:

  def __init__(self):
    self.budget = 0  # bytes; 0 keeps nothing
    self.last = False  # the last season: a result handed back is let go
    self.entries = {}
    self.used = 0
    self.lock = threading.Lock()
    self.hits = self.misses = 0
    self.saved = 0.0

  def configure(self, gigabytes: float, last: bool):
    self.budget = int(gigabytes * 1e9)
    self.last = last

  def clear(self):
    with self.lock:
      self.entries.clear()
      self.used = 0

  @staticmethod
  def key(*parts) -> str:
    h = hashlib.sha1()
    for part in parts:
      if isinstance(part, dict):
        part = [(k, part[k]) for k in sorted(part)]
      if isinstance(part, (list, tuple)) and any(isinstance(p, (np.ndarray, dict, list, tuple)) for p in part):
        h.update(Share.key(*part).encode())
      elif isinstance(part, np.ndarray):
        h.update(str((part.shape, part.dtype)).encode())
        h.update(np.ascontiguousarray(part).tobytes())
      else:
        h.update(repr(part).encode())
    return h.hexdigest()

  def get(self, key: str, make, after=None, restore=None):
    """The result of `make()` for `key`, made once if it fits the budget. `after()` gives a note to keep with the result (the generator's state
    after it) and `restore(note)` puts it back when the result is handed on, as it would have been left."""
    if not self.budget:
      return make()
    with self.lock:
      hit = self.entries.get(key)
      if hit is not None:
        if self.last:
          del self.entries[key]
          self.used -= hit[2]
        self.hits += 1
        self.saved += hit[3]
    if hit is not None:
      if restore is not None:
        restore(hit[1])
      return hit[0] if self.last else _copy(hit[0])
    began = time.time()
    value = make()
    took = time.time() - began
    size = sum(v.nbytes for v in (value if isinstance(value, tuple) else (value,)) if isinstance(v, np.ndarray))
    self.misses += 1
    if size and not self.last and took / (size / 1e6) >= MIN_SECONDS_PER_MB:
      note = after() if after is not None else None
      with self.lock:
        if self.used + size <= self.budget:
          self.entries[key] = (value, note, size, took)
          self.used += size
          return _copy(value)  # the caller may change what it has, and the next season's must not
    return value


def _copy(value):
  return tuple(_copy(v) for v in value) if isinstance(value, tuple) else value.copy() if isinstance(value, np.ndarray) else value


SHARE = Share()


def state_of(rng) -> str:
  """A name for the generator's state, which draws the same numbers however it came to it."""
  return Share.key(rng.bit_generator.state)
