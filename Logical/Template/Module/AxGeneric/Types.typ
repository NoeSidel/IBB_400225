(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: AxGeneric
 * File: Types.typ
 * Author: 109399
 ********************************************************************
 * Local data types of program AxGeneric
 ********************************************************************)

TYPE
	t_Par : 	STRUCT 
		Speed : REAL; (*Speed*)
		Acc : REAL; (*Acceleration*)
		Dec : REAL; (*Deceleration*)
		Offset : REAL; (*Offset of slave position [°]*)
		Phase : REAL; (*Phase of master position [°]*)
		PhaseStopPos : REAL; (*In phase stop position (units)*)
		TorqueLimVal : REAL; (*Torque limit value [Nm]*)
	END_STRUCT;
END_TYPE
