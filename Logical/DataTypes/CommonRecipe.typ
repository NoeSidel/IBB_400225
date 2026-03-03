(*Recipe*)

TYPE
	t_RecipeRealAxis : 	STRUCT 
		TorqueLimit : UINT := 100; (*Torque limit (%)*)
	END_STRUCT;
	t_RecipeComplexAxis : 	STRUCT 
		Phasing : UINT := 0; (*Phasing - Master position where the axis starts (deg)*)
		Offset : UINT := 0; (*Offset - Slave position where the axis stops (deg)*)
		TorqueLimit : UINT := 100; (*Torque limit (%)*)
	END_STRUCT;
	t_RejectRecipe : 	STRUCT 
		Threshold : UINT; (*Threshold of items ejected for warning*)
		Overfill : UINT; (*Overfill capacity of reject basket, after threshold*)
	END_STRUCT;
END_TYPE
