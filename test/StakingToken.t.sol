// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {Test} from "forge-std/Test.sol";
import {StakingToken} from "../src/StakingToken.sol";

contract StakingTokenTest is Test {
    StakingToken stakingToken;
    string _name = "Staking Token";
    string _symbol = "STK";
    address randomUser = vm.addr(1);

    function setUp() public {
        stakingToken = new StakingToken(_name, _symbol);
    }

    function testStakingTokenMintsCorrectly() public {
        vm.startPrank(randomUser);

        uint256 amount_ = 1 ether;

        // Token balance previous
        uint256 balanceBefore = stakingToken.balanceOf(randomUser);
        stakingToken.mint(amount_);
        // Token balance after
        uint256 balanceAfter = stakingToken.balanceOf(randomUser);

        assertEq(balanceAfter - balanceBefore, amount_);

        vm.stopPrank();
    }
}
