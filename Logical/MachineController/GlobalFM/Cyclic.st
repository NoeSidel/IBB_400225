(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: GlobalFM
 * File: GlobalFMCyclic.St
 ********************************************************************
 * Implementation of program GlobalFM
 ********************************************************************)

PROGRAM _CYCLIC
	
	LocalMaxMacro := HOTMELT_AUX;
	
	IF MacroNum > MIN(LocalMaxMacro, MAX_MACRO) THEN
		MacroNum := 0;
	END_IF
	
	CASE StBoot[MacroNum] OF
		0:
			//Check if the macromodule is enabled, present and not yet configured
			CASE MacroNum OF
				MC:
					IF gMM[MacroNum].Status.FileManager.InitDone AND gMM[MacroNum].Status.FileManager.RecInUse <> gRecipeActive THEN
						StBoot[MacroNum] := 5;
					END_IF
					
				GROUP1_1,
				GROUP2_1,
				GROUP3_1,
				GROUP4_1,
				GROUP5_1:
					IF (gMM[GROUP1_1 + MacroNum - 1].Enable OR gMM[GROUP1_2 + MacroNum - 1].Enable) AND
						gMM[MacroNum].Status.FileManager.InitDone AND gMM[MacroNum].Status.FileManager.RecInUse <> gRecipeActive AND
						StGlobal = GLOBAL_FM_IDLE THEN
										
						StBoot[MacroNum] := 5;
					END_IF
					
				HANDLING,
				HOTMELT_AUX:
					IF gMM[MacroNum].Enable AND gMM[MacroNum].Status.FileManager.InitDone AND gMM[MacroNum].Status.FileManager.RecInUse <> gRecipeActive AND
						StGlobal = GLOBAL_FM_IDLE THEN
						StBoot[MacroNum] := 5;
					END_IF
			
			END_CASE
			
			
		
		5:
			//Load recipe into macromodule
			IF NOT gMM[MacroNum].Status.FileManager.CommandBusy 
				AND NOT gMM[MacroNum].Status.FileManager.CommandError 
				AND NOT gMM[MacroNum].Status.FileManager.CommandDone THEN
			
				gMM[MacroNum].Command.FileManager.ReadNum		:= gRecipeActive;
				gMM[MacroNum].Command.FileManager.RecipeLoad	:= TRUE;
				StBoot[MacroNum] := 6;
			END_IF
		
		6:
			//Check status of operation
			IF gMM[MacroNum].Status.FileManager.CommandError THEN
				//Error loading macromodule recipe
				gMM[MacroNum].Command.FileManager.RecipeLoad := FALSE;
				StBoot[MacroNum]	:= 10;
						
			ELSIF gMM[MacroNum].Status.FileManager.CommandDone THEN
				//Load successful
				gMM[MacroNum].Command.FileManager.RecipeLoad := FALSE;
				StBoot[MacroNum]	:= 100;
			END_IF

		10:
			IF MacroNum = MC THEN
				StBoot[MacroNum] := 11;
			ELSE
				StBoot[MacroNum] := 20;
			END_IF
				
		11:
			//Check if there is at least one recipe
			i := 1;
			WHILE NOT gMM[MacroNum].Status.FileManager.RecPresent[i] AND i < REC_NUM_MAX DO
				i := i + 1;
			END_WHILE
			
			IF gMM[MacroNum].Status.FileManager.RecPresent[i] THEN
				//Show message to operator
				StBoot[MacroNum]	:= 13;
			ELSE
				//Create default recipe
				StBoot[MacroNum]	:= 30;
			END_IF

		13:
			//Show message to operator: load failed

			StBoot[MacroNum]	:= 20;
		
		20:
			//Show popup

			//Wait for answer
			IF TRUE THEN
				//Create default recipe
				StBoot[MacroNum]	:= 30;
			ELSE
				//Abort procedure
				StBoot[MacroNum]	:= 25;
			END_IF
		
		25:
			//Abort procedure
			StBoot[MacroNum]	:= StBoot[MacroNum];
				
		30:
			//Create default recipe
			IF NOT gMM[MacroNum].Status.FileManager.CommandBusy 
				AND NOT gMM[MacroNum].Status.FileManager.CommandError 
				AND NOT gMM[MacroNum].Status.FileManager.CommandDone THEN
		
				IF MacroNum = MC THEN
					gMM[MacroNum].Command.FileManager.ReadNum	:= 1;
				ELSE
					gMM[MacroNum].Command.FileManager.ReadNum	:= gRecipeActive;
				END_IF
			
				gMM[MacroNum].Command.FileManager.Name			:= 'Default recipe';
				gMM[MacroNum].Command.FileManager.RecipeDefault	:= TRUE;
				
				StBoot[MacroNum] := 31;
			END_IF
		
		31:
			//Check status of operation
			IF gMM[MacroNum].Status.FileManager.CommandError THEN
				//Error saving macromodule recipe
				gMM[MacroNum].Command.FileManager.RecipeDefault := FALSE;
				StBoot[MacroNum]	:= 35;
						
			ELSIF gMM[MacroNum].Status.FileManager.CommandDone THEN
				//Save successful
				gMM[MacroNum].Command.FileManager.RecipeDefault := FALSE;
				StBoot[MacroNum]	:= 40;
			END_IF
		
		35:
			//Can't create default recipe
			StBoot[MacroNum]	:= StBoot[MacroNum];
				
		40:
			//Load default recipe into macromodule
			IF NOT gMM[MacroNum].Status.FileManager.CommandBusy 
				AND NOT gMM[MacroNum].Status.FileManager.CommandError 
				AND NOT gMM[MacroNum].Status.FileManager.CommandDone THEN
				IF MacroNum = MC THEN
					gMM[MacroNum].Command.FileManager.ReadNum	:= 1;
				ELSE
					gMM[MacroNum].Command.FileManager.ReadNum	:= gRecipeActive;
				END_IF
				gMM[MacroNum].Command.FileManager.RecipeLoad	:= TRUE;
				StBoot[MacroNum] := 41;
			END_IF
		
		41:			
			//Check status of operation
			IF gMM[MacroNum].Status.FileManager.CommandError THEN
				//Error loading macromodule default recipe
				gMM[MacroNum].Command.FileManager.RecipeLoad := FALSE;
				StBoot[MacroNum]	:= 45;
						
			ELSIF gMM[MacroNum].Status.FileManager.CommandDone THEN
				//Load successful
				gMM[MacroNum].Command.FileManager.RecipeLoad := FALSE;
				StBoot[MacroNum]	:= 100;
			END_IF

		45:
			//Can't load default recipe
			StBoot[MacroNum]	:= StBoot[MacroNum];
				
		100:
			//Macromodule recipe loaded in temp
			
			//Run recipe
			IF NOT gMM[MacroNum].Status.FileManager.CommandBusy 
				AND NOT gMM[MacroNum].Status.FileManager.CommandError 
				AND NOT gMM[MacroNum].Status.FileManager.CommandDone THEN

				gMM[MacroNum].Command.FileManager.RecipeRun	:= TRUE;
			
				StBoot[MacroNum]	:= 101;
			END_IF
			
		101:
			//Check status of operation
			IF gMM[MacroNum].Status.FileManager.CommandError THEN
				//Error running recipe
				gMM[MacroNum].Command.FileManager.RecipeRun := FALSE;
				StBoot[MacroNum]	:= 105;
						
			ELSIF gMM[MacroNum].Status.FileManager.CommandDone THEN
				//Run successful
				gMM[MacroNum].Command.FileManager.RecipeRun := FALSE;
				StBoot[MacroNum]	:= 200;
			END_IF

		105:
			//Can't run recipe
			StBoot[MacroNum]	:= StBoot[MacroNum];
		
		200:
			//Macromodule recipe loaded in use and edit
			IF MacroNum = MC THEN
				gRecipeActive						:= gMM[MC].Status.FileManager.RecInUse;
				MCHmi.FileManager.NameRename		:= gMM[MC].Status.FileManager.RecName[gMM[MC].Status.FileManager.RecInEdit];
				MCHmi.FileManager.ProductIDRename	:= gMM[MC].Status.FileManager.RecProductID[gMM[MC].Status.FileManager.RecInEdit];
			END_IF
				
			StBoot[MacroNum]	:= 0;
	END_CASE
	
	MacroNum := MacroNum + 1;		

	//Generate pulse from command
	R_ConfigSave(CLK	:= MCHmi.FileManager.ConfigSave);
	R_RecipeLoadRun(CLK	:= MCHmi.FileManager.RecipeLoadRun);
	R_RecipeLoadEdit(CLK:= MCHmi.FileManager.RecipeLoadEdit);
	R_RecipeSave(CLK	:= MCHmi.FileManager.RecipeSave);
	R_RecipeCopy(CLK	:= MCHmi.FileManager.RecipeCopy);
	R_RecipeDel(CLK		:= MCHmi.FileManager.RecipeDel);
	
	//Recipe load run from EIT
	R_EITLoadRun(CLK	:= EITRecipeLoadRun);
	IF EDGEPOS(StGlobal = GLOBAL_FM_IDLE) THEN
		EITRecipeLoadRun	:= FALSE;
	END_IF

	//Coordinate every file manager
	CASE StGlobal OF
		GLOBAL_FM_IDLE:
			IF R_ConfigSave.Q THEN
				StGlobal := SAVE_CONFIG;
		
			ELSIF R_RecipeLoadRun.Q THEN
				IF MCHmi.FileManager.SelectedNum >=1 AND MCHmi.FileManager.SelectedNum <= REC_NUM_MAX THEN
					RecRun	:= TRUE;
					gMM[MC].Command.FileManager.ReadNum	:= MCHmi.FileManager.SelectedNum;
					StGlobal := LOAD_RECIPE_MC;
				END_IF
				
			ELSIF R_EITLoadRun.Q THEN
				IF VAR_ChangeOver.FromHLI.RecipeToLoad > 0 THEN
					RecRun	:= TRUE;
					gMM[MC].Command.FileManager.ReadNum	:= INT_TO_USINT(VAR_ChangeOver.FromHLI.RecipeToLoad);
					StGlobal := LOAD_RECIPE_MC;
				END_IF

			ELSIF R_RecipeLoadEdit.Q THEN
				IF MCHmi.FileManager.SelectedNum >=1 AND MCHmi.FileManager.SelectedNum <= REC_NUM_MAX THEN
					RecEdit := TRUE;
					gMM[MC].Command.FileManager.ReadNum	:= MCHmi.FileManager.SelectedNum;
					StGlobal := LOAD_RECIPE_MC;
				END_IF
		
			ELSIF R_RecipeSave.Q THEN
				StGlobal := SAVE_RECIPE;
		
			ELSIF R_RecipeCopy.Q THEN
				IF MCHmi.FileManager.Source >=1 AND MCHmi.FileManager.Source <= REC_NUM_MAX AND
					MCHmi.FileManager.Destination >=1 AND MCHmi.FileManager.Destination <= REC_NUM_MAX THEN
					
					StGlobal := COPY_RECIPE;
				END_IF
		
			ELSIF R_RecipeDel.Q THEN
				IF MCHmi.FileManager.SelectedNum >=1 AND MCHmi.FileManager.SelectedNum <= REC_NUM_MAX THEN
					StGlobal := DEL_RECIPE;
				END_IF
			END_IF

			StLocal			:= 0;
			gRecipeActive	:= LIMIT(1, gRecipeActive, REC_NUM_MAX);
			MCHmi.FileManager.SelectedNum	:= LIMIT(1, MCHmi.FileManager.SelectedNum, REC_NUM_MAX);
	
		SAVE_CONFIG:
			CASE StLocal OF
				0:
					//Create an array of macromodules number for next operations
					MacroArray[MC]	:= MACRO_STATE_ENABLE;
					FOR i := BAY1 TO MAX_BAY DO
						IF gMM[GROUP1_1 + i-1].Presence OR gMM[GROUP1_2 + i-1].Presence THEN
							MacroArray[GROUP1_1 + i-1]	:= MACRO_STATE_ENABLE;
						ELSE
							MacroArray[GROUP1_1 + i-1]	:= MACRO_STATE_DISABLE;
						END_IF
					END_FOR
					IF gMM[HANDLING].Enable THEN
						MacroArray[HANDLING]	:= MACRO_STATE_ENABLE;
					ELSE
						MacroArray[HANDLING]	:= MACRO_STATE_DISABLE;
					END_IF
					IF gMM[HOTMELT_AUX].Presence THEN
						MacroArray[HOTMELT_AUX]	:= MACRO_STATE_ENABLE;
					ELSE
						MacroArray[HOTMELT_AUX]	:= MACRO_STATE_DISABLE;
					END_IF

					StLocal	:= 5;
								
				5:
					//Send save machine configuration command to macromodule
					CmdBusy		:= FALSE;
					CmdDone		:= FALSE;
					CmdError	:= FALSE;

					FOR i := 0 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_ENABLE THEN
							gMM[i].Command.FileManager.ConfigSave	:= TRUE;

							CmdBusy		:= CmdBusy OR gMM[i].Status.FileManager.CommandBusy;
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
						END_IF
					END_FOR
				
					//Wait for every macromodule to complete operation
					IF NOT CmdBusy AND (CmdDone OR CmdError) THEN
						StLocal	:= 10;
					END_IF
				
				10:
					//Check status of operation
					CmdDone		:= FALSE;
					CmdError	:= FALSE;
			
					FOR i := 0 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_ENABLE THEN
							IF gMM[i].Status.FileManager.CommandDone THEN
								MacroArray[i]	:= MACRO_STATE_SUCCESS;
							ELSIF gMM[i].Status.FileManager.CommandError THEN
								MacroArray[i]	:= MACRO_STATE_SAVE_FAIL;
							END_IF
							
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
							
							gMM[i].Command.FileManager.ConfigSave	:= FALSE;
						END_IF		//End if MACRO_STATE_ENABLE
					END_FOR
				
					IF CmdDone THEN
						StLocal	:= 15;							//At least one save succeeded
					ELSE
						StLocal	:= 15;							//All configuration save failed
					END_IF

				15:
					//Show popup for every macromodule enabled but not present
					FOR i := 1 TO LocalMaxMacro DO
