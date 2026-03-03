
ACTION ACT_MacroXchg:
	
	DimHtoM		:= SIZEOF(HandlingToMacro[1]);
	DimMtoH		:= SIZEOF(MacroToHandling[1]);
	
	//////////////////////////////////////////////////////////////////////////////////////////////
	//
	// Send data to macromodules
	//

	//Send remote interface to macromodules
	FOR i := 1 TO MAX_MACRO DO
		gMM[i].Command.RemoteInterface.PneumaticOk	:= gMM[MC].Command.RemoteInterface.PneumaticOk;
	END_FOR				
				
	//Refresh data only one macromodule per task cycle
	i := 0;

	REPEAT
		BayNum := (BayNum + 1) MOD MAX_BAY;
		i := i + 1;
		F_BayModuleOk[GROUP1_1+BayNum].CLK	:= BayModuleOk[GROUP1_1+BayNum];
		F_BayModuleOk[GROUP1_1+BayNum]();
		F_PslPeninsulaModuleOk[GROUP1_1+BayNum].CLK	:= PslPeninsulaModuleOk;
		F_PslPeninsulaModuleOk[GROUP1_1+BayNum]();
	UNTIL
		BayModuleOk[GROUP1_1+BayNum] OR F_BayModuleOk[GROUP1_1+BayNum].Q
		OR gBayConfig[GROUP1_1+BayNum].Peninsula AND (PslPeninsulaModuleOk OR F_PslPeninsulaModuleOk[GROUP1_1+BayNum].Q)
		OR i = MAX_BAY
	END_REPEAT
	
	//Clean if module is not present
	IF F_BayModuleOk[GROUP1_1+BayNum].Q THEN
		brsmemset(ADR(MacroToHandling[GROUP1_1+BayNum]), 0, SIZEOF(MacroToHandling[GROUP1_1+BayNum]));
	END_IF
	
	IF F_PslPeninsulaModuleOk[GROUP1_1+BayNum].Q THEN
		brsmemset(ADR(MacroToHandlingPeninsula[GROUP1_1+BayNum]), 0, SIZEOF(MacroToHandlingPeninsula[GROUP1_1+BayNum]));
	END_IF
	
	IF BayModuleOk[GROUP1_1+BayNum] OR F_BayModuleOk[GROUP1_1+BayNum].Q THEN
		//////////////////////////////////////////////////////////////////////////////////////////////
		//
		// Pack data for first macromodule on group
		//

		//Command
		HandlingToMacro[BayNum+1].Command1.BoolArray		:= PackBit(gMM[GROUP1_1+BayNum].Command.UnitModeChangeRequest,
																	gMM[GROUP1_1+BayNum].Command.CmdChangeRequest,
																	gMM[GROUP1_1+BayNum].Enable,
																	FALSE,
																	FALSE,
																	FALSE,
																	FALSE,
																	FALSE);

		HandlingToMacro[BayNum+1].Command1.UnitMode			:= gMM[GROUP1_1+BayNum].Command.UnitMode;
		HandlingToMacro[BayNum+1].Command1.CntrlCmd			:= gMM[GROUP1_1+BayNum].Command.CntrlCmd;
		
		HandlingToMacro[BayNum+1].Command1.InterfaceBool1	:= PackBit(gMM[GROUP1_1+BayNum].Command.RemoteInterface.PneumaticOk,
																	gMM[GROUP1_1+BayNum].Command.RemoteInterface.BatteryMode,
																	gMM[GROUP1_1+BayNum].Command.RemoteInterface.RestartMacro,
																	gMM[GROUP1_1+BayNum].Command.RemoteInterface.GoToHome,
																	gMM[GROUP1_1+BayNum].Command.RemoteInterface.GoToRecipe,
																	gMM[GROUP1_1+BayNum].Command.RemoteInterface.Reset,
																	gMM[GROUP1_1+BayNum].Command.RemoteInterface.ResetSafety,
																	gMM[GROUP1_1+BayNum].Command.RemoteInterface.StartProcess);	
		
		HandlingToMacro[BayNum+1].Command1.InterfaceBool2	:= PackBit(gMM[GROUP1_1+BayNum].Command.RemoteInterface.StopProcess,
																	FALSE,
																	FALSE,
																	FALSE,
																	FALSE,
																	FALSE,
																	FALSE,
																	FALSE);	
		
		//////////////////////////////////////////////////////////////////////////////////////////////
		//
		// Pack data for second macromodule on group
		//

		//Command
		HandlingToMacro[BayNum+1].Command2.BoolArray		:= PackBit(gMM[GROUP1_2+BayNum].Command.UnitModeChangeRequest,
																	gMM[GROUP1_2+BayNum].Command.CmdChangeRequest,
																	gMM[GROUP1_2+BayNum].Enable,
																	FALSE,
																	FALSE,
																	FALSE,
																	FALSE,
																	FALSE);

		HandlingToMacro[BayNum+1].Command2.UnitMode			:= gMM[GROUP1_2+BayNum].Command.UnitMode;
		HandlingToMacro[BayNum+1].Command2.CntrlCmd			:= gMM[GROUP1_2+BayNum].Command.CntrlCmd;
		
		HandlingToMacro[BayNum+1].Command2.InterfaceBool1	:= PackBit(gMM[GROUP1_2+BayNum].Command.RemoteInterface.PneumaticOk,
																	gMM[GROUP1_2+BayNum].Command.RemoteInterface.BatteryMode,
																	gMM[GROUP1_2+BayNum].Command.RemoteInterface.RestartMacro,
																	gMM[GROUP1_2+BayNum].Command.RemoteInterface.GoToHome,
																	gMM[GROUP1_2+BayNum].Command.RemoteInterface.GoToRecipe,
																	gMM[GROUP1_2+BayNum].Command.RemoteInterface.Reset,
																	gMM[GROUP1_2+BayNum].Command.RemoteInterface.ResetSafety,
																	gMM[GROUP1_2+BayNum].Command.RemoteInterface.StartProcess);	
		
		HandlingToMacro[BayNum+1].Command2.InterfaceBool2	:= PackBit(gMM[GROUP1_2+BayNum].Command.RemoteInterface.StopProcess,
																	FALSE,
																	FALSE,
																	FALSE,
																	FALSE,
																	FALSE,
																	FALSE,
																	FALSE);	
		
		//////////////////////////////////////////////////////////////////////////////////////////////
		//
		// Pack data for common to both macromodules on group
		//
		HandlingToMacro[BayNum+1].CommandC.Bool1				:= PackBit(gBayUnlockReq[BayNum+1],
																		gStepCam,
																		FALSE,
																		FALSE,
																		FALSE,
																		FALSE,
																		FALSE,
																		FALSE);
		
		//Admin
		HandlingToMacro[BayNum+1].Admin.MachDesignSpeed			:= gMM[GROUP1_1+BayNum].Admin.MachDesignSpeed;
	
		//Group interface
		HandlingToMacro[BayNum+1].CommandC.ShiftOffset			:= gBayInterface[BayNum+1].Config.ShiftOffset;
		HandlingToMacro[BayNum+1].CommandC.AngPos				:= gBayInterface[BayNum+1].Config.AngPos;
		
		HandlingToMacro[BayNum+1].CommandC.BayConfig			:= PackBit(gBayInterface[BayNum+1].Config.Flexible,
																		gBayInterface[BayNum+1].Config.VacuumPump,
																		gBayInterface[BayNum+1].Config.FumesExtractor,
																		gBayInterface[BayNum+1].Config.OnTheFly,
																		gBayInterface[BayNum+1].Config.Bool4,
																		gBayInterface[BayNum+1].Config.Bool5,
																		gBayInterface[BayNum+1].Config.Bool6,
																		gBayInterface[BayNum+1].Config.Bool7);

		HandlingToMacro[BayNum+1].CommandC.BayCmd				:= PackBit(gBayInterface[BayNum+1].Cmd.EnableRephase,
																		gBayInterface[BayNum+1].Cmd.PrepareForEngage,
																		gBayInterface[BayNum+1].Cmd.EnableStop,
																		gBayInterface[BayNum+1].Cmd.JogCmd,
																		gBayInterface[BayNum+1].Cmd.Bool4,
																		gBayInterface[BayNum+1].Cmd.Bool5,
																		gBayInterface[BayNum+1].Cmd.Bool6,
																		gBayInterface[BayNum+1].Cmd.Bool7);

		HandlingToMacro[BayNum+1].CommandC.GroupType			:= gBayInterface[BayNum+1].Cmd.GroupType;
		
		//Command.FileManager
		HandlingToMacro[BayNum+1].CommandC.FileManager.BoolArray1	:= PackBit(gMM[GROUP1_1+BayNum].Command.FileManager.RecFileCopy,
																			gMM[GROUP1_1+BayNum].Command.FileManager.RecFileDel,
																			gMM[GROUP1_1+BayNum].Command.FileManager.ConfigSave,
																			gMM[GROUP1_1+BayNum].Command.FileManager.RecipeLoad,
																			gMM[GROUP1_1+BayNum].Command.FileManager.RecipeRun,
																			gMM[GROUP1_1+BayNum].Command.FileManager.RecipeEdit,
																			gMM[GROUP1_1+BayNum].Command.FileManager.RecipeSave,
																			gMM[GROUP1_1+BayNum].Command.FileManager.RecipeDefault);
	
		HandlingToMacro[BayNum+1].CommandC.FileManager.BoolArray2;
		HandlingToMacro[BayNum+1].CommandC.FileManager.BoolArray3;
		
		HandlingToMacro[BayNum+1].CommandC.FileManager.CopyDst		:= gMM[GROUP1_1+BayNum].Command.FileManager.CopyDst;
		HandlingToMacro[BayNum+1].CommandC.FileManager.CopySrc		:= gMM[GROUP1_1+BayNum].Command.FileManager.CopySrc;
		HandlingToMacro[BayNum+1].CommandC.FileManager.DelNum		:= gMM[GROUP1_1+BayNum].Command.FileManager.DelNum;
		HandlingToMacro[BayNum+1].CommandC.FileManager.ReadNum		:= gMM[GROUP1_1+BayNum].Command.FileManager.ReadNum;
		HandlingToMacro[BayNum+1].CommandC.FileManager.Name			:= gMM[GROUP1_1+BayNum].Command.FileManager.Name;
		HandlingToMacro[BayNum+1].CommandC.FileManager.Spare0;

		//////////////////////////////////////////////////////////////////////////////////////////////
		//
		// Unpack data from first macromodule on group
		//
		gMM[GROUP1_1+BayNum].Panel								:= MacroToHandling[BayNum+1].Group1Bool.0;
		gMM[GROUP1_1+BayNum].Presence							:= MacroToHandling[BayNum+1].Group1Bool.1;
		
		//Status
		gMM[GROUP1_1+BayNum].Status.UnitModeRequested			:= MacroToHandling[BayNum+1].Status1.BoolArray.0;
		gMM[GROUP1_1+BayNum].Status.UnitModeChangeInProcess		:= MacroToHandling[BayNum+1].Status1.BoolArray.1;
		gMM[GROUP1_1+BayNum].Status.StateChangeInProcess		:= MacroToHandling[BayNum+1].Status1.BoolArray.2;
		gMM[GROUP1_1+BayNum].Status.InitDone					:= MacroToHandling[BayNum+1].Status1.BoolArray.3;
		
		gMM[GROUP1_1+BayNum].Status.UnitModeCurrent				:= MacroToHandling[BayNum+1].Status1.UnitModeCurrent;
		gMM[GROUP1_1+BayNum].Status.StateCurrent				:= MacroToHandling[BayNum+1].Status1.StateCurrent;
		gMM[GROUP1_1+BayNum].Status.StateRequested				:= MacroToHandling[BayNum+1].Status1.StateRequested;
		gMM[GROUP1_1+BayNum].Status.MachSpeed					:= MacroToHandling[BayNum+1].Status1.MachSpeed;
		gMM[GROUP1_1+BayNum].Status.CurMachSpeed				:= MacroToHandling[BayNum+1].Status1.CurMachSpeed;
		
		gMM[GROUP1_1+BayNum].Status.RemoteInterface.ServiceSpeed		:= MacroToHandling[BayNum+1].Status1.ServiceSpeed;
	
		gMM[GROUP1_1+BayNum].Status.RemoteInterface.ServiceSpeedReq		:= MacroToHandling[BayNum+1].Status1.InterfaceBool1.0;
		gMM[GROUP1_1+BayNum].Status.RemoteInterface.Door				:= MacroToHandling[BayNum+1].Status1.InterfaceBool1.1;
		gMM[GROUP1_1+BayNum].Status.RemoteInterface.Emergency			:= MacroToHandling[BayNum+1].Status1.InterfaceBool1.2;
		gMM[GROUP1_1+BayNum].Status.RemoteInterface.Force				:= MacroToHandling[BayNum+1].Status1.InterfaceBool1.3;
		gMM[GROUP1_1+BayNum].Status.RemoteInterface.AtHome				:= MacroToHandling[BayNum+1].Status1.InterfaceBool1.4;
		gMM[GROUP1_1+BayNum].Status.RemoteInterface.AtRecipe			:= MacroToHandling[BayNum+1].Status1.InterfaceBool1.5;
		gMM[GROUP1_1+BayNum].Status.RemoteInterface.ProcessOk			:= MacroToHandling[BayNum+1].Status1.InterfaceBool1.6;
		gMM[GROUP1_1+BayNum].Status.RemoteInterface.OperatorPresence	:= MacroToHandling[BayNum+1].Status1.InterfaceBool1.7;
		
		gMM[GROUP1_1+BayNum].Status.RemoteInterface.MacroType			:= BYTE_TO_USINT(SHR((MacroToHandling[BayNum+1].Group1Bool AND MacroTypeBitMask), 2));
		
		
		//Calculate cumulative state bit
		gMM[GROUP1_1+BayNum].Status.GroupHold		:= gMM[GROUP1_1+BayNum].Status.StateCurrent = HOLDING OR
														gMM[GROUP1_1+BayNum].Status.StateCurrent = HELD OR
														gMM[GROUP1_1+BayNum].Status.StateCurrent = UNHOLDING;
										
		gMM[GROUP1_1+BayNum].Status.GroupSuspend	:= gMM[GROUP1_1+BayNum].Status.StateCurrent = SUSPENDING OR
														gMM[GROUP1_1+BayNum].Status.StateCurrent = SUSPENDED OR
														gMM[GROUP1_1+BayNum].Status.StateCurrent = UNSUSPENDING;

		gMM[GROUP1_1+BayNum].Status.GroupExecute	:= gMM[GROUP1_1+BayNum].Status.StateCurrent = EXECUTE OR
														gMM[GROUP1_1+BayNum].Status.StateCurrent = SUSPENDING OR
														gMM[GROUP1_1+BayNum].Status.StateCurrent = SUSPENDED OR
														gMM[GROUP1_1+BayNum].Status.StateCurrent = UNSUSPENDING OR
														gMM[GROUP1_1+BayNum].Status.StateCurrent = HOLDING OR
														gMM[GROUP1_1+BayNum].Status.StateCurrent = HELD OR
														gMM[GROUP1_1+BayNum].Status.StateCurrent = UNHOLDING;
		
		gMM[GROUP1_1+BayNum].Status.GroupStop		:= gMM[GROUP1_1+BayNum].Status.GroupExecute OR
														gMM[GROUP1_1+BayNum].Status.StateCurrent = IDLE OR
														gMM[GROUP1_1+BayNum].Status.StateCurrent = STARTING OR
														gMM[GROUP1_1+BayNum].Status.StateCurrent = COMPLETE OR
														gMM[GROUP1_1+BayNum].Status.StateCurrent = COMPLETING OR
														gMM[GROUP1_1+BayNum].Status.StateCurrent = RESETTING;
		
		gMM[GROUP1_1+BayNum].Status.GroupAbort		:= gMM[GROUP1_1+BayNum].Status.GroupStop OR
														gMM[GROUP1_1+BayNum].Status.StateCurrent = STOPPED OR
														gMM[GROUP1_1+BayNum].Status.StateCurrent = STOPPING OR
														gMM[GROUP1_1+BayNum].Status.StateCurrent = CLEARING;

		//Admin
		gMM[GROUP1_1+BayNum].Admin.StopReason.ID			:= MacroToHandling[BayNum+1].Admin1.StopReasonID;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.Abort			:= MacroToHandling[BayNum+1].Admin1.TotalAlarmBoolArray1.0;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.Stop			:= MacroToHandling[BayNum+1].Admin1.TotalAlarmBoolArray1.1;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.Hold			:= MacroToHandling[BayNum+1].Admin1.TotalAlarmBoolArray1.2;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.Suspend		:= MacroToHandling[BayNum+1].Admin1.TotalAlarmBoolArray1.3;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.QuickRamp		:= MacroToHandling[BayNum+1].Admin1.TotalAlarmBoolArray1.4;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.Blue			:= MacroToHandling[BayNum+1].Admin1.TotalAlarmBoolArray1.7;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.Sound			:= MacroToHandling[BayNum+1].Admin1.TotalAlarmBoolArray2.1;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.AtLeast		:= MacroToHandling[BayNum+1].Admin1.TotalAlarmBoolArray2.2;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.CloseGate		:= MacroToHandling[BayNum+1].Admin1.TotalAlarmBoolArray2.3;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.NewBlue		:= MacroToHandling[BayNum+1].Admin1.TotalAlarmBoolArray2.4;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.NoMaterial	:= MacroToHandling[BayNum+1].Admin1.TotalAlarmBoolArray2.5;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.LowMaterial	:= MacroToHandling[BayNum+1].Admin1.TotalAlarmBoolArray2.6;
		
		//Group interface
		gBayInterface[BayNum+1].Status1.Reject	 			:= MacroToHandling[BayNum+1].Status1.BayStatus.0;
		gBayInterface[BayNum+1].Status1.Bool1				:= MacroToHandling[BayNum+1].Status1.BayStatus.1;
		gBayInterface[BayNum+1].Status1.Bool2				:= MacroToHandling[BayNum+1].Status1.BayStatus.2;
		gBayInterface[BayNum+1].Status1.Bool3				:= MacroToHandling[BayNum+1].Status1.BayStatus.3;
		gBayInterface[BayNum+1].Status1.Bool4				:= MacroToHandling[BayNum+1].Status1.BayStatus.4;
		gBayInterface[BayNum+1].Status1.Bool5				:= MacroToHandling[BayNum+1].Status1.BayStatus.5;
		gBayInterface[BayNum+1].Status1.Bool6				:= MacroToHandling[BayNum+1].Status1.BayStatus.6;
		gBayInterface[BayNum+1].Status1.Bool7				:= MacroToHandling[BayNum+1].Status1.BayStatus.7;
		
		gBayInterface[BayNum+1].Status1.RejectReason		:= MacroToHandling[BayNum+1].Status1.RejectReason;
		gBayInterface[BayNum+1].Status1.OffCenter			:= MacroToHandling[BayNum+1].Status1.OffCenter;
		
		//////////////////////////////////////////////////////////////////////////////////////////////
		//
		// Unpack data from second macromodule on group
		//
		gMM[GROUP1_2+BayNum].Panel									:= MacroToHandling[BayNum+1].Group2Bool.0;
		gMM[GROUP1_2+BayNum].Presence								:= MacroToHandling[BayNum+1].Group2Bool.1;
		
		//Status
		gMM[GROUP1_2+BayNum].Status.UnitModeRequested				:= MacroToHandling[BayNum+1].Status2.BoolArray.0;
		gMM[GROUP1_2+BayNum].Status.UnitModeChangeInProcess			:= MacroToHandling[BayNum+1].Status2.BoolArray.1;
		gMM[GROUP1_2+BayNum].Status.StateChangeInProcess			:= MacroToHandling[BayNum+1].Status2.BoolArray.2;
		gMM[GROUP1_2+BayNum].Status.InitDone						:= MacroToHandling[BayNum+1].Status2.BoolArray.3;
		
		gMM[GROUP1_2+BayNum].Status.UnitModeCurrent					:= MacroToHandling[BayNum+1].Status2.UnitModeCurrent;
		gMM[GROUP1_2+BayNum].Status.StateCurrent					:= MacroToHandling[BayNum+1].Status2.StateCurrent;
		gMM[GROUP1_2+BayNum].Status.StateRequested					:= MacroToHandling[BayNum+1].Status2.StateRequested;
		gMM[GROUP1_2+BayNum].Status.MachSpeed						:= MacroToHandling[BayNum+1].Status2.MachSpeed;
		gMM[GROUP1_2+BayNum].Status.CurMachSpeed					:= MacroToHandling[BayNum+1].Status2.CurMachSpeed;
		
		gMM[GROUP1_2+BayNum].Status.RemoteInterface.ServiceSpeed		:= MacroToHandling[BayNum+1].Status2.ServiceSpeed;
	
		gMM[GROUP1_2+BayNum].Status.RemoteInterface.ServiceSpeedReq		:= MacroToHandling[BayNum+1].Status2.InterfaceBool1.0;
		gMM[GROUP1_2+BayNum].Status.RemoteInterface.Door				:= MacroToHandling[BayNum+1].Status2.InterfaceBool1.1;
		gMM[GROUP1_2+BayNum].Status.RemoteInterface.Emergency			:= MacroToHandling[BayNum+1].Status2.InterfaceBool1.2;
		gMM[GROUP1_2+BayNum].Status.RemoteInterface.Force				:= MacroToHandling[BayNum+1].Status2.InterfaceBool1.3;
		gMM[GROUP1_2+BayNum].Status.RemoteInterface.AtHome				:= MacroToHandling[BayNum+1].Status2.InterfaceBool1.4;
		gMM[GROUP1_2+BayNum].Status.RemoteInterface.AtRecipe			:= MacroToHandling[BayNum+1].Status2.InterfaceBool1.5;
		gMM[GROUP1_2+BayNum].Status.RemoteInterface.ProcessOk			:= MacroToHandling[BayNum+1].Status2.InterfaceBool1.6;
		gMM[GROUP1_2+BayNum].Status.RemoteInterface.OperatorPresence	:= MacroToHandling[BayNum+1].Status2.InterfaceBool1.7;
		
		gMM[GROUP1_2+BayNum].Status.RemoteInterface.MacroType			:= BYTE_TO_USINT(SHR((MacroToHandling[BayNum+1].Group2Bool AND MacroTypeBitMask), 2));

		
		//Calculate cumulative state bit
		gMM[GROUP1_2+BayNum].Status.GroupHold		:= gMM[GROUP1_2+BayNum].Status.StateCurrent = HOLDING OR
														gMM[GROUP1_2+BayNum].Status.StateCurrent = HELD OR
														gMM[GROUP1_2+BayNum].Status.StateCurrent = UNHOLDING;
										
		gMM[GROUP1_2+BayNum].Status.GroupSuspend	:= gMM[GROUP1_2+BayNum].Status.StateCurrent = SUSPENDING OR
														gMM[GROUP1_2+BayNum].Status.StateCurrent = SUSPENDED OR
														gMM[GROUP1_2+BayNum].Status.StateCurrent = UNSUSPENDING;

		gMM[GROUP1_2+BayNum].Status.GroupExecute	:= gMM[GROUP1_2+BayNum].Status.StateCurrent = EXECUTE OR
														gMM[GROUP1_2+BayNum].Status.StateCurrent = SUSPENDING OR
														gMM[GROUP1_2+BayNum].Status.StateCurrent = SUSPENDED OR
														gMM[GROUP1_2+BayNum].Status.StateCurrent = UNSUSPENDING OR
														gMM[GROUP1_2+BayNum].Status.StateCurrent = HOLDING OR
														gMM[GROUP1_2+BayNum].Status.StateCurrent = HELD OR
														gMM[GROUP1_2+BayNum].Status.StateCurrent = UNHOLDING;
		
		gMM[GROUP1_2+BayNum].Status.GroupStop		:= gMM[GROUP1_2+BayNum].Status.GroupExecute OR
														gMM[GROUP1_2+BayNum].Status.StateCurrent = IDLE OR
														gMM[GROUP1_2+BayNum].Status.StateCurrent = STARTING OR
														gMM[GROUP1_2+BayNum].Status.StateCurrent = COMPLETE OR
														gMM[GROUP1_2+BayNum].Status.StateCurrent = COMPLETING OR
														gMM[GROUP1_2+BayNum].Status.StateCurrent = RESETTING;
		
		gMM[GROUP1_2+BayNum].Status.GroupAbort		:= gMM[GROUP1_2+BayNum].Status.GroupStop OR
														gMM[GROUP1_2+BayNum].Status.StateCurrent = STOPPED OR
														gMM[GROUP1_2+BayNum].Status.StateCurrent = STOPPING OR
														gMM[GROUP1_2+BayNum].Status.StateCurrent = CLEARING;
		
		//Admin
		gMM[GROUP1_2+BayNum].Admin.StopReason.ID			:= MacroToHandling[BayNum+1].Admin2.StopReasonID;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.Abort			:= MacroToHandling[BayNum+1].Admin2.TotalAlarmBoolArray1.0;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.Stop			:= MacroToHandling[BayNum+1].Admin2.TotalAlarmBoolArray1.1;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.Hold			:= MacroToHandling[BayNum+1].Admin2.TotalAlarmBoolArray1.2;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.Suspend		:= MacroToHandling[BayNum+1].Admin2.TotalAlarmBoolArray1.3;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.QuickRamp		:= MacroToHandling[BayNum+1].Admin2.TotalAlarmBoolArray1.4;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.Blue			:= MacroToHandling[BayNum+1].Admin2.TotalAlarmBoolArray1.7;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.Sound			:= MacroToHandling[BayNum+1].Admin2.TotalAlarmBoolArray2.1;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.AtLeast		:= MacroToHandling[BayNum+1].Admin2.TotalAlarmBoolArray2.2;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.CloseGate		:= MacroToHandling[BayNum+1].Admin2.TotalAlarmBoolArray2.3;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.NewBlue		:= MacroToHandling[BayNum+1].Admin2.TotalAlarmBoolArray2.4;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.NoMaterial	:= MacroToHandling[BayNum+1].Admin2.TotalAlarmBoolArray2.5;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.LowMaterial	:= MacroToHandling[BayNum+1].Admin2.TotalAlarmBoolArray2.6;
		
		//Group interface
		gBayInterface[BayNum+1].Status2.Reject	 			:= MacroToHandling[BayNum+1].Status2.BayStatus.0;
		gBayInterface[BayNum+1].Status2.Bool1				:= MacroToHandling[BayNum+1].Status2.BayStatus.1;
		gBayInterface[BayNum+1].Status2.Bool2				:= MacroToHandling[BayNum+1].Status2.BayStatus.2;
		gBayInterface[BayNum+1].Status2.Bool3				:= MacroToHandling[BayNum+1].Status2.BayStatus.3;
		gBayInterface[BayNum+1].Status2.Bool4				:= MacroToHandling[BayNum+1].Status2.BayStatus.4;
		gBayInterface[BayNum+1].Status2.Bool5				:= MacroToHandling[BayNum+1].Status2.BayStatus.5;
		gBayInterface[BayNum+1].Status2.Bool6				:= MacroToHandling[BayNum+1].Status2.BayStatus.6;
		gBayInterface[BayNum+1].Status2.Bool7				:= MacroToHandling[BayNum+1].Status2.BayStatus.7;
		
		gBayInterface[BayNum+1].Status2.RejectReason		:= MacroToHandling[BayNum+1].Status2.RejectReason;
		gBayInterface[BayNum+1].Status2.OffCenter			:= MacroToHandling[BayNum+1].Status2.OffCenter;
		
		//////////////////////////////////////////////////////////////////////////////////////////////
		//
		// Unpack data from common to both macromodules on group
		//
		BayUnlockReq[GROUP1_1+BayNum] 						:= MacroToHandling[BayNum+1].BayBool.0;
		
		//Status.FileManager
		gMM[GROUP1_1+BayNum].Status.FileManager.CommandDone			:= MacroToHandling[BayNum+1].StatusC.FileManager.BoolArray.0;
		gMM[GROUP1_1+BayNum].Status.FileManager.CommandBusy			:= MacroToHandling[BayNum+1].StatusC.FileManager.BoolArray.1;
		gMM[GROUP1_1+BayNum].Status.FileManager.CommandError		:= MacroToHandling[BayNum+1].StatusC.FileManager.BoolArray.2;
		gMM[GROUP1_1+BayNum].Status.FileManager.InitDone			:= MacroToHandling[BayNum+1].StatusC.FileManager.BoolArray.3;
	
		gMM[GROUP1_1+BayNum].Status.FileManager.RecInUse			:= MacroToHandling[BayNum+1].StatusC.FileManager.RecInUse;
		gMM[GROUP1_1+BayNum].Status.FileManager.RecInEdit			:= MacroToHandling[BayNum+1].StatusC.FileManager.RecInEdit;
		gMM[GROUP1_1+BayNum].Status.FileManager.ErrorCode			:= MacroToHandling[BayNum+1].StatusC.FileManager.ErrorCode;
		
		//////////////////////////////////////////////////////////////////////////////////////////////
		//
		// Custom interface
		//
		IF gMM[GROUP1_1+BayNum].Status.RemoteInterface.MacroType = MACRO_TYPE_ROLL THEN
			//Send to roll - common
			HandlingToMacro[BayNum+1].CommandC.CustInt			:= gRollInterface[BayNum+1].Cmd.LabelToApply;
			
			//Send to roll - first
			HandlingToMacro[BayNum+1].Command1.CustBool			:= PackBit(gRollInterface[BayNum+1].Cmd.VacPumpOk,
																		gRollInterface[BayNum+1].Cmd.VacPumpOv,
																		gRollInterface[BayNum+1].Cmd.VacPumpTempOutOfRange,
																		gRollInterface[BayNum+1].Cmd.VacPumpSwitchFbk,
																		gRollInterface[BayNum+1].Cmd.FumesExtractorOv,
																		gRollInterface[BayNum+1].Cmd.HeatStart,
																		gRollInterface[BayNum+1].Cmd.ChangeoverCmd,
																		gRollInterface[BayNum+1].Cmd.Bool7);
			
			HandlingToMacro[BayNum+1].Command1.CustInt[0]		:= gRollInterface[BayNum+1].Cmd.VacPumpTemp;
			HandlingToMacro[BayNum+1].Command1.CustInt[1]		:= gRollInterface[BayNum+1].Cmd.Int1;

			HandlingToMacro[BayNum+1].Command1.CustReal[0]		:= gRollInterface[BayNum+1].Cmd.Real0;
			HandlingToMacro[BayNum+1].Command1.CustReal[1]		:= gRollInterface[BayNum+1].Cmd.Real1;

			//Get from roll - first
			gRollInterface[BayNum+1].Status.VacPumpCmd			:= MacroToHandling[BayNum+1].Status1.CustBool.0;
			gRollInterface[BayNum+1].Status.FumesExtractorCmd	:= MacroToHandling[BayNum+1].Status1.CustBool.1;
			gRollInterface[BayNum+1].Status.Bool2				:= MacroToHandling[BayNum+1].Status1.CustBool.2;
			gRollInterface[BayNum+1].Status.Bool3				:= MacroToHandling[BayNum+1].Status1.CustBool.3;
			gRollInterface[BayNum+1].Status.ReadyForChangeA		:= MacroToHandling[BayNum+1].Status1.CustBool.4;
			gRollInterface[BayNum+1].Status.ReadyForChangeB		:= MacroToHandling[BayNum+1].Status1.CustBool.5;
			gRollInterface[BayNum+1].Status.ChangeoverDone		:= MacroToHandling[BayNum+1].Status1.CustBool.6;
			gRollInterface[BayNum+1].Status.FlagMode			:= MacroToHandling[BayNum+1].Status1.CustBool.7;
			
			gRollInterface[BayNum+1].Status.CarouselAngle		:= MacroToHandling[BayNum+1].Status1.CustInt;
		
		ELSIF gMM[GROUP1_1+BayNum].Status.RemoteInterface.MacroType = MACRO_TYPE_PSL THEN
			//Send to PSL - common
			HandlingToMacro[BayNum+1].CommandC.CustInt			:= gPSLInterface[BayNum+1].Cmd.ExternalPitch;
			
			//Send to PSL - first
			HandlingToMacro[BayNum+1].Command1.CustBool			:= PackBit(gPSLInterface[BayNum+1].Cmd.Bool0,
																		gPSLInterface[BayNum+1].Cmd.Bool1,
																		gPSLInterface[BayNum+1].Cmd.Bool2,
																		gPSLInterface[BayNum+1].Cmd.Bool3,
																		gPSLInterface[BayNum+1].Cmd.Bool4,
																		gPSLInterface[BayNum+1].Cmd.Bool5,
																		gPSLInterface[BayNum+1].Cmd.Bool6,
																		gPSLInterface[BayNum+1].Cmd.Bool7);
			
			HandlingToMacro[BayNum+1].Command1.CustInt[0]		:= gPSLInterface[BayNum+1].Cmd.Int0;
			HandlingToMacro[BayNum+1].Command1.CustInt[1]		:= gPSLInterface[BayNum+1].Cmd.Int1;

			HandlingToMacro[BayNum+1].Command1.CustReal[0]		:= gPSLInterface[BayNum+1].Cmd.Real0;
			HandlingToMacro[BayNum+1].Command1.CustReal[1]		:= gPSLInterface[BayNum+1].Cmd.Real1;
			
			//Get from PSL - first
			gPSLInterface[BayNum+1].Status.Bool0				:= MacroToHandling[BayNum+1].Status1.CustBool.0;
			gPSLInterface[BayNum+1].Status.Bool1				:= MacroToHandling[BayNum+1].Status1.CustBool.1;
			gPSLInterface[BayNum+1].Status.Bool2				:= MacroToHandling[BayNum+1].Status1.CustBool.2;
			gPSLInterface[BayNum+1].Status.Bool3				:= MacroToHandling[BayNum+1].Status1.CustBool.3;
			gPSLInterface[BayNum+1].Status.Bool4				:= MacroToHandling[BayNum+1].Status1.CustBool.4;
			gPSLInterface[BayNum+1].Status.Bool5				:= MacroToHandling[BayNum+1].Status1.CustBool.5;
			gPSLInterface[BayNum+1].Status.Bool6				:= MacroToHandling[BayNum+1].Status1.CustBool.6;
			gPSLInterface[BayNum+1].Status.Bool7				:= MacroToHandling[BayNum+1].Status1.CustBool.7;
			
			IF FALSE THEN
			//Send to PSL - second
			HandlingToMacro[BayNum+1].Command2.CustBool			:= PackBit(gPSLInterface[BayNum+1].Cmd.Bool0,
																		gPSLInterface[BayNum+1].Cmd.Bool1,
																		gPSLInterface[BayNum+1].Cmd.Bool2,
																		gPSLInterface[BayNum+1].Cmd.Bool3,
																		gPSLInterface[BayNum+1].Cmd.Bool4,
																		gPSLInterface[BayNum+1].Cmd.Bool5,
																		gPSLInterface[BayNum+1].Cmd.Bool6,
																		gPSLInterface[BayNum+1].Cmd.Bool7);
			
			HandlingToMacro[BayNum+1].Command2.CustInt[0]		:= gPSLInterface[BayNum+1].Cmd.Int0;
			HandlingToMacro[BayNum+1].Command2.CustInt[1]		:= gPSLInterface[BayNum+1].Cmd.Int1;

			HandlingToMacro[BayNum+1].Command2.CustReal[0]		:= gPSLInterface[BayNum+1].Cmd.Real0;
			HandlingToMacro[BayNum+1].Command2.CustReal[1]		:= gPSLInterface[BayNum+1].Cmd.Real1;
			
			//Get from PSL - second
			gPSLInterface[BayNum+1].Status.Bool0				:= MacroToHandling[BayNum+1].Status2.CustBool.0;
			gPSLInterface[BayNum+1].Status.Bool1				:= MacroToHandling[BayNum+1].Status2.CustBool.1;
			gPSLInterface[BayNum+1].Status.Bool2				:= MacroToHandling[BayNum+1].Status2.CustBool.2;
			gPSLInterface[BayNum+1].Status.Bool3				:= MacroToHandling[BayNum+1].Status2.CustBool.3;
			gPSLInterface[BayNum+1].Status.Bool4				:= MacroToHandling[BayNum+1].Status2.CustBool.4;
			gPSLInterface[BayNum+1].Status.Bool5				:= MacroToHandling[BayNum+1].Status2.CustBool.5;
			gPSLInterface[BayNum+1].Status.Bool6				:= MacroToHandling[BayNum+1].Status2.CustBool.6;
			gPSLInterface[BayNum+1].Status.Bool7				:= MacroToHandling[BayNum+1].Status2.CustBool.7;
			END_IF
			
		ELSIF gMM[GROUP1_1+BayNum].Status.RemoteInterface.MacroType = MACRO_TYPE_COLDGLUE THEN
			//Send to cold glue - common
			HandlingToMacro[BayNum+1].CommandC.CustInt			:= gCGInterface[BayNum+1].Cmd.Uint0;
			
			//Send to cold glue - first
			HandlingToMacro[BayNum+1].Command1.CustBool			:= PackBit(gCGInterface[BayNum+1].Cmd.Bool0,
																		gCGInterface[BayNum+1].Cmd.Bool1,
																		gCGInterface[BayNum+1].Cmd.Bool2,
																		gCGInterface[BayNum+1].Cmd.Bool3,
																		gCGInterface[BayNum+1].Cmd.Bool4,
																		gCGInterface[BayNum+1].Cmd.Bool5,
																		gCGInterface[BayNum+1].Cmd.Bool6,
																		gCGInterface[BayNum+1].Cmd.Bool7);
			
			HandlingToMacro[BayNum+1].Command1.CustInt[0]		:= gCGInterface[BayNum+1].Cmd.Int0;
			HandlingToMacro[BayNum+1].Command1.CustInt[1]		:= gCGInterface[BayNum+1].Cmd.Int1;

			HandlingToMacro[BayNum+1].Command1.CustReal[0]		:= gCGInterface[BayNum+1].Cmd.Real0;
			HandlingToMacro[BayNum+1].Command1.CustReal[1]		:= gCGInterface[BayNum+1].Cmd.Real1;

			//Get from cold glue - first
			gCGInterface[BayNum+1].Status.Bool0					:= MacroToHandling[BayNum+1].Status1.CustBool.0;
			gCGInterface[BayNum+1].Status.Bool1					:= MacroToHandling[BayNum+1].Status1.CustBool.1;
			gCGInterface[BayNum+1].Status.Bool2					:= MacroToHandling[BayNum+1].Status1.CustBool.2;
			gCGInterface[BayNum+1].Status.Bool3					:= MacroToHandling[BayNum+1].Status1.CustBool.3;
			gCGInterface[BayNum+1].Status.Bool4					:= MacroToHandling[BayNum+1].Status1.CustBool.4;
			gCGInterface[BayNum+1].Status.Bool5					:= MacroToHandling[BayNum+1].Status1.CustBool.5;
			gCGInterface[BayNum+1].Status.Bool6					:= MacroToHandling[BayNum+1].Status1.CustBool.6;
			gCGInterface[BayNum+1].Status.Bool7					:= MacroToHandling[BayNum+1].Status1.CustBool.7;
			
		ELSIF gMM[GROUP1_1+BayNum].Status.RemoteInterface.MacroType = MACRO_TYPE_HOTMELT THEN
			//Send to hot melt - common
			HandlingToMacro[BayNum+1].CommandC.CustInt			:= gHotMeltInterface[BayNum+1].Cmd.ExternalPitch;
			
			//Send to hot melt - first
			HandlingToMacro[BayNum+1].Command1.CustBool			:= PackBit(gHotMeltInterface[BayNum+1].Cmd.Bool0,
																		gHotMeltInterface[BayNum+1].Cmd.Bool1,
																		gHotMeltInterface[BayNum+1].Cmd.Bool2,
																		gHotMeltInterface[BayNum+1].Cmd.Bool3,
																		gHotMeltInterface[BayNum+1].Cmd.Bool4,
																		gHotMeltInterface[BayNum+1].Cmd.HeatStart,
																		gHotMeltInterface[BayNum+1].Cmd.Bool6,
																		gHotMeltInterface[BayNum+1].Cmd.Bool7);
			
			HandlingToMacro[BayNum+1].Command1.CustInt[0]		:= gHotMeltInterface[BayNum+1].Cmd.Int0;
			HandlingToMacro[BayNum+1].Command1.CustInt[1]		:= gHotMeltInterface[BayNum+1].Cmd.Int1;

			HandlingToMacro[BayNum+1].Command1.CustReal[0]		:= gHotMeltInterface[BayNum+1].Cmd.Real0;
			HandlingToMacro[BayNum+1].Command1.CustReal[1]		:= gHotMeltInterface[BayNum+1].Cmd.Real1;

			//Get from hot melt - first
			gHotMeltInterface[BayNum+1].Status.Bool0			:= MacroToHandling[BayNum+1].Status1.CustBool.0;
			gHotMeltInterface[BayNum+1].Status.Bool1			:= MacroToHandling[BayNum+1].Status1.CustBool.1;
			gHotMeltInterface[BayNum+1].Status.Bool2			:= MacroToHandling[BayNum+1].Status1.CustBool.2;
			gHotMeltInterface[BayNum+1].Status.Bool3			:= MacroToHandling[BayNum+1].Status1.CustBool.3;
			gHotMeltInterface[BayNum+1].Status.Bool4			:= MacroToHandling[BayNum+1].Status1.CustBool.4;
			gHotMeltInterface[BayNum+1].Status.Bool5			:= MacroToHandling[BayNum+1].Status1.CustBool.5;
			gHotMeltInterface[BayNum+1].Status.Bool6			:= MacroToHandling[BayNum+1].Status1.CustBool.6;
			gHotMeltInterface[BayNum+1].Status.Bool7			:= MacroToHandling[BayNum+1].Status1.CustBool.7;
			
		END_IF
	
	ELSIF gBayConfig[GROUP1_1+BayNum].Peninsula AND (PslPeninsulaModuleOk OR F_PslPeninsulaModuleOk[GROUP1_1+BayNum].Q) THEN
		ACT_MacroXchgPeninsula;
	END_IF
		
END_ACTION
