(********************************************************************
 * COPYRIGHT --  
 ********************************************************************
 * Program: PackML
 * File: ACT_CheckAlarms.ld
 ********************************************************************
 * Implementation of program PackML
 ********************************************************************) 
(* Add a new action to your IEC program or library *)
ACTION ACT_CheckAlarms: 
<?xml version="1.0"?>
<?AutomationStudio FileVersion="4.9"?>
<!-- Automation Studio Generated XML Section -->
<networks xmlns:dt="urn:schemas-microsoft-com:datatypes" maxcolumn="0">
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="PackML.Status.UnitModeCurrent"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="AutoModeAct"/>
		</row>
		<row>
			<analog type="input" name="MODE_AUTO"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="PackML.Status.UnitModeCurrent"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="JogModeAct"/>
		</row>
		<row>
			<analog type="input" name="MODE_JOG"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="PackML.Status.UnitModeCurrent"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="ManualModeAct"/>
		</row>
		<row>
			<analog type="input" name="MODE_MANUAL"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="Safety general alarms" row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="gSafetyRunning"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[1].Set"/>
		</row>
	</network>
	<network label="" comment="Emergency" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="EmgyHandling"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[8].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="EmgyHandlingFault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[9].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="EmgyGroup"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[10].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="EmgyGroupFault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[11].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="closed" name="gEmergency"/>
			<contact type="closed" name="EmgyHandling"/>
			<contact type="closed" name="EmgyGroup"/>
			<contact type="closed" name="gHandlingInterface.Command.EmergencyOnCombi"/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[12].Set"/>
		</row>
	</network>
	<network label="" comment="Safety guard" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="GuardHandling"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[16].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="GuardHandlingFault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[17].Set"/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="GuardGroup"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[18].Set"/>
		</row>
		<row>
			<empty or="true"/>
			<contact type="open" name="GuardPeninsulaTot" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="GuardGroupFault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[19].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="JogModeAct"/>
			<contact type="closed" name="gAllGuardsOk"/>
			<contact type="open" name="gSafetyRunning"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[20].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="JogModeAct"/>
			<contact type="closed" name="gAllGuardsOk"/>
			<contact type="open" name="gSafetyRunning"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[21].Set"/>
		</row>
	</network>
	<network label="" comment="Door unlock request" row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="JogModeAct"/>
			<contact type="open" name="UnlockRequest"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[25].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="JogModeAct"/>
			<contact type="open" name="UnlockRequest"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[26].Set"/>
		</row>
	</network>
	<network label="" comment="Jog" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="JogModeAct"/>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="JogFault"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[32].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="JogModeAct"/>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="JogStopFault"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[33].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="JogModeAct"/>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="JogStop"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[34].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="JogModeAct"/>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="gErrManyJog"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[35].Set"/>
		</row>
	</network>
	<network label="" comment="Axis safety" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="gAxCarouselErr"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[48].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="gAxBeltErr"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[49].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="gAxStarM10Err"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[50].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="gAxStarM11Err"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[51].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="gAxStarM12Err"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[52].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="gAxStarM14Err"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[53].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="gAxStarM15Err"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[54].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="gAxStarM16Err"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[55].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="gAxStarM17Err"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[56].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="gAxStar1InErr"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[57].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="gAxStar2InErr"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[58].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="gAxStar1OutErr"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[59].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="gAxStar2OutErr"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[60].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="gAxWormErr"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[61].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="gAxWorm2Err"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[62].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="gAxWormOutErr"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[63].Set"/>
		</row>
	</network>
	<network label="" comment="Macromodule alarms" row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="PackML.Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[64].Set"/>
		</row>
	</network>
	<network label="" comment="##### MODE #########" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="PackML.Command.UnitMode"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="open" name="PackML.Command.UnitModeChangeRequest"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[67].Set"/>
		</row>
		<row>
			<analog type="input" name="MODE_AUTO"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="PackML.Command.UnitMode"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="open" name="PackML.Command.UnitModeChangeRequest"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[68].Set"/>
		</row>
		<row>
			<analog type="input" name="MODE_JOG"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="PackML.Command.UnitMode"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="open" name="PackML.Command.UnitModeChangeRequest"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[69].Set"/>
		</row>
		<row>
			<analog type="input" name="MODE_MANUAL"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="JogModeAct"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[70].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="ManualModeAct"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[71].Set"/>
		</row>
	</network>
	<network label="" comment="Module loading" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[0].Control.Enable"/>
			<contact type="closed" name="gModules[0].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[72].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[1].Control.Enable"/>
			<contact type="closed" name="gModules[1].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[73].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[2].Control.Enable"/>
			<contact type="closed" name="gModules[2].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[74].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[3].Control.Enable"/>
			<contact type="closed" name="gModules[3].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[75].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[4].Control.Enable"/>
			<contact type="closed" name="gModules[4].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[76].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[5].Control.Enable"/>
			<contact type="closed" name="gModules[5].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[77].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[6].Control.Enable"/>
			<contact type="closed" name="gModules[6].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[78].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[7].Control.Enable"/>
			<contact type="closed" name="gModules[7].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[79].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[8].Control.Enable"/>
			<contact type="closed" name="gModules[8].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[80].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[9].Control.Enable"/>
			<contact type="closed" name="gModules[9].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[81].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[10].Control.Enable"/>
			<contact type="closed" name="gModules[10].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[82].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[11].Control.Enable"/>
			<contact type="closed" name="gModules[11].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[83].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[12].Control.Enable"/>
			<contact type="closed" name="gModules[12].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[84].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[13].Control.Enable"/>
			<contact type="closed" name="gModules[13].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[85].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[14].Control.Enable"/>
			<contact type="closed" name="gModules[14].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[86].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[15].Control.Enable"/>
			<contact type="closed" name="gModules[15].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[87].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[16].Control.Enable"/>
			<contact type="closed" name="gModules[16].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[88].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[17].Control.Enable"/>
			<contact type="closed" name="gModules[17].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[89].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[18].Control.Enable"/>
			<contact type="closed" name="gModules[18].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[90].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[19].Control.Enable"/>
			<contact type="closed" name="gModules[19].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[91].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[20].Control.Enable"/>
			<contact type="closed" name="gModules[20].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[92].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[22].Control.Enable"/>
			<contact type="closed" name="gModules[22].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[94].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[23].Control.Enable"/>
			<contact type="closed" name="gModules[23].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[95].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[6].Control.Enable"/>
			<contact type="closed" name="gModules[6].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[124].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[5].Control.Enable"/>
			<contact type="closed" name="gModules[5].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[125].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[4].Control.Enable"/>
			<contact type="closed" name="gModules[4].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[126].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[3].Control.Enable"/>
			<contact type="closed" name="gModules[3].Status.InitDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[127].Set"/>
		</row>
	</network>
	<network label="" comment="General alarms" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="diCPUBattery"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[128].Set"/>
		</row>
		<row>
			<analog type="input" name="0"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="ModuleNeedRestart"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[132].Set"/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[CARLIFT].Status.InitDone"/>
			<contact type="open" name="gModules[CARLIFT].Status.ModuleInMovement"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[133].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[HEADLIFT].Status.InitDone"/>
			<contact type="open" name="gModules[HEADLIFT].Status.ModuleInMovement" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="PackML.Status.InitDone"/>
			<contact type="open" name="AutoModeAct"/>
			<contact type="closed" name="gMM[HANDLING].Status.RemoteInterface.AtRecipe"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[134].Set"/>
		</row>
	</network>
	<network label="" comment="##### MISC #########
