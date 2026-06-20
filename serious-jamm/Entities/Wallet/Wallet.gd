class_name Wallet
extends Node

var _balance: float = 0


func add_balance(amount: float) -> bool:
	# FIXME: we should check if we have the balance first else throw
	var new_amount = _balance + amount
	if new_amount < 0:
		return false
	_balance = max(new_amount, 0)
	return true


func has_amount(amount: float) -> bool:
	return _balance >= amount


func reset():
	_balance = 0
