(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: Vision System Lift
 * File: ACT_Config.st
 ********************************************************************
 * Update pointers to structures and variables
 ********************************************************************) 

ACTION ACT_Config: 
	//Module configuration
	ModNum			:= VISION_VERTICAL;					//Module number
	Parameters		ACCESS ADR(VisionVerticalPar);		//Pointer to module parameters
	Values			ACCESS ADR(VisionVerticalVal);		//Pointer to module values
	Stats			ACCESS ADR(ModuleStats.VisionVer); 	//Pointer to module stats
	ActPosPts		ACCESS ADR(gVisionVerActPosPts);	//Pointer to actual position of the module
	
	ExtLimitEnable	:= FALSE;					//Enable external limit switches

	//Drive parameters
	GearIn			:= 1;						//Drive gearbox gear in
	GearOut			:= 1;						//Drive gearbox gear out
	FeedConstant	:= 2.5;						//Distance covered in one turn of slow shaft	
	PulsePerRev		:= 16;						//Number of pulses for every fast shaft turn
	AxisDirection	:= FALSE;					//Direction of movement of the axis (0 = CCW; 1 = CW)
	
	//Movement parameters
	MoveRef			:= 50;						//Reference (speed or torque) during positioning and jog (0..100%)
	DeadBand		:= 2;						//Deadband for in position detection (points)
	RefTorqueSpeed	:= FALSE;					//Select between torque (FALSE) or speed (TRUE) reference

END_ACTION
