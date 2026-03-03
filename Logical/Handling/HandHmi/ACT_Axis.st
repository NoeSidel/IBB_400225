
ACTION ACT_Axis: 

	//////////////////////////////////////////////////////////////////////////////
	//
	// Device test page
	//
	
	//Default value
	IF NOT (HandlingHMI.DeviceTest.Sel.Carousel OR HandlingHMI.DeviceTest.Sel.Belt OR HandlingHMI.DeviceTest.Sel.Star1In OR HandlingHMI.DeviceTest.Sel.Star2In
		OR HandlingHMI.DeviceTest.Sel.Star1Out OR HandlingHMI.DeviceTest.Sel.Star2Out OR HandlingHMI.DeviceTest.Sel.Worm OR HandlingHMI.DeviceTest.Sel.Worm2
		OR HandlingHMI.DeviceTest.Sel.WormOut) THEN
		HandlingHMI.DeviceTest.Sel.Carousel := TRUE;
	END_IF
	
	IF PageDeviceTest THEN
	
		R_ReleaseBrake.CLK := HandlingHMI.DeviceTest.Cmd.ReleaseBrake;
		R_ReleaseBrake();

		F_ReleaseBrake.CLK := HandlingHMI.DeviceTest.Cmd.ReleaseBrake;
		F_ReleaseBrake();
		
		IF EDGEPOS(HandlingHMI.DeviceTest.Sel.Carousel) THEN
			HandlingHMI.DeviceTest.Cmd.ActPos			:= HandlingHMI.Carousel.ActPos;
			HandlingHMI.DeviceTest.Cmd.ActTorque		:= HandlingHMI.Carousel.ActTorque;
			HandlingHMI.DeviceTest.Cmd.ActTemp			:= HandlingHMI.Carousel.ActTemp;
			HandlingHMI.DeviceTest.Cmd.BrakeReleased	:= HandlingHMI.Carousel.BrakeReleased;
			HandlingHMI.DeviceTest.Cmd.Enabled			:= gModules[CAROUSEL].Enable;
			HandlingHMI.DeviceTest.Cmd.Powered			:= gModules[CAROUSEL].Status.Powered;
			HandlingHMI.DeviceTest.Cmd.Fault			:= HandlingHMI.Carousel.Fault;
			HandlingHMI.DeviceTest.Cmd.FirstHomeDone	:= HandlingHMI.Carousel.FirstHomeDone;
			HandlingHMI.DeviceTest.Cmd.IsHomed			:= CarouselVal.IsHomed;
			HandlingHMI.DeviceTest.Cmd.JogSpeed			:= HandlingConfig.Carousel.JogSpeed;
			HandlingHMI.DeviceTest.Cmd.SetPos			:= HandlingHMI.Carousel.SetPos;
			HandlingHMI.DeviceTest.Cmd.InitDone			:= gModules[CAROUSEL].Status.InitDone;
			HandlingHMI.DeviceTest.Cmd.InMovement		:= gModules[CAROUSEL].Status.ModuleInMovement;
			HandlingHMI.DeviceTest.Cmd.SyncActive		:= gModules[CAROUSEL].Status.SyncActive;
			HandlingHMI.DeviceTest.Cmd.ReleaseBrake		:= HandlingHMI.Carousel.ReleaseBrake;
			
			//Reset other buttons
			HandlingHMI.DeviceTest.Sel.Belt				:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star1In			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star2In			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star1Out			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star2Out			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Worm				:= FALSE;
			HandlingHMI.DeviceTest.Sel.Worm2			:= FALSE;
			HandlingHMI.DeviceTest.Sel.WormOut			:= FALSE;
				
		ELSIF EDGEPOS(HandlingHMI.DeviceTest.Sel.Belt) THEN
			HandlingHMI.DeviceTest.Cmd.ActPos			:= HandlingHMI.Belt.ActPos;
			HandlingHMI.DeviceTest.Cmd.ActTorque		:= HandlingHMI.Belt.ActTorque;
			HandlingHMI.DeviceTest.Cmd.ActTemp			:= HandlingHMI.Belt.ActTemp;
			HandlingHMI.DeviceTest.Cmd.BrakeReleased	:= HandlingHMI.Belt.BrakeReleased;
			HandlingHMI.DeviceTest.Cmd.Enabled			:= gModules[BELT].Enable;
			HandlingHMI.DeviceTest.Cmd.Powered			:= gModules[BELT].Status.Powered;
			HandlingHMI.DeviceTest.Cmd.Fault			:= HandlingHMI.Belt.Fault;
			HandlingHMI.DeviceTest.Cmd.FirstHomeDone	:= HandlingHMI.Belt.FirstHomeDone;
			HandlingHMI.DeviceTest.Cmd.IsHomed			:= BeltVal.IsHomed;
			HandlingHMI.DeviceTest.Cmd.JogSpeed			:= HandlingConfig.Belt.JogSpeed;
			HandlingHMI.DeviceTest.Cmd.SetPos			:= HandlingHMI.Belt.SetPos;
			HandlingHMI.DeviceTest.Cmd.InitDone			:= gModules[BELT].Status.InitDone;
			HandlingHMI.DeviceTest.Cmd.InMovement		:= gModules[BELT].Status.ModuleInMovement;
			HandlingHMI.DeviceTest.Cmd.SyncActive		:= gModules[BELT].Status.SyncActive;
			HandlingHMI.DeviceTest.Cmd.ReleaseBrake		:= HandlingHMI.Belt.ReleaseBrake;
			
			//Reset other buttons
			HandlingHMI.DeviceTest.Sel.Carousel			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star1In			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star2In			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star1Out			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star2Out			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Worm				:= FALSE;
			HandlingHMI.DeviceTest.Sel.Worm2			:= FALSE;
			HandlingHMI.DeviceTest.Sel.WormOut			:= FALSE;

		
		ELSIF EDGEPOS(HandlingHMI.DeviceTest.Sel.Star1In) THEN
			HandlingHMI.DeviceTest.Cmd.ActPos			:= HandlingHMI.Star1In.ActPos;
			HandlingHMI.DeviceTest.Cmd.ActTorque		:= HandlingHMI.Star1In.ActTorque;
			HandlingHMI.DeviceTest.Cmd.ActTemp			:= HandlingHMI.Star1In.ActTemp;
			HandlingHMI.DeviceTest.Cmd.BrakeReleased	:= HandlingHMI.Star1In.BrakeReleased;
			HandlingHMI.DeviceTest.Cmd.Enabled			:= gModules[STAR1IN].Enable;
			HandlingHMI.DeviceTest.Cmd.Powered			:= gModules[STAR1IN].Status.Powered;
			HandlingHMI.DeviceTest.Cmd.Fault			:= HandlingHMI.Star1In.Fault;
			HandlingHMI.DeviceTest.Cmd.FirstHomeDone	:= HandlingHMI.Star1In.FirstHomeDone;
			HandlingHMI.DeviceTest.Cmd.IsHomed			:= Star1InVal.IsHomed;
			HandlingHMI.DeviceTest.Cmd.JogSpeed			:= HandlingConfig.Star1In.JogSpeed;
			HandlingHMI.DeviceTest.Cmd.SetPos			:= HandlingHMI.Star1In.SetPos;
			HandlingHMI.DeviceTest.Cmd.InitDone			:= gModules[STAR1IN].Status.InitDone;
			HandlingHMI.DeviceTest.Cmd.InMovement		:= gModules[STAR1IN].Status.ModuleInMovement;
			HandlingHMI.DeviceTest.Cmd.SyncActive		:= gModules[STAR1IN].Status.SyncActive;
			HandlingHMI.DeviceTest.Cmd.ReleaseBrake		:= HandlingHMI.Star1In.ReleaseBrake;
		
			//Reset other buttons
			HandlingHMI.DeviceTest.Sel.Carousel			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Belt				:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star2In			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star1Out			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star2Out			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Worm				:= FALSE;
			HandlingHMI.DeviceTest.Sel.Worm2			:= FALSE;
			HandlingHMI.DeviceTest.Sel.WormOut			:= FALSE;
			
		ELSIF EDGEPOS(HandlingHMI.DeviceTest.Sel.Star2In) THEN
			HandlingHMI.DeviceTest.Cmd.ActPos			:= HandlingHMI.Star2In.ActPos;
			HandlingHMI.DeviceTest.Cmd.ActTorque		:= HandlingHMI.Star2In.ActTorque;
			HandlingHMI.DeviceTest.Cmd.ActTemp			:= HandlingHMI.Star2In.ActTemp;
			HandlingHMI.DeviceTest.Cmd.BrakeReleased	:= HandlingHMI.Star2In.BrakeReleased;
			HandlingHMI.DeviceTest.Cmd.Enabled			:= gModules[STAR2IN].Enable;
			HandlingHMI.DeviceTest.Cmd.Powered			:= gModules[STAR2IN].Status.Powered;
			HandlingHMI.DeviceTest.Cmd.Fault			:= HandlingHMI.Star2In.Fault;
			HandlingHMI.DeviceTest.Cmd.FirstHomeDone	:= HandlingHMI.Star2In.FirstHomeDone;
			HandlingHMI.DeviceTest.Cmd.IsHomed			:= Star2InVal.IsHomed;
			HandlingHMI.DeviceTest.Cmd.JogSpeed			:= HandlingConfig.Star2In.JogSpeed;
			HandlingHMI.DeviceTest.Cmd.SetPos			:= HandlingHMI.Star2In.SetPos;
			HandlingHMI.DeviceTest.Cmd.InitDone			:= gModules[STAR2IN].Status.InitDone;
			HandlingHMI.DeviceTest.Cmd.InMovement		:= gModules[STAR2IN].Status.ModuleInMovement;
			HandlingHMI.DeviceTest.Cmd.SyncActive		:= gModules[STAR2IN].Status.SyncActive;
			HandlingHMI.DeviceTest.Cmd.ReleaseBrake		:= HandlingHMI.Star2In.ReleaseBrake;
		
			//Reset other buttons
			HandlingHMI.DeviceTest.Sel.Carousel			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Belt				:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star1In			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star1Out			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star2Out			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Worm				:= FALSE;
			HandlingHMI.DeviceTest.Sel.Worm2			:= FALSE;
			HandlingHMI.DeviceTest.Sel.WormOut			:= FALSE;
		
		ELSIF EDGEPOS(HandlingHMI.DeviceTest.Sel.Star1Out) THEN
			HandlingHMI.DeviceTest.Cmd.ActPos			:= HandlingHMI.Star1Out.ActPos;
			HandlingHMI.DeviceTest.Cmd.ActTorque		:= HandlingHMI.Star1Out.ActTorque;
			HandlingHMI.DeviceTest.Cmd.ActTemp			:= HandlingHMI.Star1Out.ActTemp;
			HandlingHMI.DeviceTest.Cmd.BrakeReleased	:= HandlingHMI.Star1Out.BrakeReleased;
			HandlingHMI.DeviceTest.Cmd.Enabled			:= gModules[STAR1OUT].Enable;
			HandlingHMI.DeviceTest.Cmd.Powered			:= gModules[STAR1OUT].Status.Powered;
			HandlingHMI.DeviceTest.Cmd.Fault			:= HandlingHMI.Star1Out.Fault;
			HandlingHMI.DeviceTest.Cmd.FirstHomeDone	:= HandlingHMI.Star1Out.FirstHomeDone;
			HandlingHMI.DeviceTest.Cmd.IsHomed			:= Star1OutVal.IsHomed;
			HandlingHMI.DeviceTest.Cmd.JogSpeed			:= HandlingConfig.Star1Out.JogSpeed;
			HandlingHMI.DeviceTest.Cmd.SetPos			:= HandlingHMI.Star1Out.SetPos;
			HandlingHMI.DeviceTest.Cmd.InitDone			:= gModules[STAR1OUT].Status.InitDone;
			HandlingHMI.DeviceTest.Cmd.InMovement		:= gModules[STAR1OUT].Status.ModuleInMovement;
			HandlingHMI.DeviceTest.Cmd.SyncActive		:= gModules[STAR1OUT].Status.SyncActive;
			HandlingHMI.DeviceTest.Cmd.ReleaseBrake		:= HandlingHMI.Star1Out.ReleaseBrake;
		
			//Reset other buttons
			HandlingHMI.DeviceTest.Sel.Carousel			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Belt				:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star1In			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star2In			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star2Out			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Worm				:= FALSE;
			HandlingHMI.DeviceTest.Sel.Worm2			:= FALSE;
			HandlingHMI.DeviceTest.Sel.WormOut			:= FALSE;
			
		ELSIF EDGEPOS(HandlingHMI.DeviceTest.Sel.Star2Out) THEN
			HandlingHMI.DeviceTest.Cmd.ActPos			:= HandlingHMI.Star2Out.ActPos;
			HandlingHMI.DeviceTest.Cmd.ActTorque		:= HandlingHMI.Star2Out.ActTorque;
			HandlingHMI.DeviceTest.Cmd.ActTemp			:= HandlingHMI.Star2Out.ActTemp;
			HandlingHMI.DeviceTest.Cmd.BrakeReleased	:= HandlingHMI.Star2Out.BrakeReleased;
			HandlingHMI.DeviceTest.Cmd.Enabled			:= gModules[STAR2OUT].Enable;
			HandlingHMI.DeviceTest.Cmd.Powered			:= gModules[STAR2OUT].Status.Powered;
			HandlingHMI.DeviceTest.Cmd.Fault			:= HandlingHMI.Star2Out.Fault;
			HandlingHMI.DeviceTest.Cmd.FirstHomeDone	:= HandlingHMI.Star2Out.FirstHomeDone;
			HandlingHMI.DeviceTest.Cmd.IsHomed			:= Star2OutVal.IsHomed;
			HandlingHMI.DeviceTest.Cmd.JogSpeed			:= HandlingConfig.Star2Out.JogSpeed;
			HandlingHMI.DeviceTest.Cmd.SetPos			:= HandlingHMI.Star2Out.SetPos;
			HandlingHMI.DeviceTest.Cmd.InitDone			:= gModules[STAR2OUT].Status.InitDone;
			HandlingHMI.DeviceTest.Cmd.InMovement		:= gModules[STAR2OUT].Status.ModuleInMovement;
			HandlingHMI.DeviceTest.Cmd.SyncActive		:= gModules[STAR2OUT].Status.SyncActive;
			HandlingHMI.DeviceTest.Cmd.ReleaseBrake		:= HandlingHMI.Star2Out.ReleaseBrake;
		
			//Reset other buttons
			HandlingHMI.DeviceTest.Sel.Carousel			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Belt				:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star1In			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star2In			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star1Out			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Worm				:= FALSE;
			HandlingHMI.DeviceTest.Sel.Worm2			:= FALSE;
			HandlingHMI.DeviceTest.Sel.WormOut			:= FALSE;
			
		ELSIF EDGEPOS(HandlingHMI.DeviceTest.Sel.Worm) THEN
			HandlingHMI.DeviceTest.Cmd.ActPos			:= HandlingHMI.Worm.ActPos;
			HandlingHMI.DeviceTest.Cmd.ActTorque		:= HandlingHMI.Worm.ActTorque;
			HandlingHMI.DeviceTest.Cmd.ActTemp			:= HandlingHMI.Worm.ActTemp;
			HandlingHMI.DeviceTest.Cmd.BrakeReleased	:= HandlingHMI.Worm.BrakeReleased;
			HandlingHMI.DeviceTest.Cmd.Enabled			:= gModules[WORM].Enable;
			HandlingHMI.DeviceTest.Cmd.Powered			:= gModules[WORM].Status.Powered;
			HandlingHMI.DeviceTest.Cmd.Fault			:= HandlingHMI.Worm.Fault;
			HandlingHMI.DeviceTest.Cmd.FirstHomeDone	:= HandlingHMI.Worm.FirstHomeDone;
			HandlingHMI.DeviceTest.Cmd.IsHomed			:= WormVal.IsHomed;
			HandlingHMI.DeviceTest.Cmd.JogSpeed			:= HandlingConfig.Worm.JogSpeed;
			HandlingHMI.DeviceTest.Cmd.SetPos			:= HandlingHMI.Worm.SetPos;
			HandlingHMI.DeviceTest.Cmd.InitDone			:= gModules[WORM].Status.InitDone;
			HandlingHMI.DeviceTest.Cmd.InMovement		:= gModules[WORM].Status.ModuleInMovement;
			HandlingHMI.DeviceTest.Cmd.SyncActive		:= gModules[WORM].Status.SyncActive;
			HandlingHMI.DeviceTest.Cmd.ReleaseBrake		:= HandlingHMI.Worm.ReleaseBrake;
		
			//Reset other buttons
			HandlingHMI.DeviceTest.Sel.Carousel			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Belt				:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star1In			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star2In			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star1Out			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star2Out			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Worm2			:= FALSE;
			HandlingHMI.DeviceTest.Sel.WormOut			:= FALSE;
			
		ELSIF EDGEPOS(HandlingHMI.DeviceTest.Sel.Worm2) THEN
			HandlingHMI.DeviceTest.Cmd.ActPos			:= HandlingHMI.Worm2.ActPos;
			HandlingHMI.DeviceTest.Cmd.ActTorque		:= HandlingHMI.Worm2.ActTorque;
			HandlingHMI.DeviceTest.Cmd.ActTemp			:= HandlingHMI.Worm2.ActTemp;
			HandlingHMI.DeviceTest.Cmd.BrakeReleased	:= HandlingHMI.Worm2.BrakeReleased;
			HandlingHMI.DeviceTest.Cmd.Enabled			:= gModules[WORM2].Enable;
			HandlingHMI.DeviceTest.Cmd.Powered			:= gModules[WORM2].Status.Powered;
			HandlingHMI.DeviceTest.Cmd.Fault			:= HandlingHMI.Worm2.Fault;
			HandlingHMI.DeviceTest.Cmd.FirstHomeDone	:= HandlingHMI.Worm2.FirstHomeDone;
			HandlingHMI.DeviceTest.Cmd.IsHomed			:= Worm2Val.IsHomed;
			HandlingHMI.DeviceTest.Cmd.JogSpeed			:= HandlingConfig.Worm2.JogSpeed;
			HandlingHMI.DeviceTest.Cmd.SetPos			:= HandlingHMI.Worm2.SetPos;
			HandlingHMI.DeviceTest.Cmd.InitDone			:= gModules[WORM2].Status.InitDone;
			HandlingHMI.DeviceTest.Cmd.InMovement		:= gModules[WORM2].Status.ModuleInMovement;
			HandlingHMI.DeviceTest.Cmd.SyncActive		:= gModules[WORM2].Status.SyncActive;
			HandlingHMI.DeviceTest.Cmd.ReleaseBrake		:= HandlingHMI.Worm2.ReleaseBrake;
		
			//Reset other buttons
			HandlingHMI.DeviceTest.Sel.Carousel			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Belt				:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star1In			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star2In			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star1Out			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star2Out			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Worm				:= FALSE;
			HandlingHMI.DeviceTest.Sel.WormOut			:= FALSE;
	
		ELSIF EDGEPOS(HandlingHMI.DeviceTest.Sel.WormOut) THEN
			HandlingHMI.DeviceTest.Cmd.ActPos			:= HandlingHMI.WormOut.ActPos;
			HandlingHMI.DeviceTest.Cmd.ActTorque		:= HandlingHMI.WormOut.ActTorque;
			HandlingHMI.DeviceTest.Cmd.ActTemp			:= HandlingHMI.WormOut.ActTemp;
			HandlingHMI.DeviceTest.Cmd.BrakeReleased	:= HandlingHMI.WormOut.BrakeReleased;
			HandlingHMI.DeviceTest.Cmd.Enabled			:= gModules[WORMOUT].Enable;
			HandlingHMI.DeviceTest.Cmd.Powered			:= gModules[WORMOUT].Status.Powered;
			HandlingHMI.DeviceTest.Cmd.Fault			:= HandlingHMI.WormOut.Fault;
			HandlingHMI.DeviceTest.Cmd.FirstHomeDone	:= HandlingHMI.WormOut.FirstHomeDone;
			HandlingHMI.DeviceTest.Cmd.IsHomed			:= WormOutVal.IsHomed;
			HandlingHMI.DeviceTest.Cmd.JogSpeed			:= HandlingConfig.WormOut.JogSpeed;
			HandlingHMI.DeviceTest.Cmd.SetPos			:= HandlingHMI.WormOut.SetPos;
			HandlingHMI.DeviceTest.Cmd.InitDone			:= gModules[WORMOUT].Status.InitDone;
			HandlingHMI.DeviceTest.Cmd.InMovement		:= gModules[WORMOUT].Status.ModuleInMovement;
			HandlingHMI.DeviceTest.Cmd.SyncActive		:= gModules[WORMOUT].Status.SyncActive;
			HandlingHMI.DeviceTest.Cmd.ReleaseBrake		:= HandlingHMI.WormOut.ReleaseBrake;
		
			//Reset other buttons
			HandlingHMI.DeviceTest.Sel.Carousel			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Belt				:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star1In			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star2In			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star1Out			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Star2Out			:= FALSE;
			HandlingHMI.DeviceTest.Sel.Worm				:= FALSE;
			HandlingHMI.DeviceTest.Sel.Worm2			:= FALSE;
		END_IF
	
		IF HandlingHMI.DeviceTest.Sel.Carousel THEN
			HandlingHMI.DeviceTest.Cmd.ActPos			:= HandlingHMI.Carousel.ActPos;
			HandlingHMI.DeviceTest.Cmd.ActTorque		:= HandlingHMI.Carousel.ActTorque;
			HandlingHMI.DeviceTest.Cmd.ActTemp			:= HandlingHMI.Carousel.ActTemp;
		
			IF R_ReleaseBrake.Q THEN
				HandlingHMI.Carousel.ReleaseBrake		:= TRUE;
			END_IF
			IF F_ReleaseBrake.Q THEN
				HandlingHMI.Carousel.ReleaseBrake		:= FALSE;
			END_IF
			HandlingHMI.DeviceTest.Cmd.ReleaseBrake		:= HandlingHMI.Carousel.ReleaseBrake;
			HandlingHMI.DeviceTest.Cmd.BrakeReleased	:= HandlingHMI.Carousel.BrakeReleased;
			HandlingHMI.DeviceTest.Cmd.BrakeShow		:= FALSE;
		
			HandlingHMI.Carousel.FirstHome				:= HandlingHMI.DeviceTest.Cmd.FirstHome;
			HandlingHMI.DeviceTest.Cmd.FirstHomeDone	:= HandlingHMI.Carousel.FirstHomeDone;
			HandlingHMI.DeviceTest.Cmd.FirstHomeShow	:= TRUE;
			HandlingHMI.DeviceTest.Cmd.FirstHomeEnable	:= HandlingHMI.Panel.EnableBrakeZero;

			HandlingHMI.Carousel.JogBack				:= HandlingHMI.DeviceTest.Cmd.JogBack;
			HandlingHMI.Carousel.JogFwd					:= HandlingHMI.DeviceTest.Cmd.JogFwd;
			HandlingHMI.DeviceTest.Cmd.JogSpeed			:= HandlingConfig.Carousel.JogSpeed;

			HandlingHMI.Carousel.SetPos					:= HandlingHMI.DeviceTest.Cmd.SetPos;
			HandlingHMI.DeviceTest.Cmd.MaxSetPos		:= 360 * HandlingConfig.NumberOfPlates - 1;
		
			HandlingHMI.DeviceTest.Cmd.Enabled			:= gModules[CAROUSEL].Enable;
			HandlingHMI.DeviceTest.Cmd.Powered			:= gModules[CAROUSEL].Status.Powered;
			HandlingHMI.DeviceTest.Cmd.Fault			:= HandlingHMI.Carousel.Fault;
			HandlingHMI.DeviceTest.Cmd.IsHomed			:= CarouselVal.IsHomed;
			HandlingHMI.DeviceTest.Cmd.InitDone			:= gModules[CAROUSEL].Status.InitDone;
			HandlingHMI.DeviceTest.Cmd.InMovement		:= gModules[CAROUSEL].Status.ModuleInMovement;
			HandlingHMI.DeviceTest.Cmd.SyncActive		:= gModules[CAROUSEL].Status.SyncActive;
	
			IF EDGEPOS(HandlingHMI.DeviceTest.Cmd.GoToPos) THEN
				HandlingHMI.Carousel.CmdPos				:= TRUE;
			END_IF
			IF EDGENEG(HandlingHMI.DeviceTest.Cmd.GoToPos) THEN
				HandlingHMI.Carousel.CmdPos				:= FALSE;
			END_IF
			HandlingHMI.DeviceTest.Cmd.GoToPos			:= HandlingHMI.Carousel.CmdPos;
	
		ELSIF HandlingHMI.DeviceTest.Sel.Belt THEN
			HandlingHMI.DeviceTest.Cmd.ActPos			:= HandlingHMI.Belt.ActPos;
			HandlingHMI.DeviceTest.Cmd.ActTorque		:= HandlingHMI.Belt.ActTorque;
			HandlingHMI.DeviceTest.Cmd.ActTemp			:= HandlingHMI.Belt.ActTemp;
		
			IF R_ReleaseBrake.Q THEN
				HandlingHMI.Belt.ReleaseBrake			:= TRUE;
			END_IF
			IF F_ReleaseBrake.Q THEN
				HandlingHMI.Belt.ReleaseBrake			:= FALSE;
			END_IF
			HandlingHMI.DeviceTest.Cmd.ReleaseBrake		:= HandlingHMI.Belt.ReleaseBrake;
			HandlingHMI.DeviceTest.Cmd.BrakeReleased	:= HandlingHMI.Belt.BrakeReleased;
			HandlingHMI.DeviceTest.Cmd.BrakeShow		:= FALSE;
		
			HandlingHMI.Belt.FirstHome					:= HandlingHMI.DeviceTest.Cmd.FirstHome;
			HandlingHMI.DeviceTest.Cmd.FirstHomeDone	:= HandlingHMI.Belt.FirstHomeDone;
			HandlingHMI.DeviceTest.Cmd.FirstHomeShow	:= FALSE;
			HandlingHMI.DeviceTest.Cmd.FirstHomeEnable	:= HandlingHMI.Panel.EnableBrakeZero;

			HandlingHMI.Belt.JogBack					:= HandlingHMI.DeviceTest.Cmd.JogBack;
			HandlingHMI.Belt.JogFwd						:= HandlingHMI.DeviceTest.Cmd.JogFwd;
			HandlingHMI.DeviceTest.Cmd.JogSpeed			:= HandlingConfig.Belt.JogSpeed;

			HandlingHMI.Belt.SetPos						:= HandlingHMI.DeviceTest.Cmd.SetPos;
			HandlingHMI.DeviceTest.Cmd.MaxSetPos		:= 1;

			HandlingHMI.DeviceTest.Cmd.Enabled			:= gModules[BELT].Enable;
			HandlingHMI.DeviceTest.Cmd.Powered			:= gModules[BELT].Status.Powered;
			HandlingHMI.DeviceTest.Cmd.Fault			:= HandlingHMI.Belt.Fault;
			HandlingHMI.DeviceTest.Cmd.IsHomed			:= BeltVal.IsHomed;
			HandlingHMI.DeviceTest.Cmd.InitDone			:= gModules[BELT].Status.InitDone;
			HandlingHMI.DeviceTest.Cmd.InMovement		:= gModules[BELT].Status.ModuleInMovement;
			HandlingHMI.DeviceTest.Cmd.SyncActive		:= gModules[BELT].Status.SyncActive;
	
			IF EDGEPOS(HandlingHMI.DeviceTest.Cmd.GoToPos) THEN
				HandlingHMI.Belt.CmdPos					:= TRUE;
			END_IF
			IF EDGENEG(HandlingHMI.DeviceTest.Cmd.GoToPos) THEN
				HandlingHMI.Belt.CmdPos					:= FALSE;
			END_IF
			HandlingHMI.DeviceTest.Cmd.GoToPos			:= HandlingHMI.Belt.CmdPos;
	
		ELSIF HandlingHMI.DeviceTest.Sel.Star1In THEN
			HandlingHMI.DeviceTest.Cmd.ActPos			:= HandlingHMI.Star1In.ActPos;
			HandlingHMI.DeviceTest.Cmd.ActTorque		:= HandlingHMI.Star1In.ActTorque;
			HandlingHMI.DeviceTest.Cmd.ActTemp			:= HandlingHMI.Star1In.ActTemp;
		
			IF R_ReleaseBrake.Q THEN
				HandlingHMI.Star1In.ReleaseBrake		:= TRUE;
			END_IF
			IF F_ReleaseBrake.Q THEN
				HandlingHMI.Star1In.ReleaseBrake		:= FALSE;
			END_IF
			HandlingHMI.DeviceTest.Cmd.ReleaseBrake		:= HandlingHMI.Star1In.ReleaseBrake;
			HandlingHMI.DeviceTest.Cmd.BrakeReleased	:= HandlingHMI.Star1In.BrakeReleased;
			HandlingHMI.DeviceTest.Cmd.BrakeShow		:= FALSE;
		
			HandlingHMI.Star1In.FirstHome				:= HandlingHMI.DeviceTest.Cmd.FirstHome;
			HandlingHMI.DeviceTest.Cmd.FirstHomeDone	:= HandlingHMI.Star1In.FirstHomeDone;
			HandlingHMI.DeviceTest.Cmd.FirstHomeShow	:= TRUE;
			HandlingHMI.DeviceTest.Cmd.FirstHomeEnable	:= HandlingHMI.Panel.EnableBrakeZero;

			HandlingHMI.Star1In.JogBack					:= HandlingHMI.DeviceTest.Cmd.JogBack;
			HandlingHMI.Star1In.JogFwd					:= HandlingHMI.DeviceTest.Cmd.JogFwd;
			HandlingHMI.DeviceTest.Cmd.JogSpeed			:= HandlingConfig.Star1In.JogSpeed;

			HandlingHMI.Star1In.SetPos					:= HandlingHMI.DeviceTest.Cmd.SetPos;
			HandlingHMI.DeviceTest.Cmd.MaxSetPos		:= 360 - 1;

			HandlingHMI.DeviceTest.Cmd.Enabled			:= gModules[STAR1IN].Enable;
			HandlingHMI.DeviceTest.Cmd.Powered			:= gModules[STAR1IN].Status.Powered;
			HandlingHMI.DeviceTest.Cmd.Fault			:= HandlingHMI.Star1In.Fault;
			HandlingHMI.DeviceTest.Cmd.IsHomed			:= Star1InVal.IsHomed;
			HandlingHMI.DeviceTest.Cmd.InitDone			:= gModules[STAR1IN].Status.InitDone;
			HandlingHMI.DeviceTest.Cmd.InMovement		:= gModules[STAR1IN].Status.ModuleInMovement;
			HandlingHMI.DeviceTest.Cmd.SyncActive		:= gModules[STAR1IN].Status.SyncActive;
	
			IF EDGEPOS(HandlingHMI.DeviceTest.Cmd.GoToPos) THEN
				HandlingHMI.Star1In.CmdPos				:= TRUE;
			END_IF
			IF EDGENEG(HandlingHMI.DeviceTest.Cmd.GoToPos) THEN
				HandlingHMI.Star1In.CmdPos				:= FALSE;
			END_IF
			HandlingHMI.DeviceTest.Cmd.GoToPos			:= HandlingHMI.Star1In.CmdPos;
	
		ELSIF HandlingHMI.DeviceTest.Sel.Star2In THEN
			HandlingHMI.DeviceTest.Cmd.ActPos			:= HandlingHMI.Star2In.ActPos;
			HandlingHMI.DeviceTest.Cmd.ActTorque		:= HandlingHMI.Star2In.ActTorque;
			HandlingHMI.DeviceTest.Cmd.ActTemp			:= HandlingHMI.Star2In.ActTemp;
		
			IF R_ReleaseBrake.Q THEN
				HandlingHMI.Star2In.ReleaseBrake		:= TRUE;
			END_IF
			IF F_ReleaseBrake.Q THEN
				HandlingHMI.Star2In.ReleaseBrake		:= FALSE;
			END_IF
			HandlingHMI.DeviceTest.Cmd.ReleaseBrake		:= HandlingHMI.Star2In.ReleaseBrake;
			HandlingHMI.DeviceTest.Cmd.BrakeReleased	:= HandlingHMI.Star2In.BrakeReleased;
			HandlingHMI.DeviceTest.Cmd.BrakeShow		:= FALSE;
		
			HandlingHMI.Star2In.FirstHome				:= HandlingHMI.DeviceTest.Cmd.FirstHome;
			HandlingHMI.DeviceTest.Cmd.FirstHomeDone	:= HandlingHMI.Star2In.FirstHomeDone;
			HandlingHMI.DeviceTest.Cmd.FirstHomeShow	:= TRUE;
			HandlingHMI.DeviceTest.Cmd.FirstHomeEnable	:= HandlingHMI.Panel.EnableBrakeZero;

			HandlingHMI.Star2In.JogBack					:= HandlingHMI.DeviceTest.Cmd.JogBack;
			HandlingHMI.Star2In.JogFwd					:= HandlingHMI.DeviceTest.Cmd.JogFwd;
			HandlingHMI.DeviceTest.Cmd.JogSpeed			:= HandlingConfig.Star2In.JogSpeed;

			HandlingHMI.Star2In.SetPos					:= HandlingHMI.DeviceTest.Cmd.SetPos;
			HandlingHMI.DeviceTest.Cmd.MaxSetPos		:= 360 - 1;

			HandlingHMI.DeviceTest.Cmd.Enabled			:= gModules[STAR2IN].Enable;
			HandlingHMI.DeviceTest.Cmd.Powered			:= gModules[STAR2IN].Status.Powered;
			HandlingHMI.DeviceTest.Cmd.Fault			:= HandlingHMI.Star2In.Fault;
			HandlingHMI.DeviceTest.Cmd.IsHomed			:= Star2InVal.IsHomed;
			HandlingHMI.DeviceTest.Cmd.InitDone			:= gModules[STAR2IN].Status.InitDone;
			HandlingHMI.DeviceTest.Cmd.InMovement		:= gModules[STAR2IN].Status.ModuleInMovement;
			HandlingHMI.DeviceTest.Cmd.SyncActive		:= gModules[STAR2IN].Status.SyncActive;
	
			IF EDGEPOS(HandlingHMI.DeviceTest.Cmd.GoToPos) THEN
				HandlingHMI.Star2In.CmdPos				:= TRUE;
			END_IF
			IF EDGENEG(HandlingHMI.DeviceTest.Cmd.GoToPos) THEN
				HandlingHMI.Star2In.CmdPos				:= FALSE;
			END_IF
			HandlingHMI.DeviceTest.Cmd.GoToPos			:= HandlingHMI.Star2In.CmdPos;

		ELSIF HandlingHMI.DeviceTest.Sel.Star1Out THEN
			HandlingHMI.DeviceTest.Cmd.ActPos			:= HandlingHMI.Star1Out.ActPos;
			HandlingHMI.DeviceTest.Cmd.ActTorque		:= HandlingHMI.Star1Out.ActTorque;
			HandlingHMI.DeviceTest.Cmd.ActTemp			:= HandlingHMI.Star1Out.ActTemp;
		
			IF R_ReleaseBrake.Q THEN
				HandlingHMI.Star1Out.ReleaseBrake		:= TRUE;
			END_IF
			IF F_ReleaseBrake.Q THEN
				HandlingHMI.Star1Out.ReleaseBrake		:= FALSE;
			END_IF
			HandlingHMI.DeviceTest.Cmd.ReleaseBrake		:= HandlingHMI.Star1Out.ReleaseBrake;
			HandlingHMI.DeviceTest.Cmd.BrakeReleased	:= HandlingHMI.Star1Out.BrakeReleased;
			HandlingHMI.DeviceTest.Cmd.BrakeShow		:= FALSE;
		
			HandlingHMI.Star1Out.FirstHome				:= HandlingHMI.DeviceTest.Cmd.FirstHome;
			HandlingHMI.DeviceTest.Cmd.FirstHomeDone	:= HandlingHMI.Star1Out.FirstHomeDone;
			HandlingHMI.DeviceTest.Cmd.FirstHomeShow	:= TRUE;
			HandlingHMI.DeviceTest.Cmd.FirstHomeEnable	:= HandlingHMI.Panel.EnableBrakeZero;

			HandlingHMI.Star1Out.JogBack				:= HandlingHMI.DeviceTest.Cmd.JogBack;
			HandlingHMI.Star1Out.JogFwd					:= HandlingHMI.DeviceTest.Cmd.JogFwd;
			HandlingHMI.DeviceTest.Cmd.JogSpeed			:= HandlingConfig.Star1Out.JogSpeed;

			HandlingHMI.Star1Out.SetPos					:= HandlingHMI.DeviceTest.Cmd.SetPos;
			HandlingHMI.DeviceTest.Cmd.MaxSetPos		:= 360 - 1;

			HandlingHMI.DeviceTest.Cmd.Enabled			:= gModules[STAR1OUT].Enable;
			HandlingHMI.DeviceTest.Cmd.Powered			:= gModules[STAR1OUT].Status.Powered;
			HandlingHMI.DeviceTest.Cmd.Fault			:= HandlingHMI.Star1Out.Fault;
			HandlingHMI.DeviceTest.Cmd.IsHomed			:= Star1OutVal.IsHomed;
			HandlingHMI.DeviceTest.Cmd.InitDone			:= gModules[STAR1OUT].Status.InitDone;
			HandlingHMI.DeviceTest.Cmd.InMovement		:= gModules[STAR1OUT].Status.ModuleInMovement;
			HandlingHMI.DeviceTest.Cmd.SyncActive		:= gModules[STAR1OUT].Status.SyncActive;
	
			IF EDGEPOS(HandlingHMI.DeviceTest.Cmd.GoToPos) THEN
				HandlingHMI.Star1Out.CmdPos				:= TRUE;
			END_IF
			IF EDGENEG(HandlingHMI.DeviceTest.Cmd.GoToPos) THEN
				HandlingHMI.Star1Out.CmdPos				:= FALSE;
			END_IF
			HandlingHMI.DeviceTest.Cmd.GoToPos			:= HandlingHMI.Star1Out.CmdPos;
		
		ELSIF HandlingHMI.DeviceTest.Sel.Star2Out THEN
			HandlingHMI.DeviceTest.Cmd.ActPos			:= HandlingHMI.Star2Out.ActPos;
			HandlingHMI.DeviceTest.Cmd.ActTorque		:= HandlingHMI.Star2Out.ActTorque;
			HandlingHMI.DeviceTest.Cmd.ActTemp			:= HandlingHMI.Star2Out.ActTemp;
		
			IF R_ReleaseBrake.Q THEN
				HandlingHMI.Star2Out.ReleaseBrake		:= TRUE;
			END_IF
			IF F_ReleaseBrake.Q THEN
				HandlingHMI.Star2Out.ReleaseBrake		:= FALSE;
			END_IF
			HandlingHMI.DeviceTest.Cmd.ReleaseBrake		:= HandlingHMI.Star2Out.ReleaseBrake;
			HandlingHMI.DeviceTest.Cmd.BrakeReleased	:= HandlingHMI.Star2Out.BrakeReleased;
			HandlingHMI.DeviceTest.Cmd.BrakeShow		:= FALSE;
		
			HandlingHMI.Star2Out.FirstHome				:= HandlingHMI.DeviceTest.Cmd.FirstHome;
			HandlingHMI.DeviceTest.Cmd.FirstHomeDone	:= HandlingHMI.Star2Out.FirstHomeDone;
			HandlingHMI.DeviceTest.Cmd.FirstHomeShow	:= TRUE;
			HandlingHMI.DeviceTest.Cmd.FirstHomeEnable	:= HandlingHMI.Panel.EnableBrakeZero;

			HandlingHMI.Star2Out.JogBack				:= HandlingHMI.DeviceTest.Cmd.JogBack;
			HandlingHMI.Star2Out.JogFwd					:= HandlingHMI.DeviceTest.Cmd.JogFwd;
			HandlingHMI.DeviceTest.Cmd.JogSpeed			:= HandlingConfig.Star2Out.JogSpeed;

			HandlingHMI.Star2Out.SetPos					:= HandlingHMI.DeviceTest.Cmd.SetPos;
			HandlingHMI.DeviceTest.Cmd.MaxSetPos		:= 360 - 1;

			HandlingHMI.DeviceTest.Cmd.Enabled			:= gModules[STAR2OUT].Enable;
			HandlingHMI.DeviceTest.Cmd.Powered			:= gModules[STAR2OUT].Status.Powered;
			HandlingHMI.DeviceTest.Cmd.Fault			:= HandlingHMI.Star2Out.Fault;
			HandlingHMI.DeviceTest.Cmd.IsHomed			:= Star2OutVal.IsHomed;
			HandlingHMI.DeviceTest.Cmd.InitDone			:= gModules[STAR2OUT].Status.InitDone;
			HandlingHMI.DeviceTest.Cmd.InMovement		:= gModules[STAR2OUT].Status.ModuleInMovement;
			HandlingHMI.DeviceTest.Cmd.SyncActive		:= gModules[STAR2OUT].Status.SyncActive;
	
			IF EDGEPOS(HandlingHMI.DeviceTest.Cmd.GoToPos) THEN
				HandlingHMI.Star2Out.CmdPos				:= TRUE;
			END_IF
			IF EDGENEG(HandlingHMI.DeviceTest.Cmd.GoToPos) THEN
				HandlingHMI.Star2Out.CmdPos				:= FALSE;
			END_IF
			HandlingHMI.DeviceTest.Cmd.GoToPos			:= HandlingHMI.Star2Out.CmdPos;
		
		ELSIF HandlingHMI.DeviceTest.Sel.Worm THEN
			HandlingHMI.DeviceTest.Cmd.ActPos			:= HandlingHMI.Worm.ActPos;
			HandlingHMI.DeviceTest.Cmd.ActTorque		:= HandlingHMI.Worm.ActTorque;
			HandlingHMI.DeviceTest.Cmd.ActTemp			:= HandlingHMI.Worm.ActTemp;
		
			IF R_ReleaseBrake.Q THEN
				HandlingHMI.Worm.ReleaseBrake			:= TRUE;
			END_IF
			IF F_ReleaseBrake.Q THEN
				HandlingHMI.Worm.ReleaseBrake			:= FALSE;
			END_IF
			HandlingHMI.DeviceTest.Cmd.ReleaseBrake		:= HandlingHMI.Worm.ReleaseBrake;
			HandlingHMI.DeviceTest.Cmd.BrakeReleased	:= HandlingHMI.Worm.BrakeReleased;
			HandlingHMI.DeviceTest.Cmd.BrakeShow		:= TRUE;
		
			HandlingHMI.Worm.FirstHome					:= HandlingHMI.DeviceTest.Cmd.FirstHome;
			HandlingHMI.DeviceTest.Cmd.FirstHomeDone	:= HandlingHMI.Worm.FirstHomeDone;
			HandlingHMI.DeviceTest.Cmd.FirstHomeShow	:= TRUE;
			HandlingHMI.DeviceTest.Cmd.FirstHomeEnable	:= HandlingHMI.Panel.EnableBrakeZero;

			HandlingHMI.Worm.JogBack					:= HandlingHMI.DeviceTest.Cmd.JogBack;
			HandlingHMI.Worm.JogFwd						:= HandlingHMI.DeviceTest.Cmd.JogFwd;
			HandlingHMI.DeviceTest.Cmd.JogSpeed			:= HandlingConfig.Worm.JogSpeed;

			HandlingHMI.Worm.SetPos						:= HandlingHMI.DeviceTest.Cmd.SetPos;
			HandlingHMI.DeviceTest.Cmd.MaxSetPos		:= 360 - 1;

			HandlingHMI.DeviceTest.Cmd.Enabled			:= gModules[WORM].Enable;
			HandlingHMI.DeviceTest.Cmd.Powered			:= gModules[WORM].Status.Powered;
			HandlingHMI.DeviceTest.Cmd.Fault			:= HandlingHMI.Worm.Fault;
			HandlingHMI.DeviceTest.Cmd.IsHomed			:= WormVal.IsHomed;
			HandlingHMI.DeviceTest.Cmd.InitDone			:= gModules[WORM].Status.InitDone;
			HandlingHMI.DeviceTest.Cmd.InMovement		:= gModules[WORM].Status.ModuleInMovement;
			HandlingHMI.DeviceTest.Cmd.SyncActive		:= gModules[WORM].Status.SyncActive;
	
			IF EDGEPOS(HandlingHMI.DeviceTest.Cmd.GoToPos) THEN
				HandlingHMI.Worm.CmdPos					:= TRUE;
			END_IF
			IF EDGENEG(HandlingHMI.DeviceTest.Cmd.GoToPos) THEN
				HandlingHMI.Worm.CmdPos					:= FALSE;
			END_IF
			HandlingHMI.DeviceTest.Cmd.GoToPos			:= HandlingHMI.Worm.CmdPos;

		ELSIF HandlingHMI.DeviceTest.Sel.Worm2 THEN
			HandlingHMI.DeviceTest.Cmd.ActPos			:= HandlingHMI.Worm2.ActPos;
			HandlingHMI.DeviceTest.Cmd.ActTorque		:= HandlingHMI.Worm2.ActTorque;
			HandlingHMI.DeviceTest.Cmd.ActTemp			:= HandlingHMI.Worm2.ActTemp;
		
			IF R_ReleaseBrake.Q THEN
				HandlingHMI.Worm2.ReleaseBrake	:= TRUE;
			END_IF
			IF F_ReleaseBrake.Q THEN
				HandlingHMI.Worm2.ReleaseBrake	:= FALSE;
			END_IF
			HandlingHMI.DeviceTest.Cmd.ReleaseBrake		:= HandlingHMI.Worm2.ReleaseBrake;
			HandlingHMI.DeviceTest.Cmd.BrakeReleased	:= HandlingHMI.Worm2.BrakeReleased;
			HandlingHMI.DeviceTest.Cmd.BrakeShow		:= TRUE;
		
			HandlingHMI.Worm2.FirstHome					:= HandlingHMI.DeviceTest.Cmd.FirstHome;
			HandlingHMI.DeviceTest.Cmd.FirstHomeDone	:= HandlingHMI.Worm2.FirstHomeDone;
			HandlingHMI.DeviceTest.Cmd.FirstHomeShow	:= TRUE;
			HandlingHMI.DeviceTest.Cmd.FirstHomeEnable	:= HandlingHMI.Panel.EnableBrakeZero;

			HandlingHMI.Worm2.JogBack					:= HandlingHMI.DeviceTest.Cmd.JogBack;
			HandlingHMI.Worm2.JogFwd					:= HandlingHMI.DeviceTest.Cmd.JogFwd;
			HandlingHMI.DeviceTest.Cmd.JogSpeed			:= HandlingConfig.Worm2.JogSpeed;

			HandlingHMI.Worm2.SetPos					:= HandlingHMI.DeviceTest.Cmd.SetPos;
			HandlingHMI.DeviceTest.Cmd.MaxSetPos		:= 360 - 1;

			HandlingHMI.DeviceTest.Cmd.Enabled			:= gModules[WORM2].Enable;
			HandlingHMI.DeviceTest.Cmd.Powered			:= gModules[WORM2].Status.Powered;
			HandlingHMI.DeviceTest.Cmd.Fault			:= HandlingHMI.Worm2.Fault;
			HandlingHMI.DeviceTest.Cmd.IsHomed			:= Worm2Val.IsHomed;
			HandlingHMI.DeviceTest.Cmd.InitDone			:= gModules[WORM2].Status.InitDone;
			HandlingHMI.DeviceTest.Cmd.InMovement		:= gModules[WORM2].Status.ModuleInMovement;
			HandlingHMI.DeviceTest.Cmd.SyncActive		:= gModules[WORM2].Status.SyncActive;
	
			IF EDGEPOS(HandlingHMI.DeviceTest.Cmd.GoToPos) THEN
				HandlingHMI.Worm2.CmdPos			:= TRUE;
			END_IF
			IF EDGENEG(HandlingHMI.DeviceTest.Cmd.GoToPos) THEN
				HandlingHMI.Worm2.CmdPos			:= FALSE;
			END_IF
			HandlingHMI.DeviceTest.Cmd.GoToPos		:= HandlingHMI.Worm2.CmdPos;

		ELSIF HandlingHMI.DeviceTest.Sel.WormOut THEN
			HandlingHMI.DeviceTest.Cmd.ActPos			:= HandlingHMI.WormOut.ActPos;
			HandlingHMI.DeviceTest.Cmd.ActTorque		:= HandlingHMI.WormOut.ActTorque;
			HandlingHMI.DeviceTest.Cmd.ActTemp			:= HandlingHMI.WormOut.ActTemp;
		
			IF R_ReleaseBrake.Q THEN
				HandlingHMI.WormOut.ReleaseBrake	:= TRUE;
			END_IF
			IF F_ReleaseBrake.Q THEN
				HandlingHMI.WormOut.ReleaseBrake	:= FALSE;
			END_IF
			HandlingHMI.DeviceTest.Cmd.ReleaseBrake		:= HandlingHMI.WormOut.ReleaseBrake;
			HandlingHMI.DeviceTest.Cmd.BrakeReleased	:= HandlingHMI.WormOut.BrakeReleased;
			HandlingHMI.DeviceTest.Cmd.BrakeShow		:= TRUE;
		
			HandlingHMI.WormOut.FirstHome				:= HandlingHMI.DeviceTest.Cmd.FirstHome;
			HandlingHMI.DeviceTest.Cmd.FirstHomeDone	:= HandlingHMI.WormOut.FirstHomeDone;
			HandlingHMI.DeviceTest.Cmd.FirstHomeShow	:= TRUE;
			HandlingHMI.DeviceTest.Cmd.FirstHomeEnable	:= HandlingHMI.Panel.EnableBrakeZero;

			HandlingHMI.WormOut.JogBack					:= HandlingHMI.DeviceTest.Cmd.JogBack;
			HandlingHMI.WormOut.JogFwd					:= HandlingHMI.DeviceTest.Cmd.JogFwd;
			HandlingHMI.DeviceTest.Cmd.JogSpeed			:= HandlingConfig.WormOut.JogSpeed;

			HandlingHMI.WormOut.SetPos					:= HandlingHMI.DeviceTest.Cmd.SetPos;
			HandlingHMI.DeviceTest.Cmd.MaxSetPos		:= 360 - 1;

			HandlingHMI.DeviceTest.Cmd.Enabled			:= gModules[WORMOUT].Enable;
			HandlingHMI.DeviceTest.Cmd.Powered			:= gModules[WORMOUT].Status.Powered;
			HandlingHMI.DeviceTest.Cmd.Fault			:= HandlingHMI.WormOut.Fault;
			HandlingHMI.DeviceTest.Cmd.IsHomed			:= WormOutVal.IsHomed;
			HandlingHMI.DeviceTest.Cmd.InitDone			:= gModules[WORMOUT].Status.InitDone;
			HandlingHMI.DeviceTest.Cmd.InMovement		:= gModules[WORMOUT].Status.ModuleInMovement;
			HandlingHMI.DeviceTest.Cmd.SyncActive		:= gModules[WORMOUT].Status.SyncActive;
	
			IF EDGEPOS(HandlingHMI.DeviceTest.Cmd.GoToPos) THEN
				HandlingHMI.WormOut.CmdPos			:= TRUE;
			END_IF
			IF EDGENEG(HandlingHMI.DeviceTest.Cmd.GoToPos) THEN
				HandlingHMI.WormOut.CmdPos			:= FALSE;
			END_IF
			HandlingHMI.DeviceTest.Cmd.GoToPos		:= HandlingHMI.WormOut.CmdPos;
		END_IF
		
	END_IF
	
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Carousel
	//
	gModules[CAROUSEL].Enable	:= NOT (BypassMode AND Bypass2Star);
	CarouselPar.TorqueLim		:= FALSE;
	CarouselPar.TorqueLimVal	:= 0;
	CarouselPar.Offset			:= 0;
	CarouselPar.Phase			:= 0;
	CarouselPar.InPhaseStop		:= FALSE;
	CarouselPar.PhaseStopPos	:= 0;
	CarouselPar.AxisDirection	:= NOT HandlingConfig.Direction;
	CarouselPar.SectorNum		:= 1;
	CarouselPar.MasterGearIn	:= HandlingConfig.NumberOfPlates;
	CarouselPar.MasterGearOut	:= 1;
	CarouselPar.MasterPeriod	:= 360;
	CarouselPar.OnTheFly		:= FALSE;
	CarouselPar.Pitch			:= HandlingConfig.Pitch * HandlingConfig.NumberOfPlates;

	//Manual command in every mode
	TON_FirstHomeCarousel.IN	:= HandlingHMI.Carousel.FirstHome;
	TON_FirstHomeCarousel(PT := T#3s);
		

	gModules[CAROUSEL].Control.FirstHomeReq	:= TON_FirstHomeCarousel.Q;
	IF gModules[CAROUSEL].Control.FirstHomeReq THEN
		CarouselPar.Pos	:= 0;
	END_IF
	
	//Release brake only in aborted
	IF PackML.Status.StateCurrent <> ABORTED AND PackML.Status.StateCurrent <> CLEARING AND PackML.Status.StateCurrent <> ABORTING THEN 
		HandlingHMI.Carousel.ReleaseBrake	:= FALSE;
	END_IF
	
	CarouselPar.BrakeRel	:= HandlingHMI.Carousel.ReleaseBrake;
	
	//Manual command
	IF PackML.Status.UnitModeCurrent = MODE_MANUAL AND PackML.Status.StateCurrent = IDLE THEN
		//Jog
		IF HandlingHMI.Carousel.JogFwd THEN
			CarouselPar.JogDirection			:= TRUE;
			gModules[CAROUSEL].Control.JogReq	:= TRUE;
		ELSIF HandlingHMI.Carousel.JogBack THEN
			CarouselPar.JogDirection			:= FALSE;
			gModules[CAROUSEL].Control.JogReq	:= TRUE;
		ELSE
			gModules[CAROUSEL].Control.JogReq	:= FALSE;	
		END_IF
	
		IF gModules[CAROUSEL].Control.JogReq THEN
			CarouselPar.Speed	:= HandlingConfig.Carousel.JogSpeed * 6.0;		//Convert from bpm to unit/s
			CarouselPar.Acc		:= CarouselPar.Dec	:= 500;
		END_IF

		//Positioning
		IF EDGEPOS(HandlingHMI.Carousel.CmdPos) THEN
			//Go to position
			CarouselPar.Pos						:= HandlingHMI.Carousel.SetPos;
			gModules[CAROUSEL].Control.PosReq	:= NOT gModules[CAROUSEL].Control.PosReq;
		
		ELSIF HandlingHMI.MachPhase.Bay[1].CmdPhaseFirst.Cmd THEN
			//Go to first phase position with labeling station
			CarouselPar.Pos	:= PhaseFirstVal[BAY1];
			CmdCarPosPhase	:= TRUE;
	
		ELSIF HandlingHMI.MachPhase.Bay[1].CmdPhaseSecond.Cmd THEN
			//Go to second phase position with labeling station
			CarouselPar.Pos	:= PhaseSecondVal[BAY1];
			CmdCarPosPhase	:= TRUE;
		
		ELSIF HandlingHMI.MachPhase.Bay[2].CmdPhaseFirst.Cmd THEN
			//Go to first phase position with labeling station
			CarouselPar.Pos	:= PhaseFirstVal[BAY2];
			CmdCarPosPhase	:= TRUE;
	
		ELSIF HandlingHMI.MachPhase.Bay[2].CmdPhaseSecond.Cmd THEN
			//Go to second phase position with labeling station
			CarouselPar.Pos	:= PhaseSecondVal[BAY2];
			CmdCarPosPhase	:= TRUE;
		
		ELSIF HandlingHMI.MachPhase.Bay[3].CmdPhaseFirst.Cmd THEN
			//Go to first phase position with labeling station
			CarouselPar.Pos	:= PhaseFirstVal[BAY3];
			CmdCarPosPhase	:= TRUE;
	
		ELSIF HandlingHMI.MachPhase.Bay[3].CmdPhaseSecond.Cmd THEN
			//Go to second phase position with labeling station
			CarouselPar.Pos	:= PhaseSecondVal[BAY3];
			CmdCarPosPhase	:= TRUE;
		
		END_IF
	
		IF gModules[CAROUSEL].Status.PosDone OR gModules[CAROUSEL].Control.JogReq THEN
			gModules[CAROUSEL].Control.PosReq := FALSE;
		END_IF
	ELSE
		CmdCarPos		:= FALSE;
		CmdCarPosPhase	:= FALSE;
		StCarPos		:= 0;
	END_IF

	CASE StCarPos OF
		0:
			//Wait for starting command
			IF CmdCarPos OR CmdCarPosPhase THEN
				//Start carousel movement
				gModules[CAROUSEL].Control.PosReq	:= TRUE;
				StCarPos	:= 10;
			END_IF
		
		10:
			//Wait for end of carousel movement
			IF NOT gModules[CAROUSEL].Control.PosReq THEN
				//Enable automatic cycle on virtual step, if enabled
				IF gModules[VSTEP].Status.InitDone THEN
					gModules[VSTEP].Control.AutoReq := TRUE;
					IF gModules[VSTEP].Status.SyncActive THEN
						StCarPos := 20;
					END_IF
				ELSE
					StCarPos := 30;
				END_IF
			END_IF
		
		20:
			//Disable automatic cycle on virtual step
			gModules[VSTEP].Control.AutoReq := FALSE;
			IF gModules[VSTEP].Status.Idle THEN
				StCarPos := 30;
			END_IF
		
		30:
			IF gModules[VDOUBLE].Status.InitDone THEN
				StCarPos	:= 40;
			ELSE
				StCarPos	:= 60;
			END_IF
					
		40:
			//Move virtual double to correct position
			VDoublePar.Pos	:= brmfmod(720+(CarouselVal.Pos -   0) / VDoublePar.MasterGearIn, 360);		//360 = Virtual double axis period;
			gModules[VDOUBLE].Control.PosReq := TRUE;
			IF gModules[VDOUBLE].Status.PosDone THEN
				gModules[VDOUBLE].Control.PosReq := FALSE;
				StCarPos	:= 45;
			END_IF
								
		45:
			//Enable automatic cycle on virtual double
			gModules[VDOUBLE].Control.AutoReq := TRUE;
			IF gModules[VDOUBLE].Status.SyncActive THEN
				StCarPos := 50;
			END_IF
			
		50:
			//Disable automatic cycle on virtual double
			gModules[VDOUBLE].Control.AutoReq := FALSE;
			IF gModules[VDOUBLE].Status.Idle THEN
				StCarPos := 60;
			END_IF
		
		60:
			//Enable automatic cycle on plates, if enabled
			IF CmdCarPosPhase AND  gModules[PLATES].Status.InitDone THEN
				gModules[PLATES].Control.AutoReq := TRUE;
				IF gModules[PLATES].Status.SyncActive THEN
					StCarPos := 70;
				END_IF
			ELSE
				StCarPos := 80;
			END_IF
		
		70:
			//Disable automatic cycle on plates
			gModules[PLATES].Control.AutoReq := FALSE;
			IF gModules[PLATES].Status.Idle THEN
				StCarPos := 80;
			END_IF
		
		80:
			CmdCarPos		:= FALSE;
			CmdCarPosPhase	:= FALSE;
			StCarPos		:= 0;
		
	END_CASE
		

	//////////////////////////////////////////////////////////////////////////////
	//
	// Belt
	//
	gModules[BELT].Enable	:= HandlingConfig.Optional.Plates = PLATES_BELT AND NOT (BypassMode AND Bypass2Star );
	BeltPar.TorqueLim		:= FALSE;
	BeltPar.TorqueLimVal	:= 0;
	BeltPar.Offset			:= 0;
	BeltPar.Phase			:= 0;
	BeltPar.InPhaseStop		:= FALSE;
	BeltPar.PhaseStopPos	:= 0;
	BeltPar.BrakeRel;
	BeltPar.AxisDirection	:= HandlingConfig.Direction;
	BeltPar.SectorNum		:= 1;
	BeltPar.MasterGearIn	:= 100 * gMachineMaxSpeed / 10;						//100 * master speed (unit/s) / 10 (from bph to unit/s)
	BeltPar.MasterGearOut	:= 100 * HandlingRecipeRun.Belt.SpeedRatio / 60;	//100 * belt speed (rpm) / 60 (from rpm to rps)
	BeltPar.MasterPeriod	:= 360;	
	BeltPar.OnTheFly		:= FALSE;
	
	//Calculate maximum limit for jog speed with belt
	IF HandlingConfig.Optional.Plates = PLATES_BELT AND HandlingRecipeRun.Belt.SpeedRatio > 0 THEN
		JogMaxBeltShaftSpeed 	:= 200 / (85 * PI_CONST);						//Max allowed linear speed (mm/s) / (Pulley diameter (mm) * PI_Constant) 
		gHandlingInterface.Status.MaxJogSpeed	:= TRUNC((gMachineMaxSpeed * JogMaxBeltShaftSpeed * 60) / HandlingRecipeRun.Belt.SpeedRatio);
	ELSE
		gHandlingInterface.Status.MaxJogSpeed	:= gMachineMaxSpeed;
	END_IF

	//Manual command
	IF PackML.Status.UnitModeCurrent = MODE_MANUAL AND PackML.Status.StateCurrent = IDLE THEN
		//Jog
		IF HandlingHMI.Belt.JogFwd THEN
			BeltPar.JogDirection			:= TRUE;
			gModules[BELT].Control.JogReq	:= TRUE;
		ELSIF HandlingHMI.Belt.JogBack THEN
			BeltPar.JogDirection			:= FALSE;
			gModules[BELT].Control.JogReq	:= TRUE;
		ELSE
			gModules[BELT].Control.JogReq	:= FALSE;	
		END_IF
	
		IF gModules[BELT].Control.JogReq THEN
			BeltPar.Speed	:= HandlingConfig.Belt.JogSpeed / 60.0;		//Convert from rpm to unit/s
			BeltPar.Acc		:= BeltPar.Dec	:= 5;
		END_IF
	END_IF
	
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Plates
	//
	gModules[PLATES].Enable						:= HandlingConfig.Optional.Plates = PLATES_MOTOR AND NOT (BypassMode AND Bypass2Star);
	PlatesPar.PlateNum							:= HandlingConfig.NumberOfPlates;
	PlatesPar.PlateDirection					:= HandlingConfig.Plates.Direction;
	PlatesPar.BottleDiameter 					:= HandlingRecipeRun.Plates.BottleDiameter;
	PlatesPar.HomeSpeed 						:= HandlingConfig.Plates.HomeSpeed;
	PlatesPar.JogSpeed							:= HandlingConfig.Plates.JogSpeed;
	PlatesPar.PosSpeed							:= HandlingConfig.Plates.PosSpeed;
	PlatesPar.JogPosAcc							:= HandlingConfig.Plates.JogPosAcc;	
	PlatesPar.MaxFollowingError					:= HandlingConfig.Plates.MaxFollowingError;
	PlatesPar.CECompTime						:= HandlingConfig.Plates.CECompensationTime;
	PlatesPar.Cam.CamNumber						:= HandlingRecipeRun.Plates.CamNumber;
	PlatesPar.Cam.Beta							:= HandlingRecipeRun.Plates.Beta;
	PlatesPar.Cam.Assest						:= HandlingRecipeRun.Plates.Assest;
	PlatesPar.Cam.GroupPos						:= HandlingRecipeRun.Plates.GroupPos;
	PlatesPar.Cam.OmegaGeoEtic					:= HandlingRecipeRun.Plates.OmegaGeoEtic;
	PlatesPar.Cam.Offset1						:= HandlingRecipeRun.Plates.Offset1; 
	PlatesPar.Cam.Offset2						:= HandlingRecipeRun.Plates.Offset2; 
	PlatesPar.Cam.Offset3						:= HandlingRecipeRun.Plates.Offset3; 
	PlatesPar.Cam.OffsetBackAcc					:= HandlingRecipeRun.Plates.OffsetBackAcc;
	PlatesPar.Cam.MasterOffset1					:= HandlingRecipeRun.Plates.Offset1MasterPos;
	PlatesPar.Cam.MasterOffset2					:= HandlingRecipeRun.Plates.Offset2MasterPos;
	PlatesPar.Cam.MasterOffset3					:= HandlingRecipeRun.Plates.Offset3MasterPos;
	PlatesPar.Cam.OffsetBackPosition			:= HandlingRecipeRun.Plates.OffsetBackMasterPos;
	PlatesPar.Cam.OffsetBackSpeed				:= HandlingRecipeRun.Plates.OffsetBackSpeed;
	PlatesPar.Cam.OffSetSpeed1					:= HandlingRecipeRun.Plates.Offset1Speed;
	PlatesPar.Cam.OffSetSpeed2					:= HandlingRecipeRun.Plates.Offset2Speed;
	PlatesPar.Cam.OffSetSpeed3					:= HandlingRecipeRun.Plates.Offset3Speed;
	PlatesPar.Cam.OffSetSpeedAcc1				:= HandlingRecipeRun.Plates.Offset1Acc;
	PlatesPar.Cam.OffSetSpeedAcc2				:= HandlingRecipeRun.Plates.Offset2Acc;
	PlatesPar.Cam.OffSetSpeedAcc3				:= HandlingRecipeRun.Plates.Offset3Acc;
	PlatesPar.Vision.OrientationEnable			:= HandlingRecipeRun.Plates.VisionEnable;
	PlatesPar.Vision.OffsetCamera				:= HandlingRecipeRun.Plates.VisionOrientationOffset;
	PlatesPar.Vision.Pos						:= HandlingConfig.Vision.OffsetMasterPos;
	PlatesPar.Vision.PosSpeed					:= HandlingConfig.Vision.OrientationPosSpeed;
	PlatesPar.Vision.PosAcc						:= HandlingConfig.Vision.OrientationPosAcc;
	PlatesPar.Vision.Value						:= 0;
	PlatesPar.Vision.CameraPosSpeed				:= 0;
	PlatesPar.Vision.CameraPosAcc				:= 0;
	PlatesPar.Vision.IpAddress0					:= 28;
	PlatesPar.Vision.IpAddress1					:= 20;
	PlatesPar.Vision.IpAddress2					:= 168;
	PlatesPar.Vision.IpAddress3					:= 192;
	PlatesPar.Vision.CameraOffsetOrder			:= 0;
	PlatesPar.Vision.PlatesModule				:= 0;
	PlatesPar.Vision.AutoPolTime				:= 200;
	PlatesPar.Vision.ConfigPolTime				:= 30;
	PlatesPar.Vision.ElaborationTime			:= HandlingConfig.Vision.ElaborationTime;
	PlatesPar.Vision.MaxUDPComErr				:= 5;
	PlatesPar.Vision.MutingTime					:= HandlingConfig.Vision.MutingTime; 
	PlatesPar.Vision.DelayRetryUDP				:= 100;
	
	PlatesPar.Vision.CameraAngPos				:= HandlingConfig.Vision.CameraAngPos;
	PlatesPar.Vision.TriggerWindow				:= HandlingRecipeRun.Plates.TriggerWindow;
	PlatesPar.Vision.TriggerNum					:= HandlingRecipeRun.Plates.TriggerNum;
	PlatesPar.Vision.MultiTrigger				:= HandlingConfig.Vision.MultiTrigger;
	
	IF HandlingConfig.Pitch > 200 THEN
		//Big format
		PlatesPar.TuningType					:= 2;
	ELSE
		//Standard tuning
		PlatesPar.TuningType					:= 0;
	END_IF
		
	IF HandlingHMI.Plates.SelPlate.Num = 0 THEN
		HandlingHMI.Plates.SelPlate.Num 		:= 1;
	END_IF
	
	IF HandlingHMI.Plates.SelPlate.FirstHomeReq AND HandlingHMI.Plates.Enable.Zero THEN
		PlatesPar.SelPlateNum 						:= HandlingHMI.Plates.SelPlate.Num;
		PlatesPar.FirstHomeSet						:= HandlingHMI.Plates.SelPlate.FirstHomeSet;
		gModules[PLATES].Control.FirstHomeReq 		:= TRUE;
		HandlingHMI.Plates.SelPlate.FirstHomePos 	:= PlatesPar.Pos;
	ELSE
		gModules[PLATES].Control.FirstHomeReq 		:= FALSE;
	END_IF
		
	HandlingHMI.Plates.Enable.ModuleMovements	:= PackML.Status.UnitModeCurrent = MODE_MANUAL AND PackML.Status.StateCurrent = IDLE AND
													NOT (HandlingHMI.Plates.SelPlate.JogFwd OR HandlingHMI.Plates.SelPlate.JogBack OR gModules[PLATES].Status.PosActive);
			
	HandlingHMI.Plates.Enable.SelPlateMovements	:= PackML.Status.UnitModeCurrent = MODE_MANUAL AND PackML.Status.StateCurrent = IDLE AND 
													NOT (HandlingHMI.Plates.JogFwd OR HandlingHMI.Plates.JogBack);
	
	HandlingHMI.Plates.Enable.CamLoad	:= PackML.Status.UnitModeCurrent = MODE_MANUAL AND (gModules[PLATES].Status.Idle OR gModules[PLATES].Status.AutoActive);
	HandlingHMI.Plates.Enable.Zero		:= PackML.Status.UnitModeCurrent = MODE_MANUAL AND PackML.Status.StateCurrent = ABORTED;
	
	//Manual command for plates
	IF PackML.Status.UnitModeCurrent = MODE_MANUAL AND PackML.Status.StateCurrent = IDLE THEN

		//Jog 
		IF HandlingHMI.Plates.JogFwd THEN
			PlatesPar.SelPlateNum 						:= -1; // all plates
			PlatesPar.JogDirection						:= TRUE;
			gModules[PLATES].Control.JogReq				:= TRUE;
		ELSIF HandlingHMI.Plates.JogBack THEN
			PlatesPar.SelPlateNum 						:= -1; // all plates
			PlatesPar.JogDirection						:= FALSE;
			gModules[PLATES].Control.JogReq				:= TRUE;
		ELSIF HandlingHMI.Plates.SelPlate.JogFwd THEN
			PlatesPar.SelPlateNum 						:= HandlingHMI.Plates.SelPlate.Num;
			PlatesPar.JogDirection						:= TRUE;
			gModules[PLATES].Control.JogReq				:= TRUE;
		ELSIF HandlingHMI.Plates.SelPlate.JogBack THEN
			PlatesPar.SelPlateNum 						:= HandlingHMI.Plates.SelPlate.Num;
			PlatesPar.JogDirection						:= FALSE;
			gModules[PLATES].Control.JogReq				:= TRUE;
		ELSE
			gModules[PLATES].Control.JogReq				:= FALSE;	
		END_IF
		
		//Go to position
		IF EDGEPOS(HandlingHMI.Plates.SelPlate.CmdPos) THEN
			PlatesPar.Pos					:= HandlingHMI.Plates.SelPlate.SetPos;
			PlatesPar.SelPlateNum			:= HandlingHMI.Plates.SelPlate.Num;
			gModules[PLATES].Control.PosReq	:= NOT gModules[PLATES].Control.PosReq;
		END_IF
	
		IF gModules[PLATES].Status.PosDone OR gModules[PLATES].Control.JogReq THEN
			gModules[PLATES].Control.PosReq := FALSE;
		END_IF
	
	END_IF

	//Select plate number for diagnostic data
	IF NOT gModules[PLATES].Control.JogReq AND NOT gModules[PLATES].Control.PosReq THEN
		PlatesPar.SelPlateNum				:= HandlingHMI.Plates.SelPlate.Num;
	END_IF
	
	CASE StCamRequest OF
		0:
			PlatesPar.CamLoadReq 		:= FALSE;
			IF gMM[MacroNum].Status.FileManager.FirstLoad AND PlatesFM.Status.FileManager.InitDone AND
				(HandlingHMI.Plates.CamLoadReq AND HandlingHMI.Plates.Enable.CamLoad OR NOT PlatesVal.CamLoadDone OR
				(NOT HandlingHMI.Plates.Enable.CamLoad AND HandlingRecipeRun.Plates.CamNumber <> OldCamNumber) AND NOT gModules[CAROUSEL].Status.ModuleInMovement) THEN

	 			StCamRequest := 10;
			END_IF
		
		10:
			IF HandlingRecipeRun.Plates.CamNumber > 0 AND HandlingRecipeRun.Plates.CamNumber < REC_NUM_MAX THEN
				IF PlatesFM.Status.FileManager.RecPresent[HandlingRecipeRun.Plates.CamNumber] THEN
					PlatesFM.Command.FileManager.ReadNum		:= INT_TO_USINT(HandlingRecipeRun.Plates.CamNumber);
					PlatesFM.Command.FileManager.RecipeLoad		:= TRUE;
					StCamRequest 								:= 15;
				ELSE 
					StCamRequest 								:= 90;
				END_IF
			ELSE
				StCamRequest 									:= 90;
			END_IF
				
		15:
			//Wait for RecipeLoad command
			IF PlatesFM.Status.FileManager.CommandDone THEN
				PlatesFM.Command.FileManager.RecipeLoad		:= FALSE;
				StCamRequest 								:= 20;
			ELSIF PlatesFM.Status.FileManager.CommandError THEN
				StCamRequest 								:= 90;
			END_IF
		
		20:
			//Wait for idle
			IF NOT PlatesFM.Status.FileManager.CommandDone AND NOT PlatesFM.Status.FileManager.CommandBusy THEN
				PlatesFM.Command.FileManager.RecipeRun		:= TRUE;
				StCamRequest 								:= 25;
			ELSIF PlatesFM.Status.FileManager.CommandError THEN
				StCamRequest 								:= 90;
			END_IF
		
		25:
			//Wait for RecipeRun command
			IF PlatesFM.Status.FileManager.CommandDone AND PlatesFM.Status.FileManager.FirstLoad THEN
				PlatesFM.Command.FileManager.RecipeRun		:= FALSE;
				RestoreCamNumber							:= OldCamNumber;
				OldCamNumber								:= HandlingRecipeRun.Plates.CamNumber;
				StCamRequest 								:= 30;
			ELSIF PlatesFM.Status.FileManager.CommandError THEN
				StCamRequest 								:= 90;
			END_IF
		
		30:
			PlatesPar.CamLoadReq 							:= TRUE;
			IF NOT PlatesVal.CamLoadDone THEN
				StCamRequest 								:= 35;
			END_IF

		35:	
			IF PlatesVal.CamLoadDone THEN
				StCamRequest 								:= 40;
			ELSIF PlatesVal.CamCalcFault THEN
				OldCamNumber								:= RestoreCamNumber;
				StCamRequest								:= 90;
			ELSIF PlatesFM.Status.FileManager.CommandError THEN
				StCamRequest 								:= 90;
			END_IF
		
		40:
			IF NOT HandlingHMI.Plates.CamLoadReq THEN
				StCamRequest 								:= 0;
			END_IF
		
		90:
			//Reset command
			PlatesFM.Command.FileManager.RecipeLoad		:= FALSE;
			PlatesFM.Command.FileManager.RecipeRun		:= FALSE;
			PlatesPar.CamLoadReq 						:= FALSE;
			IF NOT HandlingHMI.Plates.CamLoadReq AND NOT PlatesFM.Status.FileManager.CommandError AND NOT PlatesVal.CamCalcFault OR HandlingRecipeRun.Plates.CamNumber <> OldCamNumber  THEN
				StCamRequest := 0;
			END_IF
		
	END_CASE
		
	//////////////////////////////////////////////////////////////////////////////
	//
	// Worm
	//
	gModules[WORM].Enable	:= NOT (BypassMode AND Bypass2Star) AND NOT HandlingConfig.Optional.NoScrew;
	WormPar.TorqueLim		:= HandlingRecipeRun.Worm.TorqueLimit <> 100;
	WormPar.TorqueLimVal	:= HandlingRecipeRun.Worm.TorqueLimit;
	WormPar.Offset			:= HandlingRecipeRun.Worm.Offset;
	WormPar.Phase			:= HandlingRecipeRun.Worm.Phasing;
	WormPar.InPhaseStop		:= FALSE;
	WormPar.PhaseStopPos	:= 0;
	IF HandlingConfig.Optional.Star2In THEN
		WormPar.AxisDirection	:= NOT HandlingConfig.Direction;		//Opposite direction of star 2 in
	ELSE
		WormPar.AxisDirection	:= HandlingConfig.Direction;			//Opposite direction of star 1 in
	END_IF
	WormPar.SectorNum		:= 1;
	WormPar.MasterGearIn	:= 1;
	WormPar.MasterGearOut	:= 1;
	WormPar.MasterPeriod	:= 360;
	WormPar.OnTheFly		:= FALSE;
	WormPar.Pitch			:= HandlingConfig.Pitch;

	//Manual command in every mode
	TON_FirstHomeWorm.IN	:= HandlingHMI.Worm.FirstHome;
	TON_FirstHomeWorm(PT := T#3s);

	gModules[WORM].Control.FirstHomeReq	:= TON_FirstHomeWorm.Q;
	IF gModules[WORM].Control.FirstHomeReq THEN
		WormPar.Pos	:= 0;
	END_IF

	//Release brake only in aborted
	IF PackML.Status.StateCurrent <> ABORTED AND PackML.Status.StateCurrent <> CLEARING AND PackML.Status.StateCurrent <> ABORTING THEN 
		HandlingHMI.Worm.ReleaseBrake	:= FALSE;
	END_IF

	WormPar.BrakeRel	:= HandlingHMI.Worm.ReleaseBrake;

	//Manual command
	IF PackML.Status.UnitModeCurrent = MODE_MANUAL AND PackML.Status.StateCurrent = IDLE THEN
		//Jog
		IF HandlingHMI.Worm.JogFwd THEN
			WormPar.JogDirection			:= TRUE;
			gModules[WORM].Control.JogReq	:= TRUE;
		ELSIF HandlingHMI.Worm.JogBack THEN
			WormPar.JogDirection			:= FALSE;
			gModules[WORM].Control.JogReq	:= TRUE;
		ELSE
			gModules[WORM].Control.JogReq	:= FALSE;	
		END_IF
	
		IF gModules[WORM].Control.JogReq THEN
			WormPar.Speed	:= HandlingConfig.Worm.JogSpeed * 6;				//Convert from bpm to unit/s
			WormPar.Acc		:= WormPar.Dec	:= 3000;
		END_IF

		//Go to position
		IF EDGEPOS(HandlingHMI.Worm.CmdPos) THEN
			WormPar.Pos						:= HandlingHMI.Worm.SetPos;
			gModules[WORM].Control.PosReq	:= NOT gModules[WORM].Control.PosReq;
		END_IF
	
		IF gModules[WORM].Status.PosDone OR gModules[WORM].Control.JogReq THEN
			gModules[WORM].Control.PosReq := FALSE;
		END_IF
	END_IF

	IF gModules[WORM].Status.AutoActive THEN
		gModules[WORM].Control.Start := NOT gHandlingInterface.Command.CloseInfeed;
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Worm 2
	//
	gModules[WORM2].Enable	:= HandlingConfig.Optional.Worm2 AND NOT (BypassMode AND Bypass2Star);
	Worm2Par.TorqueLim		:= HandlingRecipeRun.Worm2.TorqueLimit <> 100;
	Worm2Par.TorqueLimVal	:= HandlingRecipeRun.Worm2.TorqueLimit;
	Worm2Par.Offset			:= WormPar.Offset + HandlingRecipeRun.Worm2.Offset;
	Worm2Par.Phase			:= WormPar.Phase;
	Worm2Par.InPhaseStop	:= FALSE;
	Worm2Par.PhaseStopPos	:= 0;
	Worm2Par.AxisDirection	:= NOT WormPar.AxisDirection;
	Worm2Par.SectorNum		:= 1;
	Worm2Par.MasterGearIn	:= 1;
	Worm2Par.MasterGearOut	:= 1;
	Worm2Par.MasterPeriod	:= 360;
	Worm2Par.OnTheFly		:= FALSE;
	Worm2Par.Pitch			:= HandlingConfig.Pitch;

	//Manual command in every mode
	TON_FirstHomeWorm2.IN := HandlingHMI.Worm2.FirstHome;
	TON_FirstHomeWorm2(PT := T#3s);

	gModules[WORM2].Control.FirstHomeReq := TON_FirstHomeWorm2.Q;
	IF gModules[WORM2].Control.FirstHomeReq THEN
		Worm2Par.Pos	:= 0;
	END_IF

	//Release brake only in aborted
	IF PackML.Status.StateCurrent <> ABORTED AND PackML.Status.StateCurrent <> CLEARING AND PackML.Status.StateCurrent <> ABORTING THEN 
		HandlingHMI.Worm2.ReleaseBrake	:= FALSE;
	END_IF

	Worm2Par.BrakeRel	:= HandlingHMI.Worm2.ReleaseBrake;
	
	//Manual command
	IF PackML.Status.UnitModeCurrent = MODE_MANUAL AND PackML.Status.StateCurrent = IDLE THEN
		//Jog
		IF HandlingHMI.Worm2.JogFwd THEN
			Worm2Par.JogDirection			:= TRUE;
			gModules[WORM2].Control.JogReq	:= TRUE;
		ELSIF HandlingHMI.Worm2.JogBack THEN
			Worm2Par.JogDirection			:= FALSE;
			gModules[WORM2].Control.JogReq	:= TRUE;
		ELSE
			gModules[WORM2].Control.JogReq	:= FALSE;	
		END_IF
	
		IF gModules[WORM2].Control.JogReq THEN
			Worm2Par.Speed		:= HandlingConfig.Worm2.JogSpeed * 6;	//Convert from bpm to unit/s;
			Worm2Par.Acc		:= Worm2Par.Dec	:= 3000;
		END_IF

		//Go to position
		IF EDGEPOS(HandlingHMI.Worm2.CmdPos) THEN
			Worm2Par.Pos					:= HandlingHMI.Worm2.SetPos;
			gModules[WORM2].Control.PosReq	:= NOT gModules[WORM2].Control.PosReq;
		END_IF
	
		IF gModules[WORM2].Status.PosDone OR gModules[WORM2].Control.JogReq THEN
			gModules[WORM2].Control.PosReq := FALSE;
		END_IF
	END_IF
	
	IF gModules[WORM2].Status.AutoActive THEN
		gModules[WORM2].Control.Start := NOT gHandlingInterface.Command.CloseInfeed;
	END_IF
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Worm Outfeed
	//
	gModules[WORMOUT].Enable	:= HandlingConfig.Optional.WormOut AND NOT (BypassMode AND Bypass2Star);
	WormOutPar.TorqueLim		:= HandlingRecipeRun.WormOut.TorqueLimit <> 100;
	WormOutPar.TorqueLimVal		:= HandlingRecipeRun.WormOut.TorqueLimit;
	WormOutPar.Offset			:= 0;
	WormOutPar.Phase			:= HandlingRecipeRun.WormOut.Phasing;
	WormOutPar.InPhaseStop		:= FALSE;
	WormOutPar.PhaseStopPos		:= 0;
	WormOutPar.AxisDirection	:= WormPar.AxisDirection;
	WormOutPar.SectorNum		:= 1;
	WormOutPar.MasterGearIn		:= 1;
	WormOutPar.MasterGearOut	:= 1;
	WormOutPar.MasterPeriod		:= 360;
	WormOutPar.OnTheFly			:= FALSE;
	WormOutPar.Pitch			:= HandlingConfig.Pitch;

	//Manual command in every mode
	TON_FirstHomeWormOut.IN := HandlingHMI.WormOut.FirstHome;
	TON_FirstHomeWormOut(PT := T#3s);

	gModules[WORMOUT].Control.FirstHomeReq := TON_FirstHomeWormOut.Q;
	IF gModules[WORMOUT].Control.FirstHomeReq THEN
		WormOutPar.Pos	:= 0;
	END_IF

	//Release brake only in aborted
	IF PackML.Status.StateCurrent <> ABORTED AND PackML.Status.StateCurrent <> CLEARING AND PackML.Status.StateCurrent <> ABORTING THEN 
		HandlingHMI.WormOut.ReleaseBrake	:= FALSE;
	END_IF

	WormOutPar.BrakeRel	:= HandlingHMI.WormOut.ReleaseBrake;
	
	//Manual command
	IF PackML.Status.UnitModeCurrent = MODE_MANUAL AND PackML.Status.StateCurrent = IDLE THEN
		//Jog
		IF HandlingHMI.WormOut.JogFwd THEN
			WormOutPar.JogDirection			:= TRUE;
			gModules[WORMOUT].Control.JogReq	:= TRUE;
		ELSIF HandlingHMI.WormOut.JogBack THEN
			WormOutPar.JogDirection			:= FALSE;
			gModules[WORMOUT].Control.JogReq	:= TRUE;
		ELSE
			gModules[WORMOUT].Control.JogReq	:= FALSE;	
		END_IF
	
		IF gModules[WORMOUT].Control.JogReq THEN
			WormOutPar.Speed	:= HandlingConfig.WormOut.JogSpeed * 6;	//Convert from bpm to unit/s;
			WormOutPar.Acc		:= WormOutPar.Dec	:= 3000;
		END_IF

		//Go to position
		IF EDGEPOS(HandlingHMI.WormOut.CmdPos) THEN
			WormOutPar.Pos						:= HandlingHMI.WormOut.SetPos;
			gModules[WORMOUT].Control.PosReq	:= NOT gModules[WORMOUT].Control.PosReq;
		END_IF
	
		IF gModules[WORMOUT].Status.PosDone OR gModules[WORMOUT].Control.JogReq THEN
			gModules[WORMOUT].Control.PosReq := FALSE;
		END_IF
	END_IF
		
	//////////////////////////////////////////////////////////////////////////////
	//
	// Star 1 In
	//
	gModules[STAR1IN].Enable	:= NOT (BypassMode AND Bypass2Star);
	Star1InPar.TorqueLim		:= HandlingRecipeRun.Star1In.TorqueLimit <> 100;
	Star1InPar.TorqueLimVal		:= HandlingRecipeRun.Star1In.TorqueLimit;
	Star1InPar.Offset			:= 0;
	Star1InPar.Phase			:= HandlingConfig.Star1In.Phasing;
	Star1InPar.InPhaseStop		:= FALSE;
	Star1InPar.PhaseStopPos		:= 0;
	Star1InPar.AxisDirection	:= NOT HandlingConfig.Direction;
	Star1InPar.SectorNum		:= HandlingConfig.Star1In.SectorNum;
	Star1InPar.MasterGearIn		:= 1;
	Star1InPar.MasterGearOut	:= 1;
	Star1InPar.MasterPeriod		:= 360;
	Star1InPar.OnTheFly			:= FALSE;
	Star1InPar.Pitch			:= HandlingConfig.Pitch;

	//Manual command in every mode
	TON_FirstHomeStar1In.IN	:= HandlingHMI.Star1In.FirstHome;
	TON_FirstHomeStar1In(PT := T#3s);

	gModules[STAR1IN].Control.FirstHomeReq	:= TON_FirstHomeStar1In.Q;
	IF gModules[STAR1IN].Control.FirstHomeReq THEN
		Star1InPar.Pos	:= 0;
	END_IF

	//Release brake only in aborted
	IF PackML.Status.StateCurrent <> ABORTED AND PackML.Status.StateCurrent <> CLEARING AND PackML.Status.StateCurrent <> ABORTING THEN 
		HandlingHMI.Star1In.ReleaseBrake	:= FALSE;
	END_IF

	Star1InPar.BrakeRel	:= HandlingHMI.Star1In.ReleaseBrake;

	//Manual command
	IF PackML.Status.UnitModeCurrent = MODE_MANUAL AND PackML.Status.StateCurrent = IDLE THEN
		//Jog
		IF HandlingHMI.Star1In.JogFwd THEN
			Star1InPar.JogDirection				:= TRUE;
			gModules[STAR1IN].Control.JogReq	:= TRUE;
		ELSIF HandlingHMI.Star1In.JogBack THEN
			Star1InPar.JogDirection				:= FALSE;
			gModules[STAR1IN].Control.JogReq	:= TRUE;
		ELSE
			gModules[STAR1IN].Control.JogReq	:= FALSE;	
		END_IF
	
		IF gModules[STAR1IN].Control.JogReq THEN
			Star1InPar.Speed		:= HandlingConfig.Star1In.JogSpeed * 6;			//Convert from bpm to unit/s;
			Star1InPar.Acc			:= Star1InPar.Dec	:= 3000;
		END_IF

		//Go to position
		IF EDGEPOS(HandlingHMI.Star1In.CmdPos) THEN
			Star1InPar.Pos						:= HandlingHMI.Star1In.SetPos;
			gModules[STAR1IN].Control.PosReq	:= NOT gModules[STAR1IN].Control.PosReq;
		END_IF
	
		IF gModules[STAR1IN].Status.PosDone OR gModules[STAR1IN].Control.JogReq THEN
			gModules[STAR1IN].Control.PosReq := FALSE;
		END_IF		
	END_IF
	
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Star 2 In
	//
	gModules[STAR2IN].Enable	:= HandlingConfig.Optional.Star2In AND NOT (BypassMode AND Bypass2Star);
	Star2InPar.TorqueLim		:= HandlingRecipeRun.Star2In.TorqueLimit <> 100;
	Star2InPar.TorqueLimVal		:= HandlingRecipeRun.Star2In.TorqueLimit;
	Star2InPar.Offset			:= 0;
	Star2InPar.Phase			:= HandlingConfig.Star2In.Phasing;
	Star2InPar.InPhaseStop		:= FALSE;
	Star2InPar.PhaseStopPos		:= 0;
	Star2InPar.AxisDirection	:= HandlingConfig.Direction;
	Star2InPar.SectorNum		:= HandlingConfig.Star2In.SectorNum;
	Star2InPar.MasterGearIn		:= 1;
	Star2InPar.MasterGearOut	:= 1;
	Star2InPar.MasterPeriod		:= 360;
	Star2InPar.OnTheFly			:= FALSE;
	Star2InPar.Pitch			:= HandlingConfig.Pitch;

	//Manual command in every mode
	TON_FirstHomeStar2In.IN	:= HandlingHMI.Star2In.FirstHome;
	TON_FirstHomeStar2In(PT := T#3s);
		

	gModules[STAR2IN].Control.FirstHomeReq	:= TON_FirstHomeStar2In.Q;
	IF gModules[STAR2IN].Control.FirstHomeReq THEN
		Star2InPar.Pos	:= 0;
	END_IF

	//Release brake only in aborted
	IF PackML.Status.StateCurrent <> ABORTED AND PackML.Status.StateCurrent <> CLEARING AND PackML.Status.StateCurrent <> ABORTING THEN 
		HandlingHMI.Star2In.ReleaseBrake	:= FALSE;
	END_IF

	Star2InPar.BrakeRel	:= HandlingHMI.Star2In.ReleaseBrake;

	//Manual command
	IF PackML.Status.UnitModeCurrent = MODE_MANUAL AND PackML.Status.StateCurrent = IDLE THEN
		//Jog
		IF HandlingHMI.Star2In.JogFwd THEN
			Star2InPar.JogDirection				:= TRUE;
			gModules[STAR2IN].Control.JogReq	:= TRUE;
		ELSIF HandlingHMI.Star2In.JogBack THEN
			Star2InPar.JogDirection				:= FALSE;
			gModules[STAR2IN].Control.JogReq	:= TRUE;
		ELSE
			gModules[STAR2IN].Control.JogReq	:= FALSE;	
		END_IF
	
		IF gModules[STAR2IN].Control.JogReq THEN
			Star2InPar.Speed	:= HandlingConfig.Star2In.JogSpeed * 6;			//Convert from bpm to unit/s;
			Star2InPar.Acc		:= Star2InPar.Dec	:= 3000;
		END_IF

		//Go to position
		IF EDGEPOS(HandlingHMI.Star2In.CmdPos) THEN
			Star2InPar.Pos						:= HandlingHMI.Star2In.SetPos;
			gModules[STAR2IN].Control.PosReq	:= NOT gModules[STAR2IN].Control.PosReq;
		END_IF
	
		IF gModules[STAR2IN].Status.PosDone OR gModules[STAR2IN].Control.JogReq THEN
			gModules[STAR2IN].Control.PosReq := FALSE;
		END_IF
	END_IF
	
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Star 1 Out
	//
	gModules[STAR1OUT].Enable	:= NOT (BypassMode AND Bypass2Star);
	Star1OutPar.TorqueLim		:= HandlingRecipeRun.Star1Out.TorqueLimit <> 100;
	Star1OutPar.TorqueLimVal	:= HandlingRecipeRun.Star1Out.TorqueLimit;
	Star1OutPar.Offset			:= 0;
	Star1OutPar.Phase			:= HandlingConfig.Star1Out.Phasing;
	Star1OutPar.InPhaseStop		:= FALSE;
	Star1OutPar.PhaseStopPos	:= 0;
	Star1OutPar.AxisDirection	:= NOT HandlingConfig.Direction;
	Star1OutPar.SectorNum		:= HandlingConfig.Star1Out.SectorNum;
	Star1OutPar.MasterGearIn	:= 1;
	Star1OutPar.MasterGearOut	:= 1;
	Star1OutPar.MasterPeriod	:= 360;
	Star1OutPar.OnTheFly		:= FALSE;
	Star1OutPar.Pitch			:= HandlingConfig.Pitch;

	//Manual command in every mode
	TON_FirstHomeStar1Out.IN	:= HandlingHMI.Star1Out.FirstHome;
	TON_FirstHomeStar1Out(PT := T#3s);

	gModules[STAR1OUT].Control.FirstHomeReq	:= TON_FirstHomeStar1Out.Q;
	IF gModules[STAR1OUT].Control.FirstHomeReq THEN
		Star1OutPar.Pos	:= 0;
	END_IF

	//Release brake only in aborted
	IF PackML.Status.StateCurrent <> ABORTED AND PackML.Status.StateCurrent <> CLEARING AND PackML.Status.StateCurrent <> ABORTING THEN 
		HandlingHMI.Star1Out.ReleaseBrake	:= FALSE;
	END_IF

	Star1OutPar.BrakeRel	:= HandlingHMI.Star1Out.ReleaseBrake;

	//Manual command
	IF PackML.Status.UnitModeCurrent = MODE_MANUAL AND PackML.Status.StateCurrent = IDLE THEN
		//Jog
		IF HandlingHMI.Star1Out.JogFwd THEN
			Star1OutPar.JogDirection				:= TRUE;
			gModules[STAR1OUT].Control.JogReq	:= TRUE;
		ELSIF HandlingHMI.Star1Out.JogBack THEN
			Star1OutPar.JogDirection				:= FALSE;
			gModules[STAR1OUT].Control.JogReq	:= TRUE;
		ELSE
			gModules[STAR1OUT].Control.JogReq	:= FALSE;	
		END_IF
	
		IF gModules[STAR1OUT].Control.JogReq THEN
			Star1OutPar.Speed	:= HandlingConfig.Star1Out.JogSpeed * 6;			//Convert from bpm to unit/s;
			Star1OutPar.Acc		:= Star1OutPar.Dec	:= 3000;
		END_IF

		//Go to position
		IF EDGEPOS(HandlingHMI.Star1Out.CmdPos) THEN
			Star1OutPar.Pos						:= HandlingHMI.Star1Out.SetPos;
			gModules[STAR1OUT].Control.PosReq	:= NOT gModules[STAR1OUT].Control.PosReq;
		END_IF
	
		IF gModules[STAR1OUT].Status.PosDone OR gModules[STAR1OUT].Control.JogReq THEN
			gModules[STAR1OUT].Control.PosReq := FALSE;
		END_IF
	END_IF
	
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Star 2 Out
	//
	gModules[STAR2OUT].Enable	:= HandlingConfig.Optional.Star2Out AND NOT (BypassMode AND Bypass2Star);
	Star2OutPar.TorqueLim		:= HandlingRecipeRun.Star2Out.TorqueLimit <> 100;
	Star2OutPar.TorqueLimVal	:= HandlingRecipeRun.Star2Out.TorqueLimit;
	Star2OutPar.Offset			:= 0;
	Star2OutPar.Phase			:= HandlingConfig.Star2Out.Phasing;
	Star2OutPar.InPhaseStop		:= FALSE;
	Star2OutPar.PhaseStopPos	:= 0;
	Star2OutPar.AxisDirection	:= HandlingConfig.Direction;
	Star2OutPar.SectorNum		:= HandlingConfig.Star2Out.SectorNum;
	Star2OutPar.MasterGearIn	:= 1;
	Star2OutPar.MasterGearOut	:= 1;
	Star2OutPar.MasterPeriod	:= 360;
	Star2OutPar.OnTheFly		:= FALSE;
	Star2OutPar.Pitch			:= HandlingConfig.Pitch;

	//Manual command in every mode
	TON_FirstHomeStar2Out.IN	:= HandlingHMI.Star2Out.FirstHome;
	TON_FirstHomeStar2Out(PT := T#3s);

	gModules[STAR2OUT].Control.FirstHomeReq	:= TON_FirstHomeStar2Out.Q;
	IF gModules[STAR2OUT].Control.FirstHomeReq THEN
		Star2OutPar.Pos	:= 0;
	END_IF

	//Release brake only in aborted
	IF PackML.Status.StateCurrent <> ABORTED AND PackML.Status.StateCurrent <> CLEARING AND PackML.Status.StateCurrent <> ABORTING THEN 
		HandlingHMI.Star2Out.ReleaseBrake	:= FALSE;
	END_IF

	Star2OutPar.BrakeRel	:= HandlingHMI.Star2Out.ReleaseBrake;

	//Manual command
	IF PackML.Status.UnitModeCurrent = MODE_MANUAL AND PackML.Status.StateCurrent = IDLE THEN
		//Jog
		IF HandlingHMI.Star2Out.JogFwd THEN
			Star2OutPar.JogDirection				:= TRUE;
			gModules[STAR2OUT].Control.JogReq	:= TRUE;
		ELSIF HandlingHMI.Star2Out.JogBack THEN
			Star2OutPar.JogDirection				:= FALSE;
			gModules[STAR2OUT].Control.JogReq	:= TRUE;
		ELSE
			gModules[STAR2OUT].Control.JogReq	:= FALSE;	
		END_IF
	
		IF gModules[STAR2OUT].Control.JogReq THEN
			Star2OutPar.Speed	:= HandlingConfig.Star2Out.JogSpeed * 6;			//Convert from bpm to unit/s;
			Star2OutPar.Acc		:= Star2OutPar.Dec	:= 3000;
		END_IF

		//Go to position
		IF EDGEPOS(HandlingHMI.Star2Out.CmdPos) THEN
			Star2OutPar.Pos						:= HandlingHMI.Star2Out.SetPos;
			gModules[STAR2OUT].Control.PosReq	:= NOT gModules[STAR2OUT].Control.PosReq;
		END_IF
	
		IF gModules[STAR2OUT].Status.PosDone OR gModules[STAR2OUT].Control.JogReq THEN
			gModules[STAR2OUT].Control.PosReq := FALSE;
		END_IF
	END_IF
	
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Virtual master
	//
	gModules[VMASTER].Enable	:= TRUE;
	VMasterPar.TorqueLim		:= FALSE;
	VMasterPar.TorqueLimVal		:= 0;
	VMasterPar.Offset			:= 0;
	VMasterPar.Phase			:= HandlingConfig.VirtualMaster.Phasing;
	VMasterPar.InPhaseStop		:= FALSE;
	VMasterPar.BrakeRel			:= FALSE;
	VMasterPar.AxisDirection	:= TRUE;
	VMasterPar.SectorNum		:= 1;
	VMasterPar.MasterGearIn		:= 1;
	VMasterPar.MasterGearOut	:= 1;
	VMasterPar.MasterPeriod		:= 360;

	//Automatic
	IF gMM[HANDLING].Status.UnitModeCurrent = MODE_AUTO THEN
		IF gHandlingInterface.Command.Freeze THEN
			VMasterPar.Speed	:= 0;
		ELSE
			VMasterPar.Speed	:= gMM[HANDLING].Command.MachSpeed * 6;			//Convert from bpm to deg/s
		END_IF
		VMasterPar.Acc			:= gHandlingInterface.Command.RampAcc;
		VMasterPar.Dec			:= gHandlingInterface.Command.RampDec;
		VMasterPar.JogDirection	:= TRUE;
		VMasterPar.PhaseStopPos	:= HandlingRecipeRun.Carousel.InPhaseStopPos;

	ELSIF gMM[HANDLING].Status.UnitModeCurrent = MODE_JOG THEN
		VMasterPar.OnTheFly		:= FALSE;

		VMasterPar.Speed		:= gMM[HANDLING].Command.MachSpeed * 6;				//Convert from bpm to deg/s
		VMasterPar.Acc			:= gHandlingInterface.Command.RampAcc;
		VMasterPar.Dec			:= gHandlingInterface.Command.RampDec;
		VMasterPar.JogDirection	:= TRUE;
		VMasterPar.PhaseStopPos	:= HandlingRecipeRun.Carousel.InPhaseStopPos;			

		//Manual command
	ELSIF gMM[HANDLING].Status.UnitModeCurrent = MODE_MANUAL AND gMM[HANDLING].Status.StateCurrent = IDLE THEN
		//Jog
		IF HandlingHMI.VMaster.JogFwd THEN
			VMasterPar.JogDirection				:= TRUE;
			gModules[VMASTER].Control.JogReq	:= TRUE;
		ELSIF HandlingHMI.VMaster.JogBack THEN
			VMasterPar.JogDirection				:= FALSE;
			gModules[VMASTER].Control.JogReq	:= TRUE;
		ELSE
			gModules[VMASTER].Control.JogReq	:= FALSE;	
		END_IF

		IF gModules[VMASTER].Control.JogReq THEN
			VMasterPar.Speed		:= HandlingConfig.VirtualMaster.JogSpeed * 6;		//Convert from bpm to unit/s;
			VMasterPar.Acc			:= VMasterPar.Dec	:= 3000;
		END_IF
	END_IF
	
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Virtual step
	//
	gModules[VSTEP].Enable	:= NOT (BypassMode AND Bypass2Star);
	VStepPar.TorqueLim		:= FALSE;
	VStepPar.TorqueLimVal	:= 0;
	VStepPar.Offset			:= 0;
	VStepPar.Phase			:= 0;
	VStepPar.InPhaseStop	:= FALSE;
	VStepPar.PhaseStopPos	:= 0;
	VStepPar.BrakeRel		:= FALSE;
	VStepPar.AxisDirection	:= TRUE;
	VStepPar.SectorNum		:= 1;
	VStepPar.MasterGearIn	:= 1;
	VStepPar.MasterGearOut	:= HandlingConfig.NumberOfPlates;
	VStepPar.MasterPeriod	:= 360 * HandlingConfig.NumberOfPlates;
	VStepPar.OnTheFly		:= FALSE;

	//Manual command
	IF PackML.Status.UnitModeCurrent = MODE_MANUAL AND PackML.Status.StateCurrent = IDLE THEN
		//Jog
		IF HandlingHMI.VStep.JogFwd THEN
			VStepPar.JogDirection			:= TRUE;
			gModules[VSTEP].Control.JogReq	:= TRUE;
		ELSIF HandlingHMI.VStep.JogBack THEN
			VStepPar.JogDirection			:= FALSE;
			gModules[VSTEP].Control.JogReq	:= TRUE;
		ELSE
			gModules[VSTEP].Control.JogReq	:= FALSE;	
		END_IF

		IF gModules[VSTEP].Control.JogReq THEN
			VStepPar.Speed	:= HandlingConfig.VirtualStep.JogSpeed * 6;			//Convert from bpm to unit/s;
			VStepPar.Acc	:= VStepPar.Dec	:= 3000;
		END_IF

	END_IF
	
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Virtual group
	//
	gModules[VDOUBLE].Enable	:= NOT (BypassMode AND Bypass2Star);
	VDoublePar.TorqueLim		:= FALSE;
	VDoublePar.TorqueLimVal		:= 0;
	VDoublePar.Offset			:= 0;
	VDoublePar.Phase			:= 0;
	VDoublePar.InPhaseStop		:= FALSE;
	VDoublePar.PhaseStopPos		:= 0;
	VDoublePar.BrakeRel			:= FALSE;
	VDoublePar.AxisDirection	:= TRUE;
	VDoublePar.SectorNum		:= 1;
	VDoublePar.MasterGearIn		:= VDoubleRatio;
	VDoublePar.MasterGearOut	:= HandlingConfig.NumberOfPlates;
	VDoublePar.MasterPeriod		:= 360 * HandlingConfig.NumberOfPlates;
	VDoublePar.OnTheFly			:= FALSE;

	CASE StChangeVDouble OF
		0:
			IF gGroupModeRoll >= 20 THEN
				TmpVDoubleRatio	:= INT_TO_USINT(gGroupModeRoll / 10);
			
				IF gModules[VDOUBLE].Status.InitDone AND
					TmpVDoubleRatio <> VDoubleRatio
					THEN
				
					VDoubleRatio	:= TmpVDoubleRatio;
					StChangeVDouble := 10;
				END_IF
			END_IF
		
		10:
			gModules[VDOUBLE].Control.InitClear := gModules[VDOUBLE].Status.InitDone;
			IF NOT gModules[VDOUBLE].Status.InitDone THEN
				StChangeVDouble	:= 20;
			END_IF
		
		20:
			gModules[VDOUBLE].Control.Enable := NOT gModules[VDOUBLE].Status.InitDone;
			IF gModules[VDOUBLE].Status.InitDone THEN
				StChangeVDouble	:= 30;
			END_IF
		
		30:
			StChangeVDouble	:= 0;
		
	END_CASE
	
	ChangeVDoubleAlarm	:= StChangeVDouble > 0;
	
	(***** Read output values from modules ******)

	//////////////////////////////////////////////////////////////////////////////
	//
	// Carousel
	//
	HandlingHMI.Carousel.ActPos			:= CarouselVal.Pos;
	HandlingHMI.Carousel.ActTorque		:= CarouselVal.Torque;
	HandlingHMI.Carousel.ActTemp		:= CarouselVal.Temp;
	HandlingHMI.Carousel.FirstHomeDone	:= gModules[CAROUSEL].Status.FirstHomeDone;
	HandlingHMI.Carousel.BrakeReleased	:= CarouselVal.BrakeRel;
	gModules[CAROUSEL].Status.Error;
	HandlingHMI.Carousel.Fault			:= gModules[CAROUSEL].Status.Fault;


	//////////////////////////////////////////////////////////////////////////////
	//
	// Belt
	//
	HandlingHMI.Belt.ActPos			:= BeltVal.Pos;
	HandlingHMI.Belt.ActTorque		:= BeltVal.Torque;
	HandlingHMI.Belt.ActTemp		:= BeltVal.Temp;
	gModules[BELT].Status.Error;
	HandlingHMI.Belt.Fault			:= gModules[BELT].Status.Fault;

	//////////////////////////////////////////////////////////////////////////////
	//
	// Plates
	//
	HandlingHMI.Plates.HomeActive			:= gModules[PLATES].Status.HomeActive;
	HandlingHMI.Plates.AutoActive			:= gModules[PLATES].Status.AutoActive;
	HandlingHMI.Plates.Fault				:= gModules[PLATES].Status.Fault;
	HandlingHMI.Plates.HomeDone				:= gModules[PLATES].Status.HomeDone;
	HandlingHMI.Plates.CamLoadFault			:= PlatesVal.CamLoadFault;
	HandlingHMI.Plates.CamCalcFault 		:= PlatesVal.CamCalcFault;
	HandlingHMI.Plates.CamLoadActive		:= PlatesVal.CamLoadActive AND NOT PlatesVal.CamCalcFault;
	HandlingHMI.Plates.CamLoadDone 			:= PlatesVal.CamLoadDone;
	HandlingHMI.Plates.CommFault 			:= NOT PlatesVal.CommOK;
	HandlingHMI.Plates.NetProblemFromPlate	:= PlatesVal.NetProblemFromPlate;
	HandlingHMI.Plates.NetProblemToPlate	:= PlatesVal.NetProblemToPlate;
	HandlingHMI.Plates.NetProblemHelp		:= PlatesVal.NetProblemHelp;
	HandlingHMI.Plates.NetProblemState		:= PlatesVal.NetProblemState;
	HandlingHMI.Plates.SysStateIdx			:= PlatesVal.SysStateIdx;
	HandlingHMI.Plates.SysAlarmNum			:= PlatesVal.SysAlarmNum;
	HandlingHMI.Plates.PlateInError			:= PlatesVal.PlateInError;
	HandlingHMI.Plates.StatusRegister		:= PlatesVal.StatusRegister;
	HandlingHMI.Plates.FaultRegister		:= PlatesVal.FaultRegister;
	
	//Selection plates

	HandlingHMI.Plates.SelPlate.ActPos 				:= brmfmod(PlatesVal.Sel.Pos, 360.0);
	HandlingHMI.Plates.SelPlate.ActMasterPos		:= PlatesVal.Sel.MasterPos;
	HandlingHMI.Plates.SelPlate.Fault				:= PlatesVal.Sel.Fault;
	HandlingHMI.Plates.SelPlate.FirstHomeActive 	:= PlatesVal.FirstHomeActive;
	HandlingHMI.Plates.SelPlate.FirstHomeDone 		:= PlatesVal.Sel.FirstHomeDone ;
	HandlingHMI.Plates.SelPlate.InMovement 			:= gModules[PLATES].Status.ModuleInMovement;
	HandlingHMI.Plates.SelPlate.IsHomed 			:= PlatesVal.Sel.HomeOK;
	HandlingHMI.Plates.SelPlate.Powered 			:= gModules[PLATES].Status.Powered;
	HandlingHMI.Plates.SelPlate.DiagCode			:= PlatesVal.Sel.DiagCode;
	HandlingHMI.Plates.AlarmTable					:= PlatesVal.AlarmTable;

	//Plates gateway version
	pBuffer	:= ADR(HandlingHMI.Plates.GatewayVersion);
	pBuffer	:= pBuffer + brsitoa(SHR(PlatesVal.GatewayVer, 8), pBuffer);
	pBuffer	:= brsstrcat(pBuffer, ADR('.'));
	pBuffer	:= pBuffer + brsitoa(PlatesVal.GatewayVer AND 16#FF, pBuffer);
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Worm
	//
	HandlingHMI.Worm.ActPos			:= WormVal.Pos;
	HandlingHMI.Worm.ActTorque		:= WormVal.Torque;
	HandlingHMI.Worm.ActTemp		:= WormVal.Temp;
	HandlingHMI.Worm.FirstHomeDone	:= gModules[WORM].Status.FirstHomeDone;
	HandlingHMI.Worm.BrakeReleased	:= WormVal.BrakeRel;
	gModules[WORM].Status.Error;
	HandlingHMI.Worm.Fault			:= gModules[WORM].Status.Fault;

	//////////////////////////////////////////////////////////////////////////////
	//
	// Worm 2
	//
	HandlingHMI.Worm2.ActPos		:= Worm2Val.Pos;
	HandlingHMI.Worm2.ActTorque		:= Worm2Val.Torque;
	HandlingHMI.Worm2.ActTemp		:= Worm2Val.Temp;
	HandlingHMI.Worm2.FirstHomeDone	:= gModules[WORM2].Status.FirstHomeDone;
	HandlingHMI.Worm2.BrakeReleased	:= Worm2Val.BrakeRel;
	gModules[WORM2].Status.Error;
	HandlingHMI.Worm2.Fault			:= gModules[WORM2].Status.Fault;

	//////////////////////////////////////////////////////////////////////////////
	//
	// Worm Outfeed
	//
	HandlingHMI.WormOut.ActPos			:= WormOutVal.Pos;
	HandlingHMI.WormOut.ActTorque		:= WormOutVal.Torque;
	HandlingHMI.WormOut.ActTemp			:= WormOutVal.Temp;
	HandlingHMI.WormOut.FirstHomeDone	:= gModules[WORMOUT].Status.FirstHomeDone;
	HandlingHMI.WormOut.BrakeReleased	:= WormOutVal.BrakeRel;
	gModules[WORMOUT].Status.Error;
	HandlingHMI.WormOut.Fault			:= gModules[WORMOUT].Status.Fault;
	
	//Select correct change format values
	HandlingHMI.Panel.Show.WormOut.HorizontalPos	:= gHandlingInterface.Command.LayoutMotion = 11;			//Layout with predisposition for worm at outfeed
	HandlingHMI.Panel.Show.WormOut.VerticalPos		:= HandlingConfig.Optional.WormOut;
	
	//////////////////////////////////////////////////////////////////////////////
	//
	// Star 1 In
	//
	HandlingHMI.Star1In.ActPos			:= Star1InVal.Pos;
	HandlingHMI.Star1In.ActTorque		:= Star1InVal.Torque;
	HandlingHMI.Star1In.ActTemp			:= Star1InVal.Temp;
	HandlingHMI.Star1In.FirstHomeDone	:= gModules[STAR1IN].Status.FirstHomeDone;
	HandlingHMI.Star1In.BrakeReleased	:= Star1InVal.BrakeRel;
	gModules[STAR1IN].Status.Error;
	HandlingHMI.Star1In.Fault			:= gModules[STAR1IN].Status.Fault;

	//////////////////////////////////////////////////////////////////////////////
	//
	// Star 2 In
	//
	HandlingHMI.Star2In.ActPos			:= Star2InVal.Pos;
	HandlingHMI.Star2In.ActTorque		:= Star2InVal.Torque;
	HandlingHMI.Star2In.ActTemp			:= Star2InVal.Temp;
	HandlingHMI.Star2In.FirstHomeDone	:= gModules[STAR2IN].Status.FirstHomeDone;
	HandlingHMI.Star2In.BrakeReleased	:= Star2InVal.BrakeRel;
	gModules[STAR2IN].Status.Error;
	HandlingHMI.Star2In.Fault			:= gModules[STAR2IN].Status.Fault;

	//////////////////////////////////////////////////////////////////////////////
	//
	// Star 1 Out
	//
	HandlingHMI.Star1Out.ActPos			:= Star1OutVal.Pos;
	HandlingHMI.Star1Out.ActTorque		:= Star1OutVal.Torque;
	HandlingHMI.Star1Out.ActTemp		:= Star1OutVal.Temp;
	HandlingHMI.Star1Out.FirstHomeDone	:= gModules[STAR1OUT].Status.FirstHomeDone;
	HandlingHMI.Star1Out.BrakeReleased	:= Star1OutVal.BrakeRel;
	gModules[STAR1OUT].Status.Error;
	HandlingHMI.Star1Out.Fault			:= gModules[STAR1OUT].Status.Fault;

	//////////////////////////////////////////////////////////////////////////////
	//
	// Star 2 Out
	//
	HandlingHMI.Star2Out.ActPos			:= Star2OutVal.Pos;
	HandlingHMI.Star2Out.ActTorque		:= Star2OutVal.Torque;
	HandlingHMI.Star2Out.ActTemp		:= Star2OutVal.Temp;
	HandlingHMI.Star2Out.FirstHomeDone	:= gModules[STAR2OUT].Status.FirstHomeDone;
	HandlingHMI.Star2Out.BrakeReleased	:= Star2OutVal.BrakeRel;
	gModules[STAR2OUT].Status.Error;
	HandlingHMI.Star2Out.Fault			:= gModules[STAR2OUT].Status.Fault;


	//////////////////////////////////////////////////////////////////////////////
	//
	// Virtual master
	//
	HandlingHMI.VMaster.ActPos		:= VMasterVal.Pos;
	HandlingHMI.VMaster.ActTorque	:= VMasterVal.Torque;
	HandlingHMI.VMaster.ActTemp		:= VMasterVal.Temp;
	gModules[VMASTER].Status.Error;
	HandlingHMI.VMaster.Fault		:= gModules[VMASTER].Status.Fault;

	gMachineStopped	:= NOT gModules[VMASTER].Status.ModuleInMovement;
	//	gVMasterInGear	:= VMasterVal.CamRun;

	//////////////////////////////////////////////////////////////////////////////
	//
	// Virtual step
	//
	HandlingHMI.VStep.ActPos		:= VStepVal.Pos;
	HandlingHMI.VStep.ActTorque		:= VStepVal.Torque;
	HandlingHMI.VStep.ActTemp		:= VStepVal.Temp;
	gModules[VSTEP].Status.Error;
	HandlingHMI.VStep.Fault			:= gModules[VSTEP].Status.Fault;

	//////////////////////////////////////////////////////////////////////////////
	//
	// Virtual double
	//
	VDoubleVal.Pos;
	VDoubleVal.Torque;
	VDoubleVal.Temp;
	gModules[VDOUBLE].Status.Error;

	//////////////////////////////////////////////////////////////////////////////
	//
	// Machine phase with bay
	//
	FOR i := GROUP1_1 TO MAX_BAY DO
		IF gMM[i].Presence AND gNumberOfPlates <> 0 THEN
			//Module present
			CASE gMM[i].Status.RemoteInterface.MacroType OF
				MACRO_TYPE_ROLL:
					HalfCarouselAngle		:= gRollInterface[i].Status.CarouselAngle / (100.0 * 2 * gNumberOfPlates);
					
					IF gRollInterface[i].Status.FlagMode THEN
						//Flag mode
						PhaseFirstVal[i]	:= gBayConfig[i].AngPos * gNumberOfPlates + (MAX(1, gGroupModeArray[i]) - 1) * 360.0;
					ELSE
						//Pad to pad
						PhaseFirstVal[i]	:= LIMIT(0, gBayConfig[i].AngPos - HalfCarouselAngle, 359) * gNumberOfPlates + (MAX(1, gGroupModeArray[i]) - 1) * 360.0;
						PhaseSecondVal[i]	:= LIMIT(0, gBayConfig[i].AngPos + HalfCarouselAngle, 359) * gNumberOfPlates + (MAX(1, gGroupModeArray[i]) - 1) * 360.0;
					END_IF
				
					HandlingHMI.MachPhase.Bay[i].CmdPhaseFirst.Present	:= TRUE;
					HandlingHMI.MachPhase.Bay[i].CmdPhaseFirst.Enable	:= gMM[i].Enable AND HandlingHMI.Panel.EnableManualMovements;
					HandlingHMI.MachPhase.Bay[i].CmdPhaseFirst.State	:= HandlingHMI.MachPhase.Bay[i].CmdPhaseFirst.Cmd;
					
					HandlingHMI.MachPhase.Bay[i].CmdPhaseSecond.Present	:= NOT gRollInterface[i].Status.FlagMode;
					HandlingHMI.MachPhase.Bay[i].CmdPhaseSecond.Enable	:= gMM[i].Enable AND HandlingHMI.Panel.EnableManualMovements;
					HandlingHMI.MachPhase.Bay[i].CmdPhaseSecond.State	:= HandlingHMI.MachPhase.Bay[i].CmdPhaseSecond.Cmd;

				ELSE
					PhaseFirstVal[i]	:= 0;
					PhaseSecondVal[i]	:= 0;
					HandlingHMI.MachPhase.Bay[i].CmdPhaseFirst.Enable	:= FALSE;
					HandlingHMI.MachPhase.Bay[i].CmdPhaseSecond.Enable	:= FALSE;
			END_CASE
		ELSE
			PhaseFirstVal[i]	:= 0;
			PhaseSecondVal[i]	:= 0;
			HandlingHMI.MachPhase.Bay[i].CmdPhaseFirst.Enable	:= FALSE;
			HandlingHMI.MachPhase.Bay[i].CmdPhaseSecond.Enable	:= FALSE;
		END_IF
	END_FOR
	
END_ACTION
