

#include "dbvmoffload.h"
#include "helpers.h"

typedef UINT64 UINT_PTR, *PUINT64, *PUINT_PTR;
typedef UINT32 DWORD, *PDWORD;
typedef UINT16 WORD, *PWORD;
typedef void *PVOID;


UINT64 password1=0x76543210;
DWORD password2=0xfedcba98;
UINT64 password3=0x90909090;


extern void enterVMM( void );
extern void enterVMMPrologue(void);
extern void enterVMMEpilogue(void);
extern int doSystemTest(void);

#pragma pack(2)
struct
{
  WORD limit;
  UINT_PTR base;
} NewGDTDescriptor;
#pragma pack()

#pragma pack(1)
typedef struct
{
  UINT64    cpucount;
  UINT64    originalEFER;
  UINT64    originalLME;
  UINT64    idtbase;
  UINT64    idtlimit;
  UINT64    gdtbase;
  UINT64    gdtlimit;
  UINT64    cr0;
  UINT64    cr2;
  UINT64    cr3;
  UINT64    cr4;
  UINT64    dr7;
  UINT64    rip;

  UINT64    rax;
  UINT64    rbx;
  UINT64    rcx;
  UINT64    rdx;
  UINT64    rsi;
  UINT64    rdi;
  UINT64    rbp;
  UINT64    rsp;
  UINT64    r8;
  UINT64    r9;
  UINT64    r10;
  UINT64    r11;
  UINT64    r12;
  UINT64    r13;
  UINT64    r14;
  UINT64    r15;

  UINT64    rflags;
  UINT64    cs;
  UINT64    ss;
  UINT64    ds;
  UINT64    es;
  UINT64    fs;
  UINT64    gs;
  UINT64    tr;
  UINT64    ldt;

  UINT64    cs_AccessRights;
  UINT64    ss_AccessRights;
  UINT64    ds_AccessRights;
  UINT64    es_AccessRights;
  UINT64    fs_AccessRights;
  UINT64    gs_AccessRights;

  UINT64    cs_Limit;
  UINT64    ss_Limit;
  UINT64    ds_Limit;
  UINT64    es_Limit;
  UINT64    fs_Limit;
  UINT64    gs_Limit;

  UINT64    fsbase;
  UINT64    gsbase;
  UINT64    APEntryPage;
  UINT64    Uncached;
} OriginalState, *POriginalState;

typedef struct
{
  UINT64 startAddress;
  UINT64 byteSize;
} __attribute__((__packed__)) UncachedRegion, *PUncachedRegion;

#pragma pack()

POriginalState originalstate;
UINT_PTR pagedirptrbasePA;
UINT_PTR NewGDTDescriptorVA;

unsigned char *enterVMM2;


UINT_PTR enterVMM2PA;

PVOID TemporaryPagingSetup;
UINT_PTR TemporaryPagingSetupPA;

UINT_PTR DBVMPML4PA;
UINT_PTR originalstatePA;
UINT_PTR NewGDTDescriptorVA;
UINT_PTR InitStackPA;
UINT_PTR vmmPA;

int initializedvmm=0;


void cleanupMemory()
{
  Print(L"Free unused memory\n");


  st->BootServices->FreePages(originalstate->APEntryPage,1);
  st->BootServices->FreePages((EFI_PHYSICAL_ADDRESS)enterVMM2,1);

  st->BootServices->FreePages(originalstatePA, 1+(sizeof(OriginalState) / 4096));

  Print(L"Freed unused memory\n");

}

