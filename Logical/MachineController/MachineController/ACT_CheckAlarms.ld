(********************************************************************
 * COPYRIGHT --  
 ********************************************************************
 * Program: PackML_MacroModule_Template
 * File: ACT_CheckAlarms.ld
 ********************************************************************
 * Implementation of program PackML_MacroModule_Template
 ********************************************************************) 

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
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[1].Set"/>
		</row>
	</network>
	<network label="" comment="Supercombi emergency" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="MCHmi.Safety.EmgyBlower.Pressed"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[8].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="MCHmi.Safety.EmgyBlower.ShortCircuit"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[9].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="MCHmi.Safety.EmgyFiller.Pressed"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[10].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="open" name="MCHmi.Safety.EmgyFiller.ShortCircuit"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[11].Set"/>
		</row>
	</network>
	<network label="" comment="Supercombi doors alarm" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="closed" name="gBlowerTrfGuardOk"/>
			<contact type="closed" name="GateBlower.Locked"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[16].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gSafetyRunning"/>
			<contact type="closed" name="gFillerTrfGuardOk"/>
			<contact type="closed" name="gFillerGateClosed"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[17].Set"/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="1">
		<row>
			<contact type="open" name="gCoupledFiller"/>
			<contact type="closed" name="gXchgFL.TrGateOpened"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[18].Set"/>
		</row>
		<row>
			<contact type="open" name="F_FillerGateOpen.Q"/>
			<line or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="1">
		<row>
			<contact type="open" name="gCoupledBlower"/>
			<contact type="closed" name="gBlowerGateOpen"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[20].Set"/>
		</row>
		<row>
			<contact type="open" name="F_BlowerGateOpen.Q"/>
			<line or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="3" column="0" commented="1">
		<row>
			<contact type="open" name="GateBlower.Faulty"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[21].Set"/>
		</row>
		<row>
			<contact type="open" name="TON_BlowerGateOpenTimeout.Q" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
		<row>
			<contact type="open" name="TON_BlowerGateCloseTimeout.Q" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="3" column="0" commented="1">
		<row>
			<contact type="closed" name="JogModeAct"/>
			<contact type="open" name="gMachineStopped"/>
			<contact type="open" name="gXchgFL.UnlockRequest"/>
			<contact type="closed" name="gFillerGateClosed"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[25].Set"/>
		</row>
		<row>
			<empty/>
			<empty or="true"/>
			<contact type="open" name="gXchgBL.UnlockRequest"/>
			<contact type="closed" name="GateBlower.Locked" or="true"/>
			<empty/>
			<empty/>
			<empty/>
		</row>
		<row>
			<empty/>
			<empty or="true"/>
			<contact type="closed" name="gBlowerTrfGuardOk"/>
			<contact type="open" name="GateBlowerUnlockReq" or="true"/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="3" column="0" commented="1">
		<row>
			<contact type="open" name="JogModeAct"/>
			<contact type="open" name="gMachineStopped"/>
			<contact type="open" name="gXchgFL.UnlockRequest"/>
			<contact type="closed" name="gFillerGateClosed"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[26].Set"/>
		</row>
		<row>
			<empty/>
			<empty or="true"/>
			<contact type="open" name="gXchgBL.UnlockRequest"/>
			<contact type="open" name="GateBlower.Unlocked" or="true"/>
			<empty/>
			<empty/>
			<empty/>
		</row>
		<row>
			<empty/>
			<empty or="true"/>
			<contact type="closed" name="gBlowerTrfGuardOk"/>
			<contact type="open" name="GateBlowerUnlockReq" or="true"/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="5" column="0" commented="0">
		<row>
			<contact type="closed" name="JogModeAct"/>
			<contact type="open" name="gMachineStopped"/>
			<contact type="open" name="BayUnlockReq[1]"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[27].Set"/>
		</row>
		<row>
			<empty/>
			<empty or="true"/>
			<contact type="open" name="BayUnlockReq[2]" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
		<row>
			<empty/>
			<empty or="true"/>
			<contact type="open" name="BayUnlockReq[3]" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
		<row>
			<empty/>
			<empty or="true"/>
			<contact type="open" name="BayUnlockReq[4]" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
		<row>
			<empty/>
			<empty or="true"/>
			<contact type="open" name="BayUnlockReq[5]" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="5" column="0" commented="0">
		<row>
			<contact type="open" name="JogModeAct"/>
			<contact type="open" name="gMachineStopped"/>
			<contact type="open" name="BayUnlockReq[1]"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[28].Set"/>
		</row>
		<row>
			<empty/>
			<empty or="true"/>
			<contact type="open" name="BayUnlockReq[2]" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
		<row>
			<empty/>
			<empty or="true"/>
			<contact type="open" name="BayUnlockReq[3]" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
		<row>
			<empty/>
			<empty or="true"/>
			<contact type="open" name="BayUnlockReq[4]" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
		<row>
			<empty/>
			<empty or="true"/>
			<contact type="open" name="BayUnlockReq[5]" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="Macromodule loading" row="1" column="0" commented="0">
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
	<network label="" comment="##### MODE #########" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="PackML.Command.UnitModeChangeRequest"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[65].Set"/>
		</row>
	</network>
	<network label="" comment="##### MODE #########" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="PackML.Command.UnitMode"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="open" name="PackML.Command.UnitModeChangeRequest"/>
			<contact type="open" name="gMachineStopped"/>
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
			<contact type="open" name="gMachineStopped"/>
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
			<contact type="open" name="gMachineStopped"/>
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
	<network label="" comment="Macromodule alarms" row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="diStop"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[129].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="MCConfig.Optional.WithPneumatic"/>
			<contact type="open" name="PneumaticLow"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[130].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="MCConfig.Optional.WithPneumatic"/>
			<contact type="open" name="PneumaticFaulty"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[131].Set"/>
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
	<network label="" comment="Groups" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="MCRecipeRun.Bay[BAY1].Enable1"/>
			<contact type="closed" name="gMM[GROUP1_1].Presence"/>
			<contact type="open" name="MCConfig.Bay[BAY1].Presence"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[136].Set"/>
		</row>
		<row>
			<contact type="open" name="MCRecipeRun.Bay[BAY1].Enable2"/>
			<contact type="closed" name="gMM[GROUP1_2].Presence" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="MCRecipeRun.Bay[BAY2].Enable1"/>
			<contact type="closed" name="gMM[GROUP2_1].Presence"/>
			<contact type="open" name="MCConfig.Bay[BAY2].Presence"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[137].Set"/>
		</row>
		<row>
			<contact type="open" name="MCRecipeRun.Bay[BAY2].Enable2"/>
			<contact type="closed" name="gMM[GROUP2_2].Presence" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="MCRecipeRun.Bay[BAY3].Enable1"/>
			<contact type="closed" name="gMM[GROUP3_1].Presence"/>
			<contact type="open" name="MCConfig.Bay[BAY3].Presence"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[138].Set"/>
		</row>
		<row>
			<contact type="open" name="MCRecipeRun.Bay[BAY3].Enable2"/>
			<contact type="closed" name="gMM[GROUP3_2].Presence" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="MCRecipeRun.Bay[BAY4].Enable1"/>
			<contact type="closed" name="gMM[GROUP4_1].Presence"/>
			<contact type="open" name="MCConfig.Bay[BAY4].Presence"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[139].Set"/>
		</row>
		<row>
			<contact type="open" name="MCRecipeRun.Bay[BAY4].Enable2"/>
			<contact type="closed" name="gMM[GROUP4_2].Presence" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="MCRecipeRun.Bay[BAY5].Enable1"/>
			<contact type="closed" name="gMM[GROUP5_1].Presence"/>
			<contact type="open" name="MCConfig.Bay[BAY5].Presence"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[140].Set"/>
		</row>
		<row>
			<contact type="open" name="MCRecipeRun.Bay[BAY5].Enable2"/>
			<contact type="closed" name="gMM[GROUP5_2].Presence" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gMM[GROUP1_1].Enable"/>
			<contact type="closed" name="GroupReadyToRun[GROUP1_1]"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[141].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gMM[GROUP2_1].Enable"/>
			<contact type="closed" name="GroupReadyToRun[GROUP2_1]"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[142].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gMM[GROUP3_1].Enable"/>
			<contact type="closed" name="GroupReadyToRun[GROUP3_1]"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[143].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gMM[GROUP4_1].Enable"/>
			<contact type="closed" name="GroupReadyToRun[GROUP4_1]"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[144].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gMM[GROUP5_1].Enable"/>
			<contact type="closed" name="GroupReadyToRun[GROUP5_1]"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[145].Set"/>
		</row>
	</network>
	<network label="" comment="############## Forced values ###############" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="ForceIntReject"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[146].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="ForceAlarm"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[147].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="AutoModeAct"/>
			<contact type="open" name="PackML.Status.GroupExecute"/>
			<contact type="open" name="UserSpeedLimited"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[148].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="ForceSpare"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[149].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="ForceSpare"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[150].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="ForceSpare"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[151].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="MCConfig.Optional.Reject"/>
			<contact type="open" name="MCConfig.Optional.RejectBasket"/>
			<contact type="open" name="IntRejectBasketFull"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[152].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="MCConfig.Optional.Reject"/>
			<contact type="open" name="MCConfig.Optional.RejectBasket"/>
			<contact type="open" name="IntRejectBasketThres"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[153].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="MCConfig.Optional.Reject"/>
			<contact type="open" name="MCConfig.Optional.RejectBasket"/>
			<contact type="open" name="IntRejectBasketOverfill"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[154].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="MCHmi.Shift.CarouselIn.DisableAlarm"/>
			<contact type="open" name="MCHmi.Shift.CarouselIn.Faulty"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[155].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="MCConfig.Optional.BottleCombiIn"/>
			<contact type="closed" name="MCHmi.Shift.CombiIn.DisableAlarm"/>
			<contact type="open" name="MCHmi.Shift.CombiIn.Faulty"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[156].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="MCHmi.BypassAlarm.A157"/>
			<contact type="closed" name="gHandlingInterface.Status.BypassMode"/>
			<contact type="closed" name="GroupModeValid"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[157].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="MCConfig.Optional.BottleCarouselOut"/>
			<contact type="closed" name="MCHmi.Shift.CarouselOut.DisableAlarm"/>
			<contact type="open" name="MCHmi.Shift.CarouselOut.Faulty"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[158].Set"/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="MCHmi.Shift.CarouselOut.AbsError"/>
			<function position="top" type="GE"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="open" name="MCConfig.Optional.BottleCarouselOut"/>
			<contact type="closed" name="MCHmi.Shift.CarouselOut.DisableAlarm"/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[159].Set"/>
		</row>
		<row>
			<analog type="input" name="MCConfig.Shift.BottleCarouselOutAbs"/>
			<function position="bottom" type="GE"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="MCConfig.Optional.Reject"/>
			<contact type="closed" name="gHandlingInterface.Status.LabelCheck"/>
			<contact type="open" name="diRejectExtAlarm"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[160].Set"/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="MCConfig.Optional.Reject"/>
			<contact type="closed" name="gHandlingInterface.Status.LabelCheck"/>
			<contact type="open" name="diRejectExtConsec"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[161].Set"/>
		</row>
		<row>
			<empty or="true"/>
			<contact type="open" name="ErrRejectConsec"/>
			<line or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<analog type="input" name="MCConfig.Reject.Type"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="1"/></function>
			<contact type="open" name="MCConfig.Optional.Reject"/>
			<contact type="closed" name="diRejectExtOv"/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[162].Set"/>
		</row>
		<row>
			<analog type="input" name="CFG_REJ_EXTERN"/>
			<function position="bottom" type="EQ"><input name="" extensible="true"/></function>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="ErrRejectDetect"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[163].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="ErrRejectBrokenWire"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[164].Set"/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="ErrFallenBottle"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[165].Set"/>
		</row>
		<row>
			<contact type="open" name="ErrGapDetect" or="true"/>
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
			<contact type="open" name="GateOffMode"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[167].Set"/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="0">
		<row>
			<contact type="open" name="AutoModeAct"/>
			<contact type="open" name="ErrEmergencyArea"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[169].Set"/>
		</row>
		<row>
			<contact type="open" name="JogModeAct" or="true"/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
			<empty/>
		</row>
	</network>
	<network label="" comment="#### MISC 3 #####
