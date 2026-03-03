(********************************************************************
 * COPYRIGHT --  
 ********************************************************************
 * Program: HandlingFileManager
 * File: Init.st
 ********************************************************************
 * Implementation of program HandlingFileManager
 ********************************************************************)

PROGRAM _INIT

	PVNameConfig		:= 'Macro module configuration structure';
	PVNameRecipe		:= 'Macro module recipe temp structure';
	PVNameStatsMacro	:= 'Macro module statistics temporary structure';
	PVNameStatsModule	:= 'Module statistics temporary structure';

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

