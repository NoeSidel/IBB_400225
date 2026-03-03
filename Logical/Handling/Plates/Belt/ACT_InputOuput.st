(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: Belt
 * File: ACT_InputOuput.st
 ********************************************************************
 * Input and output custom code
 ********************************************************************) 

ACTION ACT_InputOuput: 
	
	MasterGearIn	:= Parameters.MasterGearIn;
	MasterGearOut	:= Parameters.MasterGearOut;

	//Axis cam
	IF AxisCam.UpdateDone OR NOT AxisCam.Active OR AxisCam.StatusID <> 0 THEN
		AxisCam.Update := FALSE;
	END_IF

	IF AxisCam.InSync THEN
		CASE StAutomatUpdate OF
			0:
				//Check if parameters changed
				IF (MasterGearIn <> OldMasterGearIn OR 
					MasterGearOut <> OldMasterGearOut)
					AND	AxisCam.Active AND NOT AxisCam.UpdateDone THEN
			
					//Lock parameter changes
					AxisCamPar.ParLock	:= 2;
					AxisCam.Update		:= TRUE;
					StAutomatUpdate		:= 5;
			
				END_IF
			
			5:
				//Wait for update to complete
				IF AxisCam.UpdateDone THEN
					StAutomatUpdate	:= 10;
				END_IF
			
			10:
				//Update automat structure
				ACT_InitAutomat;
			
				OldMasterGearIn		:= MasterGearIn;
				OldMasterGearOut	:= MasterGearOut;
	
				//Unlock parameter changes
				AxisCamPar.ParLock	:= 0;
	
				AxisCam.Update 		:= TRUE;
				StAutomatUpdate		:= 15;
	
			15:
				//Wait for update to complete
				IF AxisCam.UpdateDone THEN
					StAutomatUpdate	:= 20;
				END_IF	
					
			20:
				//Send signal 2
				AxisCam.Signal2		:= TRUE;
				StAutomatUpdate		:= 25;
				
			25:
				//Wait for signal 2 to be used
				IF TON_Signal2Used.Q THEN
					AxisCam.Signal2	:= FALSE;
					StAutomatUpdate	:= 30;
				END_IF
			
			30:
				//Go back to idle
				StAutomatUpdate	:= 0;
			
		END_CASE
	ELSE
		//Automat not active - reset commands
		StAutomatUpdate	:= 0;
		AxisCam.Signal2	:= FALSE;
	END_IF
	
	TON_Signal2Used.IN	:= AxisCam.Signal2;
	TON_Signal2Used(PT := T#1s);
	
	END_ACTION
