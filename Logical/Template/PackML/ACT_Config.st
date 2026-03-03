(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: PackML
 * File: ACT_Config.st
 ********************************************************************
 * Macromodule configuration
 ********************************************************************) 

ACTION ACT_Config: 
	//Refresh pointers
	PackML							ACCESS ADR(gMM[MACROMODULE]);
	
	//Macromodule configuration
	PackML.Panel					:= FALSE;						//Macromodule has local panel
	
END_ACTION
