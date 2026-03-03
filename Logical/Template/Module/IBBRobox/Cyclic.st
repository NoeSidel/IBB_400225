(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: IBBRobox
 * File: Cyclic.st
 ********************************************************************
 * IBB linear motor with Robox
 ********************************************************************)

PROGRAM _CYCLIC
	//Configuration
	ACT_Config;
	
	//Module
	gModules[ModNum].Type					:= MODULE_TYPE_OTHER;
	gModules[ModNum].Status.BootModuleOk 	:= TRUE;
	
	brsmemcpy(ADR(RoboxIn),ADR(IORoboxInput[1]),SIZEOF(RoboxIn));				//Read raw data from Robox
	
	CASE StCyclic OF
		
		0:	//If module is enabled, go on
			IF gModules[ModNum].Control.Enable THEN
				StCyclic := 5;
			END_IF
		
			doPSUEnable	:= FALSE;			//Disable power supply
			doPSUReset	:= FALSE;			//Don't reset power supply
		
		5:
			//set all the Robox command to zero
			brsmemset(ADR(RoboxOut), 0, SIZEOF(RoboxOut));
			StCyclic := 10;

		10:
			//Definition of the masks
			MaskAllMotors	:= REAL_TO_DINT(EXPT(2, Parameters.NumberOfPlates)) - 1;
			MaskHomeSeed	:= REAL_TO_DINT(EXPT(2, HomeNumber)) - 1;
			
			//Set configuration
			RoboxOut.HeadNr					:= Parameters.NumberOfPlates;
			RoboxOut.MstEncType				:= 1;
			RoboxOut.MstEncRes				:= 8192;
			RoboxOut.MstEncDir				:= 0;
			RoboxOut.MstEncComp				:= 0;
			RoboxOut.ManAccDec				:= 500;			//Parametro di config
			RoboxOut.ManSpe					:= 10;			//Parametro di config
			RoboxOut.HomeSpe				:= 5;			//Parametro di config
			RoboxOut.HomingPos				:= LREAL_TO_INT(-70); //dmm
			RoboxOut.StartPos				:= 0; //dmm
			RoboxOut.MaxEPos				:= 10;//era 5;
			RoboxOut.CheckPosNoBottleThr	:= 1;
			
			//Inizialize selected head
			RoboxOut.SelHead				:= 0;
			
			RestartReq 	:= FALSE;
			StControl	:= 0;
			StCyclic	:= 20;
		
		20:
			RoboxOut.SystemCW.RBX_PLC_READY := TRUE;  //tenerlo alto fino a che sono vivo	
	
			ACT_Main;						//Axis main logic
			ACT_InputOutput;				//Input output custom code
			ACT_Stats;						//Statistics
			
			IF RestartReq THEN
				StCyclic := 0;
			END_IF

			//Reset statistics
			RoboxOut.SystemCW.RBX_CLEAR_STAT	:= gModules[ModNum].Status.InitDone AND Parameters.ResetCount;

			//Reset the home done bit				
			IF gModules[ModNum].Control.HomeClear THEN
				gModules[ModNum].Status.HomeDone := FALSE;
			END_IF

	END_CASE
	
	brsmemcpy(ADR(IORoboxOutput[1]),ADR(RoboxOut),SIZEOF(IORoboxOutput));		//Send raw data to Robox

END_PROGRAM