//						IF gMM[i].Enable AND NOT gMM[i].Presence THEN
							//Show popup
//						END_IF
					END_FOR

					StLocal	:= 100;
				
				100:
					StGlobal := GLOBAL_FM_IDLE;

			END_CASE
			
		LOAD_RECIPE_MC:
			CASE StLocal OF
				0:
					//Load recipe into machine controller
					gMM[MC].Command.FileManager.RecipeLoad	:= TRUE;
			
					//Check status of operation
					IF gMM[MC].Status.FileManager.CommandError THEN
						//Error loading machine controller recipe
						gMM[MC].Command.FileManager.RecipeLoad := FALSE;
						StLocal	:= 10;
						
					ELSIF gMM[MC].Status.FileManager.CommandDone THEN
						//Load successful
						gMM[MC].Command.FileManager.RecipeLoad := FALSE;
						StLocal	:= 100;
					END_IF

				10:
					//Check if there is at least one recipe
					i := 1;
					WHILE NOT gMM[MC].Status.FileManager.RecPresent[i] AND i < REC_NUM_MAX DO
						i := i + 1;
					END_WHILE
			
					IF gMM[MC].Status.FileManager.RecPresent[i] THEN
						//Show message to operator
						StLocal	:= 15;
					ELSE
						//Create default recipe
						StLocal	:= 20;
					END_IF

				15:
					//Show message to operator: load failed
					StLocal	:= StLocal;
				
				20:
					//Create default recipe with number 1
					IF NOT gMM[MC].Status.FileManager.CommandBusy 
						AND NOT gMM[MC].Status.FileManager.CommandError 
						AND NOT gMM[MC].Status.FileManager.CommandDone THEN
						
						gMM[MC].Command.FileManager.Name			:= 'Default recipe';
						gMM[MC].Command.FileManager.ReadNum			:= 1;
						gMM[MC].Command.FileManager.RecipeDefault	:= TRUE;
						
						StLocal	:= 21;
					END_IF
				
				21:
					//Check status of operation
					IF gMM[MC].Status.FileManager.CommandError THEN
						//Error saving machine controller recipe
						gMM[MC].Command.FileManager.RecipeDefault := FALSE;
						StLocal	:= 25;
						
					ELSIF gMM[MC].Status.FileManager.CommandDone THEN
						//Save successful
						gMM[MC].Command.FileManager.RecipeDefault := FALSE;
						StLocal	:= 30;
					END_IF
		
				25:
					//Can't create default recipe
					StLocal	:= StLocal;
				
				30:
					//Load default recipe into machine controller
					IF NOT gMM[MC].Status.FileManager.CommandBusy 
						AND NOT gMM[MC].Status.FileManager.CommandError 
						AND NOT gMM[MC].Status.FileManager.CommandDone THEN
						
						gMM[MC].Command.FileManager.RecipeLoad	:= TRUE;
				
						StLocal	:= 31;
					END_IF
				
				31:
					//Check status of operation
					IF gMM[MC].Status.FileManager.CommandError THEN
						//Error loading machine controller default recipe
						gMM[MC].Command.FileManager.RecipeLoad := FALSE;
						StLocal	:= 35;
						
					ELSIF gMM[MC].Status.FileManager.CommandDone THEN
						//Load successful
						gMM[MC].Command.FileManager.RecipeLoad := FALSE;
						StLocal	:= 100;
					END_IF

				35:
					//Can't load default recipe
					StLocal	:= StLocal;
				
				100:
					//Machine controller recipe loaded
					IF RecRun THEN
						StLocal		:= 0;
						StGlobal	:= RUN_RECIPE_MC;
					ELSIF RecEdit THEN
						StLocal		:= 0;
						StGlobal	:= EDIT_RECIPE_MC;
					END_IF
				
			END_CASE

		RUN_RECIPE_MC:
			CASE StLocal OF
				0:
					//Add machine controller to the array of macromodules
					MacroArray[MC] := MACRO_STATE_SUCCESS;
					StLocal	:= 5;
				
				5:
					//Wait for machine controller filemanager to be idle
					CmdBusy		:= gMM[MC].Status.FileManager.CommandBusy;
					CmdDone		:= gMM[MC].Status.FileManager.CommandDone;
					CmdError	:= gMM[MC].Status.FileManager.CommandError;
							
					//Send run recipe command to machine controller
					IF NOT CmdBusy AND NOT CmdDone AND NOT CmdError THEN
						gMM[MC].Command.FileManager.RecipeRun	:= TRUE;
						StLocal	:= 6;
					END_IF	
				
				6:
					CmdBusy		:= gMM[MC].Status.FileManager.CommandBusy;
					CmdDone		:= gMM[MC].Status.FileManager.CommandDone;
					CmdError	:= gMM[MC].Status.FileManager.CommandError;
						
					//Wait for machine controller to complete operation
					IF NOT CmdBusy AND (CmdDone OR CmdError) THEN
						StLocal	:= 10;
					END_IF
				
				10:
					//Check status of operation
					IF gMM[MC].Status.FileManager.CommandDone THEN
						MacroArray[MC]	:= MACRO_STATE_RUN_SUCCESS;
					ELSIF gMM[MC].Status.FileManager.CommandError THEN
						MacroArray[MC]	:= MACRO_STATE_RUN_FAIL;
					END_IF
					
					CmdDone		:= gMM[MC].Status.FileManager.CommandDone;
					CmdError	:= gMM[MC].Status.FileManager.CommandError;
					
					gMM[MC].Command.FileManager.RecipeRun	:= FALSE;
				
					IF CmdDone THEN
						StLocal	:= 15;							//At least one execution succeeded
					ELSE
						StLocal	:= 15;							//All recipe execution failed
					END_IF

				15:
					//Show popup

					StLocal	:= 100;
				
				100:
					MCHmi.FileManager.NameRename		:= gMM[MC].Status.FileManager.RecName[gMM[MC].Status.FileManager.RecInEdit];
					MCHmi.FileManager.ProductIDRename	:= gMM[MC].Status.FileManager.RecProductID[gMM[MC].Status.FileManager.RecInEdit];
					gRecipeActive						:= gMM[MC].Status.FileManager.RecInUse;
					
					StGlobal 	:= LOAD_RECIPE_MODULE;
					StLocal		:= 0;

			END_CASE
			

		EDIT_RECIPE_MC:
			CASE StLocal OF
				0:
					//Add machine controller to the array of macromodules
					MacroArray[MC] := MACRO_STATE_SUCCESS;
					StLocal	:= 5;
				
				5:
					//Wait for machine controller filemanager to be idle
					CmdBusy		:= gMM[MC].Status.FileManager.CommandBusy;
					CmdDone		:= gMM[MC].Status.FileManager.CommandDone;
					CmdError	:= gMM[MC].Status.FileManager.CommandError;
							
					//Send edit recipe command to machine controller
					IF NOT CmdBusy AND NOT CmdDone AND NOT CmdError THEN
						gMM[MC].Command.FileManager.RecipeEdit	:= TRUE;
						StLocal	:= 6;
					END_IF
					
				6:
					CmdBusy		:= gMM[MC].Status.FileManager.CommandBusy;
					CmdDone		:= gMM[MC].Status.FileManager.CommandDone;
					CmdError	:= gMM[MC].Status.FileManager.CommandError;
				
					//Wait for machine controller to complete operation
					IF NOT CmdBusy AND (CmdDone OR CmdError) THEN
						StLocal	:= 10;
					END_IF
				
				10:
					//Check status of operation
					IF gMM[MC].Status.FileManager.CommandDone THEN
						MacroArray[MC]	:= MACRO_STATE_RUN_SUCCESS;
					ELSIF gMM[MC].Status.FileManager.CommandError THEN
						MacroArray[MC]	:= MACRO_STATE_RUN_FAIL;
					END_IF
					
					CmdDone		:= gMM[MC].Status.FileManager.CommandDone;
					CmdError	:= gMM[MC].Status.FileManager.CommandError;
					
					gMM[MC].Command.FileManager.RecipeEdit	:= FALSE;
				
					IF CmdDone THEN
						StLocal	:= 15;							//At least one execution succeeded
					ELSE
						StLocal	:= 15;							//All recipe execution failed
					END_IF

				15:
					//Show popup

					StLocal	:= 100;
				
				100:
					MCHmi.FileManager.NameRename		:= gMM[MC].Status.FileManager.RecName[gMM[MC].Status.FileManager.RecInEdit];
					MCHmi.FileManager.ProductIDRename	:= gMM[MC].Status.FileManager.RecProductID[gMM[MC].Status.FileManager.RecInEdit];
					
					StGlobal 	:= LOAD_RECIPE_MODULE;
					StLocal		:= 0;

			END_CASE
			
		LOAD_RECIPE_MODULE:
			CASE StLocal OF
				0:
					//Create an array of macromodules number for next operations
					AtLeastOne	:= FALSE;
					FOR i := BAY1 TO MAX_BAY DO
						IF MCRecipeEdit.Bay[i].Enable1 AND gMM[GROUP1_1 +i -1].Presence OR
							MCRecipeEdit.Bay[i].Enable2 AND gMM[GROUP1_2 +i -1].Presence AND 
							MCRecipeEdit.Bay[i].Type = (GROUP_PSL OR GROUP_MODE_DOUBLE) THEN
						
							MacroArray[GROUP1_1 + i-1]	:= MACRO_STATE_ENABLE;
							AtLeastOne					:= TRUE;
						ELSE
							MacroArray[GROUP1_1 + i-1]	:= MACRO_STATE_DISABLE;
						END_IF
					END_FOR
					IF gMM[HANDLING].Enable THEN
						MacroArray[HANDLING]	:= MACRO_STATE_ENABLE;
						AtLeastOne				:= TRUE;
					ELSE
						MacroArray[HANDLING]	:= MACRO_STATE_DISABLE;
					END_IF
					IF gMM[HOTMELT_AUX].Enable AND gMM[HOTMELT_AUX].Presence THEN
						MacroArray[HOTMELT_AUX]	:= MACRO_STATE_ENABLE;
						AtLeastOne				:= TRUE;
					ELSE
						MacroArray[HOTMELT_AUX]	:= MACRO_STATE_DISABLE;
					END_IF

					IF AtLeastOne THEN
						StLocal	:= 5;
					ELSE
						StLocal	:= 100;
					END_IF
				
				5:
					//Wait for macromodules filemanager to be idle
					CmdBusy		:= FALSE;
					CmdDone		:= FALSE;
					CmdError	:= FALSE;

					FOR i := 1 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_ENABLE THEN
							CmdBusy		:= CmdBusy OR gMM[i].Status.FileManager.CommandBusy;
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
						END_IF
					END_FOR
					
					//Send load recipe command to macromodule
					IF NOT CmdBusy AND NOT CmdDone AND NOT CmdError THEN
						
						FOR i := 1 TO LocalMaxMacro DO
							IF MacroArray[i] = MACRO_STATE_ENABLE THEN
								gMM[i].Command.FileManager.ReadNum		:= gMM[MC].Command.FileManager.ReadNum;
								gMM[i].Command.FileManager.RecipeLoad	:= TRUE;
							END_IF
						END_FOR
						
						StLocal	:= 6;
					END_IF
				
				6:
					CmdBusy		:= FALSE;
					CmdDone		:= FALSE;
					CmdError	:= FALSE;

					FOR i := 1 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_ENABLE THEN
							CmdBusy		:= CmdBusy OR gMM[i].Status.FileManager.CommandBusy;
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
						END_IF		//End if MACRO_STATE_ENABLE
					END_FOR
				
					//Wait for every macromodule to complete operation
					IF NOT CmdBusy AND (CmdDone OR CmdError) THEN
						StLocal	:= 10;
					END_IF
				
				10:
					//Check status of operation
					CmdError	:= FALSE;
			
					FOR i := 1 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_ENABLE THEN
							IF gMM[i].Status.FileManager.CommandDone THEN
								MacroArray[i]	:= MACRO_STATE_SUCCESS;
							ELSIF gMM[i].Status.FileManager.CommandError THEN
								MacroArray[i]	:= MACRO_STATE_LOAD_FAIL;
							END_IF
							
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
							
							gMM[i].Command.FileManager.RecipeLoad	:= FALSE;
						END_IF		//End if MACRO_STATE_ENABLE
					END_FOR
				
					IF CmdError THEN
						StLocal	:= 20;						//At least one load error
					ELSE
						StLocal	:= 100;						//No load error
					END_IF

				20:
					//Show popup for recipe corrupt or missing

					//Ci devo pensare
					StLocal := 30;
				
				30:
					//Wait for macromodules filemanager to be idle
					CmdBusy		:= FALSE;
					CmdDone		:= FALSE;
					CmdError	:= FALSE;

					FOR i := 1 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_LOAD_FAIL THEN
							CmdBusy		:= CmdBusy OR gMM[i].Status.FileManager.CommandBusy;
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
						END_IF
					END_FOR
							
					//Create default recipe
					IF NOT CmdBusy AND NOT CmdDone AND NOT CmdError THEN
						FOR i := 1 TO LocalMaxMacro DO
							IF MacroArray[i] = MACRO_STATE_LOAD_FAIL THEN
								gMM[i].Command.FileManager.Name				:= 'Default recipe';
								gMM[i].Command.FileManager.ReadNum			:= gMM[MC].Command.FileManager.ReadNum;
								gMM[i].Command.FileManager.RecipeDefault	:= TRUE;
							END_IF
						END_FOR
						
						StLocal	:= 31;
					END_IF
				
				31:
					CmdBusy		:= FALSE;
					CmdDone		:= FALSE;
					CmdError	:= FALSE;

					FOR i := 1 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_LOAD_FAIL THEN
							CmdBusy		:= CmdBusy OR gMM[i].Status.FileManager.CommandBusy;
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
						END_IF		//End if MACRO_STATE_
					END_FOR

					//Wait for every macromodule to complete operation
					IF NOT CmdBusy AND (CmdDone OR CmdError) THEN
						StLocal	:= 35;
					END_IF
				
				35:
					//Check error and success
					CmdDone		:= FALSE;
					CmdError	:= FALSE;

					FOR i := 1 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_LOAD_FAIL THEN
							IF gMM[i].Status.FileManager.CommandDone THEN
								MacroArray[i]	:= MACRO_STATE_CREATE_SUCCESS;
							ELSIF gMM[i].Status.FileManager.CommandError THEN
								MacroArray[i]	:= MACRO_STATE_CREATE_FAIL;
							END_IF
							
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
							
							gMM[i].Command.FileManager.RecipeDefault	:= FALSE;
						END_IF		//End if MACRO_STATE_
					END_FOR

					IF CmdDone THEN
						StLocal	:= 40;							//At least one creation succeeded
					ELSE
						StLocal	:= 100;							//All file creation failed
					END_IF

				40:
					//Wait for macromodules filemanager to be idle
					CmdBusy		:= FALSE;
					CmdDone		:= FALSE;
					CmdError	:= FALSE;

					FOR i := 1 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_CREATE_SUCCESS THEN
							CmdBusy		:= CmdBusy OR gMM[i].Status.FileManager.CommandBusy;
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
						END_IF
					END_FOR
							
					//Load default recipe
					IF NOT CmdBusy AND NOT CmdDone AND NOT CmdError THEN
						FOR i := 1 TO LocalMaxMacro DO
							IF MacroArray[i] = MACRO_STATE_CREATE_SUCCESS THEN
								gMM[i].Command.FileManager.ReadNum		:= gMM[MC].Command.FileManager.ReadNum;
								gMM[i].Command.FileManager.RecipeLoad	:= TRUE;
							END_IF
						END_FOR
						
						StLocal	:= 41;
					END_IF				
				
				41:
					CmdBusy		:= FALSE;
					CmdDone		:= FALSE;
					CmdError	:= FALSE;

					FOR i := 1 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_CREATE_SUCCESS THEN
							CmdBusy		:= CmdBusy OR gMM[i].Status.FileManager.CommandBusy;
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
						END_IF		//End if MACRO_STATE_
					END_FOR
				
					//Wait for every macromodule to complete operation
					IF NOT CmdBusy AND (CmdDone OR CmdError) THEN
						StLocal	:= 45;
					END_IF
				
				45:
					//Check error and success
					CmdDone		:= FALSE;
					CmdError	:= FALSE;

					FOR i := 1 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_CREATE_SUCCESS THEN
							IF gMM[i].Status.FileManager.CommandDone THEN
								MacroArray[i]	:= MACRO_STATE_SUCCESS;
							ELSIF gMM[i].Status.FileManager.CommandError THEN
								MacroArray[i]	:= MACRO_STATE_LOAD_DEFAULT_FAIL;
							END_IF
							
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
							
							gMM[i].Command.FileManager.RecipeLoad	:= FALSE;
						END_IF		//End if MACRO_STATE_
					END_FOR

					StLocal	:= 100;
				
				100:
					IF RecRun THEN
						StLocal		:= 0;
						StGlobal	:= RUN_RECIPE_MODULE;
					ELSIF RecEdit THEN
						StLocal		:= 0;
						StGlobal	:= EDIT_RECIPE_MODULE;
					END_IF

					RecRun	:= FALSE;
					RecEdit	:= FALSE;
			END_CASE
						
		RUN_RECIPE_MODULE:
			CASE StLocal OF
				0:
					IF AtLeastOne THEN
						StLocal	:= 5;
					ELSE
						StLocal	:= 100;
					END_IF
				
				5:
					//Wait for macromodules filemanager to be idle
					CmdBusy		:= FALSE;
					CmdDone		:= FALSE;
					CmdError	:= FALSE;

					FOR i := 1 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_CREATE_SUCCESS THEN
							CmdBusy		:= CmdBusy OR gMM[i].Status.FileManager.CommandBusy;
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
						END_IF
					END_FOR
							
					//Send run recipe command to macromodule
					IF NOT CmdBusy AND NOT CmdDone AND NOT CmdError THEN
						FOR i := 1 TO LocalMaxMacro DO
							IF MacroArray[i] = MACRO_STATE_SUCCESS THEN
								gMM[i].Command.FileManager.RecipeRun	:= TRUE;
							END_IF
						END_FOR
						
						StLocal	:= 6;
					END_IF	
				
				6:
					CmdBusy		:= FALSE;
					CmdDone		:= FALSE;
					CmdError	:= FALSE;

					FOR i := 1 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_SUCCESS THEN
							CmdBusy		:= CmdBusy OR gMM[i].Status.FileManager.CommandBusy;
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
						END_IF		//End if MACRO_STATE_SUCCESS
					END_FOR
				
					//Wait for every macromodule to complete operation
					IF NOT CmdBusy AND (CmdDone OR CmdError) THEN
						StLocal	:= 10;
					END_IF
				
				10:
					//Check status of operation
					CmdDone		:= FALSE;
					CmdError	:= FALSE;
			
					FOR i := 1 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_SUCCESS THEN
							IF gMM[i].Status.FileManager.CommandDone THEN
								MacroArray[i]	:= MACRO_STATE_RUN_SUCCESS;
							ELSIF gMM[i].Status.FileManager.CommandError THEN
								MacroArray[i]	:= MACRO_STATE_RUN_FAIL;
							END_IF
							
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
							
							gMM[i].Command.FileManager.RecipeRun	:= FALSE;
						END_IF		//End if MACRO_STATE_SUCCESS
					END_FOR
				
					IF CmdDone THEN
						StLocal	:= 15;							//At least one execution succeeded
					ELSE
						StLocal	:= 15;							//All recipe execution failed
					END_IF

				15:
					//Show popup for every macromodule configured, enabled but not present
					FOR i := 1 TO LocalMaxMacro DO
