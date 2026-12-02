#ifndef DEBUG_H
#define DEBUG_H
#include "gbafe.h"

enum {
  
  // Indicates bg priority will be left alone.
  DBG_DONTCHANGEBGPRIORITY = 0xFF,
  
  // Duration of OBJ debugText in frames.
  DBG_OBJLIFESPAN = 300,
  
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

// Vanilla.
//void FlushDBGToBG2();                                         // 0x8003A3C.
void PrintDebugStringAsOBJ(int a, int b, const char *str);      // 0x8003BB0.

#endif // DEBUG_H