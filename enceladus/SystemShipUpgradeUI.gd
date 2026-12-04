extends "res://enceladus/SystemShipUpgradeUI.gd"

func isAvailable():
	if not .isAvailable():
		return false
	if slot != "autopilot.aup_assist":
		return true
	var ship = CurrentGame.getPlayerShip()
	if ship == null or not ship.aupCanUpgradeAutopilot():
		return false
	return system == "SYSTEM_NONE" or system == ship.aupGetAssistSystem()