//						IF gMM[i].Enable AND NOT gMM[i].Presence THEN
							//Show popup
//						END_IF
					END_FOR

					StLocal	:= 100;
				
				100:
					StGlobal := GLOBAL_FM_IDLE;

			END_CASE
			

		EDIT_RECIPE_MODULE:
			CASE StLocal OF
				0:
					IF AtLeastOne THEN
						StLocal	:= 5;
					ELSE
						StLocal	:= 100;
					END_IF
				
				5:
					//Wait for macromodules filemanager to be idle
					CmdBusy		:= FALSE;
					CmdDone		:= FALSE;
					CmdError	:= FALSE;

					FOR i := 1 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_CREATE_SUCCESS THEN
							CmdBusy		:= CmdBusy OR gMM[i].Status.FileManager.CommandBusy;
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
						END_IF
					END_FOR
							
					//Send edit recipe command to macromodule
					IF NOT CmdBusy AND NOT CmdDone AND NOT CmdError THEN
						FOR i := 1 TO LocalMaxMacro DO
							IF MacroArray[i] = MACRO_STATE_SUCCESS THEN
								gMM[i].Command.FileManager.RecipeEdit	:= TRUE;
							END_IF
						END_FOR
						
						StLocal	:= 6;
					END_IF
					
				6:
					CmdBusy		:= FALSE;
					CmdDone		:= FALSE;
					CmdError	:= FALSE;

					FOR i := 1 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_SUCCESS THEN
							CmdBusy		:= CmdBusy OR gMM[i].Status.FileManager.CommandBusy;
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
						END_IF		//End if MACRO_STATE_SUCCESS
					END_FOR
				
					//Wait for every macromodule to complete operation
					IF NOT CmdBusy AND (CmdDone OR CmdError) THEN
						StLocal	:= 10;
					END_IF
				
				10:
					//Check status of operation
					CmdDone		:= FALSE;
					CmdError	:= FALSE;
			
					FOR i := 1 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_SUCCESS THEN
							IF gMM[i].Status.FileManager.CommandDone THEN
								MacroArray[i]	:= MACRO_STATE_RUN_SUCCESS;
							ELSIF gMM[i].Status.FileManager.CommandError THEN
								MacroArray[i]	:= MACRO_STATE_RUN_FAIL;
							END_IF
							
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
							
							gMM[i].Command.FileManager.RecipeEdit	:= FALSE;
							
						END_IF		//End if MACRO_STATE_SUCCESS
					END_FOR
				
					IF CmdDone THEN
						StLocal	:= 15;							//At least one execution succeeded
					ELSE
						StLocal	:= 15;							//All recipe execution failed
					END_IF

				15:
					//Show popup for every macromodule configured, enabled but not present
					FOR i := 1 TO LocalMaxMacro DO
