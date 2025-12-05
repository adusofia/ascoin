# ASCoin (ASC)

[![Clarity](https://img.shields.io/badge/Clarity-Smart%20Contract-5546FF)](https://clarity-lang.org/)
[![Stacks](https://img.shields.io/badge/Stacks-Blockchain-5546FF)](https://www.stacks.co/)
[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

ASCoin is a SIP-010 compliant fungible token built on the Stacks blockchain using Clarity smart contracts.

## Overview

ASCoin (ASC) is a fungible token that implements the [SIP-010 Fungible Token Standard](https://github.com/stacksgov/sips/blob/main/sips/sip-010/sip-010-fungible-token-standard.md), providing a standardized interface for fungible tokens on the Stacks blockchain.

### Features

- **SIP-010 Compliant**: Fully implements the SIP-010 standard for fungible tokens
- **Minting**: Contract owner can mint new tokens
- **Burning**: Token holders can burn their own tokens
- **Transfer**: Standard token transfer functionality with optional memo
- **Metadata**: Includes token name, symbol, decimals, and URI
- **Read-Only Functions**: Query balance, total supply, and token information

## Token Details

- **Name**: ASCoin
- **Symbol**: ASC
- **Decimals**: 6
- **Initial Supply**: 0 (minted as needed by contract owner)

## Smart Contract Functions

### Public Functions

#### `transfer`
```clarity
(transfer (amount uint) (sender principal) (recipient principal) (memo (optional (buff 34))))
```
Transfer tokens from sender to recipient. Only the sender can initiate the transfer.

#### `mint`
```clarity
(mint (amount uint) (recipient principal))
```
Mint new tokens to a recipient address. Only the contract owner can call this function.

#### `burn`
```clarity
(burn (amount uint) (owner principal))
```
Burn tokens from an owner's balance. Only the token owner can burn their own tokens.

### Read-Only Functions

#### `get-name`
Returns the token name: "ASCoin"

#### `get-symbol`
Returns the token symbol: "ASC"

#### `get-decimals`
Returns the number of decimals: 6

#### `get-balance`
```clarity
(get-balance (account principal))
```
Returns the token balance of an account.

#### `get-total-supply`
Returns the total supply of tokens in circulation.

#### `get-token-uri`
Returns the URI for token metadata.

#### `get-owner`
Returns the contract owner address.

#### `is-owner`
```clarity
(is-owner (address principal))
```
Checks if an address is the contract owner.

## Error Codes

- `u100`: `err-owner-only` - Only the contract owner can perform this action
- `u101`: `err-not-token-owner` - Only the token owner can perform this action
- `u102`: `err-insufficient-balance` - Insufficient token balance
- `u103`: `err-invalid-amount` - Invalid amount (must be greater than 0)

## Development

### Prerequisites

- [Clarinet](https://github.com/hirosystems/clarinet) - Clarity smart contract development tool
- [Node.js](https://nodejs.org/) (for running tests)

### Setup

1. Clone the repository:
```bash
git clone https://github.com/yourusername/ascoin.git
cd ascoin
```

2. Install dependencies:
```bash
npm install
```

### Testing

Run the test suite:
```bash
npm test
```

### Syntax Checking

Verify contract syntax:
```bash
clarinet check
```

### Console Testing

Interact with the contract in a REPL environment:
```bash
clarinet console
```

## Deployment

### Testnet Deployment

1. Configure your testnet settings in `settings/Testnet.toml`
2. Deploy using Clarinet:
```bash
clarinet deployments apply --testnet
```

### Mainnet Deployment

1. Configure your mainnet settings in `settings/Mainnet.toml`
2. Deploy using Clarinet:
```bash
clarinet deployments apply --mainnet
```

## Usage Examples

### Minting Tokens (Contract Owner)

```clarity
(contract-call? .ascoin mint u1000000 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM)
```

### Transferring Tokens

```clarity
(contract-call? .ascoin transfer u100000 tx-sender 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM none)
```

### Burning Tokens

```clarity
(contract-call? .ascoin burn u50000 tx-sender)
```

### Checking Balance

```clarity
(contract-call? .ascoin get-balance 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM)
```

## Project Structure

```
ascoin/
├── contracts/
│   └── ascoin.clar          # Main token contract
├── tests/
│   └── ascoin.test.ts       # Contract tests
├── settings/
│   ├── Devnet.toml          # Devnet configuration
│   ├── Testnet.toml         # Testnet configuration
│   └── Mainnet.toml         # Mainnet configuration
├── Clarinet.toml            # Clarinet project configuration
├── package.json             # Node.js dependencies
└── README.md                # This file
```

## Security Considerations

- The contract owner has privileged access to mint new tokens
- Users can only transfer or burn their own tokens
- All amount parameters must be greater than zero
- The contract follows the SIP-010 standard for maximum compatibility

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Resources

- [Stacks Blockchain](https://www.stacks.co/)
- [Clarity Language](https://clarity-lang.org/)
- [SIP-010 Standard](https://github.com/stacksgov/sips/blob/main/sips/sip-010/sip-010-fungible-token-standard.md)
- [Clarinet Documentation](https://docs.hiro.so/clarinet/)
- [Stacks Documentation](https://docs.stacks.co/)

## Contact

For questions or support, please open an issue on GitHub.
 
