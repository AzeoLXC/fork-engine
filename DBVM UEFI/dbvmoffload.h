

#ifndef DBVMOFFLOAD_H_
#define DBVMOFFLOAD_H_

#include <efi.h>
#include <efilib.h>


#pragma pack (1)
typedef struct _PTE
{
        unsigned P         :  1;
        unsigned RW        :  1;
        unsigned US        :  1;
        unsigned PWT       :  1;
        unsigned PCD       :  1;
        unsigned A         :  1;
        unsigned D         :  1;
        unsigned PAT       :  1;
        unsigned G         :  1;
        unsigned A1        :  1;
        unsigned A2        :  1;
        unsigned A3        :  1;

} PTE, *PPTE;

typedef struct _PDE
{
        unsigned P         :  1;
        unsigned RW        :  1;
        unsigned US        :  1;
        unsigned PWT       :  1;
        unsigned PCD       :  1;
        unsigned A         :  1;
        unsigned D         :  1;
        unsigned PS        :  1;
        unsigned G         :  1;
        unsigned A1        :  1;
        unsigned A2        :  1;
        unsigned A3        :  1;

} PDE, *PPDE;

typedef struct _PDE2MB
{
        unsigned P         :  1;
        unsigned RW        :  1;
        unsigned US        :  1;
        unsigned PWT       :  1;
        unsigned PCD       :  1;
        unsigned A         :  1;
        unsigned reserved1 :  1;
        unsigned PS        :  1;
        unsigned reserved3 :  1;
        unsigned A1        :  1;
        unsigned A2        :  1;
        unsigned A3        :  1;

} PDE2MB, *PPDE2MB;


typedef struct _PTE_PAE
{
        unsigned P         :  1;
        unsigned RW        :  1;
        unsigned US        :  1;
        unsigned PWT       :  1;
        unsigned PCD       :  1;
        unsigned A         :  1;
        unsigned D         :  1;
        unsigned PAT       :  1;
        unsigned G         :  1;
        unsigned A1        :  1;
        unsigned A2        :  1;
        unsigned A3        :  1;

        unsigned PFN       : 24;
        unsigned reserved  : 28;
} PTE_PAE, *PPTE_PAE;

typedef struct _PDE_PAE
{
        unsigned P         :  1;
        unsigned RW        :  1;
        unsigned US        :  1;
        unsigned PWT       :  1;
        unsigned PCD       :  1;
        unsigned A         :  1;
        unsigned D         :  1;
        unsigned PS        :  1;
        unsigned G         :  1;
        unsigned A1        :  1;
        unsigned A2        :  1;
        unsigned A3        :  1;
        unsigned PFN       : 24;
        unsigned reserved4 : 28;
} PDE_PAE, *PPDE_PAE;

typedef struct _PDE2MB_PAE
{
        unsigned P         :  1;
        unsigned RW        :  1;
        unsigned US        :  1;
        unsigned PWT       :  1;
        unsigned PCD       :  1;
        unsigned A         :  1;
        unsigned reserved1 :  1;
        unsigned PS        :  1;
        unsigned reserved3 :  1;
        unsigned A1        :  1;
        unsigned A2        :  1;
        unsigned A3        :  1;
        unsigned PAT       :  1;
        unsigned PFN       : 23;
        unsigned reserved4 : 28;
} *PPDE2MB_PAE;


typedef struct _PDPTE_PAE
{
        unsigned P         :  1;
        unsigned RW        :  1;
        unsigned US        :  1;
        unsigned PWT       :  1;
        unsigned PCD       :  1;
        unsigned reserved2 :  4;
        unsigned A1        :  1;
        unsigned A2        :  1;
        unsigned A3        :  1;
        unsigned PFN       : 24;
        unsigned reserved3 : 28;
} PDPTE_PAE, *PPDPTE_PAE;

#pragma pack()

typedef struct _INITVARS
{
	UINT64 loadedOS;
	UINT64 vmmstart;
	UINT64 pagedirlvl4;
	UINT64 nextstack;
	UINT64 extramemory;
	UINT64 extramemorysize;
  UINT64 contiguousmemory;
  UINT64 contiguousmemorysize;
} INITVARS, *PINITVARS;


void InitializeDBVM(UINT64 vmm, int vmmsize);
void LaunchDBVM();
void cleanupMemory();

#endif
