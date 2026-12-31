

#ifndef HELPERS_H_
#define HELPERS_H_

extern EFI_SYSTEM_TABLE *st;

#pragma pack(2)
typedef struct tagGDT
{
  UINT16 wLimit;
  UINT64 vector;
} GDT, *PGDT;
#pragma pack()

#pragma pack(1)
typedef struct tagINT_VECTOR
{
  UINT16  wLowOffset;
  UINT16  wSelector;
  UINT8  bUnused;
  UINT8    bAccessFlags;


  UINT16  wHighOffset;
  UINT32 TopOffset;
  UINT32 Reserved;

} INT_VECTOR, *PINT_VECTOR;
#pragma pack()

#pragma pack(2)
typedef struct tagIDT
{
  UINT16 wLimit;
  PINT_VECTOR vector;
} IDT, *PIDT;
#pragma pack()

typedef struct
{
  unsigned CF     :1;
  unsigned reserved1  :1;
  unsigned PF     :1;
  unsigned reserved2  :1;
  unsigned AF     :1;
  unsigned reserved3  :1;
  unsigned ZF     :1;
  unsigned SF     :1;
  unsigned TF     :1;
  unsigned IF     :1;
  unsigned DF     :1;
  unsigned OF     :1;
  unsigned IOPL   :2;
  unsigned NT     :1;
  unsigned reserved4  :1;
  unsigned RF     :1;
  unsigned VM     :1;
  unsigned AC     :1;
  unsigned VIF    :1;
  unsigned VIP    :1;
  unsigned ID     :1;
  unsigned reserved5  :10;
  unsigned reserved6  :8;
  unsigned reserved7  :8;
  unsigned reserved8  :8;
  unsigned reserved9  :8;
} EFLAGS,*PEFLAGS;


extern int testfunction(void);
extern int brk(void);

extern unsigned long long readMSR(int msr);
extern void writeMSR(int msr, unsigned long long value);
VOID *AllocatePersistentMemory(int size);
VOID *FreePersistentMemory(void *memory, int size);

EFI_STATUS AllocatePages(IN EFI_ALLOCATE_TYPE            Type,  IN EFI_MEMORY_TYPE              MemoryType,  IN UINTN                        NoPages,  OUT EFI_PHYSICAL_ADDRESS        *Memory  );
extern void setCR0(UINT64 newcr0);
extern UINT64 getCR0(void);
extern UINT64 getCR2(void);
extern UINT64 getCR3(void);
extern UINT64 getCR4(void);

extern UINT16 getSS(void);
extern UINT16 getCS(void);
extern UINT16 getDS(void);
extern UINT16 getES(void);
extern UINT16 getFS(void);
extern UINT16 getGS(void);

extern UINT16 getGDT(PGDT gdt);
extern UINT16 getIDT(PIDT idt);
extern UINT16 getLDT(void);
extern UINT16 getTR(void);

extern UINT64 getDR0(void);
extern UINT64 getDR1(void);
extern UINT64 getDR2(void);
extern UINT64 getDR3(void);
extern UINT64 getDR6(void);
extern UINT64 getDR7(void);

extern EFLAGS getEflags(void);

extern UINT64 getRSP(void);
extern UINT64 getRBP(void);
extern UINT64 getRAX(void);
extern UINT64 getRBX(void);
extern UINT64 getRCX(void);
extern UINT64 getRDX(void);
extern UINT64 getRSI(void);
extern UINT64 getRDI(void);

extern UINT64 getR8(void);
extern UINT64 getR9(void);
extern UINT64 getR10(void);
extern UINT64 getR11(void);
extern UINT64 getR12(void);
extern UINT64 getR13(void);
extern UINT64 getR14(void);
extern UINT64 getR15(void);

extern UINT64 getAccessRights(UINT64 segment);
extern UINT64 getSegmentLimit(UINT64 segment);

extern void disableInterrupts(void);
extern void enableInterrupts(void);

extern UINT64 dovmcall(void *vmcallinfo, unsigned int level1pass);
extern void dovmcall2(void *vmcallinfo, unsigned int level1pass, UINT64 *r1, UINT64 *r2);
extern UINT64 getTSC(void);

extern void timeCheck(UINT64 *arr);

extern UINTN cpucount;

#endif