void InitializeDBVM(UINT64 vmm, int vmmsize)
{

  PINITVARS initvars = (PINITVARS)(vmm+0x10);

  UINT64 FreePA=((vmm+vmmsize) & 0xfffffffffffff00ULL) +4096;
  UINT64 mainstack=FreePA;
  FreePA+=16*4096;
  UINT64 *GDTBase=(UINT64 *)FreePA; FreePA+=4096;
  PPDPTE_PAE  PageDirPtr=(PPDPTE_PAE)FreePA; FreePA+=4096;
  PPDE_PAE  PageDir=(PPDE_PAE)FreePA; FreePA+=4096;
  PPTE_PAE  PageTable1=(PPTE_PAE)FreePA; FreePA+=4096;
  PPTE_PAE  PageTable2=(PPTE_PAE)FreePA; FreePA+=4096;
  PPDPTE_PAE  PageMapLevel4=(PPDPTE_PAE)FreePA; FreePA+=4096;

  DBVMPML4PA=(UINT_PTR)PageMapLevel4;

  ZeroMem((void*)mainstack, FreePA-mainstack);


#define BUILD_BUG_ON(condition) ((void)sizeof(char[1 - 2*!!(condition)]))
  BUILD_BUG_ON( sizeof(PTE_PAE) != 8 );
  BUILD_BUG_ON( sizeof(PDE_PAE) != 8 );
  BUILD_BUG_ON( sizeof(PDPTE_PAE) != 8 );


  Print(L"PageMapLevel4=%lx\n",PageMapLevel4);


  Print(L"Setting up initial paging table for vmm\n");

  *(PUINT_PTR)(&PageMapLevel4[0])=(UINT_PTR)PageDirPtr;
  PageMapLevel4[0].P=1;
  PageMapLevel4[0].RW=1;

  Print(L"PageMapLevel4[0]=%lx\n",*(PUINT_PTR)(&PageMapLevel4[0]));


  *(PUINT_PTR)(&PageDirPtr[0])=(UINT_PTR)PageDir;
  PageDirPtr[0].P=1;
  PageDirPtr[0].RW=1;
  Print(L"PageDirPtr[0]=%lx\n",*(PUINT_PTR)(&PageDirPtr[0]));

  *(PUINT_PTR)(&PageDir[0])=0;
  PageDir[0].P=1;
  PageDir[0].US=1;
  PageDir[0].RW=1;
  PageDir[0].PS=1;
  Print(L"PageDir[0]=%lx\n",*(PUINT_PTR)(&PageDir[0]));

  *(PUINT_PTR)(&PageDir[1])=0x00200000;
  PageDir[1].P=1;
  PageDir[1].US=1;
  PageDir[1].RW=1;
  PageDir[1].PS=1;
  Print(L"PageDir[1]=%lx\n",*(PUINT_PTR)(&PageDir[1]));

  {

    int i;

    *(PUINT_PTR)(&PageDir[2])=(UINT64)PageTable1;
    PageDir[2].P=1;
    PageDir[2].RW=1;
    PageDir[2].PS=0;

    Print(L"PageDir[2]=%lx\n",*(PUINT_PTR)(&PageDir[2]));


    for (i=0; i<512; i++)
    {
      *(PUINT_PTR)(&PageTable1[i])=vmm+(4096*i);
      PageTable1[i].P=1;
      PageTable1[i].RW=1;
    }


    *(PUINT_PTR)(&PageDir[3])=(UINT64)PageTable2;
    PageDir[3].P=1;
    PageDir[3].RW=1;
    PageDir[3].PS=0;

    Print(L"PageDir[3]=%lx\n",PageDir[3]);


    for (i=0; i<512; i++)
    {
      *(PUINT_PTR)(&PageTable2[i])=(UINT_PTR)vmm+0x00200000+(4096*i);
      PageTable2[i].P=1;
      PageTable2[i].RW=1;
    }
  }


  GDTBase[0 ]=0;
  GDTBase[1 ]=0x00cf92000000ffffULL;
  GDTBase[2 ]=0x00cf96000000ffffULL;
  GDTBase[3 ]=0x00cf9b000000ffffULL;
  GDTBase[4 ]=0x00009a000000ffffULL;
  GDTBase[5 ]=0x000092000000ffffULL;
  GDTBase[6 ]=0x00009a030000ffffULL;
  GDTBase[7 ]=0;
  GDTBase[8 ]=0;
  GDTBase[9 ]=0;

  GDTBase[10]=0x00af9b000000ffffULL;
  GDTBase[11]=0x00cf9b000000ffffULL;
  GDTBase[12]=0;
  GDTBase[13]=0;


  NewGDTDescriptor.limit=0x6f;
  NewGDTDescriptor.base=0x00400000 + (UINT64)GDTBase - (UINT64)vmm;

  Print(L"&NewGDTDescriptor=%lx, &NewGDTDescriptor.limit=%lx, &NewGDTDescriptor.base=%lx\n",(UINT64)&NewGDTDescriptor,(UINT64)&NewGDTDescriptor.limit, (UINT64)&NewGDTDescriptor.base);
  Print(L"NewGDTDescriptor.limit=%x\n",NewGDTDescriptor.limit);
  Print(L"NewGDTDescriptor.base=%lx\n",(UINT64)NewGDTDescriptor.base);

  NewGDTDescriptorVA=(UINT_PTR)&NewGDTDescriptor;


  {
    EFI_PHYSICAL_ADDRESS address=0x003fffff;
    EFI_STATUS s;

    address=0x003fffffULL;
    Print(L"Before enterVMM2 alloc: maxPA=%lx, x\n", address);

    s=AllocatePages(AllocateMaxAddress,EfiRuntimeServicesCode, 1,&address);
    if (s!=EFI_SUCCESS)
    {
      Print(L"Failure allocating low memory region");
      return;
    }

    ZeroMem((void *)address,4096);

    enterVMM2=(unsigned char *)address;


    ZeroMem(enterVMM2,4096);
    Print(L"enterVMM is located at %lx\n", (UINT64)enterVMM);
    Print(L"enterVMM2 is located at %lx\n", (UINT64)enterVMM2);

    Print(L"Copying function till end\n");
    {
      int i;
      unsigned char *original=(unsigned char *)enterVMM;
      i=0;
      while ((i<4096) && ((original[i]!=0xce) || (original[i+1]!=0xce) || (original[i+2]!=0xce) || (original[i+3]!=0xce) || (original[i+4]!=0xce)))
        i++;

      Print(L"size is %d\n",i);

      CopyMem(enterVMM2, original, i);

      Print(L"copy done\n");

    }

  }


  enterVMM2PA=(UINT_PTR)enterVMM2;
  originalstate=AllocatePersistentMemory(sizeof(OriginalState));
  ZeroMem(originalstate, sizeof(OriginalState));
  originalstatePA=(UINT_PTR)originalstate;
  Print(L"enterVMM2PA=%lx\n",enterVMM2PA);
  Print(L"originalstatePA=%lx\n",originalstatePA);


  {
    EFI_PHYSICAL_ADDRESS address=0x003fffff;
    EFI_STATUS s;

    initvars->loadedOS=originalstatePA;
    initvars->vmmstart=vmmPA;
    initvars->pagedirlvl4=0x00400000+((UINT_PTR)PageMapLevel4-vmm);
    initvars->nextstack=0x00400000+(mainstack-vmm)+(16*4096)-0x40;

    address=0;
    s=AllocatePages(AllocateAnyPages,EfiRuntimeServicesCode, 16384,&address);
    if (s==EFI_SUCCESS)
    {
      Print(L"Allocated 64MB of extra ram at %lx\n", address);
      initvars->extramemory=address;
      initvars->extramemorysize=16384;
    }
    else
    {
      Print(L"Failed to allocate extra ram\n");
      initvars->extramemory=0;
      initvars->extramemorysize=0;
    }

    s=AllocatePages(AllocateAnyPages,EfiRuntimeServicesCode, 64,&address);
    if (s==EFI_SUCCESS)
    {
      Print(L"Allocated 64MB of extra ram at %lx\n", address);
      initvars->contiguousmemory=address;
      initvars->contiguousmemorysize=64;
    }
    else
    {
      Print(L"Failed to allocate extra ram\n");
      initvars->contiguousmemory=0;
      initvars->contiguousmemorysize=0;
    }


    char something[201];


    address=0xfffff;
    s=AllocatePages(AllocateMaxAddress,EfiRuntimeServicesCode, 1,&address);
    if (s!=EFI_SUCCESS)
    {
      Print(L"Failure allocating under 1MB region for AP launch");
      return;
    }
    originalstate->APEntryPage=address;


    UINTN descriptorbuffersize=sizeof(EFI_MEMORY_DESCRIPTOR)*64;
    EFI_MEMORY_DESCRIPTOR *descriptors=AllocatePool(descriptorbuffersize);
    UINTN MapKey;
    UINTN DescriptorSize;
    UINTN DescriptorVersion;
    int loop=1;

    while (uefi_call_wrapper(st->BootServices->GetMemoryMap, 5, &descriptorbuffersize, descriptors, &MapKey, &DescriptorSize, &DescriptorVersion)==EFI_BUFFER_TOO_SMALL)
    {

      FreePool(descriptors);
      descriptorbuffersize=descriptorbuffersize+DescriptorSize*loop*4;
      descriptors=AllocatePool(descriptorbuffersize);
      if (descriptors)
      {
        loop++;

        if (loop>100)
        {
          Print(L"Giving up allocating memory for MemoryMap\n");
        }
      }
      else
        Print(L"Failure allocating memory for MemoryMap\n");
    }

    Print(L"descriptorbuffersize=%d bytes\n", descriptorbuffersize);
    Print(L"DescriptorVersion=%d\n", DescriptorVersion);


  }


  initializedvmm=TRUE;


}

