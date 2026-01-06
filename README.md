# IB MoonBit API - JavaScript/Node.js Real-World Examples

This project provides real-world examples demonstrating how to use the IB MoonBit API wrapper with the JavaScript/Node.js target.

## Overview

This is the JavaScript/Node.js version of the IB MoonBit API examples. It demonstrates practical usage patterns for connecting to Interactive Brokers TWS/Gateway API and retrieving account data.

## Quick Start

### Prerequisites

1. **IB TWS or Gateway** must be running
2. **API Connections** must be enabled in TWS/Gateway settings
3. **Port 7496** (or 7497 for Gateway) must be accessible
4. **Client ID** (default: 1) must not be in use
5. **Node.js** runtime for JavaScript execution

### Building and Running

```bash
# Build for JavaScript target
cd ibmoon_tests_js
moon build --target js

# Run the example
moon run --target js

# Run tests
moon test --target js
```

## Example Features

The example demonstrates three common use cases:

### 1. Get Managed Accounts

Retrieves the list of managed accounts associated with your IB connection.

### 2. Get Account Summary

Fetches account summary information including:
- Account balances
- Portfolio values
- Margin information
- Cash balances

### 3. Get Positions

Retrieves current positions across all accounts including:
- Symbol/Contract details
- Position size
- Average cost
- Market value

## Target-Specific Notes

### JavaScript/Node.js Target

**Advantages:**
- Uses Node.js net module for socket communication
- Supports async/await patterns
- Maximum JavaScript ecosystem compatibility
- Easy integration with Node.js backend services
- Ideal for cloud functions and serverless environments

**Performance:**
- Moderate performance with JavaScript runtime overhead
- Suitable for most trading applications
- Fast development and testing cycle

**Use Cases:**
- Node.js backend services
- Cloud functions (AWS Lambda, Google Cloud Functions)
- Development and testing
- JavaScript ecosystem integration
- REST API wrappers

## Code Example

```moonbit
// Import ibmoonjs library
use lib "username/ibmoonjs"

// Create client configuration
let config = lib::connection_config("127.0.0.1", 7496, 1, None)
let client = lib::new_client(config)

// Connect to IB API
match lib::client_connect(client) {
  Ok(client) => {
    // Set callback for managed accounts
    let client = lib::set_managed_accounts_callback(client, fn(accounts : String) {
      println("Managed Accounts: " + accounts)
    })
    
    // Request managed accounts
    match lib::req_managed_accounts(client) {
      Ok(_) => {
        // Process messages
        for i = 0; i < 10; i = i + 1 {
          let _ = lib::client_process_messages(client)
        }
      }
      Err(e) => {
        println("Failed: " + lib::client_error_to_string(e))
      }
    }
  }
  Err(e) => {
    println("Connection failed: " + lib::client_error_to_string(e))
  }
}
```

## Troubleshooting

### Connection Failed

1. **Check IB TWS/Gateway**: Ensure TWS or Gateway is running
2. **Enable API**: Enable API connections in TWS/Gateway settings
3. **Port**: Ensure port 7496 (TWS) or 7497 (Gateway) is accessible
4. **Client ID**: Ensure client ID (1) is not already in use
5. **Firewall**: Check firewall and network settings

### JavaScript Runtime Issues

1. **Node.js Version**: Ensure Node.js is installed and in PATH
2. **Permissions**: Check file system permissions for output directory
3. **Network**: Verify network connectivity to IB API

## Related Projects

- **ibmoon**: Main project with all FFI implementations
- **ibmoonjs**: JavaScript/Node.js target library
- **ibmoon_tests_wa**: WebAssembly target examples
- **ibmoon_tests_c**: C/Native target examples

## Documentation

- [ibmoonjs README](../ibmoonjs/README.md) - JavaScript target library documentation
- [Multi-Target Summary](../ibmoonc/MULTI_TARGET_SUMMARY.md) - Comparison of all targets

## License

Apache-2.0

## Support

For issues or questions:
1. Check troubleshooting section
2. Review ibmoonjs documentation
3. Open an issue on GitHub