#ifndef DEBUG_H
#define DEBUG_H
#include "gbafe.h"

enum {
  
  // Indicates bg priority will be left alone.
  DBG_DONTCHANGEBGPRIORITY = 0xFF,
  
  // Duration of OBJ debugText in frames.
  DBG_OBJLIFESPAN = 300,
  
  // All exceptions we handle.
  REW_DBG_UNDOCHEST_UNIT =              0x0001,
  REW_DBG_REDOCHEST_UNIT =              0x0002,
  REW_DBG_UNDOWAIT_UNIT =               0x0003,
  REW_DBG_REDOWAIT_UNIT =               0x0004,
  REW_DBG_UNDOMOVE_UNIT =               0x0005,
  REW_DBG_REDOMOVE_UNIT =               0x0006,
  REW_DBG_CANCELMOVE =                  0x0007,
  REW_DBG_UNRECOGNIZEDACTION =          0x0008,
  REW_DBG_REORDERFAILED =               0x0009,
  REW_DBG_REORDERCORRUPTED =            0x000A,
  REW_DBG_DOREORDER_UNIT =              0x000B,
  REW_DBG_TRADEREORDERFAILED =          0x000C,
  REW_DBG_TRADEREORDERCORRUPTED =       0x000D,
  REW_DBG_DOTRADEREORDER_ACTOR =        0x000E,
  REW_DBG_DOTRADEREORDER_TARGET =       0x000F,
  REW_DBG_UNDOITEMOBTAINEDSUPPLY_ITEM = 0x0010,
  REW_DBG_REDOITEMOBTAINEDUNIT_FULL =   0x0011,
  REW_DBG_REDOITEMOBTAINEDSUPPLY_FULL = 0x0012,
  REW_DBG_UNDOUNITSUPPLYEXCHANGE_ITEM = 0x0013,
  REW_DBG_UNDOUNITSUPPLYEXCHANGE_FULL = 0x0014,
  REW_DBG_REDOUNITSUPPLYEXCHANGE_ITEM = 0x0015,
  REW_DBG_REDOUNITSUPPLYEXCHANGE_FULL = 0x0016,
  REW_DBG_REMOVEITEMUNIT_EMPTY =        0x0017,
  
  REW_DBG_UNDOCOMBAT_KILL_NOCLEAR =     0x0018,
  REW_DBG_UNDOCOMBAT_KILL_CLEAR =       0x0019,
  REW_DBG_UNDOCOMBAT_NOKILL =           0x001A,
  REW_DBG_REDOCOMBAT_KILL_NOCLEAR =     0x001B,
  REW_DBG_REDOCOMBAT_KILL_CLEAR =       0x001C,
  REW_DBG_REDOCOMBAT_NOKILL =           0x001D,
  
  REW_DBG_UNDOPHASECHANGE_UNIT =        0x001E,
  REW_DBG_REDOPHASECHANGE_UNIT =        0x001F,
  
  REW_DBG_MENU_ACTOR_KILL_NOCLEAR =     0x0020,
  REW_DBG_MENU_ACTOR_NOKILL =           0x0021,
  REW_DBG_MENU_ACTOR_OTHER =            0x0022,
  REW_DBG_MENU_TARGET_KILL_NOCLEAR =    0x0023,
  REW_DBG_MENU_TARGET_NOKILL =          0x0024,
  
  REW_DBG_FULLREWINDSEQUENCE =          0x00FF,
  
};

void DBG_displayDebugTextBG(const char* debugText, int bgLayer, int bgPriority, int charEntryOffset, int screenEntryOffset);
void DBG_displayDebugTextOBJ(const char* debugText, u16 oam1, u16 oam0, int tileOffset, int palID);


struct DBG_ObjProcState {
	/* 00 */ PROC_HEADER;
	/* 2A */ u8 pad29[3];
  /* 2C */ int timer;
  /* 30 */ u16 oam0;
  /* 32 */ u16 oam1;
  /* 34 */ char const* debugText;
};
const struct ProcCmd DBG_objProcScr[];
void DBG_objDrawDebugText();

extern bool REW_debugActive;

// Vanilla.
//void FlushDBGToBG2();                                         // 0x8003A3C.
void PrintDebugStringAsOBJ(int a, int b, const char *str);      // 0x8003BB0.

#endif // DEBUG_H