(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: DunkerMove
 * File: Types.typ
 * Author: 109399
 ********************************************************************
 * Local data types of program DunkerMove
 ********************************************************************)

TYPE
	t_LiftMovement : 
		(
		LIFT_POWER_OFF, (*Power off the motor*)
		LIFT_MOVE_FWD, (*Move forward*)
		LIFT_MOVE_BACK, (*Move backward*)
		LIFT_HOLD (*Stop motor with holding torque*)
		);
END_TYPE
