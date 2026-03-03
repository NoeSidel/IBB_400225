(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: MachineController
 * File: ACT_Config.st
 ********************************************************************
 * Macromodule configuration
 ********************************************************************) 

ACTION ACT_Config: 
	//Refresh pointers
	PackML							ACCESS ADR(gMM[MC]);
	
	//Macromodule configuration
	PackML.Panel					:= FALSE;						//Macromodule has local panel
	
END_ACTION
