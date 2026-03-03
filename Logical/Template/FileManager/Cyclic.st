(********************************************************************
 * COPYRIGHT --  
 ********************************************************************
 * Program: FileManager
 * File: FileManagerCyclic.st
 ********************************************************************
 * File manager for macromodule
 ********************************************************************)

PROGRAM _CYCLIC
	//Refresh pointers
	PackML							ACCESS ADR(gMM[MacroNum]);

	ACT_Pointers;																//Refresh pointers

	PackML.Status.FileManager.FirstLoad := FirstConfigLoad AND FirstRecipeLoad AND FirstAlarmLoad AND FirstStatsLoad;		//First load of configuration, recipe and alarm
	
	//MpRecipeXml initialization
	MpRecipeXmlFM.MpLink 			:= pMpLinkRecipeXml;
	MpRecipeXmlFM.DeviceName 		:= ADR(FM_DEVICE_NAME);	
	MpRecipeXmlFM.FileName			:= ADR(FileName);
	MpRecipeXmlFM.Header			:= ADR(FileHeader);
	MpRecipeXmlFM.Enable			:= TRUE;	
	
	//######################################## Configuration ####################################

	MpRecipeRegPar_Config.MpLink 	:= MpRecipeXmlFM.MpLink;
	MpRecipeRegPar_Config.Category	:= ADR(CategoryConfig);
	MpRecipeRegPar_Config.PVName 	:= ADR(PVNameConfig);
	MpRecipeRegPar_Config.Enable	:= TRUE;
	
	//######################################## Alarm ############################################
		
	MpRecipeRegPar_Alarm.MpLink 	:= MpRecipeXmlFM.MpLink;
	MpRecipeRegPar_Alarm.Category	:= ADR(CategoryAlarm);
	MpRecipeRegPar_Alarm.PVName 	:= ADR(PVNameAlarm);
	MpRecipeRegPar_Alarm.Enable		:= TRUE;
	
	//######################################## Recipe ###########################################
			
	MpRecipeRegPar_Recipe.MpLink 	:= MpRecipeXmlFM.MpLink;
	MpRecipeRegPar_Recipe.Category	:= ADR(CategoryRecipe);
	MpRecipeRegPar_Recipe.PVName 	:= ADR(PVNameRecipe);
	MpRecipeRegPar_Recipe.Enable	:= TRUE;
	
	//######################################## Statistics #######################################
	
	MpRecipeRegPar_StatsMacro.MpLink 	:= MpRecipeXmlFM.MpLink;
	MpRecipeRegPar_StatsMacro.Category	:= ADR(CategoryStats);
	MpRecipeRegPar_StatsMacro.PVName 	:= ADR(PVNameStatsMacro);
	MpRecipeRegPar_StatsMacro.Enable	:= StatsMacroSize <> 0;
	
	MpRecipeRegPar_StatsModule.MpLink 	:= MpRecipeXmlFM.MpLink;
	MpRecipeRegPar_StatsModule.Category	:= ADR(CategoryStats);
	MpRecipeRegPar_StatsModule.PVName 	:= ADR(PVNameStatsModule);
	MpRecipeRegPar_StatsModule.Enable	:= StatsModuleSize <> 0;
	
	//######################################## File copy ########################################
	
	FileCp.enable 					:= TRUE;
	FileCp.pSrcDev					:= ADR(FM_DEVICE_NAME);
	FileCp.pSrc						:= ADR(FileNameSrc);
	FileCp.pDestDev					:= 0;								//Same as source device
	FileCp.pDest					:= ADR(FileNameDst);
	FileCp.option					:= fiOVERWRITE;
	
	//######################################## File delete #######################################
	
	FileDel.enable					:= TRUE;
	FileDel.pDevice					:= ADR(FM_DEVICE_NAME);
	FileDel.pName					:= ADR(FileName);
	
	//######################################## File list #########################################
	
	OpenDir.enable					:= TRUE;
	OpenDir.pDevice					:= ADR(FM_DEVICE_NAME);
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
	CreateDir.pName					:= ADR(FM_DIR_NAME);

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
			IF PackML.Status.FileManager.CommandError THEN
				//Panic
				CmdFolderCreate	:= FALSE;
			ELSIF PackML.Status.FileManager.CommandDone THEN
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
			IF PackML.Status.FileManager.CommandError THEN
				//Panic
				CmdRecFileList	:= FALSE;
			ELSIF PackML.Status.FileManager.CommandDone THEN
				CmdRecFileList	:= FALSE;
				StBoot	:= 110;
			END_IF

		110:
			//Wait for idle
			IF StFMState = FILE_NAME_FETCH THEN
				StBoot	:= 200;
			END_IF

		//Load machine configuration
		200:
			//Load machine configuration
			CmdConfigLoad := TRUE;
			StBoot	:= 205;
			
		205:	
			//Wait for end of operation
			IF PackML.Status.FileManager.CommandError THEN
				CmdConfigLoad	:= FALSE;
				StBoot	:= 210;
			ELSIF PackML.Status.FileManager.CommandDone THEN
				CmdConfigLoad	:= FALSE;
				PackML.Status.FileManager.Config.Ok	:= TRUE;
				StBoot	:= 250;
			END_IF

		210:
			//Wait for idle
			IF StFMState = FILE_NAME_FETCH THEN
				StBoot	:= 215;
			END_IF
		
		215:
			//Save default machine configuration
			CmdConfigSave := TRUE;
			StBoot	:= 220;
			
		220:	
			//Wait for end of operation
			IF PackML.Status.FileManager.CommandError THEN
				CmdConfigSave	:= FALSE;
				PackML.Status.FileManager.Config.Fail		:= TRUE;
				StBoot	:= 250;
			ELSIF PackML.Status.FileManager.CommandDone THEN
				CmdConfigSave := FALSE;
				PackML.Status.FileManager.Config.Ok			:= TRUE;
				PackML.Status.FileManager.Config.Default	:= TRUE;
				FirstConfigLoad	:= TRUE;
				StBoot	:= 250;
			END_IF
		
		250:
			//Wait for idle
			IF StFMState = FILE_NAME_FETCH THEN
				StBoot	:= 300;
			END_IF
		
		//Load alarm configuration
		300:
			//Load alarm configuration
			CmdAlarmLoad := TRUE;
			StBoot	:= 305;
			
		305:	
			//Wait for end of operation
			IF PackML.Status.FileManager.CommandError THEN
				CmdAlarmLoad := FALSE;
				StBoot	:= 310;
			ELSIF PackML.Status.FileManager.CommandDone THEN
				CmdAlarmLoad := FALSE;
				PackML.Status.FileManager.Alarm.Ok	:= TRUE;
				StBoot	:= 350;
			END_IF

		310:
			//Wait for idle
			IF StFMState = FILE_NAME_FETCH THEN
				StBoot	:= 315;
			END_IF
		
		315:
			//Save default alarm configuration
			CmdAlarmSave := TRUE;
			StBoot	:= 320;
			
		320:	
			//Wait for end of operation
			IF PackML.Status.FileManager.CommandError THEN
				CmdAlarmSave := FALSE;
				PackML.Status.FileManager.Alarm.Fail	:= TRUE;
				StBoot	:= 350;
			ELSIF PackML.Status.FileManager.CommandDone THEN
				CmdAlarmSave := FALSE;
				PackML.Status.FileManager.Alarm.Ok		:= TRUE;
				PackML.Status.FileManager.Alarm.Default	:= TRUE;
				FirstAlarmLoad := TRUE;
				StBoot	:= 350;
			END_IF
		
		350:
			//Wait for idle
			IF StFMState = FILE_NAME_FETCH THEN
				StBoot	:= 400;
			END_IF

		//Load statistics
		400:
			//Load statistics from file
			CmdStatsLoad := TRUE;
			StBoot	:= 405;
			
		405:	
			//Wait for end of operation
			IF PackML.Status.FileManager.CommandError THEN
				CmdStatsLoad := FALSE;
				StBoot	:= 410;
			ELSIF PackML.Status.FileManager.CommandDone THEN
				CmdStatsLoad := FALSE;
				StBoot	:= 450;
			END_IF

		410:
			//Wait for idle
			IF StFMState = FILE_NAME_FETCH THEN
				StBoot	:= 415;
			END_IF
		
		415:
			//Save default statistics
			CmdStatsSave := TRUE;
			StBoot	:= 420;
			
		420:	
			//Wait for end of operation
			IF PackML.Status.FileManager.CommandError THEN
				CmdStatsSave := FALSE;
				PackML.Status.FileManager.Stats.Fail	:= TRUE;
				StBoot	:= 450;
			ELSIF PackML.Status.FileManager.CommandDone THEN
				CmdStatsSave := FALSE;
				PackML.Status.FileManager.Stats.Ok		:= TRUE;
				PackML.Status.FileManager.Stats.Default	:= TRUE;
				StBoot	:= 450;
			END_IF
		
		450:
			//Wait for idle
			IF StFMState = FILE_NAME_FETCH THEN
				StBoot	:= 460;
			END_IF
			
		460:
			CmdStatsCheck := TRUE;
			StBoot	:= 465;
			
		465:
			//Wait for end of operation
			IF PackML.Status.FileManager.CommandDone THEN
				CmdStatsCheck 						:= FALSE;
				FirstStatsLoad						:= TRUE;
				PackML.Status.FileManager.Stats.Ok	:= TRUE;
				
				StatsTimeMem 	:= clock_ms();
				StBoot			:= 470;
			END_IF

		470:
			//Wait for idle
			IF StFMState = FILE_NAME_FETCH THEN
				StBoot	:= 480;
			END_IF
			
		480:
			CmdStatsSave := TRUE;
			StBoot	:= 485;
			
		485:
			//Wait for end of operation
			IF PackML.Status.FileManager.CommandError THEN
				CmdStatsSave := FALSE;
				PackML.Status.FileManager.Stats.Fail	:= TRUE;
				StBoot	:= 500;
			ELSIF PackML.Status.FileManager.CommandDone THEN
				CmdStatsSave := FALSE;
				PackML.Status.FileManager.Stats.Ok		:= TRUE;
				StBoot	:= 500;
			END_IF

		500:
			//Nop
			PackML.Status.FileManager.InitDone := TRUE;
		
	END_CASE
	
	CASE StStatsAuto OF
		0:
			//Idle
			StatsTimeCount	:= clock_ms() - StatsTimeMem;
			IF StatsTimeCount < 0 THEN
				StatsTimeCount	:= StatsTimeCount + UDINT_TO_TIME(TIME_MAX);
			END_IF
			
			IF PackML.Status.FileManager.InitDone AND ((StatsTimeCount >= STATS_AUTO_SAVE_TIME) OR EDGEPOS(PackML.Command.RemoteInterface.BatteryMode)) THEN
				StStatsAuto := 10;
			END_IF
			
		10:
			//Wait for idle
			IF StFMState = FILE_NAME_FETCH THEN	
				CmdStatsSave	:= TRUE;
				StStatsAuto 	:= 20;
			END_IF
			
		20:
			//Wait for end of operation
			IF PackML.Status.FileManager.CommandDone THEN		//Operation complete
				CmdStatsSave 	:= FALSE;
				StatsTimeMem	:= clock_ms();
				StStatsAuto		:= 30;
				
			ELSIF PackML.Status.FileManager.CommandError THEN	//Error saving statistics
				//To do error management
				
				CmdStatsSave 	:= FALSE;
				StatsTimeMem	:= clock_ms();
				StStatsAuto		:= 30;
			END_IF
			
		30:
			//Wait for idle
			IF StFMState = FILE_NAME_FETCH THEN
				StStatsAuto	:= 0;
			END_IF
			
	END_CASE
	
	
	//State machine for file manager operation
	CASE StFMState OF
			
		FILE_NAME_FETCH:					//0			//Generate file name
			MpRecipeXmlFM.LoadType	:= mpRECIPE_XML_LOAD_ALL;		//Load the complete file (header + values)
			MpRecipeXmlFM.Load		:= FALSE;
			MpRecipeXmlFM.Save		:= FALSE;

			PackML.Status.FileManager.CommandBusy	:= FALSE;
			PackML.Status.FileManager.CommandDone	:= FALSE;
			PackML.Status.FileManager.CommandError	:= FALSE;
			
			IF PackML.Command.FileManager.FolderCreate OR CmdFolderCreate THEN
				StFMState := FOLDER_CREATE;
				
			ELSIF PackML.Command.FileManager.ConfigLoad OR CmdConfigLoad THEN
				StFMState := CONFIG_LOAD;
				
			ELSIF PackML.Command.FileManager.ConfigSave OR CmdConfigSave THEN
				StFMState := CONFIG_SAVE;
				
			ELSIF PackML.Command.FileManager.AlarmLoad OR CmdAlarmLoad THEN
				StFMState := ALARM_LOAD;
				
			ELSIF PackML.Command.FileManager.AlarmSave OR CmdAlarmSave THEN
				StFMState := ALARM_SAVE;
				
			ELSIF PackML.Command.FileManager.RecipeLoad THEN
				IF PackML.Command.FileManager.ReadNum >= 1 AND PackML.Command.FileManager.ReadNum <= REC_NUM_MAX THEN
					StFMState := RECIPE_LOAD;
				END_IF
											
			ELSIF PackML.Command.FileManager.RecipeSave THEN
				//Copy recipe in edit to recipe temp, before saving
				brsmemcpy(RecipeTmpAddr, RecipeEditAddr, RecipeSize);
				StFMState := RECIPE_SAVE;
				
			ELSIF PackML.Command.FileManager.RecipeDefault THEN
				//Copy default recipe to recipe temp, before saving
				brsmemcpy(RecipeTmpAddr, DefaultRecAddr, RecipeSize);
				StFMState := RECIPE_SAVE;
				
			ELSIF PackML.Command.FileManager.RecipeEdit THEN
				StFMState := RECIPE_EDIT;
				
			ELSIF PackML.Command.FileManager.RecipeRun THEN
				StFMState := RECIPE_RUN;
				
			ELSIF PackML.Command.FileManager.RecFileCopy THEN
				IF (PackML.Command.FileManager.CopySrc >= 1 AND PackML.Command.FileManager.CopySrc <= REC_NUM_MAX) AND
					(PackML.Command.FileManager.CopyDst >= 1 AND PackML.Command.FileManager.CopyDst <= REC_NUM_MAX) THEN

					StFMState := RECIPE_COPY;
				END_IF
				
			ELSIF PackML.Command.FileManager.RecFileDel THEN
				IF PackML.Command.FileManager.DelNum >= 1 AND PackML.Command.FileManager.DelNum <= REC_NUM_MAX THEN
					StFMState := RECIPE_DELETE;
				END_IF
				
			ELSIF PackML.Command.FileManager.RecFileList OR CmdRecFileList THEN
				StFileList := OPEN_DIRECTORY;
				StFMState := RECIPE_LIST;
				
			ELSIF PackML.Command.FileManager.StatsLoad OR CmdStatsLoad THEN
				StFMState := STATS_LOAD;
				
			ELSIF PackML.Command.FileManager.StatsSave OR CmdStatsSave THEN
				StFMState := STATS_SAVE;
				
			ELSIF CmdStatsCheck THEN
				StFMState := STATS_CHECK;
			END_IF

		FOLDER_CREATE:									//Create recipes folder if not existent
			PackML.Status.FileManager.CommandBusy := NOT (PackML.Status.FileManager.CommandDone OR PackML.Status.FileManager.CommandError);
			
			IF NOT PackML.Command.FileManager.FolderCreate AND NOT CmdFolderCreate THEN
				StFMState 					:= FILE_NAME_FETCH;
				
			ELSIF PackML.Status.FileManager.CommandBusy THEN
				//Creating recipes folder in progress											
				CreateDir();

				IF CreateDir.status = ERR_OK OR CreateDir.status = fiERR_DIR_ALREADY_EXIST THEN
					PackML.Status.FileManager.CommandDone := TRUE;
					
				ELSIF CreateDir.status <> ERR_FUB_BUSY AND CreateDir.status <> ERR_FUB_ENABLE_FALSE THEN
					//Error creating recipes folder
					PackML.Status.FileManager.CommandError	:= TRUE;
					PackML.Status.FileManager.ErrorCode		:= CreateDir.status;
					PackML.Status.FileManager.ErrorState	:= ERR_FOLDER_CREATE;
				END_IF			
			END_IF
		
		CONFIG_LOAD:									//Load configuration file
			PackML.Status.FileManager.CommandBusy := NOT (PackML.Status.FileManager.CommandDone OR PackML.Status.FileManager.CommandError);
			FileNameFetch(FILE_CONFIGURATION, MacroNum, 0, ADR(FileName));
			MpRecipeXmlFM.Category 			:= ADR(CategoryConfig);
			MpRecipeXmlFM.Load				:= TRUE;
			
			IF NOT PackML.Command.FileManager.ConfigLoad AND NOT CmdConfigLoad THEN
				StFMState 					:= FILE_NAME_FETCH;
	
			ELSIF MpRecipeXmlFM.CommandDone THEN			//Operation complete
				FirstConfigLoad							:= TRUE;
				PackML.Status.FileManager.CommandDone 	:= TRUE;

			ELSIF MpRecipeXmlFM.Error THEN					//If an error occurs save the ID and state
				//Not possible to read file. Configuration does not exist
				PackML.Status.FileManager.CommandError	:= TRUE;
				PackML.Status.FileManager.ErrorCode		:= MpRecipeXmlFM.Info.Diag.StatusID.Code;
				PackML.Status.FileManager.ErrorState	:= ERR_CONFIG_LOAD;
			END_IF
	
		CONFIG_SAVE:								//Save configuration file
			PackML.Status.FileManager.CommandBusy := NOT (PackML.Status.FileManager.CommandDone OR PackML.Status.FileManager.CommandError);
			FileNameFetch(FILE_CONFIGURATION, MacroNum, 0, ADR(FileName));
			MpRecipeXmlFM.Category			:= ADR(CategoryConfig);
			FileHeader.Name					:= '';
			FileHeader.Description			:= '';
			FileHeader.Version				:= '';
			FileHeader.DateTime				:= GetDateTime.DT1;
			MpRecipeXmlFM.Save				:= TRUE;
			
			GetDateTime();
			
			IF NOT PackML.Command.FileManager.ConfigSave AND NOT CmdConfigSave THEN
				StFMState 					:= FILE_NAME_FETCH;
	
			ELSIF MpRecipeXmlFM.CommandDone THEN			//Operation complete
				PackML.Status.FileManager.CommandDone := TRUE;

			ELSIF MpRecipeXmlFM.Error THEN					//If an error occurs save the ID and state
				PackML.Status.FileManager.CommandError	:= TRUE;
				PackML.Status.FileManager.ErrorCode		:= MpRecipeXmlFM.Info.Diag.StatusID.Code;
				PackML.Status.FileManager.ErrorState	:= ERR_CONFIG_SAVE;
			END_IF

		ALARM_LOAD:										//Load alarms configuration
			PackML.Status.FileManager.CommandBusy := NOT (PackML.Status.FileManager.CommandDone OR PackML.Status.FileManager.CommandError);
			FileNameFetch(FILE_ALARM, MacroNum, 0, ADR(FileName));
			MpRecipeXmlFM.Category 			:= ADR(CategoryAlarm);
			MpRecipeXmlFM.Load				:= TRUE;
			
			IF NOT PackML.Command.FileManager.AlarmLoad AND NOT CmdAlarmLoad THEN
				StFMState 					:= FILE_NAME_FETCH;
	
			ELSIF MpRecipeXmlFM.CommandDone THEN			//Operation complete
				FirstAlarmLoad							:= TRUE;
				PackML.Status.FileManager.CommandDone 	:= TRUE;

			ELSIF MpRecipeXmlFM.Error THEN					//If an error occurs save the ID and state
				//Not possible to read file. Alarm configuration does not exist
				PackML.Status.FileManager.CommandError	:= TRUE;
				PackML.Status.FileManager.ErrorCode		:= MpRecipeXmlFM.Info.Diag.StatusID.Code;
				PackML.Status.FileManager.ErrorState	:= ERR_ALARM_LOAD;
			END_IF

		ALARM_SAVE:								//Save alarms configuration
			PackML.Status.FileManager.CommandBusy := NOT (PackML.Status.FileManager.CommandDone OR PackML.Status.FileManager.CommandError);
			FileNameFetch(FILE_ALARM, MacroNum, 0, ADR(FileName));
			MpRecipeXmlFM.Category			:= ADR(CategoryAlarm);
			FileHeader.Name					:= '';
			FileHeader.Description			:= '';
			FileHeader.Version				:= '';
			FileHeader.DateTime				:= GetDateTime.DT1;
			MpRecipeXmlFM.Save				:= TRUE;
			
			GetDateTime();
			
			IF NOT PackML.Command.FileManager.AlarmSave AND NOT CmdAlarmSave THEN
				StFMState 					:= FILE_NAME_FETCH;
	
			ELSIF MpRecipeXmlFM.CommandDone THEN			//Operation complete
				PackML.Status.FileManager.CommandDone := TRUE;

			ELSIF MpRecipeXmlFM.Error THEN					//If an error occurs save the ID and state
				PackML.Status.FileManager.CommandError	:= TRUE;
				PackML.Status.FileManager.ErrorCode		:= MpRecipeXmlFM.Info.Diag.StatusID.Code;
				PackML.Status.FileManager.ErrorState	:= ERR_ALARM_SAVE;
			END_IF
		
		RECIPE_LOAD:										//Load recipe
			PackML.Status.FileManager.CommandBusy := NOT (PackML.Status.FileManager.CommandDone OR PackML.Status.FileManager.CommandError);
			FileNameFetch(FILE_RECIPE, MacroNum, PackML.Command.FileManager.ReadNum, ADR(FileName));
			MpRecipeXmlFM.Category 			:= ADR(CategoryRecipe);
			MpRecipeXmlFM.Load				:= TRUE;
			
			IF NOT PackML.Command.FileManager.RecipeLoad THEN
				StFMState 					:= FILE_NAME_FETCH;
	
			ELSIF MpRecipeXmlFM.CommandDone THEN			//Operation complete
				//Init parameters
				ParProductID	:= 0;
					
				IF EnableRecipePar THEN
					//Parse parameters
					RetVal	:= tokenize(ADR(FileHeader.Description), brsstrlen(ADR(FileHeader.Description)), 16#3B (* ; *), 16#3D (* = *), ADR(ParList), SIZEOF(ParList) / SIZEOF(ParList[0]));
					IF RetVal < 1 THEN
						//Error
					ELSE
						//Look for parameters
						FOR j := 0 TO INT_TO_USINT(RetVal) - 1 DO
							IF brsstrcmp(ADR(ParList[j].name), ADR('id')) = 0 THEN
								//Product id
								ParProductID	:= UDINT_TO_UINT(ParList[j].val);
							END_IF
						END_FOR
					END_IF
				END_IF
				
				PackML.Status.FileManager.RecName[PackML.Command.FileManager.ReadNum]		:= FileHeader.Name;
				PackML.Status.FileManager.RecProductID[PackML.Command.FileManager.ReadNum]	:= ParProductID;
				RecInTmp							:= PackML.Command.FileManager.ReadNum;
				PackML.Status.FileManager.Name		:= FileHeader.Name;
				PackML.Status.FileManager.ProductID	:= ParProductID;
				PackML.Status.FileManager.CommandDone := TRUE;

			ELSIF MpRecipeXmlFM.Error THEN					//If an error occurs save the ID and state
				//Not possible to read file. Recipe does not exist
				PackML.Status.FileManager.CommandError	:= TRUE;
				PackML.Status.FileManager.ErrorCode		:= MpRecipeXmlFM.Info.Diag.StatusID.Code;
				PackML.Status.FileManager.ErrorState	:= ERR_RECIPE_LOAD;
			END_IF

		RECIPE_SAVE:								//Save recipe
			IF EnableRecipePar THEN
				//Compose recipe parameters
				ParProductID	:= PackML.Command.FileManager.ProductID;
				ParList[0].name	:= 'id';
				ParList[0].val	:= ParProductID;
			
				RetVal	:= stringify(ADR(ParDescription), SIZEOF(ParDescription), 16#3B (* ; *), 16#3D (* = *), ADR(ParList), 1);
				IF RetVal < 0 THEN
					//Error
					ParDescription	:= '';
				END_IF
			ELSE
				ParProductID	:= 0;
				ParDescription	:= '';
			END_IF
			
			PackML.Status.FileManager.CommandBusy := NOT (PackML.Status.FileManager.CommandDone OR PackML.Status.FileManager.CommandError);
			FileNameFetch(FILE_RECIPE, MacroNum, PackML.Command.FileManager.ReadNum, ADR(FileName));
			MpRecipeXmlFM.Category			:= ADR(CategoryRecipe);
			FileHeader.Name					:= PackML.Command.FileManager.Name;
			FileHeader.Description			:= ParDescription;
			FileHeader.Version				:= '';
			FileHeader.DateTime				:= GetDateTime.DT1;
			MpRecipeXmlFM.Save				:= TRUE;
			
			GetDateTime();
	
			IF NOT PackML.Command.FileManager.RecipeSave AND NOT PackML.Command.FileManager.RecipeDefault THEN
				StFMState 					:= FILE_NAME_FETCH;
	
			ELSIF MpRecipeXmlFM.CommandDone THEN			//Operation complete
				PackML.Status.FileManager.RecName[PackML.Command.FileManager.ReadNum] 		:= FileHeader.Name;
				PackML.Status.FileManager.RecProductID[PackML.Command.FileManager.ReadNum] 	:= ParProductID;
				PackML.Status.FileManager.RecPresent[PackML.Command.FileManager.ReadNum]	:= TRUE;
				
				PackML.Status.FileManager.CommandDone 	:= TRUE;

			ELSIF MpRecipeXmlFM.Error THEN					//If an error occurs save the ID and state
				PackML.Status.FileManager.CommandError	:= TRUE;
				PackML.Status.FileManager.ErrorCode		:= MpRecipeXmlFM.Info.Diag.StatusID.Code;
				PackML.Status.FileManager.ErrorState	:= ERR_RECIPE_SAVE;
			END_IF
		
		RECIPE_EDIT:							//Put the temporary recipe in edit mode
			PackML.Status.FileManager.CommandBusy := NOT (PackML.Status.FileManager.CommandDone OR PackML.Status.FileManager.CommandError);

			IF NOT PackML.Command.FileManager.RecipeEdit THEN
				StFMState := FILE_NAME_FETCH;
	
			ELSIF PackML.Status.FileManager.CommandBusy THEN
				brsmemcpy(RecipeEditAddr, RecipeTmpAddr, RecipeSize);
				PackML.Status.FileManager.RecInEdit		:= RecInTmp;
				PackML.Status.FileManager.CommandDone	:= TRUE;
			END_IF

		RECIPE_RUN:								//Put the temporary recipe in run and edit mode
			PackML.Status.FileManager.CommandBusy := NOT (PackML.Status.FileManager.CommandDone OR PackML.Status.FileManager.CommandError);

			IF NOT PackML.Command.FileManager.RecipeRun THEN
				StFMState := FILE_NAME_FETCH;
	
			ELSIF PackML.Status.FileManager.CommandBusy THEN
				brsmemcpy(RecipeEditAddr, RecipeTmpAddr, RecipeSize);
				brsmemcpy(RecipeRunAddr, RecipeTmpAddr, RecipeSize);
				PackML.Status.FileManager.RecInUse		:= RecInTmp;
				PackML.Status.FileManager.RecInEdit		:= RecInTmp;
				FirstRecipeLoad 						:= TRUE;
				PackML.Status.FileManager.CommandDone	:= TRUE;
			END_IF

		RECIPE_COPY:								//Copy recipe
			PackML.Status.FileManager.CommandBusy := NOT (PackML.Status.FileManager.CommandDone OR PackML.Status.FileManager.CommandError);
			//Source file
			FileNameFetch(FILE_RECIPE, MacroNum, PackML.Command.FileManager.CopySrc, ADR(FileNameSrc));
	
			//Destination file
			FileNameFetch(FILE_RECIPE, MacroNum, PackML.Command.FileManager.CopyDst, ADR(FileNameDst));

			IF NOT PackML.Command.FileManager.RecFileCopy THEN
				StFMState := FILE_NAME_FETCH;
	
			ELSIF PackML.Status.FileManager.CommandBusy THEN
				IF PackML.Command.FileManager.CopyDst = PackML.Status.FileManager.RecInUse THEN
					//Copy destination is file in use
					PackML.Status.FileManager.CommandError := TRUE;
				ELSE
					//Copy in progress
					FileCp();

					IF FileCp.status = ERR_OK THEN				//0: Copy complete
						PackML.Status.FileManager.RecName[PackML.Command.FileManager.CopyDst] := PackML.Status.FileManager.RecName[PackML.Command.FileManager.CopySrc];
						PackML.Status.FileManager.RecProductID[PackML.Command.FileManager.CopyDst] := PackML.Status.FileManager.RecProductID[PackML.Command.FileManager.CopySrc];
						PackML.Status.FileManager.RecPresent[PackML.Command.FileManager.CopyDst] := TRUE;
						PackML.Status.FileManager.CommandDone	:= TRUE;
			
					ELSIF (FileCp.status <> ERR_FUB_BUSY) THEN		//All other states, besides busy (65535), are errors
						PackML.Status.FileManager.CommandError	:= TRUE;
						PackML.Status.FileManager.ErrorCode		:= FileCp.status;
						PackML.Status.FileManager.ErrorState	:= ERR_RECIPE_COPY;
				
					END_IF	
				END_IF
			END_IF
			
		RECIPE_DELETE:							//Delete recipe
			PackML.Status.FileManager.CommandBusy := NOT (PackML.Status.FileManager.CommandDone OR PackML.Status.FileManager.CommandError);
			FileNameFetch(FILE_RECIPE, MacroNum, PackML.Command.FileManager.DelNum, ADR(FileName));
			
			IF NOT PackML.Command.FileManager.RecFileDel THEN
				StFMState := FILE_NAME_FETCH;
	
			ELSIF PackML.Status.FileManager.CommandBusy THEN
				//The file to delete is the one currently in execution
				IF PackML.Command.FileManager.DelNum = PackML.Status.FileManager.RecInUse THEN	
					//Not possible to delete in use files
					PackML.Status.FileManager.CommandError := TRUE;
				ELSE	
					//Delete in progress
					FileDel();
					
					IF FileDel.status = ERR_OK THEN				//0: Delete operation complete
						PackML.Status.FileManager.RecName[PackML.Command.FileManager.DelNum]		:= '';
						PackML.Status.FileManager.RecProductID[PackML.Command.FileManager.DelNum]	:= 0;
						PackML.Status.FileManager.RecPresent[PackML.Command.FileManager.DelNum]		:= FALSE;
						PackML.Status.FileManager.CommandDone := TRUE;
				
					ELSIF (FileDel.status <> ERR_FUB_BUSY) AND (FileDel.status <> ERR_FUB_ENABLE_FALSE) THEN			//All other states, besides busy (65535) and disable (65534), are errors
						PackML.Status.FileManager.CommandError	:= TRUE;
						PackML.Status.FileManager.ErrorCode		:= FileDel.status;
						PackML.Status.FileManager.ErrorState	:= ERR_RECIPE_DEL;
					END_IF
				END_IF
			END_IF
		
		RECIPE_LIST:										//List the recipe files
			PackML.Status.FileManager.CommandBusy := NOT (PackML.Status.FileManager.CommandDone OR PackML.Status.FileManager.CommandError);
			
			CASE StFileList OF
				OPEN_DIRECTORY:	//0						//Open the files directory
					OpenDir();
					IF OpenDir.status = ERR_OK THEN					//0: Operation complete
						StFileList 	:= CLEAR_ARRAY;
					ELSIF OpenDir.status <> ERR_FUB_BUSY THEN		//All other states, besides busy (65535), are errors
						PackML.Status.FileManager.CommandError	:= TRUE;
						PackML.Status.FileManager.ErrorCode		:= OpenDir.status;
						PackML.Status.FileManager.ErrorState	:= ERR_LIST_OPEN;
						StFileList 			:= FILE_LIST_IDLE;
					END_IF

				CLEAR_ARRAY:	//1
					//Reset array
					brsmemset(ADR(PackML.Status.FileManager.RecName), 0, SIZEOF(PackML.Status.FileManager.RecName));
					brsmemset(ADR(PackML.Status.FileManager.RecProductID), 0, SIZEOF(PackML.Status.FileManager.RecProductID));
					brsmemset(ADR(PackML.Status.FileManager.RecPresent), 0, SIZEOF(PackML.Status.FileManager.RecPresent));
					
					//Create filter for file name
					FileNameFetch(FILE_RECIPE, MacroNum, 0, ADR(FilterName));
				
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
									PackML.Status.FileManager.RecPresent[j] := TRUE;									
								END_IF
							END_IF
						END_IF
						
					ELSIF DReadEx.status = fiERR_NO_MORE_ENTRIES THEN
						i					:= 1;
						StFileList 			:= MAKE_LIST;
													
					ELSIF DReadEx.status <> ERR_FUB_BUSY THEN		//All other states, besides busy (65535), are errors
						PackML.Status.FileManager.CommandError	:= TRUE;
						PackML.Status.FileManager.ErrorCode		:= DReadEx.status;
						PackML.Status.FileManager.ErrorState	:= ERR_LIST_READ_NAME;
						StFileList 			:= CLOSE_DIRECTORY;

					END_IF	
				
				MAKE_LIST:		//3
					IF i >= 1 AND i <= REC_NUM_MAX THEN
						IF PackML.Status.FileManager.RecPresent[i] THEN
							IF NOT MpRecipeXmlFM.Load THEN
								//Generate the file name
								FileNameFetch(FILE_RECIPE, MacroNum, i, ADR(FileName));
	
								//Load only header
								MpRecipeXmlFM.LoadType	:= mpRECIPE_XML_LOAD_HEADER;
								MpRecipeXmlFM.Load		:= TRUE;
								
							END_IF
							
							IF MpRecipeXmlFM.CommandDone THEN
								//Init parameters
								ParProductID	:= 0;
					
								IF EnableRecipePar THEN
									//Parse parameters
									RetVal	:= tokenize(ADR(FileHeader.Description), brsstrlen(ADR(FileHeader.Description)), 16#3B (* ; *), 16#3D (* = *), ADR(ParList), SIZEOF(ParList) / SIZEOF(ParList[0]));
									IF RetVal < 1 THEN
										//Error
									ELSE
										//Look for parameters
										FOR j := 0 TO INT_TO_USINT(RetVal) - 1 DO
											IF brsstrcmp(ADR(ParList[j].name), ADR('id')) = 0 THEN
												//Product id
												ParProductID	:= UDINT_TO_UINT(ParList[j].val);
											END_IF
										END_FOR
									END_IF
								END_IF
								
								PackML.Status.FileManager.RecName[i]		:= FileHeader.Name;		//Copy the header in the recipes list
								PackML.Status.FileManager.RecProductID[i]	:= ParProductID;
								MpRecipeXmlFM.Load	:= FALSE;
								i := i + 1;
							END_IF
							
							IF MpRecipeXmlFM.Error THEN
								PackML.Status.FileManager.CommandError	:= TRUE;
								PackML.Status.FileManager.ErrorCode		:= MpRecipeXmlFM.Info.Diag.StatusID.Code;
								PackML.Status.FileManager.ErrorState	:= ERR_LIST_READ_DESC;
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
						PackML.Status.FileManager.CommandError	:= TRUE;
						PackML.Status.FileManager.ErrorCode		:= CloseDir.status;
						PackML.Status.FileManager.ErrorState	:= ERR_LIST_CLOSE;
						StFileList 			:= FILE_LIST_IDLE;
					END_IF
						
				FILE_LIST_IDLE:
					IF NOT PackML.Status.FileManager.CommandError THEN
						PackML.Status.FileManager.CommandDone := TRUE;
					END_IF
					
					IF NOT PackML.Command.FileManager.RecFileList AND NOT CmdRecFileList THEN
						StFMState			:= FILE_NAME_FETCH;
					END_IF		
			END_CASE
			
		STATS_LOAD:										//Load statistics
			PackML.Status.FileManager.CommandBusy := NOT (PackML.Status.FileManager.CommandDone OR PackML.Status.FileManager.CommandError);
			FileNameFetch(FILE_STATISTICS, MacroNum, 0, ADR(FileName));
			MpRecipeXmlFM.Category 			:= ADR(CategoryStats);
			MpRecipeXmlFM.Load				:= TRUE;
			
			IF NOT PackML.Command.FileManager.StatsLoad AND NOT CmdStatsLoad THEN
				StFMState 					:= FILE_NAME_FETCH;
	
			ELSIF MpRecipeXmlFM.CommandDone THEN			//Operation complete
				PackML.Status.FileManager.CommandDone 	:= TRUE;

			ELSIF MpRecipeXmlFM.Error THEN					//If an error occurs save the ID and state
				PackML.Status.FileManager.CommandError	:= TRUE;
				PackML.Status.FileManager.ErrorCode		:= MpRecipeXmlFM.Info.Diag.StatusID.Code;
				PackML.Status.FileManager.ErrorState	:= ERR_STATS_LOAD;
			END_IF
			
		STATS_CHECK:
			PackML.Status.FileManager.CommandBusy := NOT (PackML.Status.FileManager.CommandDone OR PackML.Status.FileManager.CommandError);
			
			//Check if stats in memory and on file are empty
			StatsMacroValid 		ACCESS MacroStatsValidAddr;
			StatsModuleValid 		ACCESS ModuleStatsValidAddr;
			StatsMacroFileValid		ACCESS MacroStatsTmpValidAddr;
			StatsModuleFileValid	ACCESS ModuleStatsTmpValidAddr;
			
			IF MacroStatsValidAddr <> 0 AND MacroStatsTmpValidAddr <> 0 THEN
				IF StatsMacroSize <> 0 AND NOT StatsMacroValid AND StatsMacroFileValid THEN
					brsmemcpy(MacroStatsAddr, MacroStatsTmpAddr, StatsMacroSize);
				END_IF
			END_IF
			
			IF ModuleStatsValidAddr <> 0 AND ModuleStatsTmpValidAddr <> 0 THEN
				IF StatsModuleSize <> 0 AND NOT StatsModuleValid AND StatsModuleFileValid THEN
					brsmemcpy(ModuleStatsAddr, ModuleStatsTmpAddr, StatsModuleSize);
				END_IF
			END_IF
			
			//Set data valid flag
			IF MacroStatsValidAddr <> 0 THEN
				StatsMacroValid			:= TRUE;
			END_IF
			
			IF ModuleStatsValidAddr <> 0 THEN
				StatsModuleValid		:= TRUE;
			END_IF
			
			IF MacroStatsTmpValidAddr <> 0 THEN
				StatsMacroFileValid		:= TRUE;
			END_IF
			
			IF ModuleStatsTmpValidAddr <> 0 THEN
				StatsModuleFileValid:= TRUE;
			END_IF

			PackML.Status.FileManager.CommandBusy := FALSE;
			PackML.Status.FileManager.CommandDone := TRUE;
			StFMState := FILE_NAME_FETCH;
		
		STATS_SAVE:								//Save statistics
			PackML.Status.FileManager.CommandBusy := NOT (PackML.Status.FileManager.CommandDone OR PackML.Status.FileManager.CommandError);
			brsmemcpy(MacroStatsTmpAddr, MacroStatsAddr, StatsMacroSize);
			brsmemcpy(ModuleStatsTmpAddr, ModuleStatsAddr, StatsModuleSize);
			FileNameFetch(FILE_STATISTICS, MacroNum, 0, ADR(FileName));
			MpRecipeXmlFM.Category		:= ADR(CategoryStats);
			FileHeader.Name					:= '';
			FileHeader.Description			:= '';
			FileHeader.Version				:= '';
			FileHeader.DateTime				:= GetDateTime.DT1;
			MpRecipeXmlFM.Save				:= TRUE;
			
			GetDateTime();
			
			IF NOT PackML.Command.FileManager.StatsSave AND NOT CmdStatsSave THEN
				StFMState 				:= FILE_NAME_FETCH;
	
			ELSIF MpRecipeXmlFM.CommandDone THEN			//Operation complete
				PackML.Status.FileManager.CommandDone 	:= TRUE;

			ELSIF MpRecipeXmlFM.Error THEN					//If an error occurs save the ID and state
				PackML.Status.FileManager.CommandError	:= TRUE;
				PackML.Status.FileManager.ErrorCode		:= MpRecipeXmlFM.Info.Diag.StatusID.Code;
				PackML.Status.FileManager.ErrorState	:= ERR_STATS_SAVE;
			END_IF
				
	END_CASE
	
	MpRecipeXmlFM();
	MpRecipeRegPar_Config();
	MpRecipeRegPar_Alarm();
	MpRecipeRegPar_Recipe();
	MpRecipeRegPar_StatsMacro();
	MpRecipeRegPar_StatsModule();

	//Generate trigger every time the recipe list change
	R_RecName.CLK	:= PackML.Status.FileManager.CommandDone AND ( 
							StFMState = RECIPE_LOAD OR StFMState = RECIPE_SAVE 
							OR StFMState = RECIPE_LIST OR StFMState = RECIPE_DELETE
							OR StFMState = RECIPE_COPY);
	R_RecName();
	
	IF R_RecName.Q THEN
		PackML.Status.FileManager.RecNameTrigger	:= NOT PackML.Status.FileManager.RecNameTrigger;
	END_IF
	
	//Generate trigger every time a recipe is put in run
	R_RecRun.CLK	:= PackML.Status.FileManager.CommandDone AND StFMState = RECIPE_RUN;
	R_RecRun();
	
	IF R_RecRun.Q THEN
		PackML.Status.FileManager.RecRunTrigger	:= NOT PackML.Status.FileManager.RecRunTrigger;
	END_IF
	
	//Keep recipe in edit and run syncronized
	IF PackML.Status.FileManager.RecInEdit = PackML.Status.FileManager.RecInUse THEN
		brsmemcpy(RecipeRunAddr, RecipeEditAddr, RecipeSize);
	END_IF

END_PROGRAM
