#ifndef INTERNAL_H
#define INTERNAL_H
#include "gbafe.h"

enum {
  // Vanilla.
  // Sizes of structs.
  REW_UNITSIZE = 0x48,
  REW_UNITDEFSIZE = 0x14,
  REW_BWLSIZE = 0x10,
  REW_TRAPSIZE = 0x8,

  // Terrain IDs.
  REW_SNAG_ID = 0x33,
  REW_WALL_ID = 0x1B,
  REW_ROOF_ID = 0x22,
  
  // Other.
  REW_TRAP_MAX_COUNT = 64,
  REW_MAX_SIMULTANEOUS_SUPPORT_COUNT = 5,
  
  // Size limit identifiers.
  REW_SEQUENCE_LIMIT_REACHED = 0xFFFF,
  REW_BUFFER_LIMIT_REACHED = 0xFFFF,
  
  // Other special size codes.
  REW_SAVE_BUFFERHEADER = 0xFFFE,     // If REW_curSequence->sizePrev is this value
                                      // only save buffer header.
  
  // Entry & data sizes. Keep having to change these
  // so I made them into an enum.
  REW_BUFFER_BASESIZE = 8,
  REW_SEQUENCE_BASESIZE = 4,
  REW_ENTRY_BASESIZE = 4,
  REW_SEQUENCE_BUFFER_SIZE = 0x300,   // We ASSUME this is at least as big as REW_curSequenceMaxSize
  
  REW_ENTRY_UNITCHANGEDATA_ELEMENTSIZE = 2,
  REW_ENTRY_UNITDATA_BASESIZE = 2,
  REW_ENTRY_UNITDEFDATA_SIZE = 3,
  REW_ENTRY_OBSTACLE_BASESIZE = 4,
  
  // diffTypes. First 0x3F values are reserved for actions,
  // such as UNIT_ACTION_COMBAT as given in FEClib's action.h.
  REW_ACTION_PHASECHANGE =         0x40,
  REW_ACTION_BREAK =               0x41,
  
  REW_CONSEQ_UNITCHANGE =          0x42,
  REW_CONSEQ_UNITLOAD_INIT =       0x43,
  REW_CONSEQ_UNITLOAD_FINAL =      0x44,
  
  REW_CONSEQ_INVENTORYREORDER =    0x45,
  REW_CONSEQ_ITEMOBTAINED_UNIT =   0x46,
  REW_CONSEQ_ITEMREMOVED_UNIT =    0x47,
  REW_CONSEQ_ITEMOBTAINED_SUPPLY = 0x48,
  REW_CONSEQ_ITEMREMOVED_SUPPLY =  0x49,
  REW_CONSEQ_UNITSUPPLYEXCHANGE =  0x4A,
  REW_CONSEQ_TRADE =               0x4B,
  
  REW_CONSEQ_UNITMOVE =            0x4C,
  
  // Obstacle flags.
  REW_OBSTACLE_SNAG = 0x1,
  
  // unitID modes used when searching for unitID
  // in gBmMapUnit.
  REW_FINDUNIT_UNDO = 0x0,
  REW_FINDUNIT_REDO = 0x1,
  
  // Unit change flags.
  REW_UNITDIED_CLEARED = 0xFF,
  REW_UNITDIED_NOCLEAR = 0xC0,        // Only blue units don't get cleared; Top two bits are available.

  // 'Special' unit changes.
  REW_UNITOFFS_X =           0x10,
  REW_UNITOFFS_Y =           0x11,
  REW_UNITOFFS_BALLISTA_ID = 0x1C,    // Allows for adjusting ballista trap.
  
  // Additional 'unit' changes.
  REW_UNITOFFS_BWL = 0x48,
  REW_UNITOFFS_BALLISTA_USES = REW_UNITOFFS_BWL + REW_BWLSIZE,
};

// Rewind entry. Action or consequence of action.
struct REW_RewindEntry {
  /* 00 */ u8 diffType;                     // Can be actionID or other identifiers.
  /* 01 */ u8 flags;                        // Can be just about anything depending on diffType.
  /* 02 */ u16 size;                        // Size of entry.
  /* 04 */ u8 data[];                       // Structure depends on diffType.
};

