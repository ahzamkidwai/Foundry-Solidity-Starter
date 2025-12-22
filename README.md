# Solidity Hands-On Projects

**A repository to practice and gain command over Solidity and Ethereum development using Foundry.**

![Github Actions](https://github.com/foundry-rs/forge-template/workflows/CI/badge.svg)

## Project Overview

This repository is designed for hands-on learning of Solidity and Ethereum smart contract development. It contains:

- Solidity contracts in the [`src`](./src) folder.
- Test cases for your contracts in the [`test`](./test) folder, written using [Forge](https://getfoundry.sh) and [forge-std](https://github.com/foundry-rs/forge-std).

The goal is to build, test, and experiment with Ethereum smart contracts while learning Foundry’s tooling.

## Getting Started

### 1. Clone the repository

```sh
git clone https://github.com/ahzamkidwai/Foundry-Solidity-Starter.git
```

### 2. Install Foundry

Follow the instructions in the Foundry Book
 to install Foundry.

### 3. Initialize and Build

```sh
forge init
forge build
```

### 4. Run Tests

All test contracts are under the test folder.

```sh
forge test
```

For verbose logging (console.log & cheatcodes):
```sh
forge test -vvvv
```

### 5. Project Structure
```sh
├── src/          # Solidity contracts
├── test/         # Test contracts
├── lib/          # Optional: dependencies
├── foundry.toml  # Foundry configuration
└── README.md     # Project overview
```
