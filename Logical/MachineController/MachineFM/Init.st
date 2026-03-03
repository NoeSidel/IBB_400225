(********************************************************************
 * COPYRIGHT --  
 ********************************************************************
 * Program: MachineFM
 * File: Init.st
 ********************************************************************
 * Implementation of program MachineFM
 ********************************************************************)

PROGRAM _INIT

	PVNameConfig		:= 'MCConfig';
	PVNameRecipe		:= 'MCRecipeTmp';
	PVNameStatsMacro	:= 'MCStatsTmp';
	PVNameStatsModule	:= 'ModuleStatsTmp';

	MacroNumStr	:= USINT_TO_STRING(MacroNum);
	PVNameAlarm	:= CONCAT('gMM[', MacroNumStr);
	PVNameAlarm	:= CONCAT(PVNameAlarm, '].Admin.Alarm');
	
	CategoryConfig	:= PVNameConfig;
	CategoryRecipe	:= PVNameRecipe;
	CategoryAlarm	:= PVNameAlarm;
	CategoryStats	:= PVNameStatsMacro;
	
	StFMState		:= FILE_NAME_FETCH;
	
	EnableRecipePar	:= TRUE;
	
END_PROGRAM

