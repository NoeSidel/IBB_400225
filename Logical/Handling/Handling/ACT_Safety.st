
ACTION ACT_Safety: 
	//////////////////////////////////////////////////////////////////////////////
	//
	// Temporary - guard presence
	//
	TmpGuardPres.1	:= TRUE;
	TmpGuardPres.2	:= FALSE;
	TmpGuardPres.3	:= FALSE;
	TmpGuardPres.4	:= FALSE;
	TmpGuardPres.5	:= FALSE;
	TmpGuardPres.6	:= FALSE;
	TmpGuardPres.7	:= FALSE;
	TmpGuardPres.8	:= FALSE;
	TmpGuardPres.9	:= TRUE;
	TmpGuardPres.10	:= TRUE;
	TmpGuardPres.11	:= FALSE;
	TmpGuardPres.12	:= FALSE;
	TmpGuardPres.13	:= FALSE;

	//////////////////////////////////////////////////////////////////////////////
	//
	// Doors key
	//
	IF siDoorKey[2] OR siDoorKey[3] OR siDoorKey[4] OR siDoorKey[5] OR siDoorKey[6] THEN
		WithDoorsKey	:= TRUE;
	END_IF

	//////////////////////////////////////////////////////////////////////////////
	//
	// Safety guards
	//
	gHandEnableUnlock	:= PackML.Status.UnitModeCurrent = MODE_AUTO AND (PackML.Status.StateCurrent = ABORTED OR PackML.Status.StateCurrent = STOPPED OR PackML.Status.StateCurrent = COMPLETE OR PackML.Status.StateCurrent = IDLE) OR 
							PackML.Status.UnitModeCurrent = MODE_MANUAL OR
							PackML.Status.UnitModeCurrent = MODE_JOG AND (PackML.Status.StateCurrent = ABORTED OR PackML.Status.StateCurrent = STOPPED OR PackML.Status.StateCurrent = COMPLETE) OR
							gMachineStopped;
	
	//Global lock/unlock pushbutton
	R_UnlockGlobal.CLK	:= gGuardUnlockReq;
	R_UnlockGlobal();

	//All guards locked
	AllGuardsLocked		:= (Zone2.LockedActive OR NOT Zone2.Ready) AND
							(Zone3.LockedActive OR NOT Zone3.Ready) AND
							(Zone4.LockedActive OR NOT Zone4.Ready) AND
							(Zone5.LockedActive OR NOT Zone5.Ready) AND
							(Zone6.LockedActive OR NOT Zone6.Ready) AND
							(Zone7.LockedActive OR NOT Zone7.Ready);

	R_AllGuardsLocked.CLK	:= AllGuardsLocked;
	R_AllGuardsLocked();
	
	//Pushbutton state
	IF R_GlobalLock OR R_AllGuardsLocked.Q THEN
		gHandUnlockState	:= 	FALSE;
	ELSIF R_GlobalUnlock THEN
		gHandUnlockState	:= 	TRUE;
	END_IF
	
	//Pushbutton command pulse
	R_GlobalUnlock	:= R_UnlockGlobal.Q AND NOT gHandUnlockState;
	R_GlobalLock	:= R_UnlockGlobal.Q AND gHandUnlockState;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Zone 2
	//
	IF WithDoorsKey THEN
		HandlingHMI.Safety.Zone[2].UnlockCommand		:= NOT siDoorKey[2] OR HandlingHMI.Safety.Emergency[15].Pressed;
	ELSE	
		TON_Unlock2.IN	:= diOpenDoorReq[2];
		TON_Unlock2(PT:=T#1s);
		R_Unlock2.CLK	:= TON_Unlock2.Q;
		R_Unlock2();
		
		TON_Lock2.IN	:= diOpenDoorReq[2];
		TON_Lock2(PT:=T#1s);
		R_Lock2.CLK		:= TON_Lock2.Q;
		R_Lock2();
		
		TON_Confirm2.IN := diOpenDoorReq[2];
		TON_Confirm2(PT:=T#1s);
		
		IF R_Unlock2.Q AND Zone2.LockedActive AND gHandEnableUnlock OR R_GlobalUnlock OR gSafetyRunning AND HandlingHMI.Safety.Emergency[15].Pressed THEN
			HandlingHMI.Safety.Zone[2].UnlockCommand	:= TRUE;
		ELSIF R_Lock2.Q AND Zone2.ConfirmedActive OR R_GlobalLock THEN
			HandlingHMI.Safety.Zone[2].UnlockCommand	:= FALSE;
		END_IF
	END_IF
	
	Zone2.Enable		:= (Guard1.Ready OR NOT TmpGuardPres.1) AND 
							(Guard2.Ready OR NOT TmpGuardPres.2) AND
							(TmpGuardPres.1 OR TmpGuardPres.2);
	Zone2.UnlockReq		:= HandlingHMI.Safety.Zone[2].UnlockCommand;
	Zone2.Unlocked		:= Guard1.Unlocked OR Guard2.Unlocked;
	Zone2.Open			:= Guard1.Open OR Guard2.Open;
	Zone2.OtherOpen		:= GuardAck;
	Zone2.ConfirmReq	:= Guard1.ConfirmReq OR Guard2.ConfirmReq;
	Zone2.Blink			:= gClock1;
	Zone2.EnableUnlock	:= gHandEnableUnlock;
	Zone2.GuardFault	:= Guard1.Faulty OR Guard2.Faulty;
	
	Zone2();
	
	Guard1.diConfirm	:= TON_Confirm2.Q OR siDoorKey[2];
	Guard2.diConfirm	:= TON_Confirm2.Q OR siDoorKey[2];
	Guard1.UnlockReq	:= Zone2.UnlockCmd;
	Guard2.UnlockReq	:= Zone2.UnlockCmd;
	
	HandlingHMI.Safety.Zone[2].Closed			:= Zone2.LockedActive;
	HandlingHMI.Safety.Zone[2].FeedBackFault	:= FALSE;
	HandlingHMI.Safety.Zone[2].Locked			:= Zone2.LockedActive;
	HandlingHMI.Safety.Zone[2].LockSafety		:= Guard1.FaultLock OR Guard2.FaultLock;
	HandlingHMI.Safety.Zone[2].ShortSafety		:= Guard1.FaultShortSafety OR Guard2.FaultShortSafety;
	HandlingHMI.Safety.Zone[2].Unlocked			:= Guard1.Unlocked AND Guard2.Unlocked;
	HandlingHMI.Safety.Zone[2].UnlockEnable		:= gHandEnableUnlock;
	HandlingHMI.Safety.Zone[2].UnlockRequest	:= Zone2.UnlockReq;
	HandlingHMI.Safety.Zone[2].UnlockSafety		:= Guard1.FaultUnlock OR Guard2.FaultUnlock;
	HandlingHMI.Safety.Zone[2].Alarm			:= HandlingHMI.Safety.Zone[2].LockSafety OR
													HandlingHMI.Safety.Zone[2].ShortSafety OR 
													HandlingHMI.Safety.Zone[2].UnlockSafety;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Zone 3
	//
	IF WithDoorsKey THEN
		HandlingHMI.Safety.Zone[3].UnlockCommand		:= NOT siDoorKey[3];
	ELSE	
		TON_Unlock3.IN	:= diOpenDoorReq[3];
		TON_Unlock3(PT:=T#1s);
		R_Unlock3.CLK	:= TON_Unlock3.Q;
		R_Unlock3();
		
		TON_Lock3.IN	:= diOpenDoorReq[3];
		TON_Lock3(PT:=T#1s);
		R_Lock3.CLK		:= TON_Lock3.Q;
		R_Lock3();
		
		TON_Confirm3.IN := diOpenDoorReq[3];
		TON_Confirm3(PT:=T#1s);
		
		IF R_Unlock3.Q AND Zone3.LockedActive AND gHandEnableUnlock OR R_GlobalUnlock THEN
			HandlingHMI.Safety.Zone[3].UnlockCommand	:= TRUE;
		ELSIF R_Lock3.Q AND Zone3.ConfirmedActive OR R_GlobalLock THEN
			HandlingHMI.Safety.Zone[3].UnlockCommand	:= FALSE;
		END_IF
	END_IF
	
	Zone3.Enable		:= (Guard3.Ready OR NOT TmpGuardPres.3) AND 
							(Guard4.Ready OR NOT TmpGuardPres.4) AND
							(TmpGuardPres.3 OR TmpGuardPres.4);
	Zone3.UnlockReq		:= HandlingHMI.Safety.Zone[3].UnlockCommand;
	Zone3.Unlocked		:= Guard3.Unlocked OR Guard4.Unlocked;
	Zone3.Open			:= Guard3.Open OR Guard4.Open;
	Zone3.OtherOpen		:= GuardAck;
	Zone3.ConfirmReq	:= Guard3.ConfirmReq OR Guard4.ConfirmReq;
	Zone3.Blink			:= gClock1;
	Zone3.EnableUnlock	:= gHandEnableUnlock;
	Zone3.GuardFault	:= Guard3.Faulty OR Guard4.Faulty;
	
	Zone3();
	
	Guard3.diConfirm	:= TON_Confirm3.Q OR siDoorKey[3];
	Guard4.diConfirm	:= TON_Confirm3.Q OR siDoorKey[3];
	Guard3.UnlockReq	:= Zone3.UnlockCmd;
	Guard4.UnlockReq	:= Zone3.UnlockCmd;
		
	HandlingHMI.Safety.Zone[3].Closed			:= Zone3.LockedActive;
	HandlingHMI.Safety.Zone[3].FeedBackFault	:= FALSE;
	HandlingHMI.Safety.Zone[3].Locked			:= Zone3.LockedActive;
	HandlingHMI.Safety.Zone[3].LockSafety		:= Guard3.FaultLock OR Guard4.FaultLock;
	HandlingHMI.Safety.Zone[3].ShortSafety		:= Guard3.FaultShortSafety OR Guard4.FaultShortSafety;
	HandlingHMI.Safety.Zone[3].Unlocked			:= Guard3.Unlocked AND Guard4.Unlocked;
	HandlingHMI.Safety.Zone[3].UnlockEnable		:= gHandEnableUnlock;
	HandlingHMI.Safety.Zone[3].UnlockRequest	:= Zone3.UnlockReq;
	HandlingHMI.Safety.Zone[3].UnlockSafety		:= Guard3.FaultUnlock OR Guard4.FaultUnlock;	
	HandlingHMI.Safety.Zone[3].Alarm			:= HandlingHMI.Safety.Zone[3].LockSafety OR
													HandlingHMI.Safety.Zone[3].ShortSafety OR 
													HandlingHMI.Safety.Zone[3].UnlockSafety;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Zone 4
	//
	IF WithDoorsKey AND FALSE THEN						//Not full body entry, don't use DoorsKey
		HandlingHMI.Safety.Zone[4].UnlockCommand		:= NOT siDoorKey[4];
	ELSE
		TON_Unlock4.IN	:= diOpenDoorReq[4];
		TON_Unlock4(PT:=T#1s);
		R_Unlock4.CLK	:= TON_Unlock4.Q;
		R_Unlock4();
		
		TON_Lock4.IN	:= diOpenDoorReq[4];
		TON_Lock4(PT:=T#1s);
		R_Lock4.CLK		:= TON_Lock4.Q;
		R_Lock4();
		
		TON_Confirm4.IN := diOpenDoorReq[4];
		TON_Confirm4(PT:=T#1s);
		
		IF R_Unlock4.Q AND Zone4.LockedActive AND gHandEnableUnlock OR R_GlobalUnlock THEN
			HandlingHMI.Safety.Zone[4].UnlockCommand	:= TRUE;
		ELSIF R_Lock4.Q AND Zone4.ConfirmedActive OR R_GlobalLock THEN
			HandlingHMI.Safety.Zone[4].UnlockCommand	:= FALSE;
		END_IF
	END_IF
	
	Zone4.Enable		:= Guard5.Ready;
	Zone4.UnlockReq		:= HandlingHMI.Safety.Zone[4].UnlockCommand;
	Zone4.Unlocked		:= Guard5.Unlocked;
	Zone4.Open			:= Guard5.Open;
	Zone4.OtherOpen		:= GuardAck;
	Zone4.ConfirmReq	:= Guard5.ConfirmReq;
	Zone4.Blink			:= gClock1;
	Zone4.EnableUnlock	:= gHandEnableUnlock;
	Zone4.GuardFault	:= Guard5.Faulty;
	
	Zone4();
	
	Guard5.diConfirm	:= TON_Confirm4.Q OR siDoorKey[4];
	Guard5.UnlockReq	:= Zone4.UnlockCmd;
		
	HandlingHMI.Safety.Zone[4].Closed			:= Zone4.LockedActive;
	HandlingHMI.Safety.Zone[4].FeedBackFault	:= FALSE;
	HandlingHMI.Safety.Zone[4].Locked			:= Zone4.LockedActive;
	HandlingHMI.Safety.Zone[4].LockSafety		:= Guard5.FaultLock;
	HandlingHMI.Safety.Zone[4].ShortSafety		:= Guard5.FaultShortSafety;
	HandlingHMI.Safety.Zone[4].Unlocked			:= Guard5.Unlocked;
	HandlingHMI.Safety.Zone[4].UnlockEnable		:= gHandEnableUnlock;
	HandlingHMI.Safety.Zone[4].UnlockRequest	:= Zone4.UnlockReq;
	HandlingHMI.Safety.Zone[4].UnlockSafety		:= Guard5.FaultUnlock;
	HandlingHMI.Safety.Zone[4].Alarm			:= HandlingHMI.Safety.Zone[4].LockSafety OR
													HandlingHMI.Safety.Zone[4].ShortSafety OR 
													HandlingHMI.Safety.Zone[4].UnlockSafety;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Zone 5
	//
	IF WithDoorsKey AND FALSE THEN						//Not full body entry, don't use DoorsKey
		HandlingHMI.Safety.Zone[5].UnlockCommand		:= NOT siDoorKey[5];
	ELSE
		TON_Unlock5.IN	:= diOpenDoorReq[5];
		TON_Unlock5(PT:=T#1s);
		R_Unlock5.CLK	:= TON_Unlock5.Q;
		R_Unlock5();
		
		TON_Lock5.IN	:= diOpenDoorReq[5];
		TON_Lock5(PT:=T#1s);
		R_Lock5.CLK		:= TON_Lock5.Q;
		R_Lock5();
		
		TON_Confirm5.IN := diOpenDoorReq[5];
		TON_Confirm5(PT:=T#1s);
		
		IF R_Unlock5.Q AND Zone5.LockedActive AND gHandEnableUnlock OR R_GlobalUnlock THEN
			HandlingHMI.Safety.Zone[5].UnlockCommand	:= TRUE;
		ELSIF R_Lock5.Q AND Zone5.ConfirmedActive OR R_GlobalLock THEN
			HandlingHMI.Safety.Zone[5].UnlockCommand	:= FALSE;
		END_IF
	END_IF

	Zone5.Enable		:= Guard6.Ready;
	Zone5.UnlockReq		:= HandlingHMI.Safety.Zone[5].UnlockCommand;
	Zone5.Unlocked		:= Guard6.Unlocked;
	Zone5.Open			:= Guard6.Open;
	Zone5.OtherOpen		:= GuardAck;
	Zone5.ConfirmReq	:= Guard6.ConfirmReq;
	Zone5.Blink			:= gClock1;
	Zone5.EnableUnlock	:= gHandEnableUnlock;
	Zone5.GuardFault	:= Guard6.Faulty;
	
	Zone5();
	
	Guard6.diConfirm	:= TON_Confirm5.Q OR siDoorKey[5];
	Guard6.UnlockReq	:= Zone5.UnlockCmd;
			
	HandlingHMI.Safety.Zone[5].Closed			:= Zone5.LockedActive;
	HandlingHMI.Safety.Zone[5].FeedBackFault	:= FALSE;
	HandlingHMI.Safety.Zone[5].Locked			:= Zone5.LockedActive;
	HandlingHMI.Safety.Zone[5].LockSafety		:= Guard6.FaultLock;
	HandlingHMI.Safety.Zone[5].ShortSafety		:= Guard6.FaultShortSafety;
	HandlingHMI.Safety.Zone[5].Unlocked			:= Guard6.Unlocked;
	HandlingHMI.Safety.Zone[5].UnlockEnable		:= gHandEnableUnlock;
	HandlingHMI.Safety.Zone[5].UnlockRequest	:= Zone5.UnlockReq;
	HandlingHMI.Safety.Zone[5].UnlockSafety		:= Guard6.FaultUnlock;
	HandlingHMI.Safety.Zone[5].Alarm			:= HandlingHMI.Safety.Zone[5].LockSafety OR
													HandlingHMI.Safety.Zone[5].ShortSafety OR 
													HandlingHMI.Safety.Zone[5].UnlockSafety;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Zone 6
	//
	IF WithDoorsKey THEN
		HandlingHMI.Safety.Zone[6].UnlockCommand		:= NOT siDoorKey[6];
	ELSE	
		TON_Unlock6.IN	:= diOpenDoorReq[6];
		TON_Unlock6(PT:=T#1s);
		R_Unlock6.CLK	:= TON_Unlock6.Q;
		R_Unlock6();
			
		TON_Lock6.IN	:= diOpenDoorReq[6];
		TON_Lock6(PT:=T#1s);
		R_Lock6.CLK		:= TON_Lock6.Q;
		R_Lock6();
		
		TON_Confirm6.IN := diOpenDoorReq[6];
		TON_Confirm6(PT:=T#1s);
		
		IF R_Unlock6.Q AND Zone6.LockedActive AND gHandEnableUnlock OR R_GlobalUnlock THEN
			HandlingHMI.Safety.Zone[6].UnlockCommand	:= TRUE;
		ELSIF R_Lock6.Q AND Zone6.ConfirmedActive OR R_GlobalLock THEN
			HandlingHMI.Safety.Zone[6].UnlockCommand	:= FALSE;
		END_IF
	END_IF
	
	Zone6.Enable		:= (Guard7.Ready OR NOT TmpGuardPres.7) AND 
							(Guard8.Ready OR NOT TmpGuardPres.8) AND
							(TmpGuardPres.7 OR TmpGuardPres.8);
	Zone6.UnlockReq		:= HandlingHMI.Safety.Zone[6].UnlockCommand;
	Zone6.Unlocked		:= Guard7.Unlocked OR Guard8.Unlocked;
	Zone6.Open			:= Guard7.Open OR Guard8.Open;
	Zone6.OtherOpen		:= GuardAck;
	Zone6.ConfirmReq	:= Guard7.ConfirmReq OR Guard8.ConfirmReq;
	Zone6.Blink			:= gClock1;
	Zone6.EnableUnlock	:= gHandEnableUnlock;
	Zone6.GuardFault	:= Guard7.Faulty OR Guard8.Faulty;
	
	Zone6();
	
	Guard7.diConfirm	:= TON_Confirm6.Q OR siDoorKey[6];
	Guard8.diConfirm	:= TON_Confirm6.Q OR siDoorKey[6];
	Guard7.UnlockReq	:= Zone6.UnlockCmd;
	Guard8.UnlockReq	:= Zone6.UnlockCmd;
			
	HandlingHMI.Safety.Zone[6].Closed			:= Zone6.LockedActive;
	HandlingHMI.Safety.Zone[6].FeedBackFault	:= FALSE;
	HandlingHMI.Safety.Zone[6].Locked			:= Zone6.LockedActive;
	HandlingHMI.Safety.Zone[6].LockSafety		:= Guard7.FaultLock OR Guard8.FaultLock;
	HandlingHMI.Safety.Zone[6].ShortSafety		:= Guard7.FaultShortSafety OR Guard8.FaultShortSafety;
	HandlingHMI.Safety.Zone[6].Unlocked			:= Guard7.Unlocked AND Guard8.Unlocked;
	HandlingHMI.Safety.Zone[6].UnlockEnable		:= gHandEnableUnlock;
	HandlingHMI.Safety.Zone[6].UnlockRequest	:= Zone6.UnlockReq;
	HandlingHMI.Safety.Zone[6].UnlockSafety		:= Guard7.FaultUnlock OR Guard8.FaultUnlock;
	HandlingHMI.Safety.Zone[6].Alarm			:= HandlingHMI.Safety.Zone[6].LockSafety OR
													HandlingHMI.Safety.Zone[6].ShortSafety OR 
													HandlingHMI.Safety.Zone[6].UnlockSafety;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Zone 7
	//
	diOpenDoorReq[7] := diOpenDoorReq7_7 OR diOpenDoorReq7_8;
	
	TON_Unlock7.IN	:= diOpenDoorReq[7];
	TON_Unlock7(PT:=T#1s);
	R_Unlock7.CLK	:= TON_Unlock7.Q;
	R_Unlock7();
	
	TON_Lock7.IN	:= diOpenDoorReq[7];
	TON_Lock7(PT:=T#1s);
	R_Lock7.CLK		:= TON_Lock7.Q;
	R_Lock7();
		
	TON_Confirm7.IN := diOpenDoorReq[7];
	TON_Confirm7(PT:=T#1s);
	
	IF R_Unlock7.Q AND Zone7.LockedActive AND gHandEnableUnlock OR R_GlobalUnlock THEN
		HandlingHMI.Safety.Zone[7].UnlockCommand	:= TRUE;
	ELSIF R_Lock7.Q AND Zone7.ConfirmedActive OR R_GlobalLock THEN
		HandlingHMI.Safety.Zone[7].UnlockCommand	:= FALSE;
	END_IF
	
	Zone7.Enable		:= (Guard9.Ready OR NOT TmpGuardPres.9) AND 
							(Guard10.Ready OR NOT TmpGuardPres.10) AND
							(Guard11.Ready OR NOT TmpGuardPres.11) AND
							(Guard12.Ready OR NOT TmpGuardPres.12) AND
							(Guard13.Ready OR NOT TmpGuardPres.13) AND
							(TmpGuardPres.9 OR TmpGuardPres.10 OR TmpGuardPres.11 OR TmpGuardPres.12 OR TmpGuardPres.13);

	Zone7.UnlockReq		:= HandlingHMI.Safety.Zone[7].UnlockCommand;
	Zone7.Unlocked		:= Guard9.Unlocked OR Guard10.Unlocked OR Guard11.Unlocked OR Guard12.Unlocked OR Guard13.Unlocked;
	Zone7.Open			:= Guard9.Open OR Guard10.Open OR Guard11.Open OR Guard12.Open OR Guard13.Open;
	Zone7.OtherOpen		:= GuardAck;
	Zone7.ConfirmReq	:= Guard9.ConfirmReq OR Guard10.ConfirmReq OR Guard11.ConfirmReq OR Guard12.ConfirmReq OR Guard13.ConfirmReq;
	Zone7.Blink			:= gClock1;
	Zone7.EnableUnlock	:= gHandEnableUnlock;
	Zone7.GuardFault	:= Guard9.Faulty OR Guard10.Faulty OR Guard11.Faulty OR Guard12.Faulty OR Guard13.Faulty;
	
	Zone7();
	
	Guard9.diConfirm	:= TON_Confirm7.Q;
	Guard10.diConfirm	:= TON_Confirm7.Q;
	Guard11.diConfirm	:= TON_Confirm7.Q;
	Guard12.diConfirm	:= TON_Confirm7.Q;
	Guard13.diConfirm	:= TON_Confirm7.Q;
	Guard9.UnlockReq	:= Zone7.UnlockCmd;
	Guard10.UnlockReq	:= Zone7.UnlockCmd;
	Guard11.UnlockReq	:= Zone7.UnlockCmd;
	Guard12.UnlockReq	:= Zone7.UnlockCmd;
	Guard13.UnlockReq	:= Zone7.UnlockCmd;
		
	HandlingHMI.Safety.Zone[7].Closed			:= Zone7.LockedActive;
	HandlingHMI.Safety.Zone[7].FeedBackFault	:= FALSE;
	HandlingHMI.Safety.Zone[7].Locked			:= Zone7.LockedActive;
	HandlingHMI.Safety.Zone[7].LockSafety		:= Guard9.FaultLock OR Guard10.FaultLock OR Guard11.FaultLock OR Guard12.FaultLock OR Guard13.FaultLock;
	HandlingHMI.Safety.Zone[7].ShortSafety		:= Guard9.FaultShortSafety OR Guard10.FaultShortSafety OR Guard11.FaultShortSafety OR Guard12.FaultShortSafety OR Guard13.FaultShortSafety;
	HandlingHMI.Safety.Zone[7].Unlocked			:= Guard9.Unlocked AND Guard10.Unlocked AND Guard11.Unlocked AND Guard12.Unlocked AND Guard13.Unlocked;
	HandlingHMI.Safety.Zone[7].UnlockEnable		:= gHandEnableUnlock;
	HandlingHMI.Safety.Zone[7].UnlockRequest	:= Zone7.UnlockReq;
	HandlingHMI.Safety.Zone[7].UnlockSafety		:= Guard9.FaultUnlock OR Guard10.FaultUnlock OR Guard11.FaultUnlock OR Guard12.FaultUnlock OR Guard13.FaultUnlock;	
	HandlingHMI.Safety.Zone[7].Alarm			:= HandlingHMI.Safety.Zone[7].LockSafety OR
													HandlingHMI.Safety.Zone[7].ShortSafety OR 
													HandlingHMI.Safety.Zone[7].UnlockSafety;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Cumulative bit
	//
	GuardAckLabeller	:= Guard1.ConfirmEnable AND (Guard1.Open OR Guard1.ConfirmReq) AND TmpGuardPres.1 OR
							Guard2.ConfirmEnable AND (Guard2.Open OR Guard2.ConfirmReq) AND TmpGuardPres.2 OR
							Guard3.ConfirmEnable AND (Guard3.Open OR Guard3.ConfirmReq) AND TmpGuardPres.3 OR
							Guard4.ConfirmEnable AND (Guard4.Open OR Guard4.ConfirmReq) AND TmpGuardPres.4 OR
							Guard5.ConfirmEnable AND (Guard5.Open OR Guard5.ConfirmReq) AND TmpGuardPres.5 OR
							Guard6.ConfirmEnable AND (Guard6.Open OR Guard6.ConfirmReq) AND TmpGuardPres.6 OR
							Guard7.ConfirmEnable AND (Guard7.Open OR Guard7.ConfirmReq) AND TmpGuardPres.7 OR
							Guard8.ConfirmEnable AND (Guard8.Open OR Guard8.ConfirmReq) AND TmpGuardPres.8 OR
							Guard9.ConfirmEnable AND (Guard9.Open OR Guard9.ConfirmReq) AND TmpGuardPres.9 OR
							Guard10.ConfirmEnable AND (Guard10.Open OR Guard10.ConfirmReq) AND TmpGuardPres.10 OR
							Guard11.ConfirmEnable AND (Guard11.Open OR Guard11.ConfirmReq) AND TmpGuardPres.11 OR
							Guard12.ConfirmEnable AND (Guard12.Open OR Guard12.ConfirmReq) AND TmpGuardPres.12 OR
							Guard13.ConfirmEnable AND (Guard13.Open OR Guard13.ConfirmReq) AND TmpGuardPres.13;
	
	GuardAck			:= GuardAckLabeller;

	UnlockRequest		:= Zone2.UnlockReqActive OR
							Zone3.UnlockReqActive OR
							Zone4.UnlockReqActive OR
							Zone5.UnlockReqActive OR
							Zone6.UnlockReqActive OR
							Zone7.UnlockReqActive;
	
	//Guard door unlock request
	IF Zone7.UnlockReqActive THEN
		gBayUnlockReq[1]		:= TRUE;
		gBayUnlockReq[2]		:= TRUE;
		gBayUnlockReq[3]		:= TRUE;
		gBayUnlockReq[4]		:= TRUE;
		gBayUnlockReq[5]		:= TRUE;
		gHotMeltAuxUnlockReq	:= TRUE;
	ELSIF Zone7.LockedActive THEN
		gBayUnlockReq[1]		:= FALSE;
		gBayUnlockReq[2]		:= FALSE;
		gBayUnlockReq[3]		:= FALSE;
		gBayUnlockReq[4]		:= FALSE;
		gBayUnlockReq[5]		:= FALSE;
		gHotMeltAuxUnlockReq	:= FALSE;
	END_IF
	
	//Guard function block
	Guard1.Enable			:= TmpGuardPres.1 AND gSafetyRunning;
	Guard1.ConfirmEnable	:= TRUE;
	Guard1();
	
	Guard2.Enable			:= TmpGuardPres.2 AND gSafetyRunning;
	Guard2.ConfirmEnable	:= TRUE;
	Guard2();
	
	Guard3.Enable			:= TmpGuardPres.3 AND gSafetyRunning;
	Guard3.ConfirmEnable	:= TRUE;
	Guard3();
	
	Guard4.Enable			:= TmpGuardPres.4 AND gSafetyRunning;
	Guard4.ConfirmEnable	:= FALSE;
	Guard4();
	
	Guard5.Enable			:= TmpGuardPres.5 AND gSafetyRunning;
	Guard5.ConfirmEnable	:= FALSE;
	Guard5();
	
	Guard6.Enable			:= TmpGuardPres.6 AND gSafetyRunning;
	Guard6.ConfirmEnable	:= FALSE;
	Guard6();
	
	Guard7.Enable			:= TmpGuardPres.7 AND gSafetyRunning;
	Guard7.ConfirmEnable	:= TRUE;
	Guard7();
	
	Guard8.Enable			:= TmpGuardPres.8 AND gSafetyRunning;
	Guard8.ConfirmEnable	:= FALSE;
	Guard8();
		
	Guard9.Enable			:= TmpGuardPres.9 AND gSafetyRunning;
	Guard9.ConfirmEnable	:= TRUE;
	Guard9();
		
	Guard10.Enable			:= TmpGuardPres.10 AND gSafetyRunning;
	Guard10.ConfirmEnable	:= TRUE;
	Guard10();
		
	Guard11.Enable			:= TmpGuardPres.11 AND gSafetyRunning;
	Guard11.ConfirmEnable	:= FALSE;
	Guard11();
		
	Guard12.Enable			:= TmpGuardPres.12 AND gSafetyRunning;
	Guard12.ConfirmEnable	:= FALSE;
	Guard12();
		
	Guard13.Enable			:= TmpGuardPres.13 AND gSafetyRunning;
	Guard13.ConfirmEnable	:= FALSE;
	Guard13();

	PresenceBay1.Enable		:= gBayConfig[1].Presence AND gBayConfig[1].Flexible AND gSafetyRunning;
	PresenceBay1();
	
	PresenceBay2.Enable		:= gBayConfig[2].Presence AND gBayConfig[2].Flexible AND gSafetyRunning;
	PresenceBay2();
	
	PresenceBay3.Enable		:= gBayConfig[3].Presence AND gBayConfig[3].Flexible AND gSafetyRunning;
	PresenceBay3();
	
	GuardBay[1].Enable		:= gBayConfig[1].Presence AND NOT gBayConfig[1].Peninsula AND gSafetyRunning;
	GuardBay[1]();

	GuardBay[2].Enable		:= gBayConfig[2].Presence AND NOT gBayConfig[2].Peninsula AND gSafetyRunning;
	GuardBay[2]();
	
	GuardBay[3].Enable		:= gBayConfig[3].Presence AND NOT gBayConfig[3].Peninsula AND gSafetyRunning;
	GuardBay[3]();
	
	GuardBay[4].Enable		:= gBayConfig[4].Presence AND NOT gBayConfig[4].Peninsula AND gSafetyRunning;
	GuardBay[4]();
	
	GuardBay[5].Enable		:= gBayConfig[5].Presence AND NOT gBayConfig[5].Peninsula AND gSafetyRunning;
	GuardBay[5]();	

	//Guard from psl peninsula
	GuardPeninsula[1]		:= gBayConfig[1].Peninsula AND (gMM[GROUP1_1].Status.RemoteInterface.Door OR gMM[GROUP1_2].Status.RemoteInterface.Door);
	GuardPeninsula[2]		:= gBayConfig[2].Peninsula AND (gMM[GROUP2_1].Status.RemoteInterface.Door OR gMM[GROUP2_2].Status.RemoteInterface.Door);
	GuardPeninsula[3]		:= gBayConfig[3].Peninsula AND (gMM[GROUP3_1].Status.RemoteInterface.Door OR gMM[GROUP3_2].Status.RemoteInterface.Door); 
	GuardPeninsula[4]		:= gBayConfig[4].Peninsula AND (gMM[GROUP4_1].Status.RemoteInterface.Door OR gMM[GROUP4_2].Status.RemoteInterface.Door);
	GuardPeninsula[5]		:= gBayConfig[5].Peninsula AND (gMM[GROUP5_1].Status.RemoteInterface.Door OR gMM[GROUP5_2].Status.RemoteInterface.Door);
	
	//Cumulative bit
	GuardHandling		:= Guard1.Open
							OR Guard2.Open
							OR Guard3.Open
							OR Guard4.Open
							OR Guard5.Open
							OR Guard6.Open
							OR Guard7.Open
							OR Guard8.Open
							OR Guard9.Open
							OR Guard10.Open
							OR Guard11.Open
							OR Guard12.Open
							OR Guard13.Open
							OR PresenceBay1.Open
							OR PresenceBay2.Open
							OR PresenceBay3.Open;
	
	GuardHandlingSide	:= Guard1.Open
							OR Guard2.Open
							OR Guard3.Open
							OR Guard4.Open
							OR Guard5.Open
							OR Guard6.Open
							OR Guard7.Open
							OR Guard8.Open;
	
	GuardHandlingConfirmed		:= Zone2.ConfirmedActive
									OR Zone3.ConfirmedActive
									OR Zone4.ConfirmedActive
									OR Zone5.ConfirmedActive
									OR Zone6.ConfirmedActive
									OR Zone7.ConfirmedActive;
	
	GuardHandlingNotConfirmed	:= Zone2.NotConfirmedActive
									OR Zone3.NotConfirmedActive
									OR Zone4.NotConfirmedActive
									OR Zone5.NotConfirmedActive
									OR Zone6.NotConfirmedActive
									OR Zone7.NotConfirmedActive;
	
	GuardHandlingFault	:= Guard1.Faulty 
							OR Guard2.Faulty
							OR Guard3.Faulty
							OR Guard4.Faulty
							OR Guard5.Faulty
							OR Guard6.Faulty
							OR Guard7.Faulty
							OR Guard8.Faulty
							OR Guard9.Faulty
							OR Guard10.Faulty
							OR Guard11.Faulty
							OR Guard12.Faulty
							OR Guard13.Faulty
							OR PresenceBay1.Faulty
							OR PresenceBay2.Faulty
							OR PresenceBay3.Faulty;

	GuardGroup			:= GuardBay[1].Open
							OR GuardBay[2].Open
							OR GuardBay[3].Open
							OR GuardBay[4].Open
							OR GuardBay[5].Open;
	
	GuardGroupFault		:= GuardBay[1].Faulty 
							OR GuardBay[2].Faulty
							OR GuardBay[3].Faulty
							OR GuardBay[4].Faulty
							OR GuardBay[5].Faulty;
	
	GuardPeninsulaTot		:= NOT gPeninsulaGuardsOk;
	
	GuardPeninsulaFiltered	:= GuardPeninsulaTot AND 
								NOT GuardPeninsula[1] AND
								NOT GuardPeninsula[2] AND
								NOT GuardPeninsula[3] AND
								NOT GuardPeninsula[4] AND
								NOT GuardPeninsula[5];
	
	PackML.Status.RemoteInterface.Door			:= GuardHandling OR GuardGroup OR GuardPeninsulaTot;
	gHandlingInterface.Status.DoorHandlingSide	:= GuardHandlingSide;
	gHandlingInterface.Status.DoorConfirmed		:= GuardHandlingConfirmed;
	gHandlingInterface.Status.DoorNotConfirmed	:= GuardHandlingNotConfirmed;
	gHandlingInterface.Status.DoorFaulty		:= GuardHandlingFault OR GuardGroupFault;
		
	//Mode selector
	gEnableModeChange	:= PackML.Status.StateCurrent = ABORTED OR PackML.Status.StateCurrent = STOPPED;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Guard diagnostic
	//
	
	//Guard 1
	HandlingHMI.Safety.Guard[1].Confirm			:= Guard1.ConfirmReq;
	HandlingHMI.Safety.Guard[1].Open			:= Guard1.Open;
	HandlingHMI.Safety.Guard[1].Unlock			:= Guard1.Unlocked;
	HandlingHMI.Safety.Guard[1].Lock1oo2		:= Guard1.Fault1oo2;
	HandlingHMI.Safety.Guard[1].LockSafety		:= Guard1.FaultLockOpen;
	HandlingHMI.Safety.Guard[1].ShortCircuit	:= Guard1.FaultShortDiag;
	
	//Guard 2
	HandlingHMI.Safety.Guard[2].Confirm			:= Guard2.ConfirmReq;
	HandlingHMI.Safety.Guard[2].Open			:= Guard2.Open;
	HandlingHMI.Safety.Guard[2].Unlock			:= Guard2.Unlocked;
	HandlingHMI.Safety.Guard[2].Lock1oo2		:= Guard2.Fault1oo2;
	HandlingHMI.Safety.Guard[2].LockSafety		:= Guard2.FaultLockOpen;
	HandlingHMI.Safety.Guard[2].ShortCircuit	:= Guard2.FaultShortDiag;
	
	//Guard 3
	HandlingHMI.Safety.Guard[3].Confirm			:= Guard3.ConfirmReq;
	HandlingHMI.Safety.Guard[3].Open			:= Guard3.Open;
	HandlingHMI.Safety.Guard[3].Unlock			:= Guard3.Unlocked;
	HandlingHMI.Safety.Guard[3].Lock1oo2		:= Guard3.Fault1oo2;
	HandlingHMI.Safety.Guard[3].LockSafety		:= Guard3.FaultLockOpen;
	HandlingHMI.Safety.Guard[3].ShortCircuit	:= Guard3.FaultShortDiag;
	
	//Guard 4
	HandlingHMI.Safety.Guard[4].Confirm			:= Guard4.ConfirmReq;
	HandlingHMI.Safety.Guard[4].Open			:= Guard4.Open;
	HandlingHMI.Safety.Guard[4].Unlock			:= Guard4.Unlocked;
	HandlingHMI.Safety.Guard[4].Lock1oo2		:= Guard4.Fault1oo2;
	HandlingHMI.Safety.Guard[4].LockSafety		:= Guard4.FaultLockOpen;
	HandlingHMI.Safety.Guard[4].ShortCircuit	:= Guard4.FaultShortDiag;
	
	//Guard 5
	HandlingHMI.Safety.Guard[5].Confirm			:= Guard5.ConfirmReq;
	HandlingHMI.Safety.Guard[5].Open			:= Guard5.Open;
	HandlingHMI.Safety.Guard[5].Unlock			:= Guard5.Unlocked;
	HandlingHMI.Safety.Guard[5].Lock1oo2		:= Guard5.Fault1oo2;
	HandlingHMI.Safety.Guard[5].LockSafety		:= Guard5.FaultLockOpen;
	HandlingHMI.Safety.Guard[5].ShortCircuit	:= Guard5.FaultShortDiag;
	
	//Guard 6
	HandlingHMI.Safety.Guard[6].Confirm			:= Guard6.ConfirmReq;
	HandlingHMI.Safety.Guard[6].Open			:= Guard6.Open;
	HandlingHMI.Safety.Guard[6].Unlock			:= Guard6.Unlocked;
	HandlingHMI.Safety.Guard[6].Lock1oo2		:= Guard6.Fault1oo2;
	HandlingHMI.Safety.Guard[6].LockSafety		:= Guard6.FaultLockOpen;
	HandlingHMI.Safety.Guard[6].ShortCircuit	:= Guard6.FaultShortDiag;
	
	//Guard 7
	HandlingHMI.Safety.Guard[7].Confirm			:= Guard7.ConfirmReq;
	HandlingHMI.Safety.Guard[7].Open			:= Guard7.Open;
	HandlingHMI.Safety.Guard[7].Unlock			:= Guard7.Unlocked;
	HandlingHMI.Safety.Guard[7].Lock1oo2		:= Guard7.Fault1oo2;
	HandlingHMI.Safety.Guard[7].LockSafety		:= Guard7.FaultLockOpen;
	HandlingHMI.Safety.Guard[7].ShortCircuit	:= Guard7.FaultShortDiag;
	
	//Guard 8
	HandlingHMI.Safety.Guard[8].Confirm			:= Guard8.ConfirmReq;
	HandlingHMI.Safety.Guard[8].Open			:= Guard8.Open;
	HandlingHMI.Safety.Guard[8].Unlock			:= Guard8.Unlocked;
	HandlingHMI.Safety.Guard[8].Lock1oo2		:= Guard8.Fault1oo2;
	HandlingHMI.Safety.Guard[8].LockSafety		:= Guard8.FaultLockOpen;
	HandlingHMI.Safety.Guard[8].ShortCircuit	:= Guard8.FaultShortDiag;

	//Guard 9
	HandlingHMI.Safety.Guard[9].Confirm			:= Guard9.ConfirmReq;
	HandlingHMI.Safety.Guard[9].Open			:= Guard9.Open;
	HandlingHMI.Safety.Guard[9].Unlock			:= Guard9.Unlocked;
	HandlingHMI.Safety.Guard[9].Lock1oo2		:= Guard9.Fault1oo2;
	HandlingHMI.Safety.Guard[9].LockSafety		:= Guard9.FaultLockOpen;
	HandlingHMI.Safety.Guard[9].ShortCircuit	:= Guard9.FaultShortDiag;
	
	//Guard 10
	HandlingHMI.Safety.Guard[10].Confirm		:= Guard10.ConfirmReq;
	HandlingHMI.Safety.Guard[10].Open			:= Guard10.Open;
	HandlingHMI.Safety.Guard[10].Unlock			:= Guard10.Unlocked;
	HandlingHMI.Safety.Guard[10].Lock1oo2		:= Guard10.Fault1oo2;
	HandlingHMI.Safety.Guard[10].LockSafety		:= Guard10.FaultLockOpen;
	HandlingHMI.Safety.Guard[10].ShortCircuit	:= Guard10.FaultShortDiag;
	
	//Guard 11
	HandlingHMI.Safety.Guard[11].Confirm		:= Guard11.ConfirmReq;
	HandlingHMI.Safety.Guard[11].Open			:= Guard11.Open;
	HandlingHMI.Safety.Guard[11].Unlock			:= Guard11.Unlocked;
	HandlingHMI.Safety.Guard[11].Lock1oo2		:= Guard11.Fault1oo2;
	HandlingHMI.Safety.Guard[11].LockSafety		:= Guard11.FaultLockOpen;
	HandlingHMI.Safety.Guard[11].ShortCircuit	:= Guard11.FaultShortDiag;
	
	//Guard 12
	HandlingHMI.Safety.Guard[12].Confirm		:= Guard12.ConfirmReq;
	HandlingHMI.Safety.Guard[12].Open			:= Guard12.Open;
	HandlingHMI.Safety.Guard[12].Unlock			:= Guard12.Unlocked;
	HandlingHMI.Safety.Guard[12].Lock1oo2		:= Guard12.Fault1oo2;
	HandlingHMI.Safety.Guard[12].LockSafety		:= Guard12.FaultLockOpen;
	HandlingHMI.Safety.Guard[12].ShortCircuit	:= Guard12.FaultShortDiag;
	
	//Guard 13
	HandlingHMI.Safety.Guard[13].Confirm		:= Guard13.ConfirmReq;
	HandlingHMI.Safety.Guard[13].Open			:= Guard13.Open;
	HandlingHMI.Safety.Guard[13].Unlock			:= Guard13.Unlocked;
	HandlingHMI.Safety.Guard[13].Lock1oo2		:= Guard13.Fault1oo2;
	HandlingHMI.Safety.Guard[13].LockSafety		:= Guard13.FaultLockOpen;
	HandlingHMI.Safety.Guard[13].ShortCircuit	:= Guard13.FaultShortDiag;
	
	//Bay presence 1
	HandlingHMI.Safety.PresenceBay[1].Confirm		:= FALSE;
	HandlingHMI.Safety.PresenceBay[1].Open			:= PresenceBay1.Open;
	HandlingHMI.Safety.PresenceBay[1].Unlock		:= FALSE;
	HandlingHMI.Safety.PresenceBay[1].Lock1oo2		:= PresenceBay1.Fault1oo2;
	HandlingHMI.Safety.PresenceBay[1].LockSafety	:= FALSE;
	HandlingHMI.Safety.PresenceBay[1].ShortCircuit	:= PresenceBay1.FaultShortSafety;
	
	//Bay presence 2
	HandlingHMI.Safety.PresenceBay[2].Confirm		:= FALSE;
	HandlingHMI.Safety.PresenceBay[2].Open			:= PresenceBay2.Open;
	HandlingHMI.Safety.PresenceBay[2].Unlock		:= FALSE;
	HandlingHMI.Safety.PresenceBay[2].Lock1oo2		:= PresenceBay2.Fault1oo2;
	HandlingHMI.Safety.PresenceBay[2].LockSafety	:= FALSE;
	HandlingHMI.Safety.PresenceBay[2].ShortCircuit	:= PresenceBay2.FaultShortSafety;
	
	//Bay presence 3
	HandlingHMI.Safety.PresenceBay[3].Confirm		:= FALSE;
	HandlingHMI.Safety.PresenceBay[3].Open			:= PresenceBay3.Open;
	HandlingHMI.Safety.PresenceBay[3].Unlock		:= FALSE;
	HandlingHMI.Safety.PresenceBay[3].Lock1oo2		:= PresenceBay3.Fault1oo2;
	HandlingHMI.Safety.PresenceBay[3].LockSafety	:= FALSE;
	HandlingHMI.Safety.PresenceBay[3].ShortCircuit	:= PresenceBay3.FaultShortSafety;
	
	//Bay presence 4
	HandlingHMI.Safety.PresenceBay[4].Confirm		:= FALSE;
	HandlingHMI.Safety.PresenceBay[4].Open			:= FALSE;
	HandlingHMI.Safety.PresenceBay[4].Unlock		:= FALSE;
	HandlingHMI.Safety.PresenceBay[4].Lock1oo2		:= FALSE;
	HandlingHMI.Safety.PresenceBay[4].LockSafety	:= FALSE;
	HandlingHMI.Safety.PresenceBay[4].ShortCircuit	:= FALSE;
	
	//Bay presence 5
	HandlingHMI.Safety.PresenceBay[5].Confirm		:= FALSE;
	HandlingHMI.Safety.PresenceBay[5].Open			:= FALSE;
	HandlingHMI.Safety.PresenceBay[5].Unlock		:= FALSE;
	HandlingHMI.Safety.PresenceBay[5].Lock1oo2		:= FALSE;
	HandlingHMI.Safety.PresenceBay[5].LockSafety	:= FALSE;
	HandlingHMI.Safety.PresenceBay[5].ShortCircuit	:= FALSE;
	
	//Guard bay 1
	HandlingHMI.Safety.GuardBay[1].Confirm			:= FALSE;
	HandlingHMI.Safety.GuardBay[1].Open				:= GuardBay[1].Open OR gBayConfig[1].Peninsula AND (GuardPeninsula[1] OR GuardPeninsulaFiltered);
	HandlingHMI.Safety.GuardBay[1].Unlock			:= FALSE;
	HandlingHMI.Safety.GuardBay[1].Lock1oo2			:= GuardBay[1].Fault1oo2;
	HandlingHMI.Safety.GuardBay[1].LockSafety		:= FALSE;
	HandlingHMI.Safety.GuardBay[1].ShortCircuit		:= GuardBay[1].FaultShortSafety;

	//Guard bay 2
	HandlingHMI.Safety.GuardBay[2].Confirm			:= FALSE;
	HandlingHMI.Safety.GuardBay[2].Open				:= GuardBay[2].Open OR gBayConfig[2].Peninsula AND (GuardPeninsula[2] OR GuardPeninsulaFiltered);
	HandlingHMI.Safety.GuardBay[2].Unlock			:= FALSE;
	HandlingHMI.Safety.GuardBay[2].Lock1oo2			:= GuardBay[2].Fault1oo2;
	HandlingHMI.Safety.GuardBay[2].LockSafety		:= FALSE;
	HandlingHMI.Safety.GuardBay[2].ShortCircuit		:= GuardBay[2].FaultShortSafety;

	//Guard bay 3
	HandlingHMI.Safety.GuardBay[3].Confirm			:= FALSE;
	HandlingHMI.Safety.GuardBay[3].Open				:= GuardBay[3].Open OR gBayConfig[3].Peninsula AND (GuardPeninsula[3] OR GuardPeninsulaFiltered);
	HandlingHMI.Safety.GuardBay[3].Unlock			:= FALSE;
	HandlingHMI.Safety.GuardBay[3].Lock1oo2			:= GuardBay[3].Fault1oo2;
	HandlingHMI.Safety.GuardBay[3].LockSafety		:= FALSE;
	HandlingHMI.Safety.GuardBay[3].ShortCircuit		:= GuardBay[3].FaultShortSafety;

	//Guard bay 4
	HandlingHMI.Safety.GuardBay[4].Confirm			:= FALSE;
	HandlingHMI.Safety.GuardBay[4].Open				:= GuardBay[4].Open OR gBayConfig[4].Peninsula AND (GuardPeninsula[4] OR GuardPeninsulaFiltered);
	HandlingHMI.Safety.GuardBay[4].Unlock			:= FALSE;
	HandlingHMI.Safety.GuardBay[4].Lock1oo2			:= GuardBay[4].Fault1oo2;
	HandlingHMI.Safety.GuardBay[4].LockSafety		:= FALSE;
	HandlingHMI.Safety.GuardBay[4].ShortCircuit		:= GuardBay[4].FaultShortSafety;

	//Guard bay 5
	HandlingHMI.Safety.GuardBay[5].Confirm			:= FALSE;
	HandlingHMI.Safety.GuardBay[5].Open				:= GuardBay[5].Open OR gBayConfig[5].Peninsula AND (GuardPeninsula[5] OR GuardPeninsulaFiltered);
	HandlingHMI.Safety.GuardBay[5].Unlock			:= FALSE;
	HandlingHMI.Safety.GuardBay[5].Lock1oo2			:= GuardBay[5].Fault1oo2;
	HandlingHMI.Safety.GuardBay[5].LockSafety		:= FALSE;
	HandlingHMI.Safety.GuardBay[5].ShortCircuit		:= GuardBay[5].FaultShortSafety;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Emergency
	//
	EmgyHandling		:= HandlingHMI.Safety.Emergency[1].Pressed OR
							HandlingHMI.Safety.Emergency[2].Pressed OR
							HandlingHMI.Safety.Emergency[3].Pressed OR
							HandlingHMI.Safety.Emergency[4].Pressed AND HandlingConfig.Optional.OP4_5 OR
							HandlingHMI.Safety.Emergency[5].Pressed AND HandlingConfig.Optional.OP4_5 OR
							HandlingHMI.Safety.Emergency[6].Pressed OR
							HandlingHMI.Safety.Emergency[7].Pressed OR
							HandlingHMI.Safety.Emergency[15].Pressed OR
							HandlingHMI.Safety.EmgyCabinetControl.Pressed;
	
	EmgyHandlingFault	:= HandlingHMI.Safety.Emergency[1].ShortCircuit OR
							HandlingHMI.Safety.Emergency[2].ShortCircuit OR
							HandlingHMI.Safety.Emergency[3].ShortCircuit OR
							HandlingHMI.Safety.Emergency[4].ShortCircuit AND HandlingConfig.Optional.OP4_5 OR
							HandlingHMI.Safety.Emergency[5].ShortCircuit AND HandlingConfig.Optional.OP4_5 OR
							HandlingHMI.Safety.Emergency[6].ShortCircuit OR
							HandlingHMI.Safety.Emergency[7].ShortCircuit OR	
							HandlingHMI.Safety.Emergency[15].ShortCircuit OR
							HandlingHMI.Safety.EmgyCabinetControl.ShortCircuit;

	EmgyGroup			:= NOT gBayEmgy;
	
	EmgyGroupFiltered	:= EmgyGroup AND
							NOT gMM[GROUP1_1].Status.RemoteInterface.Emergency AND
							NOT gMM[GROUP2_1].Status.RemoteInterface.Emergency AND
							NOT gMM[GROUP3_1].Status.RemoteInterface.Emergency AND
							NOT gMM[GROUP4_1].Status.RemoteInterface.Emergency AND
							NOT gMM[GROUP5_1].Status.RemoteInterface.Emergency;
	
	TON_EmgyGroupFiltered.IN	:= EmgyGroupFiltered;
	TON_EmgyGroupFiltered		(PT := T#500MS);
	
	EmgyGroupFault		:= gBayConfig[1].Presence AND NOT gBayConfig[1].Peninsula AND HandlingHMI.Safety.EmgyBay[1].ShortCircuit OR
							gBayConfig[2].Presence AND NOT gBayConfig[2].Peninsula AND HandlingHMI.Safety.EmgyBay[2].ShortCircuit OR
							gBayConfig[3].Presence AND NOT gBayConfig[3].Peninsula AND HandlingHMI.Safety.EmgyBay[3].ShortCircuit OR
							gBayConfig[4].Presence AND NOT gBayConfig[4].Peninsula AND HandlingHMI.Safety.EmgyBay[4].ShortCircuit OR
							gBayConfig[5].Presence AND NOT gBayConfig[5].Peninsula AND HandlingHMI.Safety.EmgyBay[5].ShortCircuit;
							
	PackML.Status.RemoteInterface.Emergency	:= EmgyHandling OR EmgyGroup;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Emergency bay diagnostic
	//
	HandlingHMI.Safety.EmgyBay[1].Pressed	:=  gBayConfig[1].Presence AND (
												NOT gBayConfig[1].Peninsula AND NOT siEmgyBay[1]
												OR gBayConfig[1].Peninsula AND gMM[GROUP1_1].Status.RemoteInterface.Emergency);
	
	HandlingHMI.Safety.EmgyBay[2].Pressed	:=  gBayConfig[2].Presence AND (
												NOT gBayConfig[2].Peninsula AND NOT siEmgyBay[2]
												OR gBayConfig[2].Peninsula AND gMM[GROUP2_1].Status.RemoteInterface.Emergency);
	
	HandlingHMI.Safety.EmgyBay[3].Pressed	:=  gBayConfig[3].Presence AND (
												NOT gBayConfig[3].Peninsula AND NOT siEmgyBay[3]
												OR gBayConfig[3].Peninsula AND gMM[GROUP3_1].Status.RemoteInterface.Emergency);
	
	HandlingHMI.Safety.EmgyBay[4].Pressed	:=  gBayConfig[4].Presence AND (
												NOT gBayConfig[4].Peninsula AND NOT siEmgyBay[4]
												OR gBayConfig[4].Peninsula AND gMM[GROUP4_1].Status.RemoteInterface.Emergency);
	
	HandlingHMI.Safety.EmgyBay[5].Pressed	:=  gBayConfig[5].Presence AND (
												NOT gBayConfig[5].Peninsula AND NOT siEmgyBay[5]
												OR gBayConfig[5].Peninsula AND gMM[GROUP5_1].Status.RemoteInterface.Emergency);
	
	
	HandlingHMI.Safety.EmgyBay[1].ShortCircuit	:= gBayConfig[1].Presence AND NOT gBayConfig[1].Peninsula AND NOT siEmgyBaySafeChannelOk[1];
	HandlingHMI.Safety.EmgyBay[2].ShortCircuit	:= gBayConfig[2].Presence AND NOT gBayConfig[2].Peninsula AND NOT siEmgyBaySafeChannelOk[2];
	HandlingHMI.Safety.EmgyBay[3].ShortCircuit	:= gBayConfig[3].Presence AND NOT gBayConfig[3].Peninsula AND NOT siEmgyBaySafeChannelOk[3];
	HandlingHMI.Safety.EmgyBay[4].ShortCircuit	:= gBayConfig[4].Presence AND NOT gBayConfig[4].Peninsula AND NOT siEmgyBaySafeChannelOk[4];
	HandlingHMI.Safety.EmgyBay[5].ShortCircuit	:= gBayConfig[5].Presence AND NOT gBayConfig[5].Peninsula AND NOT siEmgyBaySafeChannelOk[5];
	
	//Emergency pushbutton lamp
	doEmgyLamp[1]				:= HandlingHMI.Safety.Emergency[1].Pressed;
	doEmgyLamp[2]				:= HandlingHMI.Safety.Emergency[2].Pressed;
	doEmgyLamp[3]				:= HandlingHMI.Safety.Emergency[3].Pressed;
	doEmgyLamp[4]				:= HandlingHMI.Safety.Emergency[4].Pressed;
	doEmgyLamp[5]				:= HandlingHMI.Safety.Emergency[5].Pressed;
	doEmgyLamp[6]				:= HandlingHMI.Safety.Emergency[6].Pressed;
	doEmgyLamp[15]				:= HandlingHMI.Safety.Emergency[15].Pressed;
	doEmgyCabinetControlLamp	:= HandlingHMI.Safety.EmgyCabinetControl.Pressed;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Jog
	//
	HandlingHMI.Safety.Jog[2].Stop	:= HandlingHMI.Safety.Jog[2].Plugged AND diJogStopPressed;
	HandlingHMI.Safety.Jog[3].Stop	:= HandlingHMI.Safety.Jog[3].Plugged AND diJogStopPressed;
	HandlingHMI.Safety.Jog[4].Stop	:= HandlingHMI.Safety.Jog[4].Plugged AND diJogStopPressedOp4_5;
	HandlingHMI.Safety.Jog[5].Stop	:= HandlingHMI.Safety.Jog[5].Plugged AND diJogStopPressedOp4_5;
	HandlingHMI.Safety.Jog[6].Stop	:= HandlingHMI.Safety.Jog[6].Plugged AND diJogStopPressed;
	HandlingHMI.Safety.Jog[7].Stop	:= HandlingHMI.Safety.Jog[7].Plugged AND diJogStopPressed;
	HandlingHMI.Safety.Jog[8].Stop	:= HandlingHMI.Safety.Jog[8].Plugged AND diJogStopPressed;
	
	HandlingHMI.Safety.JogBay[1].Stop	:= HandlingHMI.Safety.JogBay[1].Plugged AND diJogStopPressed;
	HandlingHMI.Safety.JogBay[2].Stop	:= HandlingHMI.Safety.JogBay[2].Plugged AND diJogStopPressed;
	HandlingHMI.Safety.JogBay[3].Stop	:= HandlingHMI.Safety.JogBay[3].Plugged AND diJogStopPressed;	
	HandlingHMI.Safety.JogBay[4].Stop	:= HandlingHMI.Safety.JogBay[4].Plugged AND diJogStopPressedBay4_5;
	HandlingHMI.Safety.JogBay[5].Stop	:= HandlingHMI.Safety.JogBay[5].Plugged AND diJogStopPressedBay4_5;
	
	HandlingHMI.Safety.Jog[2].ShCircStop	:= HandlingHMI.Safety.Jog[2].Plugged AND diJogShCircStop;
	HandlingHMI.Safety.Jog[3].ShCircStop	:= HandlingHMI.Safety.Jog[3].Plugged AND diJogShCircStop;
	HandlingHMI.Safety.Jog[4].ShCircStop	:= HandlingHMI.Safety.Jog[4].Plugged AND diJogShCircStopOp4_5;
	HandlingHMI.Safety.Jog[5].ShCircStop	:= HandlingHMI.Safety.Jog[5].Plugged AND diJogShCircStopOp4_5;
	HandlingHMI.Safety.Jog[6].ShCircStop	:= HandlingHMI.Safety.Jog[6].Plugged AND diJogShCircStop;
	HandlingHMI.Safety.Jog[7].ShCircStop	:= HandlingHMI.Safety.Jog[7].Plugged AND diJogShCircStop;
	HandlingHMI.Safety.Jog[8].ShCircStop	:= HandlingHMI.Safety.Jog[8].Plugged AND diJogShCircStop;
	
	HandlingHMI.Safety.JogBay[1].ShCircStop	:= HandlingHMI.Safety.JogBay[1].Plugged AND diJogShCircStop;
	HandlingHMI.Safety.JogBay[2].ShCircStop	:= HandlingHMI.Safety.JogBay[2].Plugged AND diJogShCircStop;
	HandlingHMI.Safety.JogBay[3].ShCircStop	:= HandlingHMI.Safety.JogBay[3].Plugged AND diJogShCircStop;
	HandlingHMI.Safety.JogBay[4].ShCircStop	:= HandlingHMI.Safety.JogBay[4].Plugged AND diJogShCircStopBay4_5;
	HandlingHMI.Safety.JogBay[5].ShCircStop	:= HandlingHMI.Safety.JogBay[5].Plugged AND diJogShCircStopBay4_5;
	
	gHandJogPlugged	:= HandlingHMI.Safety.Jog[2].Plugged OR
						HandlingHMI.Safety.Jog[3].Plugged OR
						HandlingHMI.Safety.Jog[4].Plugged OR
						HandlingHMI.Safety.Jog[5].Plugged OR
						HandlingHMI.Safety.Jog[6].Plugged OR
						HandlingHMI.Safety.Jog[7].Plugged OR
						HandlingHMI.Safety.Jog[8].Plugged OR
						HandlingHMI.Safety.JogBay[1].Plugged OR
						HandlingHMI.Safety.JogBay[2].Plugged OR
						HandlingHMI.Safety.JogBay[3].Plugged OR
						HandlingHMI.Safety.JogBay[4].Plugged OR
						HandlingHMI.Safety.JogBay[5].Plugged;
	
	JogFault		:= HandlingHMI.Safety.Jog[2].ShCircPlug OR
						HandlingHMI.Safety.Jog[3].ShCircPlug OR
						(HandlingHMI.Safety.Jog[4].ShCircPlug AND HandlingConfig.Optional.OP4_5) OR
						(HandlingHMI.Safety.Jog[5].ShCircPlug AND HandlingConfig.Optional.OP4_5) OR
						HandlingHMI.Safety.Jog[6].ShCircPlug OR
						HandlingHMI.Safety.Jog[7].ShCircPlug OR
						HandlingHMI.Safety.Jog[8].ShCircPlug OR
						gBayConfig[1].Presence AND HandlingHMI.Safety.JogBay[1].ShCircPlug OR
						gBayConfig[2].Presence AND HandlingHMI.Safety.JogBay[2].ShCircPlug OR
						gBayConfig[3].Presence AND HandlingHMI.Safety.JogBay[3].ShCircPlug OR
						gBayConfig[4].Presence AND HandlingHMI.Safety.JogBay[4].ShCircPlug OR
						gBayConfig[5].Presence AND HandlingHMI.Safety.JogBay[5].ShCircPlug;
	
	JogStop			:= HandlingHMI.Safety.Jog[2].Stop OR
						HandlingHMI.Safety.Jog[3].Stop OR
						HandlingHMI.Safety.Jog[4].Stop OR
						HandlingHMI.Safety.Jog[5].Stop OR
						HandlingHMI.Safety.Jog[6].Stop OR
						HandlingHMI.Safety.Jog[7].Stop OR
						HandlingHMI.Safety.Jog[8].Stop OR
						HandlingHMI.Safety.JogBay[1].Stop OR
						HandlingHMI.Safety.JogBay[2].Stop OR
						HandlingHMI.Safety.JogBay[3].Stop OR
						HandlingHMI.Safety.JogBay[4].Stop OR
						HandlingHMI.Safety.JogBay[5].Stop;
	
	JogStopFault	:= HandlingHMI.Safety.Jog[2].ShCircStop OR
						HandlingHMI.Safety.Jog[3].ShCircStop OR
						(HandlingHMI.Safety.Jog[4].ShCircStop AND HandlingConfig.Optional.OP4_5) OR
						(HandlingHMI.Safety.Jog[5].ShCircStop AND HandlingConfig.Optional.OP4_5) OR
						HandlingHMI.Safety.Jog[6].ShCircStop OR
						HandlingHMI.Safety.Jog[7].ShCircStop OR
						HandlingHMI.Safety.Jog[8].ShCircStop OR
						gBayConfig[1].Presence AND HandlingHMI.Safety.JogBay[1].ShCircStop OR
						gBayConfig[2].Presence AND HandlingHMI.Safety.JogBay[2].ShCircStop OR
						gBayConfig[3].Presence AND HandlingHMI.Safety.JogBay[3].ShCircStop OR
						gBayConfig[4].Presence AND HandlingHMI.Safety.JogBay[4].ShCircStop OR
						gBayConfig[5].Presence AND HandlingHMI.Safety.JogBay[5].ShCircStop;
		
END_ACTION
