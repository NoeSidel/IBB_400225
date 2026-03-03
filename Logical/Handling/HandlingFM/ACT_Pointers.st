(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: FileManager
 * File: Pointers.st
 ********************************************************************
 * Refresh pointers
 ********************************************************************) 

ACTION ACT_Pointers: 
	
	pMpLinkRecipeXml		:= ADR (gLinkRecipeHandling);

	RecipeEditAddr			:= ADR(HandlingRecipeEdit);
	RecipeRunAddr			:= ADR(HandlingRecipeRun);
	RecipeTmpAddr			:= ADR(HandlingRecipeTmp);
	DefaultRecAddr			:= ADR(HandlingRecipeDefault);	
	MacroStatsAddr			:= 0;
	ModuleStatsAddr			:= ADR(ModuleStats);
	MacroStatsTmpAddr		:= 0;
	ModuleStatsTmpAddr		:= ADR(ModuleStatsTmp);
	MacroStatsValidAddr		:= 0;
	ModuleStatsValidAddr	:= ADR(ModuleStats.DataValid);
	MacroStatsTmpValidAddr	:= 0;
	ModuleStatsTmpValidAddr	:= ADR(ModuleStatsTmp.DataValid);

	RecipeSize				:= SIZEOF(HandlingRecipeRun);
	StatsMacroSize			:= 0;
	StatsModuleSize			:= SIZEOF(ModuleStats);
	
END_ACTION
