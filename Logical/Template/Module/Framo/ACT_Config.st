(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: Framo
 * File: ACT_Config.st
 ********************************************************************
 * Update pointers to structures and variables
 ********************************************************************) 

ACTION ACT_Config: 
	//Module configuration
	ModNum			:= MODULE NUMBER;		//Module number
	Parameters		ACCESS ADR(FramoPar);	//Pointer to module parameters
	Values			ACCESS ADR(FramoVal);	//Pointer to module values
	Stats			ACCESS ADR(ModuleStats.FramoStats); //Pointer to module stats

	ExtLimitEnable	:= FALSE;			//Enable external limit switches
	
	//Movement parameters
	DeadBand		:= 200;				//Deadband for in position detection (analog)
	StandStillHyst	:= 200;				//Hysteresis for stand still detection (analog)
	
END_ACTION