Conditioner" row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="diConditionerOv"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[136].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="diConditionerReady"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[137].Set"/>
		</row>
	</network>
	<network label="" comment="Drivers power supply overload - " row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="diMotionOv"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[139].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="diAuxOnePhaseOv"/>
			<contact type="closed" name="gBayConfig[1].Peninsula"/>
			<contact type="closed" name="gBayConfig[2].Peninsula"/>
			<contact type="closed" name="gBayConfig[3].Peninsula"/>
			<contact type="closed" name="gBayConfig[4].Peninsula"/>
			<contact type="closed" name="gBayConfig[5].Peninsula"/>
			<coil type="open" name="PackML.Admin.Alarm[140].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="diDCBusExtenderFault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[141].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="gPsuOk"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[142].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="diKochReady"/>
			<contact type="open" name="gPsuOk"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[143].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="closed" name="diCabinetSepFanOv"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[144].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="diSurgeProtection"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[145].Set"/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="HandlingConfig.Optional.BrokenBottle"/>
			<contact type="open" name="ErrBrokenBottleIn"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[147].Set"/>
		</row>
		<row>
			<contact type="open" name="HandlingConfig.Optional.BrokenBottleOut" or="true"/>
			<contact type="open" name="ErrBrokenBottleOut" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="AxisBasicPSU.Enable"/>
			<contact type="closed" name="AxisBasicPSU.PowerOn"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[149].Set"/>
		</row>
	</network>
	<network label="" comment="#### INPUT CONVEYOR ######" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="HandlingConfig.Optional.InfeedConveyor"/>
			<contact type="closed" name="diConvInOv"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[152].Set"/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[CONVIN].Control.Enable"/>
			<contact type="open" name="gModules[CONVIN].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[154].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[CONVIN].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[CONVIN].Status.InitDone"/>
			<contact type="open" name="AutoModeAct"/>
			<contact type="closed" name="ConvInVal.Breaker"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[155].Set"/>
		</row>
	</network>
	<network label="" comment="#### OUTPUT CONVEYOR ######" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="HandlingConfig.Optional.OutfeedConveyor"/>
			<contact type="closed" name="diConvOutOv"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[158].Set"/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[CONVOUT].Control.Enable"/>
			<contact type="open" name="gModules[CONVOUT].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[160].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[CONVOUT].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[CONVOUT].Status.InitDone"/>
			<contact type="open" name="AutoModeAct"/>
			<contact type="closed" name="ConvOutVal.Breaker"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[161].Set"/>
		</row>
	</network>
	<network label="" comment="##### WORM 1 ######" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[WORM].Control.Enable"/>
			<contact type="open" name="gModules[WORM].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[164].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[WORM].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[WORM].Status.InitDone"/>
			<contact type="closed" name="WormVal.IsHomed"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[165].Set"/>
		</row>
	</network>
	<network label="" comment="##### WORM 2 ######" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[WORM2].Control.Enable"/>
			<contact type="open" name="gModules[WORM2].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[167].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[WORM2].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[WORM2].Status.InitDone"/>
			<contact type="closed" name="Worm2Val.IsHomed"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[168].Set"/>
		</row>
	</network>
	<network label="" comment="##### STAR 1 infeed ######" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[STAR1IN].Control.Enable"/>
			<contact type="open" name="gModules[STAR1IN].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[170].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[STAR1IN].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[STAR1IN].Status.InitDone"/>
			<contact type="closed" name="Star1InVal.IsHomed"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[171].Set"/>
		</row>
	</network>
	<network label="" comment="##### STAR 2 infeed ######" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[STAR2IN].Control.Enable"/>
			<contact type="open" name="gModules[STAR2IN].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[173].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[STAR2IN].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[STAR2IN].Status.InitDone"/>
			<contact type="closed" name="Star2InVal.IsHomed"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[174].Set"/>
		</row>
	</network>
	<network label="" comment="##### STAR 1 outfeed ######" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[STAR1OUT].Control.Enable"/>
			<contact type="open" name="gModules[STAR1OUT].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[176].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[STAR1OUT].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[STAR1OUT].Status.InitDone"/>
			<contact type="closed" name="Star1OutVal.IsHomed"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[177].Set"/>
		</row>
	</network>
	<network label="" comment="##### STAR 2 outfeed ######" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[STAR2OUT].Control.Enable"/>
			<contact type="open" name="gModules[STAR2OUT].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[179].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[STAR2OUT].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[STAR2OUT].Status.InitDone"/>
			<contact type="closed" name="Star2OutVal.IsHomed"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[180].Set"/>
		</row>
	</network>
	<network label="" comment="##### CAROUSEL ######" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[CAROUSEL].Control.Enable"/>
			<contact type="open" name="gModules[CAROUSEL].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[182].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[CAROUSEL].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[CAROUSEL].Status.InitDone"/>
			<contact type="closed" name="CarouselVal.IsHomed"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[183].Set"/>
		</row>
	</network>
	<network label="" comment="##### PLATES #####" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="HandlingConfig.Optional.Plates"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="closed" name="diPlatesPowerOv"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[185].Set"/>
		</row>
		<row>
			<analog type="input" name="PLATES_MOTOR"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="Camma non trasferita" row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="ManualModeAct"/>
			<contact type="open" name="gModules[PLATES].Status.InitDone"/>
			<contact type="closed" name="PlatesVal.CamLoadDone"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[188].Set"/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[PLATES].Control.Enable"/>
			<contact type="open" name="gModules[PLATES].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[189].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[PLATES].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="Timeout comunicazione con cpu piatteli" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="HandlingConfig.Optional.Plates"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="open" name="HandlingHMI.Plates.CommFault"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[190].Set"/>
		</row>
		<row>
			<analog type="input" name="PLATES_MOTOR"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="HandlingConfig.Optional.Plates"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="closed" name="diPlates24Ov"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[191].Set"/>
		</row>
		<row>
			<analog type="input" name="PLATES_MOTOR"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="HandlingConfig.Optional.Plates"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="closed" name="diPlatesAuxOv"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[192].Set"/>
		</row>
		<row>
			<analog type="input" name="PLATES_MOTOR"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[PLATES].Status.JogActive"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[194].Set"/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="HandlingConfig.Optional.Plates"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="open" name="PlatesVal.CamLoadActive"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[195].Set"/>
		</row>
		<row>
			<analog type="input" name="PLATES_MOTOR"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="HandlingConfig.Optional.Plates"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="open" name="PlatesVal.FirstHomeActive"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[196].Set"/>
		</row>
		<row>
			<analog type="input" name="PLATES_MOTOR"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[BELT].Control.Enable"/>
			<contact type="open" name="gModules[BELT].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[197].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[BELT].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[PLATES].Status.AutoActive"/>
			<contact type="closed" name="gModules[PLATES].Status.SyncActive"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[198].Set"/>
		</row>
	</network>
	<network label="" comment="##### HEAD LIFTING ######" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[HEADLIFT].Control.Enable"/>
			<contact type="open" name="gModules[HEADLIFT].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[200].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[HEADLIFT].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="diHeadLiftOv"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[201].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="diHeadLiftReverseFault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[202].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[HEADLIFT].Status.InitDone"/>
			<contact type="open" name="HeadLiftVal.AtTop"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[203].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[HEADLIFT].Status.InitDone"/>
			<contact type="open" name="HeadLiftVal.AtBottom"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[204].Set"/>
		</row>
	</network>
	<network label="" comment="##### CAR LIFTING ######" row="2" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[CARLIFT].Control.Enable"/>
			<contact type="open" name="gModules[CARLIFT].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[206].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[CARLIFT].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="HandlingConfig.Optional.PlatesLifting"/>
			<contact type="closed" name="diCarLiftOv"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[207].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="HandlingConfig.Optional.PlatesLifting"/>
			<contact type="open" name="diCarLiftReverseFault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[208].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[CARLIFT].Status.InitDone"/>
			<contact type="open" name="CarLiftVal.AtTop"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[209].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[CARLIFT].Status.InitDone"/>
			<contact type="open" name="CarLiftVal.AtBottom"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[210].Set"/>
		</row>
	</network>
	<network label="" comment="###### BAYS ######
