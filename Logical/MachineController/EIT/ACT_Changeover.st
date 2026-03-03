
ACTION ACT_Changeover: 

	//If optional is disabled, disable startup
	IF NOT MCConfig.Optional.IntelliChangeover THEN
		MCHmi.Startup.IntelliChangeover	:= FALSE;
	END_IF

	VAR_ChangeOver.ToHLI.OptionActive	:= MCHmi.Startup.IntelliChangeover;
	VAR_ChangeOver.ToHLI.ActualRecipe	:= gMM[MC].Status.FileManager.RecInUse;
	
	//Intelli changeover enabled
	IF MCHmi.Startup.IntelliChangeover THEN
	
		//Label to apply
		IF GroupNthArray[GROUP1_1] > 0 THEN
			gRollInterface[GROUP1_1].Cmd.LabelToApply	:= UDINT_TO_UINT(MIN(VAR_ChangeOver.FromHLI.BottleToProduce / GroupNthArray[GROUP1_1], UINT_MAX));
			gRollInterface[GROUP2_1].Cmd.LabelToApply	:= gRollInterface[GROUP1_1].Cmd.LabelToApply;
			gRollInterface[GROUP3_1].Cmd.LabelToApply	:= gRollInterface[GROUP1_1].Cmd.LabelToApply;
		END_IF
		
		CASE StChangeover OF
			0:
				//Initialize variables
				gRollInterface[GROUP1_1].Cmd.ChangeoverCmd	:= FALSE;
				gRollInterface[GROUP2_1].Cmd.ChangeoverCmd	:= FALSE;
				gRollInterface[GROUP3_1].Cmd.ChangeoverCmd	:= FALSE;	

				VAR_ChangeOver.ToHLI.ReelChangeReq			:= 0;
				VAR_ChangeOver.ToHLI.ChangeDone				:= FALSE;

				//Wait for prepare signal
				IF VAR_ChangeOver.FromHLI.PrepareForChange THEN
					StChangeover	:= 10;
				END_IF
			
			10:
				//Check if reel change is requested
				IF VAR_ChangeOver.FromHLI.ProductToLoad <> VAR_ChangeOver.ToHLI.ActualProduct THEN
					StChangeover	:= 20;
				ELSE
					StChangeover	:= 100;						//No label change requested, skip section
				END_IF
			
			20:
				//Send reel change request to HLI
				ReadyForChange	:= TRUE;
				
				//Group 1
				IF gMM[GROUP1_1].Enable THEN
					VAR_ChangeOver.ToHLI.ReelChangeReq.0	:= gRollInterface[GROUP1_1].Status.ReadyForChangeA;
					VAR_ChangeOver.ToHLI.ReelChangeReq.1	:= gRollInterface[GROUP1_1].Status.ReadyForChangeB;
					ReadyForChange							:= ReadyForChange AND (gRollInterface[GROUP1_1].Status.ReadyForChangeA OR gRollInterface[GROUP1_1].Status.ReadyForChangeB);
				END_IF
				
				//Group 2
				IF gMM[GROUP2_1].Enable THEN
					VAR_ChangeOver.ToHLI.ReelChangeReq.2	:= gRollInterface[GROUP2_1].Status.ReadyForChangeA;
					VAR_ChangeOver.ToHLI.ReelChangeReq.3	:= gRollInterface[GROUP2_1].Status.ReadyForChangeB;
					ReadyForChange							:= ReadyForChange AND (gRollInterface[GROUP2_1].Status.ReadyForChangeA OR gRollInterface[GROUP2_1].Status.ReadyForChangeB);
				END_IF
		
				//Group 3
				IF gMM[GROUP3_1].Enable THEN
					VAR_ChangeOver.ToHLI.ReelChangeReq.4	:= gRollInterface[GROUP3_1].Status.ReadyForChangeA;
					VAR_ChangeOver.ToHLI.ReelChangeReq.5	:= gRollInterface[GROUP3_1].Status.ReadyForChangeB;
					ReadyForChange							:= ReadyForChange AND (gRollInterface[GROUP3_1].Status.ReadyForChangeA OR gRollInterface[GROUP3_1].Status.ReadyForChangeB);
				END_IF
			
				//Wait for acknowledge from operator
				IF VAR_ChangeOver.FromHLI.ReelChangeDone = VAR_ChangeOver.ToHLI.ReelChangeReq AND ReadyForChange THEN
					StChangeover	:= 30;
				END_IF
			
			30:
				//Wait for end of production
				IF VAR_ChangeOver.FromHLI.StopProduction THEN
					//Send changeover command to labeling stations
					gRollInterface[GROUP1_1].Cmd.ChangeoverCmd := gMM[GROUP1_1].Enable;
					gRollInterface[GROUP2_1].Cmd.ChangeoverCmd := gMM[GROUP2_1].Enable;
					gRollInterface[GROUP3_1].Cmd.ChangeoverCmd := gMM[GROUP3_1].Enable;

					StChangeover	:= 40;
				END_IF
			
			40:
				//Waif for all labeling station to be ready
				IF (NOT gMM[GROUP1_1].Enable OR gRollInterface[GROUP1_1].Status.ChangeoverDone) AND
					(NOT gMM[GROUP2_1].Enable OR gRollInterface[GROUP2_1].Status.ChangeoverDone) AND
					(NOT gMM[GROUP3_1].Enable OR gRollInterface[GROUP3_1].Status.ChangeoverDone) THEN

					gRollInterface[GROUP1_1].Cmd.ChangeoverCmd := FALSE;
					gRollInterface[GROUP2_1].Cmd.ChangeoverCmd := FALSE;
					gRollInterface[GROUP3_1].Cmd.ChangeoverCmd := FALSE;	
					
					VAR_ChangeOver.ToHLI.ActualProduct	:= VAR_ChangeOver.FromHLI.ProductToLoad;
					
					StChangeover	:= 100;
				END_IF;
			
			100:
				//Check if recipe change is requested
				IF VAR_ChangeOver.FromHLI.RecipeToLoad <> VAR_ChangeOver.ToHLI.ActualRecipe	THEN
					EITRecipeLoadRun	:= TRUE;				//Load new recipe

					StChangeover	:= 110;
				ELSE
					StChangeover	:= 200;						//No recipe change requested, skip section
				END_IF
				
			110:
				IF INT_TO_USINT(VAR_ChangeOver.FromHLI.RecipeToLoad) = gMM[MC].Status.FileManager.RecInUse THEN
					EITRecipeLoadRun	:= FALSE;
					StChangeover	:= 200;
				END_IF
			
			200:
				VAR_ChangeOver.ToHLI.ChangeDone	:= TRUE;

				//Wait for prepare signal to be low
				IF NOT VAR_ChangeOver.FromHLI.PrepareForChange THEN
					StChangeover	:= 0;
				END_IF
			
		END_CASE
	
	ELSE
		//Intelli changeover disabled
		StChangeover := 0;
		
		gRollInterface[GROUP1_1].Cmd.LabelToApply	:= 0;
		gRollInterface[GROUP2_1].Cmd.LabelToApply	:= 0;
		gRollInterface[GROUP3_1].Cmd.LabelToApply	:= 0;

		gRollInterface[GROUP1_1].Cmd.ChangeoverCmd	:= FALSE;
		gRollInterface[GROUP2_1].Cmd.ChangeoverCmd	:= FALSE;
		gRollInterface[GROUP3_1].Cmd.ChangeoverCmd	:= FALSE;	

		VAR_ChangeOver.ToHLI.ReelChangeReq			:= 0;
		VAR_ChangeOver.ToHLI.ChangeDone				:= FALSE;

	END_IF
	
	ChangeoverInProgress := StChangeover >= 40 AND StChangeover < 200; 
	
	//Watchdog
	TON_Watchdog.IN	:= VAR_ChangeOver.FromHLI.WatchDog = OldWatchdog AND MCHmi.Startup.IntelliChangeover;
	TON_Watchdog(PT := T#100s);

	VAR_ChangeOver.ToHLI.WatchDog	:= VAR_ChangeOver.FromHLI.WatchDog;

	IF MCHmi.Startup.IntelliChangeover THEN
		IF VAR_ChangeOver.FromHLI.WatchDog <> OldWatchdog THEN
			OldWatchdog	:= VAR_ChangeOver.FromHLI.WatchDog;
		END_IF
		
		ErrChangeoverComm	:= TON_Watchdog.Q;
	ELSE
		ErrChangeoverComm	:= FALSE;
		OldWatchdog	:= VAR_ChangeOver.FromHLI.WatchDog;
	END_IF

END_ACTION