//						IF gMM[i].Enable AND NOT gMM[i].Presence THEN
							//Show popup
//						END_IF
					END_FOR

					StLocal	:= 100;
				
				100:
					StGlobal := GLOBAL_FM_IDLE;

			END_CASE
			
		SAVE_RECIPE:
			CASE StLocal OF
				0:
					gMM[MC].Command.FileManager.Name		:= MCHmi.FileManager.NameRename;
					gMM[MC].Command.FileManager.ProductID	:= MCHmi.FileManager.ProductIDRename;
					gMM[MC].Command.FileManager.ReadNum		:= gMM[MC].Status.FileManager.RecInEdit;

					//Create an array of macromodules number for next operations
					MacroArray[MC]	:= MACRO_STATE_ENABLE;								
					FOR i := BAY1 TO MAX_BAY DO
						IF MCRecipeEdit.Bay[i].Enable1 AND gMM[GROUP1_1 +i -1].Presence OR
							MCRecipeEdit.Bay[i].Enable2 AND gMM[GROUP1_2 +i -1].Presence AND 
							MCRecipeEdit.Bay[i].Type = (GROUP_PSL OR GROUP_MODE_DOUBLE) THEN
							
							MacroArray[GROUP1_1 + i-1]	:= MACRO_STATE_ENABLE;
						ELSE
							MacroArray[GROUP1_1 + i-1]	:= MACRO_STATE_DISABLE;
						END_IF
					END_FOR
					IF gMM[HANDLING].Enable THEN
						MacroArray[HANDLING]	:= MACRO_STATE_ENABLE;
					ELSE
						MacroArray[HANDLING]	:= MACRO_STATE_DISABLE;
					END_IF
					IF gMM[HOTMELT_AUX].Enable AND gMM[HOTMELT_AUX].Presence THEN
						MacroArray[HOTMELT_AUX]	:= MACRO_STATE_ENABLE;
					ELSE
						MacroArray[HOTMELT_AUX]	:= MACRO_STATE_DISABLE;
					END_IF

					StLocal	:= 5;
								
				5:
					//Send save recipe command to macromodule
					CmdBusy		:= FALSE;
					CmdDone		:= FALSE;
					CmdError	:= FALSE;

					FOR i := 0 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_ENABLE THEN
							gMM[i].Command.FileManager.Name			:= gMM[MC].Command.FileManager.Name;
							gMM[i].Command.FileManager.ReadNum		:= gMM[MC].Command.FileManager.ReadNum;
							gMM[i].Command.FileManager.RecipeSave	:= TRUE;

							CmdBusy		:= CmdBusy OR gMM[i].Status.FileManager.CommandBusy;
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
						END_IF		//End if MACRO_STATE_ENABLE
					END_FOR
				
					//Wait for every macromodule to complete operation
					IF NOT CmdBusy AND (CmdDone OR CmdError) THEN
						StLocal	:= 10;
					END_IF
				
				10:
					//Check status of operation
					CmdDone		:= FALSE;
					CmdError	:= FALSE;
			
					FOR i := 0 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_ENABLE THEN
							IF gMM[i].Status.FileManager.CommandDone THEN
								MacroArray[i]	:= MACRO_STATE_SUCCESS;
							ELSIF gMM[i].Status.FileManager.CommandError THEN
								MacroArray[i]	:= MACRO_STATE_SAVE_FAIL;
							END_IF
							
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
							
							gMM[i].Command.FileManager.RecipeSave	:= FALSE;
						END_IF		//End if MACRO_STATE_ENABLE
					END_FOR
				
					IF CmdDone THEN
						StLocal	:= 15;							//At least one save succeeded
					ELSE
						StLocal	:= 15;							//All recipe save failed
					END_IF

				15:
					//Show popup for every macromodule configured, enabled but not present
					FOR i := 1 TO LocalMaxMacro DO
