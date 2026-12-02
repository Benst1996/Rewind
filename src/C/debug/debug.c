#include <stdio.h>
#include "debug.h"

// To support disabling these functions if the source
// is lost, the noinline attribute was used so gcc
// doesn't inline these functions.

// Display "debugText" on background "bgLayer"
// using char entries at "charEntryOffset" and
// screen entries at "screenEntryOffset".
void __attribute__ ((noinline)) DBG_displayDebugTextBG(const char* debugText, int bgLayer, int bgPriority, int charEntryOffset, int screenEntryOffset) {
  u16* screenEntries = (u16*)((u32)&gBG0TilemapBuffer + bgLayer * 1024 * 2 + screenEntryOffset * 2);
  
  // Change background layer's priority if requested.
  if (bgPriority != DBG_DONTCHANGEBGPRIORITY)
    BG_SetPriority(bgLayer, bgPriority);
  
  // Setup font.
  SetupDebugFontForBG(bgLayer, charEntryOffset);
  
  // Draw text to background.
  PrintDebugStringToBG(screenEntries, debugText);
  
  // Play a sound effect.
  PlaySoundEffect(0x64);
}

// Display "debugText" as object with "oam0" and "oam1".
// Tiles will be loaded at "tileOffset" and palette will
// be loaded at palID. Sprite will display for an 
// amount of time before disappearing.
void __attribute__ ((noinline)) DBG_displayDebugTextOBJ(const char* debugText, u16 oam1, u16 oam0, int tileOffset, int palID) {
  struct DBG_ObjProcState* proc;
  
  // Setup font. Load characters into sprite VRAM.
  SetupDebugFontForOBJ(tileOffset, palID);
  
  // Create proc for drawing debugText sprites.
  // Put in tree4 so it gets drawn last.
  proc = (struct DBG_ObjProcState*)Proc_Start(DBG_objProcScr, PROC_TREE_1);
  proc->timer = 0;
  proc->oam0 = oam0;
  proc->oam1 = oam1;
  proc->debugText = debugText;
  
  // Play a sound effect.
  PlaySoundEffect(0x64);
}

const struct ProcCmd DBG_objProcScr[] = {
  PROC_NAME("DBG_objProc"),
  PROC_END_DUPLICATES,        // Don't want too many of these; They eat up OAM (1 sprite per character).
  PROC_YIELD,

  PROC_REPEAT(DBG_objDrawDebugText),
  
  PROC_END
};

// Delayed to decrease the odds of another
// sound effect clearing it.
void DBG_objDrawDebugText(struct DBG_ObjProcState* proc) {
  
  PrintDebugStringAsOBJ(proc->oam1, proc->oam0, proc->debugText);
  
  proc->timer++;
  if (proc->timer >= DBG_OBJLIFESPAN)
    Proc_Break(proc);
}