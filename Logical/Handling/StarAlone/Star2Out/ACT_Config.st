(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: Star1
 * File: ACT_Config.st
 ********************************************************************
 * Update pointers to structures and variables
 ********************************************************************) 

ACTION ACT_Config: 
	//Module configuration
	ModNum			:= STAR2OUT;				//Module number
	Parameters		ACCESS ADR(Star2OutPar);	//Pointer to module parameters
	Values			ACCESS ADR(Star2OutVal);	//Pointer to module values
	Stats			ACCESS ADR(ModuleStats.Star2Out); 	//Pointer to module stats
	MotorData		ACCESS ADR(Star2OutMotorData);		//Pointer to module motor data
	Endless			:= ADR(gEndlessStar2Out);	//Pointer to endless position data structure

	NoPhase			:= FALSE;					//This axis doesn't need rephasing (recovery) 
	DisableLagErr	:= FALSE;					//Disable lag error monitoring when torque limit is active

	//Drive parameters
	GearIn			:= 10;						//Drive gearbox gear in
	GearOut			:= 1;						//Drive gearbox gear out
	
	//Units parameters
	AxisPeriod		:= 360;						//Period of the axis, in (units)
	AxisFactor		:= 100;						//Ratio between axis units and PLCOpen units

	//Movement parameters
	MoveSpeed		:= 120;						//Speed during positioning (units/s)
	MoveAccDec		:= 250;						//Acceleration and deceleration during positioning (units/s^2)
	EmergencyDec	:= 3000;					//Emergency deceleration, exiting from automat (units/s^2)
	PosDirection	:= mpAXIS_DIR_POSITIVE;		//Direction of movement during positioning. Can choose between
												//mpAXIS_DIR_POSITIVE
												//mpAXIS_DIR_NEGATIVE
												//mpAXIS_DIR_SHORTEST_WAY
	RecoveryMode	:= mpAXIS_RECOVERY_FORWARD_WINDOW;	//Recovery mode. Can choose between
												//mpAXIS_RECOVERY_FORWARD
												//mpAXIS_RECOVERY_FORWARD_WINDOW
												//mpAXIS_RECOVERY_BACKWARD
												//mpAXIS_RECOVERY_BACKWARD_WINDOW
												//mpAXIS_RECOVERY_SHORTEST_WAY
	RecoveryWindow	:= 5;						//Recovery tolerance window for shortest path

	//Limits
	LimitSpeed		:= 6600;					//Limit positive and negative speed (units/s)
	LimitAccDec		:= 6600;					//Limit acceleration and deceleration (units/s^2)
	TorqueLimit		:= 0;						//Permanent toque limit (Nm). 0 = limit disabled
	PosErrorLimit	:= 1.5;						//Lag error limit (mm). 0 = limit read from mapp config

	//MpAxisBasic
	AxisBasic.Axis				:= ADR(gAxStar2Out);
	AxisBasic.MpLink			:= ADR(gStar2OutLink);
	AxisBasic.Parameters		:= ADR(AxisBasicPar);
	
	//MpAxisBasicConfig
	AxisConfig.MpLink			:= AxisBasic.MpLink;
	AxisConfig.Configuration	:= ADR(AxisConfigPar);

	//MpAxisCamSequencer
	AxisCam.MpLink				:= AxisBasic.MpLink;
	MpLinkMaster				:= ADR(gVStepLink);
	AxisCam.Parameters			:= ADR(AxisCamPar);
	
END_ACTION
