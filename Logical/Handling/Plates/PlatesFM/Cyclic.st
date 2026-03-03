(********************************************************************
 * COPYRIGHT --  
 ********************************************************************
 * Program: FileManager
 * File: FileManagerCyclic.st
 ********************************************************************
 * File manager for cames plates
 ********************************************************************)

PROGRAM _CYCLIC

	//Refresh pointers
	ACT_Pointers;

	PlatesFM.Status.FileManager.FirstLoad := FirstRecipeLoad;
	
	//MpRecipeXml initialization
	MpRecipeXmlFM.MpLink 			:= pMpLinkRecipeXml;
	MpRecipeXmlFM.DeviceName 		:= ADR(FM_DEVICE_CAM_NAME);	
	MpRecipeXmlFM.FileName			:= ADR(FileName);
	MpRecipeXmlFM.Header			:= ADR(FileHeader);
	MpRecipeXmlFM.Enable			:= TRUE;	
	

	//######################################## Recipe ###########################################
			
	MpRecipeRegPar_Recipe.MpLink 	:= MpRecipeXmlFM.MpLink;
	MpRecipeRegPar_Recipe.Category	:= ADR(CategoryRecipe);
	MpRecipeRegPar_Recipe.PVName 	:= ADR(PVNameRecipe);
	MpRecipeRegPar_Recipe.Enable	:= TRUE;
	

	//######################################## File list #########################################
	
	OpenDir.enable					:= TRUE;
	OpenDir.pDevice					:= ADR(FM_DEVICE_CAM_NAME);
	OpenDir.pName					:= 0;

	DReadEx.enable					:= TRUE;
	DReadEx.ident					:= OpenDir.ident;
	DReadEx.pData					:= ADR(FileList);
	DReadEx.data_len				:= SIZEOF(FileList);

	CloseDir.enable					:= TRUE;	
	CloseDir.ident					:= OpenDir.ident;
	
	//######################################## Create folder ######################################
	
	CreateDir.enable				:= TRUE;
	CreateDir.pDevice				:= ADR(FM_ROOT_NAME);
	CreateDir.pName					:= ADR(FM_DIR_CAM);

	//######################################## Get time ######################################
	
	GetDateTime.enable				:= TRUE;

	//########################################  ########################################

	//State machine to boot file manager
	CASE StBoot OF
		//Create folder
		0:
			//Create folder for files
			CmdFolderCreate := TRUE;
			StBoot	:= 5;
			
		5:	
			//Wait for end of operation
			IF PlatesFM.Status.FileManager.CommandError THEN
				//Panic
				CmdFolderCreate	:= FALSE;
			ELSIF PlatesFM.Status.FileManager.CommandDone THEN
				CmdFolderCreate	:= FALSE;
				StBoot	:= 10;
			END_IF

		10:
			//Wait for idle
			IF StFMState = FILE_NAME_FETCH THEN
				StBoot	:= 100;
			END_IF
		

		//List recipe
		100:
			//List recipe
			CmdRecFileList := TRUE;
			StBoot	:= 105;
			
		105:	
			//Wait for end of operation
			IF PlatesFM.Status.FileManager.CommandError THEN
				//Panic
				CmdRecFileList	:= FALSE;
			ELSIF PlatesFM.Status.FileManager.CommandDone THEN
				CmdRecFileList	:= FALSE;
				StBoot	:= 110;
			END_IF

		110:
			//Wait for idle
			IF StFMState = FILE_NAME_FETCH THEN
				StBoot	:= 500;
			END_IF

		500:
			//Nop
			PlatesFM.Status.FileManager.InitDone := TRUE;
		
	END_CASE
	
	
	//State machine for file manager operation
	CASE StFMState OF
			
		FILE_NAME_FETCH:					//0						//Generate file name
			MpRecipeXmlFM.LoadType	:= mpRECIPE_XML_LOAD_ALL;		//Load the complete file (header + values)
			MpRecipeXmlFM.Load		:= FALSE;
			MpRecipeXmlFM.Save		:= FALSE;

			PlatesFM.Status.FileManager.CommandBusy		:= FALSE;
			PlatesFM.Status.FileManager.CommandDone		:= FALSE;
			PlatesFM.Status.FileManager.CommandError	:= FALSE;
			
			IF PlatesFM.Command.FileManager.FolderCreate OR CmdFolderCreate THEN
				StFMState := FOLDER_CREATE;

			ELSIF PlatesFM.Command.FileManager.RecipeLoad THEN
				IF PlatesFM.Command.FileManager.ReadNum >= 1 AND PlatesFM.Command.FileManager.ReadNum <= REC_NUM_MAX THEN
					StFMState := RECIPE_LOAD;
				END_IF
			
			ELSIF PlatesFM.Command.FileManager.RecipeSave THEN
				StFMState := RECIPE_SAVE;
				
			ELSIF PlatesFM.Command.FileManager.RecipeRun THEN
				StFMState := RECIPE_RUN;
			
			ELSIF PlatesFM.Command.FileManager.RecFileList OR CmdRecFileList THEN
				StFileList := OPEN_DIRECTORY;
				StFMState := RECIPE_LIST;
			END_IF

		FOLDER_CREATE:									//Create recipes folder if not existent
			PlatesFM.Status.FileManager.CommandBusy := NOT (PlatesFM.Status.FileManager.CommandDone OR PlatesFM.Status.FileManager.CommandError);
			
			IF NOT PlatesFM.Command.FileManager.FolderCreate AND NOT CmdFolderCreate THEN
				StFMState 					:= FILE_NAME_FETCH;
				
			ELSIF PlatesFM.Status.FileManager.CommandBusy THEN
				//Creating recipes folder in progress
				CreateDir();

				IF CreateDir.status = ERR_OK OR CreateDir.status = fiERR_DIR_ALREADY_EXIST THEN
					PlatesFM.Status.FileManager.CommandDone := TRUE;
					
				ELSIF CreateDir.status <> ERR_FUB_BUSY AND CreateDir.status <> ERR_FUB_ENABLE_FALSE THEN
					//Error creating recipes folder
					PlatesFM.Status.FileManager.CommandError	:= TRUE;
					PlatesFM.Status.FileManager.ErrorCode		:= CreateDir.status;
					PlatesFM.Status.FileManager.ErrorState		:= ERR_FOLDER_CREATE;
				END_IF			
			END_IF
		
	
		RECIPE_LOAD:										//Load recipe
			PlatesFM.Status.FileManager.CommandBusy := NOT (PlatesFM.Status.FileManager.CommandDone OR PlatesFM.Status.FileManager.CommandError);
			FileNameFetch(FILE_CAM, MacroNum, PlatesFM.Command.FileManager.ReadNum, ADR(FileName));
			MpRecipeXmlFM.Category 			:= ADR(CategoryRecipe);
			MpRecipeXmlFM.Load				:= TRUE;
			PlatesFM.Status.FileManager.RecName[PlatesFM.Command.FileManager.ReadNum] := FileHeader.Name;
			
			IF NOT PlatesFM.Command.FileManager.RecipeLoad THEN
				StFMState 					:= FILE_NAME_FETCH;
	
			ELSIF MpRecipeXmlFM.CommandDone THEN			//Operation complete
				RecInTmp								:= PlatesFM.Command.FileManager.ReadNum;
				PlatesFM.Status.FileManager.Name		:= FileHeader.Name;
				PlatesFM.Status.FileManager.CommandDone := TRUE;

			ELSIF MpRecipeXmlFM.Error THEN					//If an error occurs save the ID and state
				//Not possible to read file. Recipe does not exist
				PlatesFM.Status.FileManager.CommandError	:= TRUE;
				PlatesFM.Status.FileManager.ErrorCode		:= MpRecipeXmlFM.Info.Diag.StatusID.Code;
				PlatesFM.Status.FileManager.ErrorState		:= ERR_RECIPE_LOAD;
			END_IF
		
		RECIPE_SAVE:										// Save recipe
			PlatesFM.Status.FileManager.CommandBusy := NOT (PlatesFM.Status.FileManager.CommandDone OR PlatesFM.Status.FileManager.CommandError);
			FileNameFetch(FILE_CAM, MacroNum, PlatesFM.Command.FileManager.ReadNum, ADR(FileName));
			MpRecipeXmlFM.Category			:= ADR(CategoryRecipe);
			FileHeader.Name					:= PlatesFM.Command.FileManager.Name;
			FileHeader.Description			:= '';
			FileHeader.Version				:= '';
			FileHeader.DateTime				:= GetDateTime.DT1;
			PlatesFM.Status.FileManager.RecName[PlatesFM.Command.FileManager.ReadNum] := FileHeader.Name;
			MpRecipeXmlFM.Save				:= TRUE;
			
			GetDateTime();
	
			IF NOT PlatesFM.Command.FileManager.RecipeSave AND NOT PlatesFM.Command.FileManager.RecipeDefault THEN
				StFMState 					:= FILE_NAME_FETCH;
	
			ELSIF MpRecipeXmlFM.CommandDone THEN			//Operation complete
				PlatesFM.Status.FileManager.CommandDone := TRUE;

			ELSIF MpRecipeXmlFM.Error THEN					//If an error occurs save the ID and state
				PlatesFM.Status.FileManager.CommandError	:= TRUE;
				PlatesFM.Status.FileManager.ErrorCode		:= MpRecipeXmlFM.Info.Diag.StatusID.Code;
				PlatesFM.Status.FileManager.ErrorState	:= ERR_RECIPE_SAVE;
			END_IF
	
		RECIPE_RUN:								//Put the temporary recipe in run and edit mode
			PlatesFM.Status.FileManager.CommandBusy := NOT (PlatesFM.Status.FileManager.CommandDone OR PlatesFM.Status.FileManager.CommandError);

			IF NOT PlatesFM.Command.FileManager.RecipeRun THEN
				StFMState := FILE_NAME_FETCH;
	
			ELSIF PlatesFM.Status.FileManager.CommandBusy THEN
				brsmemcpy(RecipeEditAddr, RecipeTmpAddr, RecipeSize);
				brsmemcpy(RecipeRunAddr, RecipeTmpAddr, RecipeSize);
				PlatesFM.Status.FileManager.RecInUse		:= RecInTmp;
				PlatesFM.Status.FileManager.RecInEdit		:= RecInTmp;
				FirstRecipeLoad 							:= TRUE;
				PlatesFM.Status.FileManager.CommandDone		:= TRUE;
			END_IF
		
		RECIPE_LIST:										//List the recipe files
			PlatesFM.Status.FileManager.CommandBusy := NOT (PlatesFM.Status.FileManager.CommandDone OR PlatesFM.Status.FileManager.CommandError);
			
			CASE StFileList OF
				OPEN_DIRECTORY:	//0						//Open the files directory
					OpenDir();
					IF OpenDir.status = ERR_OK THEN					//0: Operation complete
						StFileList 	:= CLEAR_ARRAY;
					ELSIF OpenDir.status <> ERR_FUB_BUSY THEN		//All other states, besides busy (65535), are errors
						PlatesFM.Status.FileManager.CommandError	:= TRUE;
						PlatesFM.Status.FileManager.ErrorCode		:= OpenDir.status;
						PlatesFM.Status.FileManager.ErrorState		:= ERR_LIST_OPEN;
						StFileList 			:= FILE_LIST_IDLE;
					END_IF

				CLEAR_ARRAY:	//1
					//Reset array
					brsmemset(ADR(PlatesFM.Status.FileManager.RecName), 0, SIZEOF(PlatesFM.Status.FileManager.RecName));
					brsmemset(ADR(PlatesFM.Status.FileManager.RecPresent), 0, SIZEOF(PlatesFM.Status.FileManager.RecPresent));
					
					//Create filter for file name
					FileNameFetch(FILE_CAM, MacroNum, 0, ADR(FilterName));
				
					StFileList	:= READ_NAME;
						
				READ_NAME:		//2						//Read the file names
					DReadEx();
					
					IF DReadEx.status = ERR_OK THEN					//0: Operation complete
						//Compare first 6 chars
						IF brsmemcmp(ADR(FilterName), ADR(FileList.Filename), 6) = 0 AND 							//First part of name
							brsmemcmp(ADR(FilterName[8]), ADR(FileList.Filename[8]), 4) = 0 THEN					//Extension
														
							//Check the correct format of file name
							IF MnIsdigit(FileList.Filename[6]) (*tens*) AND MnIsdigit(FileList.Filename[7]) (*units*) THEN
								//Extract recipe number
								j := 10 * (FileList.Filename[6] - 48) + FileList.Filename[7] - 48;	//48 = '0'
								//Check limits
								IF j >= 1 AND j <= REC_NUM_MAX THEN
									PlatesFM.Status.FileManager.RecPresent[j] := TRUE;									
								END_IF
							END_IF
						END_IF
						
					ELSIF DReadEx.status = fiERR_NO_MORE_ENTRIES THEN
						i					:= 1;
						StFileList 			:= MAKE_LIST;
													
					ELSIF DReadEx.status <> ERR_FUB_BUSY THEN		//All other states, besides busy (65535), are errors
						PlatesFM.Status.FileManager.CommandError	:= TRUE;
						PlatesFM.Status.FileManager.ErrorCode		:= DReadEx.status;
						PlatesFM.Status.FileManager.ErrorState		:= ERR_LIST_READ_NAME;
						StFileList 			:= CLOSE_DIRECTORY;

					END_IF	
				
				MAKE_LIST:		//3
					IF i >= 1 AND i <= REC_NUM_MAX THEN
						IF PlatesFM.Status.FileManager.RecPresent[i] THEN
							IF NOT MpRecipeXmlFM.Load THEN
								//Generate the file name
								FileNameFetch(FILE_CAM, MacroNum, i, ADR(FileName));
	
								//Load only header
								MpRecipeXmlFM.LoadType	:= mpRECIPE_XML_LOAD_HEADER;
								MpRecipeXmlFM.Load		:= TRUE;
								
							END_IF
							
							IF MpRecipeXmlFM.CommandDone THEN
								PlatesFM.Status.FileManager.RecName[i]	:= FileHeader.Name;		//Copy the header in the recipes list
								MpRecipeXmlFM.Load	:= FALSE;
								i := i + 1;
							END_IF
							
							IF MpRecipeXmlFM.Error THEN
								PlatesFM.Status.FileManager.CommandError	:= TRUE;
								PlatesFM.Status.FileManager.ErrorCode		:= MpRecipeXmlFM.Info.Diag.StatusID.Code;
								PlatesFM.Status.FileManager.ErrorState		:= ERR_LIST_READ_DESC;
								MpRecipeXmlFM.Load	:= FALSE;
								StFileList 			:= CLOSE_DIRECTORY;
							END_IF
						ELSE
							i := i + 1;
						END_IF		
					ELSE
						MpRecipeXmlFM.Load		:= FALSE;
						StFileList				:= CLOSE_DIRECTORY;
					END_IF
				
				CLOSE_DIRECTORY:	//4					//Close the files directory
					CloseDir();
					
					IF CloseDir.status = ERR_OK THEN				//0: Operation complete
						StFileList 			:= FILE_LIST_IDLE;
					ELSIF CloseDir.status <> ERR_FUB_BUSY THEN		//All other states, besides busy (65535), are errors
						PlatesFM.Status.FileManager.CommandError	:= TRUE;
						PlatesFM.Status.FileManager.ErrorCode		:= CloseDir.status;
						PlatesFM.Status.FileManager.ErrorState		:= ERR_LIST_CLOSE;
						StFileList 			:= FILE_LIST_IDLE;
					END_IF
						
				FILE_LIST_IDLE:
					IF NOT PlatesFM.Status.FileManager.CommandError THEN
						PlatesFM.Status.FileManager.CommandDone := TRUE;
					END_IF
					
					IF NOT PlatesFM.Command.FileManager.RecFileList AND NOT CmdRecFileList THEN
						StFMState			:= FILE_NAME_FETCH;
					END_IF		
			END_CASE
					
	
	END_CASE
	
	MpRecipeXmlFM();
	MpRecipeRegPar_Recipe();


	//Generate trigger every time the recipe list change
	R_RecName.CLK	:= PlatesFM.Status.FileManager.CommandDone AND ( 
							StFMState = RECIPE_LOAD OR StFMState = RECIPE_SAVE OR StFMState = RECIPE_LIST);
	R_RecName();
	
	IF R_RecName.Q THEN
		PlatesFM.Status.FileManager.RecNameTrigger	:= NOT PlatesFM.Status.FileManager.RecNameTrigger;
	END_IF
	
	//Keep recipe in edit and run syncronized
	IF PlatesFM.Status.FileManager.RecInEdit = PlatesFM.Status.FileManager.RecInUse THEN
		brsmemcpy(RecipeRunAddr, RecipeEditAddr, RecipeSize);
	END_IF

END_PROGRAM
