extends "res://enceladus/Upgrades.gd"

const AUP_ASSIST_SLOT = "autopilot.aup_assist"

var aup_transaction_pending = false
var aup_refund_queued = false

func aupHasModule(ship) -> bool:
	var installed = ship.getConfig(AUP_ASSIST_SLOT)
	return installed != null and installed != "SYSTEM_NONE"

func aupSaleItem():
	var installed = CurrentGame.getPlayerShip().getConfig(AUP_ASSIST_SLOT)
	var installed_item = null
	var removal_item = null
	for candidate in getItems():
		if candidate.slot == AUP_ASSIST_SLOT:
			if candidate.getVal() == installed:
				installed_item = candidate
			if candidate.getVal() == "SYSTEM_NONE":
				removal_item = candidate
	if installed_item == null or removal_item == null:
		push_error("AUP: Cannot sell assist module; installed equipment or removal item is missing.")
		return null
	return removal_item

func buy(price, slot, system, item, time = 0):
	if aup_transaction_pending:
		push_warning("AUP: Wait for the current autopilot transaction to finish.")
		return
	var player_ship = CurrentGame.getPlayerShip()
	if slot == "autopilot.type" and system != player_ship.getAutopilotType() \
			and aupHasModule(player_ship):
		var removal_item = aupSaleItem()
		if removal_item == null:
			return
		var original_transponder = player_ship.transponder
		var original_autopilot = player_ship.getAutopilotType()
		aup_transaction_pending = true
		.updatePricesAndAvailability()
		# Use the same sale path as pressing None, including refunds and the ship log.
		.buy(removal_item.getNetPrice(), AUP_ASSIST_SLOT,
			removal_item.getVal(), removal_item, removal_item.actualReplacementTime)
		var replacement_ship = CurrentGame.getPlayerShip()
		if not replacement_ship.setup:
			# The station discards this temporary ship before adding the final one.
			yield(CurrentGame, "playerShipChanged")
		# Let the new ship finish its setup callbacks before replacing it again.
		yield(get_tree(), "idle_frame")
		aup_transaction_pending = false
		replacement_ship = CurrentGame.getPlayerShip()
		if replacement_ship == null or not replacement_ship.setup \
				or replacement_ship.transponder != original_transponder \
				or replacement_ship.getAutopilotType() != original_autopilot:
			push_error("AUP: Player ship changed during the module sale; autopilot purchase cancelled.")
			if replacement_ship != null and replacement_ship.setup:
				.updatePricesAndAvailability()
			return
	.buy(price, slot, system, item, time)

func updatePricesAndAvailability():
	.updatePricesAndAvailability()
	if aup_transaction_pending or aup_refund_queued:
		return
	var player_ship = CurrentGame.getPlayerShip()
	if player_ship == null or not player_ship.setup:
		return
	if aupHasModule(player_ship) and player_ship.getConfig(AUP_ASSIST_SLOT) \
			!= player_ship.aupGetAssistSystem():
		aup_refund_queued = true
		call_deferred("aupRefundIncompatibleModule")

func aupRefundIncompatibleModule():
	aup_refund_queued = false
	if aup_transaction_pending:
		return
	var player_ship = CurrentGame.getPlayerShip()
	if player_ship == null or not player_ship.setup or not aupHasModule(player_ship):
		return
	if player_ship.getConfig(AUP_ASSIST_SLOT) == player_ship.aupGetAssistSystem():
		return
	var removal_item = aupSaleItem()
	if removal_item == null:
		return
	.updatePricesAndAvailability()
	buy(removal_item.getNetPrice(), AUP_ASSIST_SLOT,
		removal_item.getVal(), removal_item, removal_item.actualReplacementTime)
