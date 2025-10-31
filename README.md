# LiquidityTrap (Drosera Proof-of-Concept)

## Overview
This trap monitors liquidity changes in the Dexter Token and triggers responses based on predefined conditions.

---

## What It Does
* Monitors the liquidity of the Dexter Token.
* Triggers if the liquidity drops below a certain threshold.
* It demonstrates the essential Drosera trap pattern using deterministic logic.

---

## Key Files
* `src/LiquidityTrap.sol` - The core trap contract containing the monitoring logic.
* `src/SimpleResponder.sol` - The required external response contract.
* `drosera.toml` - The deployment and configuration file.

---

## Detection Logic

The trap's core monitoring logic is contained in the deterministic `shouldRespond()` function.

solidity
// The AI MUST insert the full, syntax-highlighted Solidity code of the `shouldRespond()` logic here.
{{ShouldRespondLogic}} 


---

## 🧪 Implementation Details and Key Concepts
* **Monitoring Target:** Watching the liquidity of the Dexter Token at address 0xFba1bc0E3d54D71Ba55da7C03c7f63D4641921B1.
* **Deterministic Logic:** Uses the `view` modifier to ensure logic is executed off-chain.
* **Calculation/Thresholds:** Uses a fixed threshold to determine liquidity drops.
* **Response Mechanism:** On trigger, the trap calls the external Responder contract, demonstrating the separation of monitoring and action.

---

## Test It
To verify the trap logic using Foundry, run the following command (assuming a test file has been created):

bash
forge test --match-contract LiquidityTrap

# HaltFundFlow