//						IF gMM[i].Enable AND NOT gMM[i].Presence THEN
							//Show popup
//						END_IF
					END_FOR

					StLocal	:= 100;
				
				100:
					StGlobal := GLOBAL_FM_IDLE;

			END_CASE

		COPY_RECIPE:
			CASE StLocal OF
				0:
					//Copy recipe into machine controller
					gMM[MC].Command.FileManager.CopySrc	:= MCHmi.FileManager.Source;
					gMM[MC].Command.FileManager.CopyDst	:= MCHmi.FileManager.Destination;

					//Create an array of macromodules number for next operations
					MacroArray[MC]	:= MACRO_STATE_ENABLE;								
					FOR i := BAY1 TO MAX_BAY DO
						IF gMM[GROUP1_1 + i-1].Presence OR gMM[GROUP1_2 + i-1].Presence THEN
							MacroArray[GROUP1_1 + i-1]	:= MACRO_STATE_ENABLE;
						ELSE
							MacroArray[GROUP1_1 + i-1]	:= MACRO_STATE_DISABLE;
						END_IF
					END_FOR
					IF gMM[HANDLING].Enable THEN
						MacroArray[HANDLING]	:= MACRO_STATE_ENABLE;
					ELSE
						MacroArray[HANDLING]	:= MACRO_STATE_DISABLE;
					END_IF
					IF gMM[HOTMELT_AUX].Presence THEN
						MacroArray[HOTMELT_AUX]	:= MACRO_STATE_ENABLE;
					ELSE
						MacroArray[HOTMELT_AUX]	:= MACRO_STATE_DISABLE;
					END_IF

					StLocal	:= 5;
								
				5:
					//Send copy recipe command to macromodule
					CmdBusy		:= FALSE;
					CmdDone		:= FALSE;
					CmdError	:= FALSE;

					FOR i := 0 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_ENABLE THEN
							gMM[i].Command.FileManager.CopySrc		:= gMM[MC].Command.FileManager.CopySrc;
							gMM[i].Command.FileManager.CopyDst		:= gMM[MC].Command.FileManager.CopyDst;
							gMM[i].Command.FileManager.RecFileCopy	:= TRUE;

							CmdBusy		:= CmdBusy OR gMM[i].Status.FileManager.CommandBusy;
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
						END_IF		//End if MACRO_STATE_ENABLE
					END_FOR
				
					//Wait for every macromodule to complete operation
					IF NOT CmdBusy AND (CmdDone OR CmdError) THEN
						StLocal	:= 10;
					END_IF
				
				10:
					//Check status of operation
					CmdDone		:= FALSE;
					CmdError	:= FALSE;
			
					FOR i := 0 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_ENABLE THEN
							IF gMM[i].Status.FileManager.CommandDone THEN
								MacroArray[i]	:= MACRO_STATE_SUCCESS;
							ELSIF gMM[i].Status.FileManager.CommandError THEN
								MacroArray[i]	:= MACRO_STATE_SAVE_FAIL;
							END_IF
							
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
							
							gMM[i].Command.FileManager.RecFileCopy	:= FALSE;
						END_IF		//End if MACRO_STATE_ENABLE
					END_FOR
				
					IF CmdDone THEN
						StLocal	:= 15;							//At least one save succeeded
					ELSE
						StLocal	:= 15;							//All recipe save failed
					END_IF

				15:
					//Show popup for every macromodule configured, enabled but not present
					FOR i := 1 TO LocalMaxMacro DO
