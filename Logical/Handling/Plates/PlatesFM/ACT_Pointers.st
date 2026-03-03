(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: FileManager
 * File: Pointers.st
 ********************************************************************
 * Refresh pointers
 ********************************************************************) 

ACTION ACT_Pointers: 
	
	pMpLinkRecipeXml 	:= ADR (gLinkRecipePlates);

	RecipeEditAddr		:= ADR(PlateRecipeEdit);
	RecipeRunAddr		:= ADR(PlateRecipeRun);
	RecipeTmpAddr		:= ADR(PlateRecipeTmp);
	DefaultRecAddr		:= ADR(PlateRecipeDefault);

	RecipeSize			:= SIZEOF(PlateRecipeRun);
	
END_ACTION
