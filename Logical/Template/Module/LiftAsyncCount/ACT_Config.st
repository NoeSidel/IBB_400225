(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: LiftAsyncCount
 * File: ACT_Config.st
 ********************************************************************
 * Update pointers to structures and variables
 ********************************************************************) 

ACTION ACT_Config: 
	//Module configuration
	ModNum			:= MODULE NUMBER;		//Module number
	Parameters		ACCESS ADR(LiftAsyncCountPar);	//Pointer to module parameters
	Values			ACCESS ADR(LiftAsyncCountVal);	//Pointer to module values
	Stats			ACCESS ADR(ModuleStats.LiftAsyncCountStats); //Pointer to module stats
	ActPosPts		ACCESS ADR(LiftAsyncCountPos);	//Pointer to actual position of the module

	ExtLimitEnable	:= FALSE;			//Enable external limit switches

	//Drive parameters
	GearIn			:= 6236 * 2;		//Drive gearbox gear in
	GearOut			:= 100;				//Drive gearbox gear out
	FeedConstant	:= 6;				//Distance covered in one turn of slow shaft	
	PulsePerRev		:= 256 * 4;			//Number of pulses for every fast shaft turn
	
	//Movement parameters
	DeadBand		:= 25;				//Deadband for in position detection (analog)
	StandStillHyst	:= 50;				//Hysteresis for stand still detection (analog)
	
END_ACTION
