# LiquidityTrap (Drosera Proof-of-Concept)

## Overview
This trap is designed to monitor and respond to a critical security alert that mandates an immediate halt of funds as well as revoke access privileges when exploit patterns are detected.

---

## What It Does
* Monitors Internal State of a liquidity pool or Token.
* Triggers if the liquidity drops below a certain threshold.
* Immediate recognition and flagging of exploit patterns.
* Revoke access.

---

## Key Files
* `src/LiquidityTrap.sol` - The core trap contract containing the monitoring logic.
* `src/SimpleResponder.sol` - The required external response contract.
* `drosera.toml` - The deployment and configuration file.

---

## Detection Logic

The trap's core monitoring logic is contained in the deterministic `shouldRespond()` function.
The trap's decision to trigger is based on a single condition: comparing the collected internal state to a hardcoded critical value.

Function: shouldRespond(bytes[] calldata data) external pure returns (bool, bytes memory)

Input: The data array contains the output from the collect() function, which is the encoded simulatedAlertLevel (a uint256).

Decode Data: The function first decodes the raw bytes input to retrieve the uint256 value for the alert level.

Example: uint256 level = abi.decode(data[0], (uint256));

Critical Check: It then compares this decoded value against a fixed, hardcoded critical threshold (which we defined conceptually as 50 in the previous steps).

Logic: if (level > 50)

Output:

If TRUE (Alert): The trap returns (true, payload). The payload is the encoded function call (haltFunds()) for the Response contract.

If FALSE (Safe): The trap returns (false, ""), meaning no action is taken.


---

## 🧪 Implementation Details and Key Concepts
* **Monitoring Target:** Watching the liquidity condition of a Token
* **Deterministic Logic:** Uses the `view` modifier to ensure logic is executed off-chain.
* **Calculation/Thresholds:** Uses a fixed threshold to determine liquidity drops.
* **Response Mechanism:** On trigger, the trap calls the external Responder contract, demonstrating the separation of monitoring and action.
* Integrates with Drosera’s automation layer via the ITrap interface.
  

---



 Acknowledgments and Credit

Drosera Network – for decentralized automation and security infrastructure
Foundry for development tools