// Most actions' rewindEntry->data will start
// with these. Exceptions: combat & phaseChange.
#define REW_ACTION_REWINDENTRYDATA_HEADER \
  /* 00 */ s8 x;                          \
  /* 01 */ s8 y;                          \

// Rewind sequence. Action + consequences.
struct REW_RewindSequence {
  // These size attrs are used to walk through rewind sequences.
  /* 00 */ u16 sizePrev;                    // Size of preceding sequence.
  /* 02 */ u16 size;                        // Size of this sequence.
  /* 04 */ struct REW_RewindEntry entry[];  // Array of RewindEntries.
};
extern struct REW_RewindSequence* REW_curSequence;

// Rewind buffer. Contains RewindSequences. Is a queue, FIFO.
struct REW_RewindBuffer {
  /* 00 */ u32 size;                        // Consumed space in bytes.
  /* 04 */ struct REW_RewindSequence* end;  // Ptr to last/latest rewind sequence.
  /* 08 */ struct REW_RewindSequence start; // First rewind sequence.
};
extern struct REW_RewindBuffer* REW_rewindBuffer;

// Part of REW_UnitData.
struct REW_UnitChangeData {
  /* 00 */ u8 offs;                       // Offset of changed attribute (HP, exp, etc.)
  /* 01 */ u8 diff;                       // Relative difference of attribute pre-change vs post-change
};                                        // or absolute value post-change if unit was cleared.

// Rewind entry data.
// Size varies based on how many attributes were changed.
struct REW_UnitData {
  /* 00 */ s8 x;
  /* 01 */ s8 y;
  /* 02 */ struct REW_UnitChangeData unitChangeData[];
};

// Rewind entry data.
// Used for units that get cleared when they die.
// Mimics UnitDefinition struct used to load unit.
struct REW_UnitDefData {
  /* 00 */ u8 charIndex  : 8;             // Reduced UnitDefinition struct.
  /* 01 */ u8 classIndex : 8;
  
  /* 02 */ u8 itemDrop   : 1;
  /* 02 */ u8 allegiance : 2;
  /* 02 */ u8 level      : 5;
} __attribute__((packed));

bool REW_isRewindEntryAnAction(struct REW_RewindEntry* entry);
void REW_clearRewindSeq(struct REW_RewindSequence* sequence);
bool REW_isSequenceEmpty(struct REW_RewindSequence* sequence);
void REW_deleteRewindEntry(struct REW_RewindSequence* seq, struct REW_RewindEntry* entry);
struct REW_RewindEntry* REW_mallocNewRewindEntry(u16 size);
bool REW_mallocSize(struct REW_RewindEntry* entry, u16 size);
void REW_alignEntry();
struct REW_RewindSequence* REW_nextSequence(struct REW_RewindSequence* sequence);
struct REW_RewindSequence* REW_prevSequence(struct REW_RewindSequence* sequence);
struct REW_RewindEntry* REW_nextEntry(struct REW_RewindSequence* seq, struct REW_RewindEntry* entry);
struct REW_RewindEntry* REW_prevEntry(struct REW_RewindSequence* seq, struct REW_RewindEntry* entry);
struct REW_RewindEntry* REW_lastEntry(struct REW_RewindSequence* seq);
struct REW_RewindEntry* REW_findEntry(struct REW_RewindSequence* seq, struct REW_RewindEntry* entry, const u8* diffTypes, int numberOfDiffTypes);

int REW_isUndoAvailable(struct REW_RewindSequence* sequence);
int REW_isRedoAvailable(struct REW_RewindSequence* sequence);

void REW_getCoordinateDifference(struct REW_UnitChangeData* unitChangeData, u16 size, s8* xDiff, s8* yDiff);
u8 REW_getUnitID(struct REW_UnitData* unitData, u16 size, u8 mode);
void REW_hideRoofedUnits();
void REW_loadUnit(struct Unit* unit, struct REW_UnitDefData* unitDefData, s8 x, s8 y);

extern const u16* REW_rewindMaxSize;
extern const u16* REW_curSequenceMaxSize;

#endif // INTERNAL_H