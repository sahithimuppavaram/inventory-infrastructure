"""Kafka consumer that applies real-time inventory updates and flags conflicts."""
import json


def apply_update(state: dict, event: dict) -> dict:
    sku = event["sku"]
    state[sku] = state.get(sku, 0) + event["delta"]
    if state[sku] < 0:
        print(f"CONFLICT: negative stock for {sku}")
    return state


if __name__ == "__main__":
    inventory = {}
    sample = [{"sku": "A1", "delta": 10}, {"sku": "A1", "delta": -3}]
    for ev in sample:
        inventory = apply_update(inventory, ev)
    print(json.dumps(inventory))
