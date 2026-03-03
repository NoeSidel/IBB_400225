(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: AxWorm
 * File: Cyclic.st
 ********************************************************************
 * Main state machine of generic axes
 ********************************************************************)

PROGRAM _CYCLIC
	//Configuration
	ACT_Config;
	
	//Module
	gModules[ModNum].Type			:= MODULE_TYPE_AXIS;
	
	gModules[ModNum].Status.BootModuleOk := TRUE;
	
	CASE StCyclic OF
		0:	//If module is enabled, go on
			IF gModules[ModNum].Control.Enable THEN
				StCyclic := 5;
			END_IF
		
		5:
			TaskInfo.enable	:= TRUE;
			TaskInfo();
		
			IF TaskInfo.status = ERR_OK THEN
				CycleTime		:= TaskInfo.cycle_time;
				TaskInfo.enable	:= FALSE;
				StCyclic		:= 10;
			ELSIF TaskInfo.status <> ERR_FUB_BUSY THEN
				//Error
			END_IF
		
		10:
			//////////////////////////////////////////////////////////////////////////////
			//
			//Configure MpAxisBasic
			//
			//Configure MpAxisBasicParameters
			//Stop
			AxisBasicPar.Stop.StopInPhase	:= TRUE;
	
			//Home
			AxisBasicPar.Home.EndlessPositionDataRef := Endless;
			
			//Cyclic data read
			AxisBasicPar.CyclicRead.MotorTempMode	:= mpAXIS_READ_MULTIPLEXED;	//mpAXIS_READ_POLLING_5s;
			AxisBasicPar.CyclicRead.TorqueMode		:= mpAXIS_READ_MULTIPLEXED;
			AxisBasicPar.CyclicRead.LagErrorMode	:= mpAXIS_READ_MULTIPLEXED;	//Temporary
	
			//////////////////////////////////////////////////////////////////////////////
			//
			//Configure MpAxisBasicConfig
			//
			//Configure MpAxisBasicConfigType
			//Axis
			BaseType 				:= mpAXIS_PERIODIC_ROTARY;		//Type of axis: rotary, linear
			MeasurementUnit 		:= mpAXIS_UNIT_DEGREES;
			MeasurementResolution 	:= 1.0 / AxisFactor;			//Resolution of PLCOpen units
			Period					:= AxisPeriod;					//Period of the axis
	
			//Drive
			ReferenceDistance := AxisPeriod * Parameters.SectorNum;		//Distance covered (units) in one turn of the slow shaft

			//////////////////////////////////////////////////////////////////////////////
			//
			//Configure MpAxisCamSequencer
			//
			MasterGearIn		:= Parameters.MasterGearIn;
			MasterGearOut		:= Parameters.MasterGearOut;

			AutoState			:= CAM_STOP;
			
			ACT_CalcCam;
			ACT_InitAutomat;				//Create automat structure
	
			AxisBasic.Enable	:= TRUE;
			AxisConfig.Enable	:= TRUE;
			AxisCam.MpLinkMaster	:= AxisCam.MpLink;				//Point to own MpLink

			RestartReq	:= FALSE;
			StControl	:= 0;
			StCyclic	:= 20;
		
		20:
			ACT_Main;						//Axis main logic
			ACT_InputOuput;					//Input output custom code
			ACT_CalcCam;					//Calculate cam
			ACT_Stats;						//Statistics
			ACT_MotorData;					//Motor Data
			
			IF RestartReq THEN
				StCyclic := 0;
			END_IF
		
			//Reset the home done bit				
			IF gModules[ModNum].Control.HomeClear THEN
				gModules[ModNum].Status.HomeDone := FALSE;
			END_IF

	END_CASE
END_PROGRAM
