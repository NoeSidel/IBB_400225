(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: 
 * File: ACT_Config.st
 * Author: Alberto Rizzi
 * Created: November 27, 2015
 ********************************************************************
 * Update pointers to structures and variables
 ********************************************************************) 

ACTION ACT_Config: 
	//Module configuration
	ModNum			:= MODULE NUMBER;				//Module number
	Parameters		ACCESS ADR(PlatesPar);	//Pointer to module parameters
	Values			ACCESS ADR(PlatesVal);	//Pointer to module values
	Stats			ACCESS ADR(ModuleStats.Plates);//Pointer to module stats
	
	
END_ACTION