Bottiglie non consecutive" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="???"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[171].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="ErrRejectStuck"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[172].Set"/>
		</row>
	</network>
	<network label="" comment="########## Conveyor for standalone ###########" row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="ConvLbr.UnlockFromInfeed"/>
			<contact type="closed" name="gHandlingInterface.Status.BypassWorm"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[174].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="AutoModeAct"/>
			<contact type="closed" name="ConvLbr.ConvOutReady"/>
			<contact type="closed" name="gMachineEmpty"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[175].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="closed" name="ConvLbr.UnlockFromOutfeed"/>
			<contact type="closed" name="gHandlingInterface.Status.BypassWorm"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[176].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="MCConfig.Syncro"/>
			<contact type="open" name="ConvLbr.Freeze"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[177].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="ConvLbr.DryerNotReady"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[178].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="ConvLbr.RejectTableFull"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[179].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="ConvError1"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[182].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="ConvError2"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[183].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="ChangeoverInProgress"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[186].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="ErrOverspeed"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[187].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="ErrChangeoverComm"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[188].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gMM[GROUP1_2].Enable"/>
			<contact type="closed" name="GroupReadyToRun[GROUP1_2]"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[191].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gMM[GROUP2_2].Enable"/>
			<contact type="closed" name="GroupReadyToRun[GROUP2_2]"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[192].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gMM[GROUP3_2].Enable"/>
			<contact type="closed" name="GroupReadyToRun[GROUP3_2]"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[193].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gMM[GROUP4_2].Enable"/>
			<contact type="closed" name="GroupReadyToRun[GROUP4_2]"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[194].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gMM[GROUP5_2].Enable"/>
			<contact type="closed" name="GroupReadyToRun[GROUP5_2]"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[195].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="gMM[HOTMELT_AUX].Enable"/>
			<contact type="closed" name="GroupReadyToRun[HOTMELT_AUX]"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[196].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="AlarmBatch"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[211].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="0">
		<row>
			<contact type="open" name="MCConfig.Optional.WithPneumatic"/>
			<contact type="open" name="PneumaticAlmostLow"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[212].Set"/>
		</row>
	</network>
	<network label="" comment="############## Supercombi ###############" row="1" column="0" commented="1">
		<row>
			<contact type="closed" name="FillerStop"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[250].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gCoupledFiller"/>
			<contact type="closed" name="gXchgFL.NoAlarm"/>
			<contact type="closed" name="gXchgFL.StopRequest"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[251].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gCoupledFiller"/>
			<contact type="closed" name="gXchgFL.NoAlarm"/>
			<contact type="open" name="gXchgFL.StopRequest"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[252].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gCoupledBlower"/>
			<contact type="closed" name="gXchgBL.NoAlarm"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[253].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="negative transition" name="gCoupledBlower"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[259].Set"/>
		</row>
	</network>
	<network label="" comment="" row="2" column="0" commented="1">
		<row>
			<analog type="input" name="PackML.Command.UnitMode"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="56"/></function>
			<contact type="open" name="PackML.Command.UnitModeChangeRequest"/>
			<contact type="open" name="gJogModeFiller"/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[260].Set"/>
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
	<network label="" comment="" row="2" column="0" commented="1">
		<row>
			<analog type="input" name="PackML.Command.UnitMode"/>
			<function position="top" type="EQ"><input name="IN1" extensible="true"/><output name="56"/></function>
			<contact type="open" name="PackML.Command.UnitModeChangeRequest"/>
			<contact type="open" name="gJogModeBlower"/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[261].Set"/>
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
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gCoupledFiller"/>
			<contact type="closed" name="gXchgFL.ReadyToRun"/>
			<line/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[265].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="gCoupledFiller"/>
			<contact type="closed" name="gXchgFL.SynchroDone"/>
			<contact type="open" name="PackML.Status.GroupExecute"/>
			<line/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[266].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="JogModeAct"/>
			<contact type="open" name="siJogMode"/>
			<contact type="open" name="gCoupledFiller"/>
			<contact type="closed" name="gXchgFL.SsAuto"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[267].Set"/>
		</row>
	</network>
	<network label="" comment="" row="1" column="0" commented="1">
		<row>
			<contact type="open" name="JogModeAct"/>
			<contact type="open" name="siJogMode"/>
			<contact type="open" name="gCoupledBlower"/>
			<contact type="closed" name="gXchgBL.SsAuto"/>
			<line/>
			<line/>
			<coil type="open" name="PackML.Admin.Alarm[268].Set"/>
		</row>
	</network>
</networks>
END_ACTION
