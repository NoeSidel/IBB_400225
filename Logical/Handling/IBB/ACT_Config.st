(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: IBBRobox
 * File: ACT_Config.st
 ********************************************************************
 * Update pointers to structures and variables
 ********************************************************************) 

ACTION ACT_Config: 
	//Module configuration
	ModNum			:= IBB;				//Module number
	Parameters		ACCESS ADR(IBBPar);	//Pointer to module parameters
	Values			ACCESS ADR(IBBVal);	//Pointer to module values
	Stats			ACCESS ADR(ModuleStats.IBB); //Pointer to module stats
	
	HomeNumber		:= 2;				//Number of motors used during home procedure
	
END_ACTION