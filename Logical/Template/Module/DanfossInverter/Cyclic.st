(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: InverterDanfoss
 * File: Cyclic.st
 ********************************************************************
 * Main state machine of inverter Danfoss
 ********************************************************************)

PROGRAM _CYCLIC
	//Configuration
	ACT_Config;
	
	//Module
	gModules[ModNum].Type			:= MODULE_TYPE_OTHER;
		
	gModules[ModNum].Status.BootModuleOk := TRUE;
	
	//From inverter to PLC
	Status.ControlReady 		:= diSTW.0;
	Status.FreqReady 			:= diSTW.1;
	Status.Enable				:= diSTW.2;
	Status.Trip 				:= diSTW.3;
	Status.Error				:= diSTW.4;
	Status.T27Status			:= diSTW.5;		//Set P8-13[5] := 12 to enable this bit
	Status.Warning 				:= diSTW.7;
	Status.SpeedReferece 		:= diSTW.8;
	Status.BusControl			:= diSTW.9;
	Status.InOperation 			:= diSTW.11;
	Status.TripNo68				:= diSTW.12;	//Set P8-13[12] := 3 to enable this bit

	CASE StCyclic OF
		0:	//If module is enabled, go on
			IF gModules[ModNum].Control.Enable THEN
				StCyclic := 10;
			END_IF

		10:
			//Commands not used
			Control.DCBrake				:= TRUE;
			Control.HoldOutputFrequency	:= TRUE;
			Control.QuickStop			:= TRUE;	
	
			RestartReq 	:= FALSE;
			StControl	:= 0;
			StCyclic	:= 20;
		
		20:
			ACT_Main;						//Main logic
			ACT_InputOutput;				//Input output custom code
			IF RestartReq THEN
				StCyclic := 0;
			END_IF
		
			//Reset the home done bit				
			IF gModules[ModNum].Control.HomeClear THEN
				gModules[ModNum].Status.HomeDone := FALSE;
			END_IF

	END_CASE

	//From PLC to inverter
	doCTW.2		:= Control.DCBrake;
	doCTW.3		:= Control.Coasting;	
	doCTW.4		:= Control.QuickStop;
	doCTW.5		:= Control.HoldOutputFrequency;
	doCTW.6		:= Control.Start;
	doCTW.7		:= Control.Reset;
	doCTW.10	:= Control.DataValid;	
	doCTW.15	:= Control.Reverse;
	
END_PROGRAM
