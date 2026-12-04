extends "res://enceladus/UpgradeGroup.gd"

func reexamine():
	.reexamine()
	if slot == "autopilot.aup_assist":
		var ship = CurrentGame.getPlayerShip()
		visible = visible and ship != null and ship.aupCanUpgradeAutopilot()
