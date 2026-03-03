(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: TestCPU
 * File: TestCPU.fun
 * Author: 109399
 ********************************************************************
 * Functions and function blocks of program TestCPU
 ********************************************************************)

FUNCTION FileNameFetch : BOOL
	VAR_INPUT
		File : USINT;
		MacroNum : USINT;
		Number : USINT;
		pString : UDINT;
	END_VAR
	VAR
		i : USINT;
		Buffer : ARRAY[0..12] OF USINT;
	END_VAR
END_FUNCTION
