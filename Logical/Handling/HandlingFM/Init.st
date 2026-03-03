(********************************************************************
 * COPYRIGHT --  
 ********************************************************************
 * Program: HandlingFM
 * File: Init.st
 ********************************************************************
 * Implementation of program HandlingFM
 ********************************************************************)

PROGRAM _INIT

	PVNameConfig		:= 'HandlingConfig';
	PVNameRecipe		:= 'HandlingRecipeTmp';
	PVNameStatsMacro	:= 'HandlingStatsTmp';
	PVNameStatsModule	:= 'ModuleStatsTmp';

	MacroNumStr	:= USINT_TO_STRING(MacroNum);
	PVNameAlarm	:= CONCAT('gMM[', MacroNumStr);
	PVNameAlarm	:= CONCAT(PVNameAlarm, '].Admin.Alarm');
	
	CategoryConfig	:= PVNameConfig;
	CategoryRecipe	:= PVNameRecipe;
	CategoryAlarm	:= PVNameAlarm;
	CategoryStats	:= PVNameStatsMacro;
	
	StFMState		:= FILE_NAME_FETCH;
	
	EnableRecipePar	:= FALSE;
	
END_PROGRAM

