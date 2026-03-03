
ACTION ACT_Alarm: 
	//////////////////////////////////////////////////////////////////////////////
	//
	// Module Ok cumulative bits
	//
	
	//Electrical Cabinet
	ModuleOkCabinet :=	ModuleOk_0570A3 AND		(* X20DIF371 *)
						ModuleOk_0570A3_1 AND	(* X20DIF371 *)
						ModuleOk_0570A3_2 AND	(* X20DIF371 *)
						ModuleOk_0570A4 AND		(* X20DIF371 *)
						ModuleOk_0570A4_1 AND	(* X20PS3300 *)
						ModuleOk_0570A7 AND		(* X20DOF322 *)
						ModuleOk_0570A7_1 AND	(* X20DOF322 *)
						ModuleOk_0570A7_2 AND	(* X20DOF322 *)
						ModuleOk_0570A7_3 AND	(* X20DOF322 *)
						ModuleOk_0570A9_3 AND	(* X20DS4389 *)
						ModuleOk_0571A0_3 AND	(* X20AI4622 *)
						ModuleOk_0571A1 AND		(* X20DC137A *)
						ModuleOk_0571A1_2 AND	(* X20AO4622 *)
						ModuleOk_0571A2 AND		(* X20BT9400 *)
						
						// Safety
						ModuleOk_0500A2_1 AND	(* X20PS9400 *)
						ModuleOk_0500A3 AND		(* X20SI9100 *)
						ModuleOk_0500A3_1 AND	(* X20SI9100 *)
						ModuleOk_0500A3_2 AND	(* X20SI9100 *)
						ModuleOk_0500A4 AND		(* X20SI9100 *)
						ModuleOk_0500A5_2 AND	(* X20PS3300 *)
						ModuleOk_0500A6 AND		(* X20SO6300 *)
						ModuleOk_0500A6_1 AND	(* X20SO6300 *)
						ModuleOk_0500A6_2 AND	(* X20SO6300 *)
						(ModuleOk_0500A7 OR NOT gBayConfig[BAY1].Presence OR gBayConfig[BAY1].Peninsula) AND	(* X20SO6300 *)		//Bay 1
						(ModuleOk_0500A7_1 OR NOT gBayConfig[BAY2].Presence OR gBayConfig[BAY2].Peninsula) AND	(* X20SO6300 *)		//Bay 2
						(ModuleOk_0500A7_2 OR NOT gBayConfig[BAY3].Presence OR gBayConfig[BAY3].Peninsula) AND	(* X20SO6300 *)		//Bay 3
						(ModuleOk_0500A9_1 OR HandlingConfig.Optional.IBB) AND									(* X20BT9400 *)
						
						//Bay 4 and 5
						(ModuleOk_0501A2 AND										(* X20PS9400 *)		//PSU
						ModuleOk_0501A2_1 AND										(* X20SI9100 *)		//Bay 4 + 5
						ModuleOk_0501A3_1 AND										(* X20SO6300 *)		//Bay 4 + 5
						(ModuleOk_0501A3_2 OR NOT gBayConfig[BAY5].Presence) AND	(* X20SO6300 *)		//Bay 5
						ModuleOk_0501A4_1 OR										(* X20DI6371 *)		//Bay 4 + 5
						NOT gBayConfig[BAY4].Presence) AND
					
						//OP4 and OP5
						(ModuleOk_0410A2 AND	(* X20BC0083 *)
						ModuleOk_0410A2_1 AND	(* X20PS9400 *)
						ModuleOk_0410A3 AND		(* X20SI9100 *)
						ModuleOk_0410A3_1 AND	(* X20SI4100 *)
						ModuleOk_0410A3_2 AND	(* X20SO6530 *)
						ModuleOk_0410A4_2 AND	(* X20DI4371 *)
						ModuleOk_0410A4_3 AND	(* X20DI4371 *)
						ModuleOk_0410A5 OR		(* X20DO9322 *)
						NOT HandlingConfig.Optional.OP4_5) AND
	
						//IBB
						(ModuleOk_0420A2 AND	(* X20BC0083 *)
						ModuleOk_0420A2_1 AND	(* X20PS9400 *)
						ModuleOk_0420A2_2 AND	(* X20DI6371 *)
						ModuleOk_0420A3 AND		(* X20DO6322 *)
						ModuleOk_0420A3_2 AND	(* X20SC0806 *)
						ModuleOk_0420A4 OR		(* X20DC137A *)
						NOT HandlingConfig.Optional.IBB);

	//Basement
	ModuleOkBasement:=	(ModuleOk_6575A1 OR NOT gBayConfig[BAY1].Presence OR NOT gBayConfig[BAY1].Flexible			(* X67SI8103 *)
										 OR NOT gBayConfig[BAY2].Presence OR NOT gBayConfig[BAY2].Flexible) AND		(* X67SI8103 *)
						(ModuleOk_6575A3 OR NOT gBayConfig[BAY3].Presence OR NOT gBayConfig[BAY3].Flexible);
	
	//Conveyors
	ModuleOkConveyors:=	ModuleOk_6570A1 AND							(* X67DI1371 *)
						ModuleOk_6570A3 AND							(* X67DI1371 *)
						(ModuleOk_6570A5 OR VacPumpNum = 0);		(* X67AT1322 *)
	
END_ACTION
