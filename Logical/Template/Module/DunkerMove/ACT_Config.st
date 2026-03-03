(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: DunkerMove
 * File: ACT_Config.st
 ********************************************************************
 * Update pointers to structures and variables
 ********************************************************************) 

ACTION ACT_Config: 
	//Module configuration
	ModNum			:= MODULE NUMBER;			//Module number
	Parameters		ACCESS ADR(DunkerMovePar);	//Pointer to module parameters
	Values			ACCESS ADR(DunkerMoveVal);	//Pointer to module values
	Stats			ACCESS ADR(ModuleStats.DunkerMoveStats); //Pointer to module stats
	ActPosPts		ACCESS ADR(DunkerMovePos);	//Pointer to actual position of the module
	
	ExtLimitEnable	:= FALSE;					//Enable external limit switches

	//Drive parameters
	GearIn			:= 30;						//Drive gearbox gear in
	GearOut			:= 1;						//Drive gearbox gear out
	FeedConstant	:= 0.8;						//Distance covered in one turn of slow shaft	
	PulsePerRev		:= 12;						//Number of pulses for every fast shaft turn
	AxisDirection	:= TRUE;					//Direction of movement of the axis (0 = CCW; 1 = CW)
	
	//Movement parameters
	MoveRef			:= 50;							//Reference (speed or torque) during positioning and jog (0..100%)
	DeadBand		:= 50;							//Deadband for in position detection (points)
	RefTorqueSpeed	:= FALSE;						//Select between torque (FALSE) or speed (TRUE) reference

END_ACTION