void LaunchDBVM()
{
   GDT gdt;
   IDT idt;
   EFLAGS eflags;
   CHAR16 something[200];

   if (!initializedvmm)
   {
     Print(L"First initialize DBVM\n");
     return;
   }

   Print(L"Storing original state\n");
   originalstate->cpucount=cpucount;


   originalstate->originalEFER=readMSR(0xc0000080);

   originalstate->originalLME=(int)(((DWORD)(readMSR(0xc0000080)) >> 8) & 1);


   originalstate->cr0=(UINT_PTR)getCR0();


   originalstate->cr2=(UINT_PTR)getCR2();


   originalstate->cr3=(UINT_PTR)getCR3();


   originalstate->cr4=(UINT_PTR)getCR4();


   originalstate->ss=getSS();
   originalstate->ss_AccessRights=getAccessRights(originalstate->ss);
   originalstate->ss_Limit=getSegmentLimit(originalstate->ss);


   originalstate->cs=getCS();
   originalstate->cs_AccessRights=getAccessRights(originalstate->cs);
   originalstate->cs_Limit=getSegmentLimit(originalstate->cs);

   originalstate->ds=getDS();
   originalstate->ds_AccessRights=getAccessRights(originalstate->ds);
   originalstate->ds_Limit=getSegmentLimit(originalstate->ds);

   originalstate->es=getES();
   originalstate->es_AccessRights=getAccessRights(originalstate->es);
   originalstate->es_Limit=getSegmentLimit(originalstate->es);

   originalstate->fs=getFS();
   originalstate->fs_AccessRights=getAccessRights(originalstate->fs);
   originalstate->fs_Limit=getSegmentLimit(originalstate->fs);

   originalstate->gs=getGS();
   originalstate->gs_AccessRights=getAccessRights(originalstate->gs);
   originalstate->gs_Limit=getSegmentLimit(originalstate->gs);

   originalstate->ldt=getLDT();

   originalstate->tr=getTR();


   originalstate->fsbase=readMSR(0xc0000100);
   originalstate->gsbase=readMSR(0xc0000101);


   originalstate->dr7=getDR7();

   gdt.vector=0;
   gdt.wLimit=0;
   getGDT(&gdt);

   originalstate->gdtbase=(UINT64)gdt.vector;
   originalstate->gdtlimit=gdt.wLimit;


   getIDT(&idt);
   originalstate->idtbase=(UINT64)idt.vector;
   originalstate->idtlimit=idt.wLimit;


   eflags=getEflags();
   originalstate->rflags=*(PUINT_PTR)&eflags;


   eflags.IF=0;
   originalstate->rflags=*(PUINT_PTR)&eflags;


   originalstate->rflags=*(PUINT_PTR)&eflags;

   originalstate->rsp=getRSP();

   originalstate->rbp=getRBP();


   originalstate->rax=getRAX();

   originalstate->rbx=getRBX();

   originalstate->rcx=getRCX();

   originalstate->rdx=getRDX();

   originalstate->rsi=getRSI();

   originalstate->rdi=getRDI();

   originalstate->r8=getR8();

   originalstate->r9=getR9();

   originalstate->r10=getR10();

   originalstate->r11=getR11();

   originalstate->r12=getR12();

   originalstate->r13=getR13();

   originalstate->r14=getR14();

   originalstate->r15=getR15();


    originalstate->rsp-=8;
    originalstate->rip=(UINT_PTR)enterVMMEpilogue;


    Print(L"Calling entervmm2. (Originalstate=%lx (%lx))\n",originalstate,originalstatePA);


    enterVMMPrologue();

    enableInterrupts();


    Print(L"\nReturned from enterVMMPrologue\n");


    if (1)
    {

      Print(L"Testing:\n");
      struct
      {
        unsigned int structsize;
        unsigned int level2pass;
        unsigned int command;
      } __attribute__((__packed__)) vmcallinfo;

      ZeroMem(&vmcallinfo, sizeof(vmcallinfo));

      Print(L"&vmcallinfo=%lx\n", &vmcallinfo);

      vmcallinfo.structsize=sizeof(vmcallinfo);
      vmcallinfo.level2pass=0xfedcba98;
      vmcallinfo.command=0;

      UINT64 dbvmversion=dovmcall(&vmcallinfo, 0x76543210);
      int r;

      vmcallinfo.structsize=sizeof(vmcallinfo);
      vmcallinfo.level2pass=0xfedcba98;
      vmcallinfo.command=38;
      UINT64 freemem,fullpages;
      dovmcall2(&vmcallinfo, 0x76543210, &freemem,&fullpages);


      Print(L"Doing system test.  Before DR6=%x DR7=%x\n", getDR6(), getDR7());

      disableInterrupts();
      r=doSystemTest();
      enableInterrupts();

      Print(L"After system test.  After DR6=%x DR7=%x\n", getDR6(), getDR7());

      if (r)
      {
        Print(L"Failed to pass test %d\n", r);
      }
      else
      {
        Print(L"System Test Successful\n", r);

      }


      vmcallinfo.structsize=sizeof(vmcallinfo);
      vmcallinfo.level2pass=0xfedcba98;
      vmcallinfo.command=79;
      dovmcall(&vmcallinfo, 0x76543210);


      Print(L"still alive\ndbvmversion=%x\nfreemem=%d (fullpages=%d)", dbvmversion, freemem, fullpages);


    }


}
