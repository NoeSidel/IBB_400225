(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: FileManager
 * File: Pointers.st
 ********************************************************************
 * Refresh pointers
 ********************************************************************) 

ACTION ACT_Pointers: 
	
	pMpLinkRecipeXml 		:= ADR (gLinkRecipeMc);

	RecipeEditAddr			:= ADR(MCRecipeEdit);
	RecipeRunAddr			:= ADR(MCRecipeRun);
	RecipeTmpAddr			:= ADR(MCRecipeTmp);
	DefaultRecAddr			:= ADR(MCRecipeDefault);
	MacroStatsAddr			:= ADR(MCStats);
	ModuleStatsAddr			:= 0;
	MacroStatsTmpAddr		:= ADR(MCStatsTmp);;
	ModuleStatsTmpAddr		:= 0;
	MacroStatsValidAddr		:= ADR(MCStats.DataValid);
	ModuleStatsValidAddr	:= 0;
	MacroStatsTmpValidAddr	:= ADR(MCStatsTmp.DataValid);
	ModuleStatsTmpValidAddr	:= 0;

	RecipeSize				:= SIZEOF(MCRecipeRun);
	StatsMacroSize			:= SIZEOF(MCStats);
	StatsModuleSize			:= 0;
	
END_ACTION
