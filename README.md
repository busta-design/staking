# Staking App

A simple yet robust Ethereum staking application built with Solidity and Foundry. Users can stake a fixed amount of ERC20 tokens and earn ETH rewards over time.

## Overview

This project implements a fixed-amount staking mechanism where users stake exactly 10 tokens and receive periodic ETH rewards. The staking contract is designed for simplicity while maintaining security best practices.

## Features

- **Fixed-Amount Staking**: Users stake exactly 10 tokens per deposit
- **ETH Rewards**: Earn ETH rewards after each staking period
- **Flexible Withdrawals**: Withdraw staked tokens at any time
- **Periodic Claims**: Claim rewards after each staking period elapses
- **Owner Controls**: Contract owner can adjust staking periods and fund rewards
- **Comprehensive Tests**: Full test coverage with Foundry

## Architecture

The project consists of two main contracts:

### StakingToken.sol
A simple ERC20 token contract with:
- Standard ERC20 functionality
- Public mint function for testing purposes

### StakingApp.sol
The core staking contract with:
- Fixed staking amount (10 tokens)
- Configurable staking period
- ETH reward distribution
- One deposit per user limitation
- Owner-controlled parameters

## Smart Contract Functions

### User Functions

#### `depositTokens(uint256 _tokenAmountToDeposit)`
Deposit exactly 10 tokens to start staking.
- Requires: Amount must be exactly 10 tokens
- Requires: User hasn't already deposited
- Records the deposit timestamp for reward calculation

#### `withdrawTokens()`
Withdraw all staked tokens.
- No time lock or penalties
- Returns full staked amount to user

#### `claimRewards()`
Claim accumulated ETH rewards.
- Requires: User must be staking the fixed amount
- Requires: At least one staking period must have elapsed
- Sends reward amount in ETH to user
- Resets elapsed period counter

### Owner Functions

#### `changeStakingPeriod(uint256 _newStakingPeriod)`
Update the staking period duration.
- Only callable by contract owner
- Affects all future reward claims

#### `receive()`
Allows the contract to receive ETH for rewards.
- Only owner can send ETH
- Emits EtherSent event

## Getting Started

### Prerequisites

- [Foundry](https://book.getfoundry.sh/getting-started/installation)
- Git

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd staking-app
```

2. Install dependencies:
```bash
forge install
```

3. Build the project:
```bash
forge build
```

### Testing

Run the complete test suite:
```bash
forge test
```

Run tests with verbosity:
```bash
forge test -vvv
```

Run specific test:
```bash
forge test --match-test testDepositTokensCorrectly
```

Generate gas report:
```bash
forge test --gas-report
```

## Deployment

### Local Deployment (Anvil)

1. Start a local Ethereum node:
```bash
anvil
```

2. Deploy contracts:
```bash
forge script script/Deploy.s.sol --rpc-url http://localhost:8545 --broadcast
```

### Testnet/Mainnet Deployment

```bash
forge script script/Deploy.s.sol \
  --rpc-url <your_rpc_url> \
  --private-key <your_private_key> \
  --broadcast \
  --verify
```

## Usage Example

1. **Deploy StakingToken and StakingApp**
2. **Mint tokens** to user address
3. **Approve** StakingApp to spend tokens
4. **Deposit** 10 tokens
5. **Owner funds** contract with ETH
6. **Wait** for staking period to elapse
7. **Claim rewards** to receive ETH

### Using Cast

```bash
# Mint tokens
cast send $STAKING_TOKEN "mint(uint256)" 10000000000000000000 --private-key $PRIVATE_KEY

# Approve staking contract
cast send $STAKING_TOKEN "approve(address,uint256)" $STAKING_APP 10000000000000000000 --private-key $PRIVATE_KEY

# Deposit tokens
cast send $STAKING_APP "depositTokens(uint256)" 10000000000000000000 --private-key $PRIVATE_KEY

# Check user balance
cast call $STAKING_APP "userBalance(address)" $USER_ADDRESS

# Claim rewards (after period elapses)
cast send $STAKING_APP "claimRewards()" --private-key $PRIVATE_KEY
```

## Contract Parameters

Default configuration:
- **Fixed Staking Amount**: 10 tokens
- **Staking Period**: Configurable (set in constructor)
- **Reward Per Period**: Configurable (set in constructor)

## Security Considerations

- The StakingToken contract has a public mint function - suitable for testing but should be restricted in production
- Users can only stake once to prevent gaming the reward system
- The contract uses OpenZeppelin's battle-tested contracts for ERC20 and Ownable functionality
- Rewards are distributed in ETH, requiring the contract to be funded by the owner
- The contract follows Checks-Effects-Interactions pattern to prevent reentrancy

## Testing Coverage

The test suite includes:
- ✅ Contract deployment verification
- ✅ Owner-only function access control
- ✅ ETH receiving functionality
- ✅ Deposit validation (correct amount, single deposit per user)
- ✅ Withdrawal functionality
- ✅ Reward claiming with time locks
- ✅ Edge cases (insufficient funds, premature claims)

## Development

### Format Code
```bash
forge fmt
```

### Gas Snapshots
```bash
forge snapshot
```

### Clean Build Artifacts
```bash
forge clean
```

## Project Structure

```
staking-app/
├── src/
│   ├── StakingToken.sol    # ERC20 token contract
│   └── StakingApp.sol      # Main staking contract
├── test/
│   ├── StakingToken.t.sol  # Token tests
│   └── StakingAppTest.t.sol # Staking contract tests
├── script/
│   └── Deploy.s.sol        # Deployment scripts
├── lib/                    # Dependencies (forge-std, OpenZeppelin)
└── foundry.toml           # Foundry configuration
```

## Built With

- [Solidity](https://soliditylang.org/) - Smart contract language
- [Foundry](https://book.getfoundry.sh/) - Development framework
- [OpenZeppelin](https://www.openzeppelin.com/contracts) - Secure contract libraries

## License

This project is licensed under the MIT License.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## Resources

- [Foundry Book](https://book.getfoundry.sh/)
- [Solidity Documentation](https://docs.soliditylang.org/)
- [OpenZeppelin Documentation](https://docs.openzeppelin.com/)
