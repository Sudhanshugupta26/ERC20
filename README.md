# ERC20 Token Project

This project demonstrates the creation of ERC20 tokens using the Foundry framework. It includes two token implementations:

- **OurToken**: An ERC20 token that inherits from the OpenZeppelin `ERC20` contract. It extends the standard functionality with `increaseAllowance` and `decreaseAllowance` functions.
- **ManualToken**: A simplified, manual implementation of an ERC20-like token to demonstrate the basic principles.

## Software and Libraries Used

- **Foundry**: A blazing fast, portable and modular toolkit for Ethereum application development written in Rust. It is used for compiling, testing, and deploying the smart contracts.
- **OpenZeppelin Contracts**: A library for secure smart contract development. We use their `ERC20` implementation as a base for `OurToken`.

## Project Structure

- `src/`: Contains the Solidity source code for the smart contracts.
  - `OurToken.sol`: The OpenZeppelin-based ERC20 token.
  - `ManualToken.sol`: The manually implemented token.
- `test/`: Contains the tests for the smart contracts.
- `script/`: Contains deployment scripts.
- `foundry.toml`: The project configuration file.

## Getting Started

### Prerequisites

- [Foundry](https://book.getfoundry.sh/getting-started/installation)

### Installation

1. Clone the repository:
   ```shell
   git clone https://github.com/Sudhanshugupta26/ERC20
   cd ERC20
   ```
2. Install dependencies:
   ```shell
   forge install
   ```

## Usage

### Build

Compile the smart contracts:

```shell
forge build
```

### Test

Run the tests:

```shell
forge test
```

### Deploy

To deploy the `OurToken` contract, you can use the `DeployOurToken.s.sol` script. Make sure to set your RPC URL and private key in your environment or a `.env` file.

```shell
forge script script/DeployOurToken.s.sol:DeployOurToken --rpc-url <your_rpc_url> --private-key <your_private_key> --broadcast
```

## Contracts

### `OurToken.sol`

This contract implements a standard ERC20 token with the name "SGCoin" and symbol "SGC". It includes two additional functions:

- `increaseAllowance(address spender, uint256 addedValue)`: Increases the allowance of a spender.
- `decreaseAllowance(address spender, uint256 subtractedValue)`: Decreases the allowance of a spender.

### `ManualToken.sol`

This contract is a basic implementation of a token with a fixed total supply. It is intended for educational purposes to show how a token can be created from scratch.