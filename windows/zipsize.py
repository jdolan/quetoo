"""Prints what each published zip holds and unpacks to, read from its central directory alone by HTTP range
requests, so that nothing is downloaded but a few megabytes. It measures the data archives for the room that the
Windows installer asks for (release.yml's windows-data-space):

  python3 windows/zipsize.py https://github.com/jdolan/aces-data/releases/latest/download/aces-data-maps.zip ...
"""
import io
import sys
import urllib.request
import zipfile


class RangeFile(io.RawIOBase):
  def __init__(self, url):
    req = urllib.request.Request(url, method="HEAD")
    with urllib.request.urlopen(req) as r:
      self.url, self.size = r.geturl(), int(r.headers["Content-Length"])
    self.pos = 0

  def seekable(self):
    return True

  def readable(self):
    return True

  def tell(self):
    return self.pos

  def seek(self, offset, whence=0):
    self.pos = {0: offset, 1: self.pos + offset, 2: self.size + offset}[whence]
    return self.pos

  def read(self, n=-1):
    if n < 0:
      n = self.size - self.pos
    if n == 0 or self.pos >= self.size:
      return b""
    end = min(self.size, self.pos + n) - 1
    req = urllib.request.Request(self.url, headers={"Range": f"bytes={self.pos}-{end}"})
    with urllib.request.urlopen(req) as r:
      data = r.read()
    self.pos += len(data)
    return data

  def readinto(self, b):
    data = self.read(len(b))
    b[:len(data)] = data
    return len(data)


for url in sys.argv[1:]:
  f = RangeFile(url)
  z = zipfile.ZipFile(io.BufferedReader(f, buffer_size=1 << 20))
  infos = z.infolist()
  unpacked = sum(i.file_size for i in infos)
  print(f"{url.rsplit('/', 1)[-1]}\tarchive {f.size}\tunpacked {unpacked}\tfiles {len(infos)}")
