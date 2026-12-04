extends "res://ships/ship-ctrl.gd"

var aup_assist_control = false

func aupGetAssistSystem() -> String:
	match .getAutopilotType():
		"SYSTEM_AUTOPILOT_MK1":
			return "AUP_ASSIST_MLF"
		"SYSTEM_AUTOPILOT_MK2":
			return "AUP_ASSIST_MA337"
		"SYSTEM_AUTOPILOT_MK3":
			return "AUP_ASSIST_NDCI"
	return ""

func aupCanUpgradeAutopilot() -> bool:
	return aupGetAssistSystem() != ""

func aupAssistActive() -> bool:
	var system = aupGetAssistSystem()
	return system != "" and getConfig("autopilot.aup_assist") == system

func hasFbw() -> bool:
	return .hasFbw() or aupAssistActive()

func getAutopilotType() -> String:
	if aup_assist_control:
		return "SYSTEM_AUTOPILOT_RTYPE"
	return .getAutopilotType()

func autopilotControl(delta, fbw = false):
	# ER-42's control branch enables exactly ARL, AAT and RTC, without EIAA-1337's AI.
	# Use it only during thrust calculation; HUD and equipment queries keep their type.
	var previous = aup_assist_control
	aup_assist_control = aupAssistActive()
	.autopilotControl(delta, fbw)
	aup_assist_control = previous
