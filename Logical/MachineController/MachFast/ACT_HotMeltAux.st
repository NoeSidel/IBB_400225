
ACTION ACT_HotMeltAux: 

	F_HotMeltAuxModuleOk.CLK	:= HotMeltAuxModuleOk;
	F_HotMeltAuxModuleOk();
	
	//Clean if hot melt reinforcement is not present
	IF F_HotMeltAuxModuleOk.Q THEN
		brsmemset(ADR(HotMeltAuxToHandling), 0, SIZEOF(HotMeltAuxToHandling));
	END_IF
	
	IF HotMeltAuxModuleOk OR F_HotMeltAuxModuleOk.Q THEN
		//////////////////////////////////////////////////////////////////////////////////////////////
		//
		// Pack data for first macromodule on group
		//

		//Command
		HandlingToHotMeltAux.Command1.BoolArray		:= PackBit(gMM[HOTMELT_AUX].Command.UnitModeChangeRequest,
																	gMM[HOTMELT_AUX].Command.CmdChangeRequest,
																	gMM[HOTMELT_AUX].Enable,
																	FALSE,
																	FALSE,
																	FALSE,
																	FALSE,
																	FALSE);

		HandlingToHotMeltAux.Command1.UnitMode			:= gMM[HOTMELT_AUX].Command.UnitMode;
		HandlingToHotMeltAux.Command1.CntrlCmd			:= gMM[HOTMELT_AUX].Command.CntrlCmd;
		
		HandlingToHotMeltAux.Command1.InterfaceBool1	:= PackBit(gMM[HOTMELT_AUX].Command.RemoteInterface.PneumaticOk,
																	gMM[HOTMELT_AUX].Command.RemoteInterface.BatteryMode,
																	gMM[HOTMELT_AUX].Command.RemoteInterface.RestartMacro,
																	gMM[HOTMELT_AUX].Command.RemoteInterface.GoToHome,
																	gMM[HOTMELT_AUX].Command.RemoteInterface.GoToRecipe,
																	gMM[HOTMELT_AUX].Command.RemoteInterface.Reset,
																	gMM[HOTMELT_AUX].Command.RemoteInterface.ResetSafety,
																	gMM[HOTMELT_AUX].Command.RemoteInterface.StartProcess);	
		
		HandlingToHotMeltAux.Command1.InterfaceBool2	:= PackBit(gMM[HOTMELT_AUX].Command.RemoteInterface.StopProcess,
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
		HandlingToHotMeltAux.CommandC.Bool1				:= PackBit(gHotMeltAuxUnlockReq,
																		gStepCam,
																		FALSE,
																		FALSE,
																		FALSE,
																		FALSE,
																		FALSE,
																		FALSE);
		
		//Admin
		HandlingToHotMeltAux.Admin.MachDesignSpeed		:= gMM[HOTMELT_AUX].Admin.MachDesignSpeed;
	
		//Group interface
		HandlingToHotMeltAux.CommandC.ShiftOffset		:= gBayHotMeltAuxInterface.Config.ShiftOffset;
		HandlingToHotMeltAux.CommandC.AngPos			:= gBayHotMeltAuxInterface.Config.AngPos;
		
		HandlingToHotMeltAux.CommandC.BayConfig			:= PackBit(gBayHotMeltAuxInterface.Config.Flexible,
																	gBayHotMeltAuxInterface.Config.VacuumPump,
																	gBayHotMeltAuxInterface.Config.FumesExtractor,
																	gBayHotMeltAuxInterface.Config.OnTheFly,
																	gBayHotMeltAuxInterface.Config.Bool4,
																	gBayHotMeltAuxInterface.Config.Bool5,
																	gBayHotMeltAuxInterface.Config.Bool6,
																	gBayHotMeltAuxInterface.Config.Bool7);

		HandlingToHotMeltAux.CommandC.BayCmd			:= PackBit(gBayHotMeltAuxInterface.Cmd.EnableRephase,
																	gBayHotMeltAuxInterface.Cmd.PrepareForEngage,
																	gBayHotMeltAuxInterface.Cmd.EnableStop,
																	gBayHotMeltAuxInterface.Cmd.JogCmd,
																	gBayHotMeltAuxInterface.Cmd.Bool4,
																	gBayHotMeltAuxInterface.Cmd.Bool5,
																	gBayHotMeltAuxInterface.Cmd.Bool6,
																	gBayHotMeltAuxInterface.Cmd.Bool7);

		HandlingToHotMeltAux.CommandC.GroupType			:= gBayHotMeltAuxInterface.Cmd.GroupType;
		
		//Command.FileManager
		HandlingToHotMeltAux.CommandC.FileManager.BoolArray1	:= PackBit(gMM[HOTMELT_AUX].Command.FileManager.RecFileCopy,
																			gMM[HOTMELT_AUX].Command.FileManager.RecFileDel,
																			gMM[HOTMELT_AUX].Command.FileManager.ConfigSave,
																			gMM[HOTMELT_AUX].Command.FileManager.RecipeLoad,
																			gMM[HOTMELT_AUX].Command.FileManager.RecipeRun,
																			gMM[HOTMELT_AUX].Command.FileManager.RecipeEdit,
																			gMM[HOTMELT_AUX].Command.FileManager.RecipeSave,
																			gMM[HOTMELT_AUX].Command.FileManager.RecipeDefault);
	
		HandlingToHotMeltAux.CommandC.FileManager.BoolArray2;
		HandlingToHotMeltAux.CommandC.FileManager.BoolArray3;
		
		HandlingToHotMeltAux.CommandC.FileManager.CopyDst			:= gMM[HOTMELT_AUX].Command.FileManager.CopyDst;
		HandlingToHotMeltAux.CommandC.FileManager.CopySrc			:= gMM[HOTMELT_AUX].Command.FileManager.CopySrc;
		HandlingToHotMeltAux.CommandC.FileManager.DelNum			:= gMM[HOTMELT_AUX].Command.FileManager.DelNum;
		HandlingToHotMeltAux.CommandC.FileManager.ReadNum			:= gMM[HOTMELT_AUX].Command.FileManager.ReadNum;
		HandlingToHotMeltAux.CommandC.FileManager.Name				:= gMM[HOTMELT_AUX].Command.FileManager.Name;
		HandlingToHotMeltAux.CommandC.FileManager.Spare0;

		//////////////////////////////////////////////////////////////////////////////////////////////
		//
		// Unpack data from first macromodule on group
		//
		gMM[HOTMELT_AUX].Panel										:= HotMeltAuxToHandling.Group1Bool.0;
		gMM[HOTMELT_AUX].Presence									:= HotMeltAuxToHandling.Group1Bool.1;
		
		//Status
		gMM[HOTMELT_AUX].Status.UnitModeRequested					:= HotMeltAuxToHandling.Status1.BoolArray.0;
		gMM[HOTMELT_AUX].Status.UnitModeChangeInProcess				:= HotMeltAuxToHandling.Status1.BoolArray.1;
		gMM[HOTMELT_AUX].Status.StateChangeInProcess				:= HotMeltAuxToHandling.Status1.BoolArray.2;
		gMM[HOTMELT_AUX].Status.InitDone							:= HotMeltAuxToHandling.Status1.BoolArray.3;
		
		gMM[HOTMELT_AUX].Status.UnitModeCurrent						:= HotMeltAuxToHandling.Status1.UnitModeCurrent;
		gMM[HOTMELT_AUX].Status.StateCurrent						:= HotMeltAuxToHandling.Status1.StateCurrent;
		gMM[HOTMELT_AUX].Status.StateRequested						:= HotMeltAuxToHandling.Status1.StateRequested;
		gMM[HOTMELT_AUX].Status.MachSpeed							:= HotMeltAuxToHandling.Status1.MachSpeed;
		gMM[HOTMELT_AUX].Status.CurMachSpeed						:= HotMeltAuxToHandling.Status1.CurMachSpeed;
		
		gMM[HOTMELT_AUX].Status.RemoteInterface.ServiceSpeed		:= HotMeltAuxToHandling.Status1.ServiceSpeed;
	
		gMM[HOTMELT_AUX].Status.RemoteInterface.ServiceSpeedReq		:= HotMeltAuxToHandling.Status1.InterfaceBool1.0;
		gMM[HOTMELT_AUX].Status.RemoteInterface.Door				:= HotMeltAuxToHandling.Status1.InterfaceBool1.1;
		gMM[HOTMELT_AUX].Status.RemoteInterface.Emergency			:= HotMeltAuxToHandling.Status1.InterfaceBool1.2;
		gMM[HOTMELT_AUX].Status.RemoteInterface.Force				:= HotMeltAuxToHandling.Status1.InterfaceBool1.3;
		gMM[HOTMELT_AUX].Status.RemoteInterface.AtHome				:= HotMeltAuxToHandling.Status1.InterfaceBool1.4;
		gMM[HOTMELT_AUX].Status.RemoteInterface.AtRecipe			:= HotMeltAuxToHandling.Status1.InterfaceBool1.5;
		gMM[HOTMELT_AUX].Status.RemoteInterface.ProcessOk			:= HotMeltAuxToHandling.Status1.InterfaceBool1.6;
		
		gMM[HOTMELT_AUX].Status.RemoteInterface.MacroType			:= BYTE_TO_USINT(SHR((HotMeltAuxToHandling.Group1Bool AND MacroTypeBitMask), 2));
		
		
		//Calculate cumulative state bit
		gMM[HOTMELT_AUX].Status.GroupHold		:= gMM[HOTMELT_AUX].Status.StateCurrent = HOLDING OR
														gMM[HOTMELT_AUX].Status.StateCurrent = HELD OR
														gMM[HOTMELT_AUX].Status.StateCurrent = UNHOLDING;
										
		gMM[HOTMELT_AUX].Status.GroupSuspend	:= gMM[HOTMELT_AUX].Status.StateCurrent = SUSPENDING OR
														gMM[HOTMELT_AUX].Status.StateCurrent = SUSPENDED OR
														gMM[HOTMELT_AUX].Status.StateCurrent = UNSUSPENDING;

		gMM[HOTMELT_AUX].Status.GroupExecute	:= gMM[HOTMELT_AUX].Status.StateCurrent = EXECUTE OR
														gMM[HOTMELT_AUX].Status.StateCurrent = SUSPENDING OR
														gMM[HOTMELT_AUX].Status.StateCurrent = SUSPENDED OR
														gMM[HOTMELT_AUX].Status.StateCurrent = UNSUSPENDING OR
														gMM[HOTMELT_AUX].Status.StateCurrent = HOLDING OR
														gMM[HOTMELT_AUX].Status.StateCurrent = HELD OR
														gMM[HOTMELT_AUX].Status.StateCurrent = UNHOLDING;
		
		gMM[HOTMELT_AUX].Status.GroupStop		:= gMM[HOTMELT_AUX].Status.GroupExecute OR
														gMM[HOTMELT_AUX].Status.StateCurrent = IDLE OR
														gMM[HOTMELT_AUX].Status.StateCurrent = STARTING OR
														gMM[HOTMELT_AUX].Status.StateCurrent = COMPLETE OR
														gMM[HOTMELT_AUX].Status.StateCurrent = COMPLETING OR
														gMM[HOTMELT_AUX].Status.StateCurrent = RESETTING;
		
		gMM[HOTMELT_AUX].Status.GroupAbort		:= gMM[HOTMELT_AUX].Status.GroupStop OR
														gMM[HOTMELT_AUX].Status.StateCurrent = STOPPED OR
														gMM[HOTMELT_AUX].Status.StateCurrent = STOPPING OR
														gMM[HOTMELT_AUX].Status.StateCurrent = CLEARING;

		//Admin
		gMM[HOTMELT_AUX].Admin.StopReason.ID				:= HotMeltAuxToHandling.Admin1.StopReasonID;
		gMM[HOTMELT_AUX].Admin.TotalAlarm.Abort				:= HotMeltAuxToHandling.Admin1.TotalAlarmBoolArray1.0;
		gMM[HOTMELT_AUX].Admin.TotalAlarm.Stop				:= HotMeltAuxToHandling.Admin1.TotalAlarmBoolArray1.1;
		gMM[HOTMELT_AUX].Admin.TotalAlarm.Hold				:= HotMeltAuxToHandling.Admin1.TotalAlarmBoolArray1.2;
		gMM[HOTMELT_AUX].Admin.TotalAlarm.Suspend			:= HotMeltAuxToHandling.Admin1.TotalAlarmBoolArray1.3;
		gMM[HOTMELT_AUX].Admin.TotalAlarm.QuickRamp			:= HotMeltAuxToHandling.Admin1.TotalAlarmBoolArray1.4;
		gMM[HOTMELT_AUX].Admin.TotalAlarm.Blue				:= HotMeltAuxToHandling.Admin1.TotalAlarmBoolArray1.7;
		gMM[HOTMELT_AUX].Admin.TotalAlarm.Sound				:= HotMeltAuxToHandling.Admin1.TotalAlarmBoolArray2.1;
		gMM[HOTMELT_AUX].Admin.TotalAlarm.AtLeast			:= HotMeltAuxToHandling.Admin1.TotalAlarmBoolArray2.2;
		gMM[HOTMELT_AUX].Admin.TotalAlarm.CloseGate			:= HotMeltAuxToHandling.Admin1.TotalAlarmBoolArray2.3;
		gMM[HOTMELT_AUX].Admin.TotalAlarm.NewBlue			:= HotMeltAuxToHandling.Admin1.TotalAlarmBoolArray2.4;
		gMM[HOTMELT_AUX].Admin.TotalAlarm.NoMaterial		:= HotMeltAuxToHandling.Admin1.TotalAlarmBoolArray2.5;
		gMM[HOTMELT_AUX].Admin.TotalAlarm.LowMaterial		:= HotMeltAuxToHandling.Admin1.TotalAlarmBoolArray2.6;
		
		//Group interface
		gBayHotMeltAuxInterface.Status1.Reject	 			:= HotMeltAuxToHandling.Status1.BayStatus.0;
		gBayHotMeltAuxInterface.Status1.Bool1				:= HotMeltAuxToHandling.Status1.BayStatus.1;
		gBayHotMeltAuxInterface.Status1.Bool2				:= HotMeltAuxToHandling.Status1.BayStatus.2;
		gBayHotMeltAuxInterface.Status1.Bool3				:= HotMeltAuxToHandling.Status1.BayStatus.3;
		gBayHotMeltAuxInterface.Status1.Bool4				:= HotMeltAuxToHandling.Status1.BayStatus.4;
		gBayHotMeltAuxInterface.Status1.Bool5				:= HotMeltAuxToHandling.Status1.BayStatus.5;
		gBayHotMeltAuxInterface.Status1.Bool6				:= HotMeltAuxToHandling.Status1.BayStatus.6;
		gBayHotMeltAuxInterface.Status1.Bool7				:= HotMeltAuxToHandling.Status1.BayStatus.7;
		
		gBayHotMeltAuxInterface.Status1.RejectReason		:= HotMeltAuxToHandling.Status1.RejectReason;
		gBayHotMeltAuxInterface.Status1.OffCenter			:= HotMeltAuxToHandling.Status1.OffCenter;
		
		//////////////////////////////////////////////////////////////////////////////////////////////
		//
		// Unpack data from common to both macromodules on group
		//
//		BayUnlockReq[GROUP1_1+BayNum] 							:= HotMeltAuxToHandling.BayBool.0;	//MAESTRI not used
		
		//Status.FileManager
		gMM[HOTMELT_AUX].Status.FileManager.CommandDone			:= HotMeltAuxToHandling.StatusC.FileManager.BoolArray.0;
		gMM[HOTMELT_AUX].Status.FileManager.CommandBusy			:= HotMeltAuxToHandling.StatusC.FileManager.BoolArray.1;
		gMM[HOTMELT_AUX].Status.FileManager.CommandError		:= HotMeltAuxToHandling.StatusC.FileManager.BoolArray.2;
		gMM[HOTMELT_AUX].Status.FileManager.InitDone			:= HotMeltAuxToHandling.StatusC.FileManager.BoolArray.3;
	
		gMM[HOTMELT_AUX].Status.FileManager.RecInUse			:= HotMeltAuxToHandling.StatusC.FileManager.RecInUse;
		gMM[HOTMELT_AUX].Status.FileManager.RecInEdit			:= HotMeltAuxToHandling.StatusC.FileManager.RecInEdit;
		gMM[HOTMELT_AUX].Status.FileManager.ErrorCode			:= HotMeltAuxToHandling.StatusC.FileManager.ErrorCode;
		
		//////////////////////////////////////////////////////////////////////////////////////////////
		//
		// Custom interface
		//
		IF gMM[HOTMELT_AUX].Status.RemoteInterface.MacroType = MACRO_TYPE_HOTMELT THEN
			//Send to hot melt - common
			HandlingToHotMeltAux.CommandC.CustInt			:= gHotMeltAuxInterface.Cmd.ExternalPitch;
			
			//Send to hot melt - first
			HandlingToHotMeltAux.Command1.CustBool			:= PackBit(gHotMeltAuxInterface.Cmd.Bool0,
																		gHotMeltAuxInterface.Cmd.Bool1,
																		gHotMeltAuxInterface.Cmd.Bool2,
																		gHotMeltAuxInterface.Cmd.Bool3,
																		gHotMeltAuxInterface.Cmd.Bool4,
																		gHotMeltAuxInterface.Cmd.HeatStart,
																		gHotMeltAuxInterface.Cmd.Bool6,
																		gHotMeltAuxInterface.Cmd.Bool7);
			
			HandlingToHotMeltAux.Command1.CustInt[0]		:= gHotMeltAuxInterface.Cmd.Int0;
			HandlingToHotMeltAux.Command1.CustInt[1]		:= gHotMeltAuxInterface.Cmd.Int1;

			HandlingToHotMeltAux.Command1.CustReal[0]		:= gHotMeltAuxInterface.Cmd.Real0;
			HandlingToHotMeltAux.Command1.CustReal[1]		:= gHotMeltAuxInterface.Cmd.Real1;

			//Get from hot melt - first
			gHotMeltAuxInterface.Status.Bool0				:= HotMeltAuxToHandling.Status1.CustBool.0;
			gHotMeltAuxInterface.Status.Bool1				:= HotMeltAuxToHandling.Status1.CustBool.1;
			gHotMeltAuxInterface.Status.Bool2				:= HotMeltAuxToHandling.Status1.CustBool.2;
			gHotMeltAuxInterface.Status.Bool3				:= HotMeltAuxToHandling.Status1.CustBool.3;
			gHotMeltAuxInterface.Status.Bool4				:= HotMeltAuxToHandling.Status1.CustBool.4;
			gHotMeltAuxInterface.Status.Bool5				:= HotMeltAuxToHandling.Status1.CustBool.5;
			gHotMeltAuxInterface.Status.Bool6				:= HotMeltAuxToHandling.Status1.CustBool.6;
			gHotMeltAuxInterface.Status.Bool7				:= HotMeltAuxToHandling.Status1.CustBool.7;
			
		END_IF
	END_IF
		
END_ACTION
