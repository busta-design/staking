// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {Ownable} from "openzeppelin/contracts/access/Ownable.sol";
import {IERC20} from "openzeppelin/contracts/token/ERC20/IERC20.sol";

// Staking fixed amount. E.j: 10 token
// Staking
contract StakingApp is Ownable {
    // Variables
    address public stakingToken;
    uint256 public stakingPeriod;
    uint256 public fixedStakingAmount;
    uint256 public rewardPerPeriod;
    mapping(address => uint256) public userBalance;
    mapping(address => uint256) public elapsePeriod;

    // Events
    event ChangeStakingPeriod(uint256 _newStakingPeriod);
    event DepositTokens(address _userAddress, uint256 _depositAmount);
    event WithdrawTokens(address _userAddress, uint256 _withdrawAmount);
    event EtherSent(uint256 _amount);

    constructor(
        address _stakingToken,
        address _owner,
        uint256 _stakingPeriod,
        uint256 _fixedStakingAmount,
        uint256 _rewardPerPeriod
    ) Ownable(_owner) {
        stakingToken = _stakingToken;
        stakingPeriod = _stakingPeriod;
        fixedStakingAmount = _fixedStakingAmount;
        rewardPerPeriod = _rewardPerPeriod;
    }

    // Functions

    // External functions
    // 1. Deposit
    function depositTokens(uint256 _tokenAmountToDeposit) external {
        require(_tokenAmountToDeposit == 10, "Incorrect Amount");
        require(userBalance[msg.sender] == 0, "User already deposited"); // just 10 is available to be deposited

        IERC20(stakingToken).transferFrom(
            msg.sender,
            address(this),
            _tokenAmountToDeposit
        );
        userBalance[msg.sender] += _tokenAmountToDeposit;
        elapsePeriod[msg.sender] = block.timestamp;

        emit DepositTokens(msg.sender, _tokenAmountToDeposit);
    }

    // 2. Withdraw
    function withdrawTokens() external {
        uint256 _userBalance = userBalance[msg.sender];
        userBalance[msg.sender] = 0;
        IERC20(stakingToken).transfer(msg.sender, _userBalance);

        emit WithdrawTokens(msg.sender, _userBalance);
    }

    // 3. Claim Rewards
    function claimRewards() external {
        // 1. Check balance
        require(userBalance[msg.sender] == fixedStakingAmount, "Not staking");

        // 2. Calculate reward amount
        uint256 _elapsePeriod = block.timestamp - elapsePeriod[msg.sender];
        require(_elapsePeriod >= stakingPeriod, "Need to wait");

        // 3. Update State
        elapsePeriod[msg.sender] = block.timestamp;

        // 4. Transfer rewards
        (bool success, ) = msg.sender.call{value: rewardPerPeriod}("");
        require(success, "Transfer failed");
    }

    receive() external payable onlyOwner {
        emit EtherSent(msg.value);
    }

    function changeStakingPeriod(uint256 _newStakingPeriod) external onlyOwner {
        stakingPeriod = _newStakingPeriod;
        emit ChangeStakingPeriod(_newStakingPeriod);
    }
}
