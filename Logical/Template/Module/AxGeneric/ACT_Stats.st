
ACTION ACT_Stats: 
	//Reset partial data
	IF gModules[ModNum].Control.ResetStatsPartial THEN
		Stats.PartialRot	:= 0;
		Stats.PartialTime	:= 0;
	END_IF
	
	//Calculate statistic
	
	//Axis rotation
	IF gModules[ModNum].Status.ModuleInMovement THEN
		IF EDGEPOS(Values.Pos < Period / 6.0) THEN 
			//Count slow shaft rotation
			Stats.TotalRot		:=	Stats.TotalRot + Period/ReferenceDistance;
			Stats.PartialRot	:=	Stats.PartialRot + Period/ReferenceDistance;
		END_IF
	END_IF
	
	//Axis work time
	IF TON_StatMin.Q THEN
		Stats.TotalTime		:= Stats.TotalTime + 1;
		Stats.PartialTime	:= Stats.PartialTime + 1;
	END_IF
	
	Stats.TotalTimeHours	:= Stats.TotalTime / 60;
	Stats.PartialTimeHours	:= Stats.PartialTime / 60;
	
	//Call functions
	TON_StatMin(PT := T#1m);
	TON_StatMin.IN := gModules[ModNum].Status.ModuleInMovement AND NOT TON_StatMin.Q;
	
END_ACTION
