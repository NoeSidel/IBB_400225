(********************************************************************
 * COPYRIGHT -- Sidel
 ********************************************************************
 * Program: CalcCam
 * File: ACT_CalcCam.st
 ********************************************************************
 * Calculate cam
 ********************************************************************)

ACTION ACT_CalcCam:
	(*
	This program creates 4 cams, each with master period = 1
	CAM_STOP	is for stand still, with slave at position 0
	CAM_RUN		is for run, with slave period = 1
	CAM_ENGAGE	is for engage, with 
			an optional rest section
			an engage section, with slave starting at 0 and arriving at CamYAcc
			a run section
			Slave cam period is less than 1
	CAM_DISENGAGE	is for disengage, with
			an optional run section
			a disengage section, with slave travelling CamYDec distance
			a rest section
			Slave cam period is less than 1
	
	The sum of slave cam period of CAM_ENGAGE with CAM_DISENGAGE is 1
	*)
	
	(* Step number
	10 - Check IF parameters are different
	20 - Calc cam from sections
	30 - Download cam TO acopos
	40 - Download complete
	*)

	CamYAcc		:= 60 / 360.0;					//Distance covered by slave during engage acceleration
	CamYDec		:= 60 / 360.0;					//Distance covered by slave during disengage deceleration

	CamXAcc		:= CamYAcc * 1.875;				//Distance covered by master during engage acceleration
	CamXDec		:= CamYDec * 1.875;				//Distance covered by master during disengage deceleration
	
	CamYToStart	:= CamYAcc + 1 - CamXAcc;		//Distance covered by slave in the whole CAM_ENGAGE
	CamYSum		:= CamYDec + CamYToStart;
	
	IF CamYSum > 1 THEN
		//If the sum is greater than a period, then I add a rest section to the beginning of the engage cam, in order to
		//shorten the run section of that cam
		CamXRest	:= CamYSum - 1;				//Distance covered by master in the rest section of engage cam
		CamRunDec	:= 0;
	ELSE
		//If the sum is smaller that a period, then I add a run section to the beginning of the disengage cam, in order to
		//increase the slave period of that cam
		CamXRest	:= 0;
		CamRunDec	:= 1 - CamYSum;				//Distance covered by master and slave in run section of disengage cam
	END_IF

	CamAccM	:= 1 / (1 - CamXRest - CamXAcc + CamYAcc);
	CamDecM	:= 1 / (CamRunDec + CamYDec);
	
	CalcCamReset	:= gModules[ModNum].Control.Reset;
	
	CASE StCam OF
		//Entry action -------------------------------------------------------
		0:
			CalcCamDone := FALSE;
			CamPartial	:= FALSE;
		
			//Rizzi, provvisorio in attesa di decidere come gestire la ricompilazione dinamica delle camme
			IF CalcCamCmd THEN
				StCam := 110;
			END_IF
		
		//Stop -------------------------------------------------------
		110: //Check if parameters are different
			// Calculate only the cams "engage" and "disengage", for the run cam and stop cam we use the cam 16#FFFF
			StCam := 210;
		
		//Engage -----------------------------------------------------
		210: //Check if parameters are different
			IF FALSE OR CalcCamCmd THEN
				StCam := 220;
			ELSE
				StCam := 310;
			END_IF
		
		220: //Calc cam from sections
			CamSections.Section[0].FirstDerivative	:= 0;
			CamSections.Section[0].InflectionPoint	:= 0; 
			CamSections.Section[0].MasterPosition	:= 0;
			CamSections.Section[0].SecondDerivative := 0;
			CamSections.Section[0].SlavePosition	:= 0;

			
			IF CamYSum > 1 THEN
				//Add rest section
				CamSections.Section[0].Type				:= mcSTRAIGHT_LINE; 

				CamSections.Section[1].FirstDerivative	:= 0;
				CamSections.Section[1].InflectionPoint	:= 0; 
				CamSections.Section[1].MasterPosition	:= CamXRest;
				CamSections.Section[1].SecondDerivative := 0;
				CamSections.Section[1].SlavePosition	:= 0;
				CamSections.Section[1].Type				:= mc5TH_ORDER_POLYNOMIAL;
				i := 2;
			ELSE
				CamSections.Section[0].Type				:= mc5TH_ORDER_POLYNOMIAL; 
				i := 1;
			END_IF


			CamSections.Section[i].FirstDerivative	:= CamAccM;
			CamSections.Section[i].InflectionPoint	:= 0; 
			CamSections.Section[i].MasterPosition	:= CamXRest + CamXAcc;
			CamSections.Section[i].SecondDerivative := 0;
			CamSections.Section[i].SlavePosition	:= CamYAcc * CamAccM;
			CamSections.Section[i].Type				:= mcSTRAIGHT_LINE;
			i := i + 1;
			
			CamSections.Section[i].FirstDerivative	:= CamAccM;
			CamSections.Section[i].InflectionPoint	:= 0;
			CamSections.Section[i].MasterPosition	:= 1;
			CamSections.Section[i].SecondDerivative := 0;
			CamSections.Section[i].SlavePosition	:= 1;
			CamSections.Section[i].Type				:= mcLAST_POINT;
	
			// set FUB parameters
			CalcSection.DataAddress := ADR(CamSections);
			CalcSection.CamProfileAddress := ADR(CamProfile[CAM_ENGAGE]);
			CalcSection.Execute := TRUE;
			StCam := 230;
		
		230:
			SaveCam.DataObjectName		:= 'innesto_v';
			SaveCam.DataAddress			:= CalcSection.CamProfileAddress;
			SaveCam.DataObjectVersion	:= 0;
			SaveCam.Execute				:= TRUE;
			
			IF SaveCam.Done THEN
				SaveCam.Execute := FALSE;
				StCam := 231;
			END_IF

		231: //Download cam to acopos
			IF CalcSection.Done THEN
				CalcSection.Execute := FALSE;
				DownProfile.Axis := AxisBasic.Axis;
				DownProfile.DataAddress := ADR(CamProfile[CAM_ENGAGE]);
				DownProfile.Index := CAM_ENGAGE+5;
				DownProfile.Periodic := TRUE;
				DownProfile.Execute := TRUE;
				StCam := 240;
			END_IF
		
		240: //Download complete
			IF DownProfile.Done THEN
				CamPartial			:= TRUE;
				DownProfile.Execute := FALSE;
				StCam := 310;
			END_IF;
		
		//Run --------------------------------------------------------
		310:
			// Calculate only the cams "engage" and "disengage", for the run cam and stop cam we use the cam 16#FFFF
			StCam := 410;	
		
		//Disengage --------------------------------------------------
		410: //Check if parameters are different
			IF FALSE OR CalcCamCmd THEN
				StCam := 420;
			ELSE
				StCam := 500;
			END_IF
		
		420: //Calc cam from sections
			CamSections.Section[0].FirstDerivative	:= CamDecM;
			CamSections.Section[0].InflectionPoint	:= 0;
			CamSections.Section[0].MasterPosition	:= 0;
			CamSections.Section[0].SecondDerivative := 0;
			CamSections.Section[0].SlavePosition	:= 0;

			IF CamYSum < 1 THEN
				CamSections.Section[0].Type				:= mcSTRAIGHT_LINE;
			
				CamSections.Section[1].FirstDerivative	:= CamDecM;
				CamSections.Section[1].InflectionPoint	:= 0;
				CamSections.Section[1].MasterPosition	:= CamRunDec;
				CamSections.Section[1].SecondDerivative := 0;
				CamSections.Section[1].SlavePosition	:= CamRunDec * CamDecM;
				CamSections.Section[1].Type				:= mc5TH_ORDER_POLYNOMIAL;
				i := 2;
				
			ELSE
				CamSections.Section[0].Type				:= mc5TH_ORDER_POLYNOMIAL;
				i := 1;
				
			END_IF
			
			CamSections.Section[i].FirstDerivative	:= 0;
			CamSections.Section[i].InflectionPoint	:= 0;
			CamSections.Section[i].MasterPosition	:= CamRunDec + CamXDec;
			CamSections.Section[i].SecondDerivative := 0;
			CamSections.Section[i].SlavePosition	:= 1;
			CamSections.Section[i].Type				:= mcSTRAIGHT_LINE;
			i := i + 1;
			
			CamSections.Section[i].FirstDerivative	:= 0;
			CamSections.Section[i].InflectionPoint	:= 0;
			CamSections.Section[i].MasterPosition	:= 1;
			CamSections.Section[i].SecondDerivative := 0;
			CamSections.Section[i].SlavePosition	:= 1;
			CamSections.Section[i].Type				:= mcLAST_POINT;
		
			CalcSection.DataAddress := ADR(CamSections);
			CalcSection.CamProfileAddress := ADR(CamProfile[CAM_DISENGAGE]);
			CalcSection.Execute := TRUE;
			StCam := 430;

		430:
			SaveCam.DataObjectName		:= 'dis_v';
			SaveCam.DataAddress			:= CalcSection.CamProfileAddress;
			SaveCam.DataObjectVersion	:= 0;
			SaveCam.Execute				:= TRUE;
			
			IF SaveCam.Done THEN
				SaveCam.Execute := FALSE;
				StCam := 431;
			END_IF

		
		431: //Download cam to acopos
			IF CalcSection.Done THEN
				CalcSection.Execute := FALSE;
				DownProfile.Axis := AxisBasic.Axis;
				DownProfile.DataAddress := ADR(CamProfile[CAM_DISENGAGE]);
				DownProfile.Index := CAM_DISENGAGE+5;
				DownProfile.Periodic := TRUE;
				DownProfile.Execute := TRUE;
				StCam := 440;
			END_IF
		
		440: //Download complete
			IF DownProfile.Done THEN
				CamPartial			:= TRUE;
				DownProfile.Execute := FALSE;
				StCam := 500;
			END_IF;
		
		//End of cycle -------------------------------------------------------
		500: 
			CalcCamDone	:= CamPartial;
		
			IF NOT CalcCamCmd THEN
				StCam := 0;									//Restart sequencer
			END_IF
		

		//Error --------------------------------------------------------------
		900: //Wait for reset
			IF CalcCamReset THEN
				//Reset error and restart
				CalcSection.Execute := FALSE;
				DownProfile.Execute := FALSE;
				SaveCam.Execute		:= FALSE;
				StCam := 0;
			END_IF
		
	END_CASE;

	//Check error
	IF CalcSection.Error OR DownProfile.Error OR SaveCam.Error THEN
		IF StCam <> 900 THEN
			StCamErr	:= StCam;
		END_IF

		StCam			:= 900;
	END_IF
	
	CalcCamFault	:= StCam = 900;
	
	CalcSection();
	DownProfile();
	SaveCam();			//Rizzi, provvisorio
	
END_ACTION