(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: FileManager
 * File: Pointers.st
 ********************************************************************
 * Refresh pointers
 ********************************************************************) 

ACTION ACT_Pointers: 
	
	pMpLinkRecipeXml 		:= ADR (gMpLinkRecipeXml....);

	RecipeEditAddr			:= ADR(...RecipeEdit);
	RecipeRunAddr			:= ADR(...RecipeRun);
	RecipeTmpAddr			:= ADR(...RecipeTmp);
	DefaultRecAddr			:= ADR(...RecipeDefault);
	MacroStatsAddr			:= ADR(...Stats);
	ModuleStatsAddr			:= ADR(ModuleStats);
	MacroStatsTmpAddr		:= ADR(...StatsTmp);
	ModuleStatsTmpAddr		:= ADR(ModuleStatsTmp);
	MacroStatsEmptyAddr		:= ADR(...StatsEmpty);
	ModuleStatsEmptyAddr	:= ADR(ModuleStatsEmpty);

	RecipeSize				:= SIZEOF(...RecipeRun);
	StatsMacroSize			:= SIZEOF(...Stats);
	StatsModuleSize			:= SIZEOF(ModuleStats);
	
END_ACTION