//						IF gMM[i].Enable AND NOT gMM[i].Presence THEN
							//Show popup
//						END_IF
					END_FOR

					StLocal	:= 100;
				
				100:
					StGlobal := GLOBAL_FM_IDLE;

			END_CASE
		
		DEL_RECIPE:
			CASE StLocal OF
				0:
					//Delete recipe from machine controller
					gMM[MC].Command.FileManager.DelNum	:= MCHmi.FileManager.SelectedNum;

					//Create an array of macromodules number for next operations
					MacroArray[MC]	:= MACRO_STATE_ENABLE;								
					FOR i := BAY1 TO MAX_BAY DO
						IF gMM[GROUP1_1 + i-1].Presence OR gMM[GROUP1_2 + i-1].Presence THEN
							MacroArray[GROUP1_1 + i-1]	:= MACRO_STATE_ENABLE;
						ELSE
							MacroArray[GROUP1_1 + i-1]	:= MACRO_STATE_DISABLE;
						END_IF
					END_FOR
					IF gMM[HANDLING].Enable THEN
						MacroArray[HANDLING]	:= MACRO_STATE_ENABLE;
					ELSE
						MacroArray[HANDLING]	:= MACRO_STATE_DISABLE;
					END_IF
					IF gMM[HOTMELT_AUX].Presence THEN
						MacroArray[HOTMELT_AUX]	:= MACRO_STATE_ENABLE;
					ELSE
						MacroArray[HOTMELT_AUX]	:= MACRO_STATE_DISABLE;
					END_IF

					StLocal	:= 5;
								
				5:
					//Send delete recipe command to macromodule
					CmdBusy		:= FALSE;
					CmdDone		:= FALSE;
					CmdError	:= FALSE;

					FOR i := 0 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_ENABLE THEN
							gMM[i].Command.FileManager.DelNum		:= gMM[MC].Command.FileManager.DelNum;
							gMM[i].Command.FileManager.RecFileDel	:= TRUE;

							CmdBusy		:= CmdBusy OR gMM[i].Status.FileManager.CommandBusy;
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
						END_IF		//End if MACRO_STATE_ENABLE
					END_FOR
				
					//Wait for every macromodule to complete operation
					IF NOT CmdBusy AND (CmdDone OR CmdError) THEN
						StLocal	:= 10;
					END_IF				
				
				10:
					//Check status of operation
					CmdDone		:= FALSE;
					CmdError	:= FALSE;
			
					FOR i := 0 TO LocalMaxMacro DO
						IF MacroArray[i] = MACRO_STATE_ENABLE THEN
							IF gMM[i].Status.FileManager.CommandDone THEN
								MacroArray[i]	:= MACRO_STATE_SUCCESS;
							ELSIF gMM[i].Status.FileManager.CommandError THEN
								MacroArray[i]	:= MACRO_STATE_SAVE_FAIL;
							END_IF
							
							CmdDone		:= CmdDone OR gMM[i].Status.FileManager.CommandDone;
							CmdError	:= CmdError OR gMM[i].Status.FileManager.CommandError;
							
							gMM[i].Command.FileManager.RecFileDel	:= FALSE;
						END_IF		//End if MACRO_STATE_ENABLE
					END_FOR
				
					IF CmdDone THEN
						StLocal	:= 15;							//At least one delete succeeded
					ELSE
						StLocal	:= 15;							//All recipe delete failed
					END_IF

				15:
					//Show popup for every macromodule configured, enabled but not present
					FOR i := 1 TO LocalMaxMacro DO
