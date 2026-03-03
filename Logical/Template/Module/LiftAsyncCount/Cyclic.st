(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: LiftAsyncCount
 * File: Cyclic.st
 ********************************************************************
 * Lifting with asynchronous motor and counter module
 ********************************************************************)

PROGRAM _CYCLIC
	//Configuration
	ACT_Config;
	
	//Module
	gModules[ModNum].Type			:= MODULE_TYPE_CHANGEOVER;
	
	gModules[ModNum].Status.BootModuleOk := TRUE;
	
	CASE StCyclic OF
		0:	//If module is enabled, go on
			IF gModules[ModNum].Control.Enable THEN
				StCyclic := 10;
			END_IF

		10:
			RestartReq	:= FALSE;
			StControl	:= 0;
			StCyclic	:= 20;
		
		20:
			ACT_Main;						//Main logic
			ACT_InputOuput;					//Input output custom code
			IF RestartReq THEN
				StCyclic := 0;
			END_IF
		
			//Reset the home done bit				
			IF gModules[ModNum].Control.HomeClear THEN
				gModules[ModNum].Status.HomeDone := FALSE;
			END_IF

	END_CASE
END_PROGRAM