Magnetotermica baia" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gBayConfig[1].Presence"/>
			<contact type="closed" name="diBayPowerOv[1]"/>
			<contact type="closed" name="gBayConfig[1].Peninsula"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[212].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gBayConfig[2].Presence"/>
			<contact type="closed" name="diBayPowerOv[2]"/>
			<contact type="closed" name="gBayConfig[2].Peninsula"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[213].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gBayConfig[3].Presence"/>
			<contact type="closed" name="diBayPowerOv[3]"/>
			<contact type="closed" name="gBayConfig[3].Peninsula"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[214].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gBayConfig[4].Presence"/>
			<contact type="closed" name="diBayPowerOv[4]"/>
			<contact type="closed" name="gBayConfig[4].Peninsula"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[215].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gBayConfig[5].Presence"/>
			<contact type="closed" name="diBayPowerOv[5]"/>
			<contact type="closed" name="gBayConfig[5].Peninsula"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[216].Set"/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[VBLOWER].Control.Enable"/>
			<contact type="open" name="gCoupledBlower"/>
			<contact type="open" name="gModules[VBLOWER].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[222].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[VBLOWER].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[VMASTER].Control.Enable"/>
			<contact type="open" name="gModules[VMASTER].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[223].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[VMASTER].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[VSTEP].Control.Enable"/>
			<contact type="open" name="gModules[VSTEP].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[224].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[VSTEP].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gBayConfig[1].Presence"/>
			<contact type="closed" name="diBayAuxOv[1]"/>
			<contact type="closed" name="gBayConfig[1].Peninsula"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[225].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gBayConfig[2].Presence"/>
			<contact type="closed" name="diBayAuxOv[2]"/>
			<contact type="closed" name="gBayConfig[2].Peninsula"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[226].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gBayConfig[3].Presence"/>
			<contact type="closed" name="diBayAuxOv[3]"/>
			<contact type="closed" name="gBayConfig[3].Peninsula"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[227].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gBayConfig[4].Presence"/>
			<contact type="closed" name="diBayAuxOv[4]"/>
			<contact type="closed" name="gBayConfig[4].Peninsula"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[228].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gBayConfig[5].Presence"/>
			<contact type="closed" name="diBayAuxOv[5]"/>
			<contact type="closed" name="gBayConfig[5].Peninsula"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[229].Set"/>
		</row>
	</network>
	<network label="" comment="##############   CAROUSEL GREASE ###################" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="HandlingConfig.Optional.CarouselGreasing"/>
			<contact type="open"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[230].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="HandlingConfig.Optional.CarouselGreasing"/>
			<contact type="open" name="HandlingHMI.Grease.Active"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[231].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="HandlingConfig.Optional.CarouselGreasing"/>
			<contact type="open" name="HandlingHMI.Grease.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[232].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="HandlingConfig.Optional.CarouselGreasing"/>
			<contact type="open" name="HandlingHMI.Grease.Empty"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[233].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gMachineEmpty"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[234].Set"/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="1">
		<row>
			<contact type="open" name="gCoupledBlower"/>
			<contact type="closed" name="gXchgBL.LoadingInProgress"/>
			<contact type="closed" name="gXchgBL.Load"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[235].Set"/>
		</row>
		<row>
			<empty/>
			<empty or="true"/>
			<contact type="open" name="gXchgBL.Load"/>
			<contact type="open" name="gXchgFL.Load"/>
			<contact type="open" name="gXchgLB.Load" or="true"/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="BypassReq"/>
			<contact type="closed" name="BypassMode"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[236].Set"/>
		</row>
		<row>
			<contact type="closed" name="BypassReq"/>
			<contact type="open" name="BypassMode" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gCoupledBlower"/>
			<contact type="closed" name="gXchgBL.LoadingInProgress"/>
			<contact type="closed" name="gXchgFL.Load"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[237].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="ChangeVDoubleAlarm"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[238].Set"/>
		</row>
	</network>
	<network label="" comment="##### STAR M10 ######" row="2" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[STARM10].Control.Enable"/>
			<contact type="open" name="gModules[STARM10].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[240].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[STARM10].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[STARM10].Status.InitDone"/>
			<contact type="closed" name="StarM10Val.IsHomed"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[241].Set"/>
		</row>
	</network>
	<network label="" comment="##### STAR M11 ######" row="2" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[STARM11].Control.Enable"/>
			<contact type="open" name="gModules[STARM11].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[243].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[STARM11].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[STARM11].Status.InitDone"/>
			<contact type="closed" name="StarM11Val.IsHomed"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[244].Set"/>
		</row>
	</network>
	<network label="" comment="##### STAR M12 ######" row="2" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[STARM12].Control.Enable"/>
			<contact type="open" name="gModules[STARM12].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[246].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[STARM12].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[STARM12].Status.InitDone"/>
			<contact type="closed" name="StarM12Val.IsHomed"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[247].Set"/>
		</row>
	</network>
	<network label="" comment="##### STAR M14 ######" row="2" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[STARM14].Control.Enable"/>
			<contact type="open" name="gModules[STARM14].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[249].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[STARM14].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[STARM14].Status.InitDone"/>
			<contact type="closed" name="StarM14Val.IsHomed"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[250].Set"/>
		</row>
	</network>
	<network label="" comment="##### STAR M15 ######" row="2" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[STARM15].Control.Enable"/>
			<contact type="open" name="gModules[STARM15].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[252].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[STARM15].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[STARM15].Status.InitDone"/>
			<contact type="closed" name="StarM15Val.IsHomed"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[253].Set"/>
		</row>
	</network>
	<network label="" comment="##### STAR M16 ######" row="2" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[STARM16].Control.Enable"/>
			<contact type="open" name="gModules[STARM16].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[255].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[STARM16].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[STARM16].Status.InitDone"/>
			<contact type="closed" name="StarM16Val.IsHomed"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[256].Set"/>
		</row>
	</network>
	<network label="" comment="##### STAR M17 ######" row="2" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[STARM17].Control.Enable"/>
			<contact type="open" name="gModules[STARM17].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[258].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[STARM17].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gModules[STARM17].Status.InitDone"/>
			<contact type="closed" name="StarM17Val.IsHomed"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[259].Set"/>
		</row>
	</network>
	<network label="" comment="##### CODER ######" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="AutoModeAct"/>
			<contact type="open" name="CoderFault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[261].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="CoderWarning"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[262].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="HandlingConfig.Optional.Coder"/>
			<contact type="closed" name="HandlingHMI.Startup.Coder"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[263].Set"/>
		</row>
	</network>
	<network label="" comment="#### LABEL CHECKER #####" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="LabelCheckFaultMode"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="open" name="LabelCheckFault"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[264].Set"/>
		</row>
		<row>
			<analog type="input" name="UNDEFINED_Command"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="LabelCheckConsecutiveMode"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="open" name="LabelCheckConsecutive"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[265].Set"/>
		</row>
		<row>
			<analog type="input" name="HOLD"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="OPTIONAL"/>
			<contact type="open" name="SCARTI_CONSECUTIVI_GRUPPO1"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[266].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="OPTIONAL"/>
			<contact type="open" name="SCARTI_CONSECUTIVI_GRUPPO2"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[267].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="OPTIONAL"/>
			<contact type="open" name="SCARTI_CONSECUTIVI_GRUPPO3"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[268].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="OPTIONAL"/>
			<contact type="open" name="SCARTI_CONSECUTIVI_GRUPPO4"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[269].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="OPTIONAL"/>
			<contact type="open" name="SCARTI_CONSECUTIVI_GRUPPO5"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[270].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="HandlingConfig.Optional.LabelCheck"/>
			<contact type="closed" name="HandlingHMI.Startup.LabelCheck"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[271].Set"/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="LabelCheckWarningMode"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="open" name="LabelCheckWarning"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[272].Set"/>
		</row>
		<row>
			<analog type="input" name="UNDEFINED_Command"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="##############   IBB   ###################" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[IBB].Control.Enable"/>
			<contact type="open" name="gModules[IBB].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[275].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[IBB].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[IBB].Status.HomeActive"/>
			<contact type="closed" name="gModules[IBB].Status.HomeDone"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[276].Set"/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="IBBVal.Mask.InvBadConsec"/>
			<function position="top" type="NE"><input name="IN1"/><output name="1"/></function>
			<contact type="open" name="HandlingConfig.Optional.IBB"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[277].Set"/>
		</row>
		<row>
			<analog type="input" name="0"/>
			<function position="bottom" type="NE"><input name="IN2"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="HandlingConfig.Optional.IBB"/>
			<contact type="closed" name="diLinear24Ov"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[278].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="HandlingConfig.Optional.IBB"/>
			<contact type="closed" name="diLinearPowerOv"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[279].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="HandlingConfig.Optional.IBB"/>
			<contact type="closed" name="diPlatesAuxOv"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[280].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="HandlingConfig.Optional.Chiller"/>
			<contact type="closed" name="diChillerOv"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[281].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="HandlingConfig.Optional.IBB"/>
			<contact type="open" name="HandlingHMI.IBB.ChangeToolState"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[282].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="HandlingConfig.Optional.IBB"/>
			<contact type="open" name="HandlingHMI.IBB.TestForceState"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[283].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="HandlingConfig.Optional.IBB"/>
			<contact type="open" name="IBBCleaningActive"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[284].Set"/>
		</row>
	</network>
	<network label="" comment="##### Vision system lifting ######" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[VISION_VERTICAL].Control.Enable"/>
			<contact type="open" name="gModules[VISION_VERTICAL].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[287].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[VISION_VERTICAL].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="HandlingConfig.Optional.VisionVer"/>
			<contact type="closed" name="diVisionVerOv"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[288].Set"/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[VISION_HORIZONTAL].Control.Enable"/>
			<contact type="open" name="gModules[VISION_HORIZONTAL].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[290].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[VISION_HORIZONTAL].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="diVisionHorOv"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[291].Set"/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="HandlingConfig.Optional.Plates"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="open" name="PlatesVal.OrientationFault"/>
			<contact type="open" name="gHandlingInterface.Command.GateAutoMode"/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[293].Set"/>
		</row>
		<row>
			<analog type="input" name="PLATES_MOTOR"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="HandlingConfig.Optional.Plates"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="open" name="PlatesVal.OrientationWarning"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[294].Set"/>
		</row>
		<row>
			<analog type="input" name="PLATES_MOTOR"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[VDOUBLE].Control.Enable"/>
			<contact type="open" name="gModules[VDOUBLE].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[299].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[VDOUBLE].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="##############   OPTIONAL   ###################" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="HandlingConfig.Optional.UPS"/>
			<contact type="open" name="diUPSFaulty"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[300].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="HandlingConfig.Optional.UPS"/>
			<contact type="open" name="diUPSBat"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[301].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="ModuleOkCabinet"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[316].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="ModuleOkBasement"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[320].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="ModuleOkConveyors"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[321].Set"/>
		</row>
	</network>
	<network label="" comment="##### WORM OUT ######" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[WORMOUT].Control.Enable"/>
			<contact type="open" name="gModules[WORMOUT].Status.Fault"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[345].Set"/>
		</row>
		<row>
			<contact type="open" name="gModules[WORMOUT].Status.InitDone" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gModules[WORMOUT].Status.InitDone"/>
			<contact type="closed" name="WormOutVal.IsHomed"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[346].Set"/>
		</row>
	</network>
	<network label="" comment="#### LABEL CHECKER #####" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="LabelCheckFaultMode"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="open" name="LabelCheckFault"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[348].Set"/>
		</row>
		<row>
			<analog type="input" name="STOP"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="LabelCheckFaultMode"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="open" name="LabelCheckFault"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[349].Set"/>
		</row>
		<row>
			<analog type="input" name="HOLD"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="LabelCheckWarningMode"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="open" name="LabelCheckWarning"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[350].Set"/>
		</row>
		<row>
			<analog type="input" name="HOLD"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="LabelCheckConsecutiveMode"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="open" name="LabelCheckConsecutive"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[351].Set"/>
		</row>
		<row>
			<analog type="input" name="STOP"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
</networks>
END_ACTION
