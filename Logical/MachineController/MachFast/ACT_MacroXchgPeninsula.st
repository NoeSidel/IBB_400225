
ACTION ACT_MacroXchgPeninsula:
	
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
		gMM[GROUP1_1+BayNum].Panel								:= MacroToHandlingPeninsula[BayNum+1].Group1Bool.0;
		gMM[GROUP1_1+BayNum].Presence							:= MacroToHandlingPeninsula[BayNum+1].Group1Bool.1;
		
		//Status
		gMM[GROUP1_1+BayNum].Status.UnitModeRequested			:= MacroToHandlingPeninsula[BayNum+1].Status1.BoolArray.0;
		gMM[GROUP1_1+BayNum].Status.UnitModeChangeInProcess		:= MacroToHandlingPeninsula[BayNum+1].Status1.BoolArray.1;
		gMM[GROUP1_1+BayNum].Status.StateChangeInProcess		:= MacroToHandlingPeninsula[BayNum+1].Status1.BoolArray.2;
		gMM[GROUP1_1+BayNum].Status.InitDone					:= MacroToHandlingPeninsula[BayNum+1].Status1.BoolArray.3;
		
		gMM[GROUP1_1+BayNum].Status.UnitModeCurrent				:= MacroToHandlingPeninsula[BayNum+1].Status1.UnitModeCurrent;
		gMM[GROUP1_1+BayNum].Status.StateCurrent				:= MacroToHandlingPeninsula[BayNum+1].Status1.StateCurrent;
		gMM[GROUP1_1+BayNum].Status.StateRequested				:= MacroToHandlingPeninsula[BayNum+1].Status1.StateRequested;
		gMM[GROUP1_1+BayNum].Status.MachSpeed					:= MacroToHandlingPeninsula[BayNum+1].Status1.MachSpeed;
		gMM[GROUP1_1+BayNum].Status.CurMachSpeed				:= MacroToHandlingPeninsula[BayNum+1].Status1.CurMachSpeed;
		
		gMM[GROUP1_1+BayNum].Status.RemoteInterface.ServiceSpeed		:= MacroToHandlingPeninsula[BayNum+1].Status1.ServiceSpeed;
	
		gMM[GROUP1_1+BayNum].Status.RemoteInterface.ServiceSpeedReq		:= MacroToHandlingPeninsula[BayNum+1].Status1.InterfaceBool1.0;
		gMM[GROUP1_1+BayNum].Status.RemoteInterface.Door				:= MacroToHandlingPeninsula[BayNum+1].Status1.InterfaceBool1.1;
		gMM[GROUP1_1+BayNum].Status.RemoteInterface.Emergency			:= MacroToHandlingPeninsula[BayNum+1].Status1.InterfaceBool1.2;
		gMM[GROUP1_1+BayNum].Status.RemoteInterface.Force				:= MacroToHandlingPeninsula[BayNum+1].Status1.InterfaceBool1.3;
		gMM[GROUP1_1+BayNum].Status.RemoteInterface.AtHome				:= MacroToHandlingPeninsula[BayNum+1].Status1.InterfaceBool1.4;
		gMM[GROUP1_1+BayNum].Status.RemoteInterface.AtRecipe			:= MacroToHandlingPeninsula[BayNum+1].Status1.InterfaceBool1.5;
		gMM[GROUP1_1+BayNum].Status.RemoteInterface.ProcessOk			:= MacroToHandlingPeninsula[BayNum+1].Status1.InterfaceBool1.6;
		
		gMM[GROUP1_1+BayNum].Status.RemoteInterface.MacroType			:= BYTE_TO_USINT(SHR((MacroToHandlingPeninsula[BayNum+1].Group1Bool AND MacroTypeBitMask), 2));
		
		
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
		gMM[GROUP1_1+BayNum].Admin.StopReason.ID			:= MacroToHandlingPeninsula[BayNum+1].Admin1.StopReasonID;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.Abort			:= MacroToHandlingPeninsula[BayNum+1].Admin1.TotalAlarmBoolArray1.0;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.Stop			:= MacroToHandlingPeninsula[BayNum+1].Admin1.TotalAlarmBoolArray1.1;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.Hold			:= MacroToHandlingPeninsula[BayNum+1].Admin1.TotalAlarmBoolArray1.2;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.Suspend		:= MacroToHandlingPeninsula[BayNum+1].Admin1.TotalAlarmBoolArray1.3;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.QuickRamp		:= MacroToHandlingPeninsula[BayNum+1].Admin1.TotalAlarmBoolArray1.4;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.Blue			:= MacroToHandlingPeninsula[BayNum+1].Admin1.TotalAlarmBoolArray1.7;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.Sound			:= MacroToHandlingPeninsula[BayNum+1].Admin1.TotalAlarmBoolArray2.1;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.AtLeast		:= MacroToHandlingPeninsula[BayNum+1].Admin1.TotalAlarmBoolArray2.2;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.CloseGate		:= MacroToHandlingPeninsula[BayNum+1].Admin1.TotalAlarmBoolArray2.3;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.NewBlue		:= MacroToHandlingPeninsula[BayNum+1].Admin1.TotalAlarmBoolArray2.4;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.NoMaterial	:= MacroToHandlingPeninsula[BayNum+1].Admin1.TotalAlarmBoolArray2.5;
		gMM[GROUP1_1+BayNum].Admin.TotalAlarm.LowMaterial	:= MacroToHandlingPeninsula[BayNum+1].Admin1.TotalAlarmBoolArray2.6;
		
		//Group interface
		gBayInterface[BayNum+1].Status1.Reject	 			:= MacroToHandlingPeninsula[BayNum+1].Status1.BayStatus.0;
		gBayInterface[BayNum+1].Status1.Bool1				:= MacroToHandlingPeninsula[BayNum+1].Status1.BayStatus.1;
		gBayInterface[BayNum+1].Status1.Bool2				:= MacroToHandlingPeninsula[BayNum+1].Status1.BayStatus.2;
		gBayInterface[BayNum+1].Status1.Bool3				:= MacroToHandlingPeninsula[BayNum+1].Status1.BayStatus.3;
		gBayInterface[BayNum+1].Status1.Bool4				:= MacroToHandlingPeninsula[BayNum+1].Status1.BayStatus.4;
		gBayInterface[BayNum+1].Status1.Bool5				:= MacroToHandlingPeninsula[BayNum+1].Status1.BayStatus.5;
		gBayInterface[BayNum+1].Status1.Bool6				:= MacroToHandlingPeninsula[BayNum+1].Status1.BayStatus.6;
		gBayInterface[BayNum+1].Status1.Bool7				:= MacroToHandlingPeninsula[BayNum+1].Status1.BayStatus.7;
		
		gBayInterface[BayNum+1].Status1.RejectReason		:= MacroToHandlingPeninsula[BayNum+1].Status1.RejectReason;
		gBayInterface[BayNum+1].Status1.OffCenter			:= MacroToHandlingPeninsula[BayNum+1].Status1.OffCenter;
		
		//////////////////////////////////////////////////////////////////////////////////////////////
		//
		// Unpack data from second macromodule on group
		//
		gMM[GROUP1_2+BayNum].Panel									:= MacroToHandlingPeninsula[BayNum+1].Group2Bool.0;
		gMM[GROUP1_2+BayNum].Presence								:= MacroToHandlingPeninsula[BayNum+1].Group2Bool.1;
		
		//Status
		gMM[GROUP1_2+BayNum].Status.UnitModeRequested				:= MacroToHandlingPeninsula[BayNum+1].Status2.BoolArray.0;
		gMM[GROUP1_2+BayNum].Status.UnitModeChangeInProcess			:= MacroToHandlingPeninsula[BayNum+1].Status2.BoolArray.1;
		gMM[GROUP1_2+BayNum].Status.StateChangeInProcess			:= MacroToHandlingPeninsula[BayNum+1].Status2.BoolArray.2;
		gMM[GROUP1_2+BayNum].Status.InitDone						:= MacroToHandlingPeninsula[BayNum+1].Status2.BoolArray.3;
		
		gMM[GROUP1_2+BayNum].Status.UnitModeCurrent					:= MacroToHandlingPeninsula[BayNum+1].Status2.UnitModeCurrent;
		gMM[GROUP1_2+BayNum].Status.StateCurrent					:= MacroToHandlingPeninsula[BayNum+1].Status2.StateCurrent;
		gMM[GROUP1_2+BayNum].Status.StateRequested					:= MacroToHandlingPeninsula[BayNum+1].Status2.StateRequested;
		gMM[GROUP1_2+BayNum].Status.MachSpeed						:= MacroToHandlingPeninsula[BayNum+1].Status2.MachSpeed;
		gMM[GROUP1_2+BayNum].Status.CurMachSpeed					:= MacroToHandlingPeninsula[BayNum+1].Status2.CurMachSpeed;
		
		gMM[GROUP1_2+BayNum].Status.RemoteInterface.ServiceSpeed	:= MacroToHandlingPeninsula[BayNum+1].Status2.ServiceSpeed;
	
		gMM[GROUP1_2+BayNum].Status.RemoteInterface.ServiceSpeedReq	:= MacroToHandlingPeninsula[BayNum+1].Status2.InterfaceBool1.0;
		gMM[GROUP1_2+BayNum].Status.RemoteInterface.Door			:= MacroToHandlingPeninsula[BayNum+1].Status2.InterfaceBool1.1;
		gMM[GROUP1_2+BayNum].Status.RemoteInterface.Emergency		:= MacroToHandlingPeninsula[BayNum+1].Status2.InterfaceBool1.2;
		gMM[GROUP1_2+BayNum].Status.RemoteInterface.Force			:= MacroToHandlingPeninsula[BayNum+1].Status2.InterfaceBool1.3;
		gMM[GROUP1_2+BayNum].Status.RemoteInterface.AtHome			:= MacroToHandlingPeninsula[BayNum+1].Status2.InterfaceBool1.4;
		gMM[GROUP1_2+BayNum].Status.RemoteInterface.AtRecipe		:= MacroToHandlingPeninsula[BayNum+1].Status2.InterfaceBool1.5;
		gMM[GROUP1_2+BayNum].Status.RemoteInterface.ProcessOk		:= MacroToHandlingPeninsula[BayNum+1].Status2.InterfaceBool1.6;
		
		gMM[GROUP1_2+BayNum].Status.RemoteInterface.MacroType		:= BYTE_TO_USINT(SHR((MacroToHandlingPeninsula[BayNum+1].Group2Bool AND MacroTypeBitMask), 2));

		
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
		gMM[GROUP1_2+BayNum].Admin.StopReason.ID			:= MacroToHandlingPeninsula[BayNum+1].Admin2.StopReasonID;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.Abort			:= MacroToHandlingPeninsula[BayNum+1].Admin2.TotalAlarmBoolArray1.0;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.Stop			:= MacroToHandlingPeninsula[BayNum+1].Admin2.TotalAlarmBoolArray1.1;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.Hold			:= MacroToHandlingPeninsula[BayNum+1].Admin2.TotalAlarmBoolArray1.2;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.Suspend		:= MacroToHandlingPeninsula[BayNum+1].Admin2.TotalAlarmBoolArray1.3;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.QuickRamp		:= MacroToHandlingPeninsula[BayNum+1].Admin2.TotalAlarmBoolArray1.4;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.Blue			:= MacroToHandlingPeninsula[BayNum+1].Admin2.TotalAlarmBoolArray1.7;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.Sound			:= MacroToHandlingPeninsula[BayNum+1].Admin2.TotalAlarmBoolArray2.1;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.AtLeast		:= MacroToHandlingPeninsula[BayNum+1].Admin2.TotalAlarmBoolArray2.2;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.CloseGate		:= MacroToHandlingPeninsula[BayNum+1].Admin2.TotalAlarmBoolArray2.3;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.NewBlue		:= MacroToHandlingPeninsula[BayNum+1].Admin2.TotalAlarmBoolArray2.4;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.NoMaterial	:= MacroToHandlingPeninsula[BayNum+1].Admin2.TotalAlarmBoolArray2.5;
		gMM[GROUP1_2+BayNum].Admin.TotalAlarm.LowMaterial	:= MacroToHandlingPeninsula[BayNum+1].Admin2.TotalAlarmBoolArray2.6;
		
		//Group interface
		gBayInterface[BayNum+1].Status2.Reject	 			:= MacroToHandlingPeninsula[BayNum+1].Status2.BayStatus.0;
		gBayInterface[BayNum+1].Status2.Bool1				:= MacroToHandlingPeninsula[BayNum+1].Status2.BayStatus.1;
		gBayInterface[BayNum+1].Status2.Bool2				:= MacroToHandlingPeninsula[BayNum+1].Status2.BayStatus.2;
		gBayInterface[BayNum+1].Status2.Bool3				:= MacroToHandlingPeninsula[BayNum+1].Status2.BayStatus.3;
		gBayInterface[BayNum+1].Status2.Bool4				:= MacroToHandlingPeninsula[BayNum+1].Status2.BayStatus.4;
		gBayInterface[BayNum+1].Status2.Bool5				:= MacroToHandlingPeninsula[BayNum+1].Status2.BayStatus.5;
		gBayInterface[BayNum+1].Status2.Bool6				:= MacroToHandlingPeninsula[BayNum+1].Status2.BayStatus.6;
		gBayInterface[BayNum+1].Status2.Bool7				:= MacroToHandlingPeninsula[BayNum+1].Status2.BayStatus.7;
		
		gBayInterface[BayNum+1].Status2.RejectReason		:= MacroToHandlingPeninsula[BayNum+1].Status2.RejectReason;
		gBayInterface[BayNum+1].Status2.OffCenter			:= MacroToHandlingPeninsula[BayNum+1].Status2.OffCenter;
		
		//////////////////////////////////////////////////////////////////////////////////////////////
		//
		// Unpack data from common to both macromodules on group
		//
		BayUnlockReq[GROUP1_1+BayNum] 						:= MacroToHandlingPeninsula[BayNum+1].BayBool.0;
		
		//Status.FileManager
		gMM[GROUP1_1+BayNum].Status.FileManager.CommandDone			:= MacroToHandlingPeninsula[BayNum+1].StatusC.FileManager.BoolArray.0;
		gMM[GROUP1_1+BayNum].Status.FileManager.CommandBusy			:= MacroToHandlingPeninsula[BayNum+1].StatusC.FileManager.BoolArray.1;
		gMM[GROUP1_1+BayNum].Status.FileManager.CommandError		:= MacroToHandlingPeninsula[BayNum+1].StatusC.FileManager.BoolArray.2;
		gMM[GROUP1_1+BayNum].Status.FileManager.InitDone			:= MacroToHandlingPeninsula[BayNum+1].StatusC.FileManager.BoolArray.3;
	
		gMM[GROUP1_1+BayNum].Status.FileManager.RecInUse			:= MacroToHandlingPeninsula[BayNum+1].StatusC.FileManager.RecInUse;
		gMM[GROUP1_1+BayNum].Status.FileManager.RecInEdit			:= MacroToHandlingPeninsula[BayNum+1].StatusC.FileManager.RecInEdit;
		gMM[GROUP1_1+BayNum].Status.FileManager.ErrorCode			:= MacroToHandlingPeninsula[BayNum+1].StatusC.FileManager.ErrorCode;
		
		//////////////////////////////////////////////////////////////////////////////////////////////
		//
		// Custom interface
		//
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
		gPSLInterface[BayNum+1].Status.Bool0				:= MacroToHandlingPeninsula[BayNum+1].Status1.CustBool.0;
		gPSLInterface[BayNum+1].Status.Bool1				:= MacroToHandlingPeninsula[BayNum+1].Status1.CustBool.1;
		gPSLInterface[BayNum+1].Status.Bool2				:= MacroToHandlingPeninsula[BayNum+1].Status1.CustBool.2;
		gPSLInterface[BayNum+1].Status.Bool3				:= MacroToHandlingPeninsula[BayNum+1].Status1.CustBool.3;
		gPSLInterface[BayNum+1].Status.Bool4				:= MacroToHandlingPeninsula[BayNum+1].Status1.CustBool.4;
		gPSLInterface[BayNum+1].Status.Bool5				:= MacroToHandlingPeninsula[BayNum+1].Status1.CustBool.5;
		gPSLInterface[BayNum+1].Status.Bool6				:= MacroToHandlingPeninsula[BayNum+1].Status1.CustBool.6;
		gPSLInterface[BayNum+1].Status.Bool7				:= MacroToHandlingPeninsula[BayNum+1].Status1.CustBool.7;
		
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
		gPSLInterface[BayNum+1].Status.Bool0				:= MacroToHandlingPeninsula[BayNum+1].Status2.CustBool.0;
		gPSLInterface[BayNum+1].Status.Bool1				:= MacroToHandlingPeninsula[BayNum+1].Status2.CustBool.1;
		gPSLInterface[BayNum+1].Status.Bool2				:= MacroToHandlingPeninsula[BayNum+1].Status2.CustBool.2;
		gPSLInterface[BayNum+1].Status.Bool3				:= MacroToHandlingPeninsula[BayNum+1].Status2.CustBool.3;
		gPSLInterface[BayNum+1].Status.Bool4				:= MacroToHandlingPeninsula[BayNum+1].Status2.CustBool.4;
		gPSLInterface[BayNum+1].Status.Bool5				:= MacroToHandlingPeninsula[BayNum+1].Status2.CustBool.5;
		gPSLInterface[BayNum+1].Status.Bool6				:= MacroToHandlingPeninsula[BayNum+1].Status2.CustBool.6;
		gPSLInterface[BayNum+1].Status.Bool7				:= MacroToHandlingPeninsula[BayNum+1].Status2.CustBool.7;
		END_IF

END_ACTION
