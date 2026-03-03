(*Recipe*)

TYPE
	t_MCRecipe : 	STRUCT 
		Speed : t_RecipeSpeed;
		Reject : t_SidelRejectRecipe; (*Reject*)
		Bay : ARRAY[0..MAX_BAY]OF t_MCBayRecipe;
		HotMeltAux : t_MCHotMeltAuxRecipe; (*Hot Melt reinforcement*)
		ChangeFormat : t_MCChangeFormat; (*Change format position*)
		PartialEmptyEn : BOOL; (*Enable partially emptying the machine during suspending*)
		StepForPartialEmpty : UINT := 18; (*Number of steps for carousel partially empty during suspending*)
	END_STRUCT;
	t_RecipeSpeed : 	STRUCT 
		Low : UDINT := 4800; (*Low speed (bph)*)
		Medium : UDINT := 30000; (*Medium speed (bph)*)
		High : UDINT := 60000; (*High speed (bph)*)
		Gate : UDINT := 4800; (*Gate close speed (bph)*)
		Ramp1Acc : UINT := 8000; (*Time to accelerate machine in ramp 1 (ms)*)
		Ramp1Dec : UINT := 5000; (*Time to decelerate machine in ramp 1 (ms)*)
		EmergencyDec : UINT := 3000; (*Emergency deceleration (ms)*)
	END_STRUCT;
	t_SidelRejectRecipe : 	STRUCT 
		PusherVerticalPos : REAL; (*Pusher vertical position*)
		PusherRadialPos : REAL; (*Pusher radial position*)
		FtcVerticalPos : REAL; (*Photocell vertical position*)
	END_STRUCT;
	t_MCBayRecipe : 	STRUCT 
		Enable1 : BOOL := FALSE; (*Enable group 1*)
		Enable2 : BOOL := FALSE; (*Enable group 2*)
		Type : UINT; (*Group type*)
	END_STRUCT;
	t_MCChangeFormat : 	STRUCT 
		FallenUpperPos : UINT := 0; (*Fallen bottle - upper photocell position (mm)*)
		FallenLowerPos : UINT := 0; (*Fallen bottle - lower photocell position (mm)*)
		FallenAngularPos : UINT := 0; (*Fallen bottle - angular position (deg)*)
		BottlePresencePos : UINT := 0; (*Bottle presence position (mm)*)
	END_STRUCT;
	t_MCHotMeltAuxRecipe : 	STRUCT 
		Enable : BOOL; (*Enable*)
	END_STRUCT;
END_TYPE
