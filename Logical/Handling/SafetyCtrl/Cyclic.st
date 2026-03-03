
PROGRAM _CYCLIC
	
	SafetyControl.Par.SafeLogicId	:= 21;
	SafetyControl.Par.StationSlx;
	SafetyControl.Par.StationSl		:= 'IF3';
	SafetyControl.Par.EplNode		:= 3;
	SafetyControl.Par.Password		:= SafetyControlHmi.Password;
	SafetyControl.Par.NewPassword;
	
	SafetyControl.Cmd.Reset					:= HandlingAlarmReset;
	SafetyControl.Cmd.AckFw					:= SafetyControlHmi.AckFw.Cmd;
	SafetyControl.Cmd.AckSk					:= SafetyControlHmi.AckSk.Cmd;
	SafetyControl.Cmd.AckUdid1				:= SafetyControlHmi.AckUdid1.Cmd;
	SafetyControl.Cmd.AckUdid2				:= SafetyControlHmi.AckUdid2.Cmd;
	SafetyControl.Cmd.AckUdid3				:= SafetyControlHmi.AckUdid3.Cmd;
	SafetyControl.Cmd.AckUdid4				:= SafetyControlHmi.AckUdid4.Cmd;
	SafetyControl.Cmd.AckUdidN				:= SafetyControlHmi.AckUdidN.Cmd;
	SafetyControl.Cmd.Scan					:= SafetyControlHmi.Scan.Cmd;
	SafetyControl.Cmd.Test					:= SafetyControlHmi.Test.Cmd;
	
	SafetyControl.Cmd.EnableSafeDesigner	:= NOT TOF_RemoteControlPage.Q;
	SafetyControl.Cmd.ChangePw				:= FALSE;
	SafetyControl.Cmd.Clear					:= FALSE;
	SafetyControl.Cmd.DownloadApp			:= SafetyControlHmi.DownloadApp.Cmd;
	SafetyControl.Cmd.SafeReset				:= FALSE;
	SafetyControl.Cmd.SkFormat 				:= FALSE;
	SafetyControl.Cmd.UnlockSk				:= FALSE;
	
	SafetyControlHmi.AckFw.Enable 			:= SafetyControl.Status.AckFw.Enable;
	SafetyControlHmi.AckSk.Enable 			:= SafetyControl.Status.AckSk.Enable;
	SafetyControlHmi.AckUdid1.Enable 		:= SafetyControl.Status.AckUdid1.Enable;
	SafetyControlHmi.AckUdid2.Enable 		:= SafetyControl.Status.AckUdid2.Enable;
	SafetyControlHmi.AckUdid3.Enable 		:= SafetyControl.Status.AckUdid3.Enable;
	SafetyControlHmi.AckUdid4.Enable 		:= SafetyControl.Status.AckUdid4.Enable;
	SafetyControlHmi.AckUdidN.Enable 		:= SafetyControl.Status.AckUdidN.Enable;
	SafetyControlHmi.Scan.Enable 			:= SafetyControl.Status.Scan.Enable;
	SafetyControlHmi.Test.Enable 			:= SafetyControl.Status.Test.Enable;
	SafetyControlHmi.DownloadApp.Enable		:= SafetyControl.Status.DownloadApp.Enable;
	
	SafetyControlHmi.AckFw.LampOn			:= SafetyControlHmi.AckFw.Cmd;
	SafetyControlHmi.AckSk.LampOn			:= SafetyControlHmi.AckSk.Cmd;
	SafetyControlHmi.AckUdid1.LampOn		:= SafetyControlHmi.AckUdid1.Cmd;
	SafetyControlHmi.AckUdid2.LampOn		:= SafetyControlHmi.AckUdid2.Cmd;
	SafetyControlHmi.AckUdid3.LampOn		:= SafetyControlHmi.AckUdid3.Cmd;
	SafetyControlHmi.AckUdid4.LampOn		:= SafetyControlHmi.AckUdid4.Cmd;
	SafetyControlHmi.AckUdidN.LampOn		:= SafetyControlHmi.AckUdidN.Cmd;
	SafetyControlHmi.Scan.LampOn			:= SafetyControlHmi.Scan.Cmd;
	SafetyControlHmi.Test.LampOn			:= SafetyControlHmi.Test.Cmd;
	SafetyControlHmi.DownloadApp.LampOn		:= SafetyControlHmi.DownloadApp.Cmd;
	
	SafetyControlHmi.AckFw.LampBlink 		:= SafetyControl.Status.AckFw.Blink;
	SafetyControlHmi.AckSk.LampBlink 		:= SafetyControl.Status.AckSk.Blink;
	SafetyControlHmi.AckUdid1.LampBlink		:= SafetyControl.Status.AckUdid1.Blink;
	SafetyControlHmi.AckUdid2.LampBlink 	:= SafetyControl.Status.AckUdid2.Blink;
	SafetyControlHmi.AckUdid3.LampBlink 	:= SafetyControl.Status.AckUdid3.Blink;
	SafetyControlHmi.AckUdid4.LampBlink 	:= SafetyControl.Status.AckUdid4.Blink;
	SafetyControlHmi.AckUdidN.LampBlink 	:= SafetyControl.Status.AckUdidN.Blink;
	SafetyControlHmi.Scan.LampBlink 		:= SafetyControl.Status.Scan.Blink;
	SafetyControlHmi.Test.LampBlink 		:= SafetyControl.Status.Test.Blink;
	SafetyControlHmi.DownloadApp.LampBlink	:= SafetyControl.Status.DownloadApp.Blink;
	
	SafetyControlHmi.Author 				:= SafetyControl.Status.Author;
	SafetyControlHmi.Crc 					:= SafetyControl.Status.Crc;
	SafetyControlHmi.DateTime 				:= SafetyControl.Status.DateTime;
	SafetyControlHmi.IdDiffFw 				:= SafetyControl.Status.IdDiffFw;
	SafetyControlHmi.IdMismatch 			:= SafetyControl.Status.IdMismatch;
	SafetyControlHmi.IdMissing 				:= SafetyControl.Status.IdMissing;
	SafetyControlHmi.OsState 				:= SafetyControl.Status.OsState;
	SafetyControlHmi.Status	 				:= SafetyControl.Status.Status;
	SafetyControlHmi.Led.Fail 				:= SafetyControl.Status.Led.Fail;
	SafetyControlHmi.Led.FwAck 				:= SafetyControl.Status.Led.FwAck;
	SafetyControlHmi.Led.MXchg 				:= SafetyControl.Status.Led.MXchg;
	SafetyControlHmi.Led.Re 				:= SafetyControl.Status.Led.Re;
	
	SafetyControlHmi.ShowPage				:= TRUE;
	
	TOF_RemoteControlPage.IN := SafetyControlHmi.PageActive;
	TOF_RemoteControlPage(PT := T#10S);
	
	SafetyControl();
	

END_PROGRAM
