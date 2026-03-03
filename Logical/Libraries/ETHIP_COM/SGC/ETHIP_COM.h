/* Automation Studio generated header file */
/* Do not edit ! */
/* ETHIP_COM 4.00.0 */

#ifndef _ETHIP_COM_
#define _ETHIP_COM_
#ifdef __cplusplus
extern "C" 
{
#endif
#ifndef _ETHIP_COM_VERSION
#define _ETHIP_COM_VERSION 4.00.0
#endif

#include <bur/plctypes.h>

#ifndef _BUR_PUBLIC
#define _BUR_PUBLIC
#endif
#ifdef _SG4
		#include "Runtime.h"
		#include "standard.h"
		#include "AsEthIP.h"
		#include "asstring.h"
		#include "AsICMP.h"
#endif
#ifdef _SG3
		#include "Runtime.h"
		#include "standard.h"
		#include "AsEthIP.h"
		#include "asstring.h"
		#include "AsICMP.h"
#endif
#ifdef _SGC
		#include "Runtime.h"
		#include "standard.h"
		#include "AsEthIP.h"
		#include "asstring.h"
		#include "AsICMP.h"
#endif

/* Constants */
#ifdef _REPLACE_CONST
 #define Buffer_Status_MaxLimit 40U
#else
 #ifndef _GLOBAL_CONST
   #define _GLOBAL_CONST _WEAK const
 #endif
 _GLOBAL_CONST unsigned char Buffer_Status_MaxLimit;
#endif




/* Datatypes and datatypes of function blocks */
typedef struct ETHIP_COM
{
	/* VAR_INPUT (analog) */
	plcstring IP_Address_Partner[17];
	unsigned short TimeOut_Value;
	unsigned long Config_DataObject;
	/* VAR (analog) */
	struct IcmpPing PING_Partner;
	struct EIPInit ETHIP_Init;
	struct EIPCyclic ETHIP_Cyclic;
	struct EIPExit ETHIP_Exit;
	unsigned long Handle_Init;
	unsigned short Status;
	unsigned short Status_Old;
	plcstring Step_Msg_Active[256];
	plcstring Step_Msg_Active_Old[256];
	plcstring Msg_Error[256];
	plcstring Status_String[256];
	plcstring Buffer_Status[41][256];
	unsigned char Buffer_Status_Index;
	struct TON Timer_StartComDelay;
	struct TON Timer_CommTimeOut;
	/* VAR_INPUT (digital) */
	plcbit Enable;
	plcbit Alive_Bit_From_Partner;
	plcbit Reset;
	/* VAR_OUTPUT (digital) */
	plcbit Error;
	/* VAR (digital) */
	plcbit Error_Internal;
	plcbit Ping_Ok;
	plcbit ComInit;
	plcbit ComStart;
	plcbit ComExit;
	plcbit zzEdge00000;
	plcbit zzEdge00001;
	plcbit zzEdge00002;
	plcbit zzEdge00003;
} ETHIP_COM_typ;



/* Prototyping of functions and function blocks */
_BUR_PUBLIC void ETHIP_COM(struct ETHIP_COM* inst);


#ifdef __cplusplus
};
#endif
#endif /* _ETHIP_COM_ */

