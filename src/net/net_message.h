/*
 * Copyright(c) 1997-2001 id Software, Inc.
 * Copyright(c) 2002 The Quakeforge Project.
 * Copyright(c) 2006 Quetoo.
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License
 * as published by the Free Software Foundation; either version 2
 * of the License, or (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
 *
 * See the GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, write to the Free Software
 * Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
 */

#pragma once

#include "net_types.h"

/**
 * @brief Delta compression flags for `PMoveState`.
 */
#define PS_PM_CLIENT        (1 << 0)
#define PS_PM_ENTITY        (1 << 1)
#define PS_PM_TYPE          (1 << 2)
#define PS_PM_ORIGIN        (1 << 3)
#define PS_PM_VELOCITY      (1 << 4)
#define PS_PM_FLAGS         (1 << 5)
#define PS_PM_TIME          (1 << 6)
#define PS_PM_GRAVITY       (1 << 7)
#define PS_PM_MOVEMENT      (1 << 8)
#define PS_PM_VIEW_OFFSET   (1 << 9)
#define PS_PM_VIEW_ANGLES   (1 << 10)
#define PS_PM_DELTA_ANGLES  (1 << 11)
#define PS_PM_HOOK_POSITION (1 << 12)
#define PS_PM_HOOK_LENGTH   (1 << 13)
#define PS_PM_STEP_OFFSET   (1 << 14)
#define PS_PM_PARAMS        (1 << 15)
#define PS_PM_ANGULAR_VELOCITY (1 << 16)

/**
 * @brief Delta compression flags for `user_cmd_t`.
 */
#define CMD_ANGLE1  0x01
#define CMD_ANGLE2  0x02
#define CMD_ANGLE3  0x04
#define CMD_FORWARD 0x08
#define CMD_RIGHT   0x10
#define CMD_UP      0x20
#define CMD_BUTTONS 0x40
#define CMD_MUZZLE  0x80

/**
 * @brief These flags indicate which fields in a given `EntityState` must be
 * written or read for delta compression from one snapshot to the next. The
 * low 15 are written as a short; `U_MORE` says that the high 16 follow, as a
 * second, for the fields that few entities change, so that the others pay
 * nothing for them.
 */
#define U_ORIGIN      (1 << 0)
#define U_TERMINATION (1 << 1)
#define U_ANGLES      (1 << 2)
#define U_ANIMATIONS  (1 << 3)
#define U_EVENT       (1 << 4)
#define U_EFFECTS     (1 << 5)
#define U_TRAIL       (1 << 6)
#define U_MODELS      (1 << 7)
#define U_COLOR       (1 << 8)
#define U_CLIENT      (1 << 9)
#define U_SOUND       (1 << 10)
#define U_SOLID       (1 << 11)
#define U_BOUNDS      (1 << 12)
#define U_REMOVE      (1 << 13)
#define U_STEP_OFFSET (1 << 14)
#define U_MORE        (1 << 15)
#define U_SPAWN_ID    (1 << 16)
#define U_DATA        (1 << 17)

/**
 * @brief Message writing and reading facilities.
 */
void Net_WriteData(NetMessage *msg, const void *data, size_t len);
void Net_WriteChar(NetMessage *msg, int32_t c);
void Net_WriteByte(NetMessage *msg, int32_t c);
void Net_WriteShort(NetMessage *msg, int32_t c);
void Net_WriteLong(NetMessage *msg, int32_t c);
void Net_WriteString(NetMessage *msg, const char *s);
void Net_WriteFloat(NetMessage *msg, float f);
void Net_WritePosition(NetMessage *msg, const Vec3 pos);
void Net_WriteAngle(NetMessage *msg, float f);
void Net_WriteAngles(NetMessage *msg, const Vec3 angles);
void Net_WriteDir(NetMessage *msg, const Vec3 dir);
void Net_WriteBounds(NetMessage *msg, const Box3 bounds);
void Net_WriteDeltaMoveCmd(NetMessage *msg, const PMoveCmd *from, const PMoveCmd *to);
void Net_WriteDeltaPlayerState(NetMessage *msg, const PlayerState *from, const PlayerState *to);
void Net_WriteDeltaEntity(NetMessage *msg, const EntityState *from, const EntityState *to, bool force);

/**
 * @brief Writes an entity's delta flags: the low 15 as a short, and, if any of the high 16 is set,
 * `U_MORE` with them, and them as a second.
 */
void Net_WriteEntityBits(NetMessage *msg, uint32_t bits);

void Net_BeginReading(NetMessage *msg);
void Net_ReadData(NetMessage *msg, void *data, size_t len);
int32_t Net_ReadChar(NetMessage *msg);
int32_t Net_ReadByte(NetMessage *msg);
int32_t Net_ReadShort(NetMessage *msg);
int32_t Net_ReadLong(NetMessage *msg);
char *Net_ReadString(NetMessage *msg);
char *Net_ReadStringLine(NetMessage *msg);
float Net_ReadFloat(NetMessage *msg);
Vec3 Net_ReadPosition(NetMessage *msg);
float Net_ReadAngle(NetMessage *msg);
Vec3 Net_ReadAngles(NetMessage *msg);
Vec3 Net_ReadDir(NetMessage *msg);
Box3 Net_ReadBounds(NetMessage *msg);
void Net_ReadDeltaMoveCmd(NetMessage *msg, const PMoveCmd *from, PMoveCmd *to);
void Net_ReadDeltaPlayerState(NetMessage *msg, const PlayerState *from, PlayerState *to);
void Net_ReadDeltaEntity(NetMessage *msg, const EntityState *from, EntityState *to, int16_t number, uint32_t bits);

/**
 * @brief Reads an entity's delta flags, as `Net_WriteEntityBits` wrote them, without `U_MORE`.
 */
uint32_t Net_ReadEntityBits(NetMessage *msg);
