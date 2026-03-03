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
	ModNum			:= MODULE NUMBER;				//Module number
	Parameters		ACCESS ADR(IBBRoboxPar);	//Pointer to module parameters
	Values			ACCESS ADR(IBBRoboxVal);	//Pointer to module values
	Stats			ACCESS ADR(ModuleStats.IBBRoboxStats); //Pointer to module stats
	
	HomeNumber		:= 2;				//Number of motors used during home procedure
	
END_ACTION