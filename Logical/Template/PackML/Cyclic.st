(********************************************************************
 * COPYRIGHT --  
 ********************************************************************
 * Program: PackML_Template
 * File: PackMLCyclic.st
 ********************************************************************
 * Implementation of program PackML
 ********************************************************************)

PROGRAM _CYCLIC
	//#####################################################      	Configuration			  #####################################################	
	ACT_Config;
	
	//#####################################################      		Logic				  #####################################################	
	ACT_Logic;					//Perform the logic

	ACT_Safety;
	//Set internal alarm
	ACT_CheckAlarms;
	//Alarm Manager
	ACT_AlarmManager;

	//#####################################################      PackML States Management      #####################################################
	
	IF PackML.Status.InitDone THEN
		
		CASE PackML.Status.StateCurrent OF
			
			ABORTED:			//PackML State 9
				//Operations
				PackML.Status.StateChangeInProcess := FALSE;
				
				ACT_ModeChange;
								
				//Transitions
				IF Trx.Clearing THEN
					StClearing		:= 0;
					NextState 		:= CLEARING;
				END_IF
			
					
			
			CLEARING:			//PackML State 1
				//Operations
				
				//Transitions
				IF Trx.ClearStopped THEN
					NextState 			:= STOPPED;
				END_IF
				
				//Ignore abort messages at beginning of clearing
				IF TON_MaskClear.Q THEN
					ACT_CheckAbort;
				END_IF
				
			
			
			STOPPED:			//PackML State 2
				//Operations
				PackML.Status.StateChangeInProcess := FALSE;
				
				ACT_ModeChange;
								
				//Transitions
				IF Trx.Resetting THEN
					StResetting		:= 0;
					NextState 		:= RESETTING;
				END_IF
				
				ACT_CheckAbort;
			
				
						
			RESETTING:			//PackML State 15			
				//Operations
				
				//Transitions			
					//Check if all the enabled submodules are in the requested state and the other conditions are true
				IF Trx.Idle THEN
					NextState 			:= IDLE;
				END_IF
				
				//Ignore stop messages at beginning of resetting
				IF TON_MaskReset.Q THEN
					ACT_CheckStop;
				END_IF
				ACT_CheckAbort;



			IDLE:			//PackML State 4
				//Operations
				PackML.Status.StateChangeInProcess := FALSE;
				
				//Transitions
				IF Trx.Starting  THEN
					StStarting		:= 0;
					NextState 		:= STARTING;
				END_IF
				
				ACT_CheckStop;
				ACT_CheckAbort;
			
				
			
			STARTING:			//PackML State 3	
				//Operations
				
				IF Trx.Execute THEN
					NextState 		:= EXECUTE;
				END_IF
					
				ACT_CheckStop;
				ACT_CheckAbort;
			
					
						
			EXECUTE:			//PackML State 6	
				//Operations
				PackML.Status.StateChangeInProcess := FALSE;
				
				//Transitions
				IF Trx.Completing THEN
					StCompleting	:= 0;
					NextState 		:= COMPLETING;
				ELSIF Trx.Holding THEN
					NextState 		:= HOLDING;
				ELSIF Trx.Suspending THEN
					NextState 		:= SUSPENDING;
				END_IF
					
				//Check PackML stop and abort command
				ACT_CheckStop;
				ACT_CheckAbort;
			
				
					
			HOLDING:			//PackML State 10
				//Operations
				
				//Transitions
				IF Trx.Held THEN
					NextState 		:= HELD;
				END_IF
			
				ACT_CheckStop;
				ACT_CheckAbort;
			
				
										
			HELD:			//PackML State 11
				//Operations
				PackML.Status.StateChangeInProcess := FALSE;
				
				//Transitions
				IF Trx.Unholding THEN
					StUnholding		:= 0;
					NextState 		:= UNHOLDING;
				END_IF
					
				ACT_CheckStop;
				ACT_CheckAbort;
			
							
			
			UNHOLDING:			//PackML State 12
				//Operations
				
				//Transitions
					
				IF Trx.UnholdExe THEN
					NextState 		:= EXECUTE;
				END_IF
				
				ACT_CheckStop;
				ACT_CheckAbort;
			
				
			
			SUSPENDING:			//PackML State 13
				//Operations
				
				//Transitions
				IF Trx.Suspended THEN
					NextState 		:= SUSPENDED;
				END_IF
				
				ACT_CheckStop;
				ACT_CheckAbort;
						
				
			
			SUSPENDED:			//PackML State 5
				//Operations
				PackML.Status.StateChangeInProcess := FALSE;
				
				//Transitions
				IF Trx.Unsuspending THEN
					StUnsuspending	:= 0;
					NextState 		:= UNSUSPENDING;
				END_IF
			
				ACT_CheckStop;
				ACT_CheckAbort;
			
				
			
			UNSUSPENDING:			//PackML State 14
				//Operations
				
				//Transitions	
				IF Trx.UnsuspendExe THEN
					NextState 		:= EXECUTE;
				END_IF
			
				ACT_CheckStop;
				ACT_CheckAbort;
			
				
			
			COMPLETING:			//PackML State 16
				//Operations
				
				//Transitions
				IF Trx.Complete THEN
					NextState 		:= COMPLETE;
				END_IF
			
				ACT_CheckStop;
				ACT_CheckAbort;
			
				
			
			COMPLETE:			//PackML State 17
				//Operations
				PackML.Status.StateChangeInProcess := FALSE;
				
				//Transitions
				IF Trx.CompReset THEN
					StResetting		:= 0;
					NextState 		:= RESETTING;
				END_IF
				
				ACT_CheckStop;
				ACT_CheckAbort;
			
				
			
			ABORTING:			//PackML State 8
				//Operations
				
				//Transitions
				IF Trx.Aborted THEN
					NextState 		:= ABORTED;
				END_IF
			
				
				
			STOPPING:			//PackML State 7
				//Operations
				
				//Transitions
				IF Trx.Stopped THEN
					NextState 		:= STOPPED;
				END_IF
				
				ACT_CheckAbort;
			
		END_CASE

		//Initialize StopReason.ID
		IF PackML.Admin.StopReason.ID <> SavedStopReasonID THEN
			PackML.Admin.StopReason.ID	:= SavedStopReasonID;
		END_IF

		//Reset stop reason if kept in execute
		IF PackML.Status.StateCurrent = EXECUTE THEN
			PackML.Admin.StopReason.ID	:= 0;
		END_IF
		
		//Change state
		IF (PackML.Status.StateCurrent <> NextState) AND NOT PackML.Status.UnitModeChangeInProcess THEN
			//Set stop reason
			CASE NextState OF
				ABORTING:
					IF PackML.Admin.StopReason.ID = 0 THEN
						PackML.Admin.StopReason.ID := TrxReasonID;
					END_IF

				STOPPING:
					IF PackML.Admin.StopReason.ID = 0 THEN
						PackML.Admin.StopReason.ID := TrxReasonID;
					END_IF
				
				COMPLETING:
					IF PackML.Command.CmdChangeRequest AND PackML.Command.CntrlCmd = COMPLETE THEN
						TrxReasonID		:= REASON_EXT;
					ELSIF Trx.AutoCompleting THEN
						TrxReasonID		:= Trx.ReasonCompleting;
					ELSIF PackML.Admin.TotalAlarm.Complete THEN
						IF PackML.Admin.NumberAlarm.Complete <= MAX_ALARM THEN
							TrxReasonID	:= PackML.Admin.Alarm[PackML.Admin.NumberAlarm.Complete].ID;
						ELSE
							TrxReasonID	:= DUMMY_ALARM;
						END_IF
					END_IF

					IF PackML.Admin.StopReason.ID = 0 THEN
						PackML.Admin.StopReason.ID := TrxReasonID;
					END_IF

				HOLDING:
					IF PackML.Command.CmdChangeRequest AND PackML.Command.CntrlCmd = HOLD THEN
						TrxReasonID		:= REASON_EXT;
					ELSIF Trx.AutoHolding THEN
						TrxReasonID		:= Trx.ReasonHolding;
					ELSIF PackML.Admin.TotalAlarm.Hold THEN
						IF PackML.Admin.NumberAlarm.Hold <= MAX_ALARM THEN
							TrxReasonID	:= PackML.Admin.Alarm[PackML.Admin.NumberAlarm.Hold].ID;
						ELSE
							TrxReasonID	:= DUMMY_ALARM;
						END_IF
					END_IF

					IF PackML.Admin.StopReason.ID = 0 THEN
						PackML.Admin.StopReason.ID := TrxReasonID;
					END_IF

				SUSPENDING:
					IF PackML.Command.CmdChangeRequest AND PackML.Command.CntrlCmd = SUSPEND THEN
						TrxReasonID		:= REASON_EXT;
					ELSIF Trx.AutoSuspending THEN
						TrxReasonID		:= Trx.ReasonSuspending;
					ELSIF PackML.Admin.TotalAlarm.Suspend THEN
						IF PackML.Admin.NumberAlarm.Suspend <= MAX_ALARM THEN
							TrxReasonID	:= PackML.Admin.Alarm[PackML.Admin.NumberAlarm.Suspend].ID;
						ELSE
							TrxReasonID	:= DUMMY_ALARM;
						END_IF
					END_IF

					IF PackML.Admin.StopReason.ID = 0 THEN
						PackML.Admin.StopReason.ID := TrxReasonID;
					END_IF
				
			END_CASE
			
			PackML.Status.StateRequested 		:= NextState;
			PackML.Status.StateChangeInProcess 	:= TRUE;
			PackML.Status.StateCurrent 			:= NextState;
		END_IF
		
		SavedStopReasonID	:= PackML.Admin.StopReason.ID;
		
		ModeCur		:= PackML.Status.UnitModeCurrent;
		StateCur	:= PackML.Status.StateCurrent;
		
		//Calculate the time spent in the current state
		IF StateCur <> OldStateCur OR ModeCur <> OldModeCur THEN	//Reset counters on state or mode change
			OldModeCur	:= ModeCur;
			OldStateCur	:= StateCur;
			
			TmrStateTmp := clock_ms();																												//Save the current timer value
			TmrState[ModeCur, StateCur].TotOld := PackML.Admin.StateCumulativeTime[ModeCur, StateCur];												//Save the current timer total value
		END_IF		
		
		IF PackML.Admin.StateCurrentTime[ModeCur, StateCur] < 0 THEN
			PackML.Admin.StateCurrentTime[ModeCur, StateCur] 	:= 0;
			TmrStateTmp := clock_ms();
		ELSE			
			PackML.Admin.StateCurrentTime[ModeCur, StateCur] 	:= ((TIME_TO_DINT(clock_ms() - TmrStateTmp) + TIME_MAX) MOD TIME_MAX) / 1000;
		END_IF
		
		IF PackML.Admin.StateCumulativeTime[ModeCur, StateCur] < 0 THEN
			PackML.Admin.StateCumulativeTime[ModeCur, StateCur] := 0;
			TmrState[ModeCur, StateCur].TotOld 					:= 0;
		ELSE
			PackML.Admin.StateCumulativeTime[ModeCur, StateCur]	:= TmrState[ModeCur, StateCur].TotOld + PackML.Admin.StateCurrentTime[ModeCur, StateCur];
		END_IF
		
		//Calculate the time spent in the current mode
		IF PackML.Admin.ModeCurrentTime[ModeCur] < 0 THEN
			PackML.Admin.ModeCurrentTime[ModeCur] 		:= 0;
			TmrModeTmp := 0;
		ELSE
			PackML.Admin.ModeCurrentTime[ModeCur]		:= ((TIME_TO_DINT(clock_ms() - TmrModeTmp) + TIME_MAX) MOD TIME_MAX) / 1000;
		END_IF
		
		IF PackML.Admin.ModeCumulativeTime[ModeCur] < 0 THEN
			PackML.Admin.ModeCumulativeTime[ModeCur] 	:= 0;
			TmrMode[ModeCur].TotOld 					:= 0;
		ELSE
			PackML.Admin.ModeCumulativeTime[ModeCur] 	:= TmrMode[ModeCur].TotOld + PackML.Admin.ModeCurrentTime[ModeCur];
		END_IF

		//Calculate cumulative state bit
		PackML.Status.GroupHold		:= PackML.Status.StateCurrent = HOLDING OR
										PackML.Status.StateCurrent = HELD OR
										PackML.Status.StateCurrent = UNHOLDING;
										
		PackML.Status.GroupSuspend	:= PackML.Status.StateCurrent = SUSPENDING OR
										PackML.Status.StateCurrent = SUSPENDED OR
										PackML.Status.StateCurrent = UNSUSPENDING;

		PackML.Status.GroupExecute	:= PackML.Status.StateCurrent = EXECUTE OR
										PackML.Status.StateCurrent = SUSPENDING OR
										PackML.Status.StateCurrent = SUSPENDED OR
										PackML.Status.StateCurrent = UNSUSPENDING OR
										PackML.Status.StateCurrent = HOLDING OR
										PackML.Status.StateCurrent = HELD OR
										PackML.Status.StateCurrent = UNHOLDING;
		
		PackML.Status.GroupStop		:= PackML.Status.GroupExecute OR
										PackML.Status.StateCurrent = IDLE OR
										PackML.Status.StateCurrent = STARTING OR
										PackML.Status.StateCurrent = COMPLETE OR
										PackML.Status.StateCurrent = COMPLETING OR
										PackML.Status.StateCurrent = RESETTING;
		
		PackML.Status.GroupAbort	:= PackML.Status.GroupStop OR
										PackML.Status.StateCurrent = STOPPED OR
										PackML.Status.StateCurrent = STOPPING OR
										PackML.Status.StateCurrent = CLEARING;
	
	END_IF

	TON_MaskClear	(IN := (PackML.Status.StateCurrent = CLEARING), PT := T#1S);				//TON.IN has to be set when entering the state and reset when leaving the state	
	TON_MaskReset	(IN := (PackML.Status.StateCurrent = RESETTING), PT := T#1S);

END_PROGRAM