//						IF gMM[i].Enable AND NOT gMM[i].Presence THEN
							//Show popup
//						END_IF
					END_FOR

					StLocal	:= 100;
				
				100:
					StGlobal := GLOBAL_FM_IDLE;

			END_CASE

	END_CASE;	

	CASE StGlobal OF
		SAVE_RECIPE:
			MCHmi.FileManager.LedRecipeSave.Busy	:= StLocal <> 100;
			MCHmi.FileManager.LedRecipeSave.Done	:= CmdDone AND NOT MCHmi.FileManager.LedRecipeSave.Busy;
			MCHmi.FileManager.LedRecipeSave.Error	:= CmdError AND NOT MCHmi.FileManager.LedRecipeSave.Busy;
			
		RUN_RECIPE_MC, EDIT_RECIPE_MC:
			MCHmi.FileManager.LedRecipeOther.Busy	:= StLocal <> 100;
			MCHmi.FileManager.LedRecipeOther.Error	:= CmdError AND NOT MCHmi.FileManager.LedRecipeOther.Busy;
			
		RUN_RECIPE_MODULE, EDIT_RECIPE_MODULE, DEL_RECIPE, COPY_RECIPE:
			MCHmi.FileManager.LedRecipeOther.Busy	:= StLocal <> 100;
			MCHmi.FileManager.LedRecipeOther.Done	:= CmdDone AND NOT MCHmi.FileManager.LedRecipeOther.Busy;
			MCHmi.FileManager.LedRecipeOther.Error	:= CmdError AND NOT MCHmi.FileManager.LedRecipeOther.Busy;

		SAVE_CONFIG:
			MCHmi.FileManager.LedConfigSave.Busy	:= StLocal <> 100;
			MCHmi.FileManager.LedConfigSave.Done	:= CmdDone AND NOT MCHmi.FileManager.LedConfigSave.Busy;
			MCHmi.FileManager.LedConfigSave.Error	:= CmdError AND NOT MCHmi.FileManager.LedConfigSave.Busy;
		
	END_CASE
	
	//Enable recipe edit
	IF MCHmi.FileManager.SelectedNum >=1 AND MCHmi.FileManager.SelectedNum <= REC_NUM_MAX THEN
		
		RecipeEditEnable	:= StGlobal = GLOBAL_FM_IDLE AND gMM[MC].Status.FileManager.InitDone AND
								gMM[MC].Status.FileManager.RecPresent[MCHmi.FileManager.SelectedNum];
	ELSE
		RecipeEditEnable	:= FALSE;
	END_IF
	
	//Enable recipe run
	RecipeRunEnable			:= ((gMM[MC].Status.UnitModeCurrent = MODE_AUTO OR gMM[MC].Status.UnitModeCurrent = MODE_JOG) AND gMM[MC].Status.StateCurrent = IDLE OR 
								gMM[MC].Status.StateCurrent = ABORTED OR gMM[MC].Status.StateCurrent = STOPPED) AND
								NOT (MCConfig.Optional.IntelliChangeover AND MCHmi.Startup.IntelliChangeover) AND RecipeEditEnable;
								
	//Enable recipe copy
	IF MCHmi.FileManager.Source >=1 AND MCHmi.FileManager.Source <= REC_NUM_MAX AND
		MCHmi.FileManager.Destination >=1 AND MCHmi.FileManager.Destination <= REC_NUM_MAX THEN
		
		RecipeCopyEnable	:= StGlobal = GLOBAL_FM_IDLE AND gMM[MC].Status.FileManager.InitDone AND
								gMM[MC].Status.FileManager.RecPresent[MCHmi.FileManager.Source] AND MCHmi.FileManager.Destination <> gRecipeActive;
	ELSE
		RecipeCopyEnable	:= FALSE;
	END_IF
	
	//Enable recipe delete
	IF MCHmi.FileManager.SelectedNum >=1 AND MCHmi.FileManager.SelectedNum <= REC_NUM_MAX THEN
		
		RecipeDeleteEnable	:= StGlobal = GLOBAL_FM_IDLE AND gMM[MC].Status.FileManager.InitDone AND
								gMM[MC].Status.FileManager.RecPresent[MCHmi.FileManager.SelectedNum] AND MCHmi.FileManager.SelectedNum <> gRecipeActive;
	ELSE
		RecipeDeleteEnable	:= FALSE;
	END_IF
	
	MCHmi.Panel.EnableRecipeLoad	:= RecipeRunEnable;
	
	MCHmi.Panel.EnableRecipeEdit	:= RecipeEditEnable;
	MCHmi.Panel.EnableRecipeCopy	:= RecipeCopyEnable;
	MCHmi.Panel.EnableRecipeDelete	:= RecipeDeleteEnable;
	
END_PROGRAM
