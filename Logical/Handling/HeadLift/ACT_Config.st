(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: HeadLift
 * File: ACT_Config.st
 ********************************************************************
 * Update pointers to structures and variables
 ********************************************************************) 

ACTION ACT_Config: 
	//Module configuration
	ModNum			:= HEADLIFT;				//Module number
	Parameters		ACCESS ADR(HeadLiftPar);	//Pointer to module parameters
	Values			ACCESS ADR(HeadLiftVal);	//Pointer to module values
	Stats			ACCESS ADR(ModuleStats.HeadLift); 	//Pointer to module stats
	ActPosPts		ACCESS ADR(gHeadLiftActPosPts);	//Pointer to actual position of the module

	ExtLimitEnable	:= FALSE;			//Enable external limit switches

	//Drive parameters
	GearIn			:= 6236 * 2;		//Drive gearbox gear in
	GearOut			:= 100;				//Drive gearbox gear out
	FeedConstant	:= 14;				//Distance covered in one turn of slow shaft
	PulsePerRev		:= 256 * 4;			//Number of pulses for every fast shaft turn
	
	//Movement parameters
	DeadBand		:= 4000;			//Deadband for in position detection (analog)
	StandStillHyst	:= 8000;			//Hysteresis for stand still detection (analog)
	
END_ACTION
