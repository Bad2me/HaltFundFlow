// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ITrap} from "contracts/interfaces/ITrap.sol";

contract LiquidityTrap is ITrap {
    address public constant TOKEN = 0xFba1bc0E3d54D71Ba55da7C03c7f63D4641921B1;

    // Example implementation of `collect`
    // Replace this logic with your actual trap logic
    function collect() external view override returns (bytes memory) {
        // Example: return encoded token address as proof of "collected" data
        return abi.encode(TOKEN);
    }

    // Example implementation of `shouldRespond`
    // Replace this with your own condition/response logic
    function shouldRespond(bytes[] calldata data)
        external
        pure
        override
        returns (bool, bytes memory)
    {
        // Example: Always return true and a simple message
        return (true, abi.encode("Trap ready"));
    }
}

