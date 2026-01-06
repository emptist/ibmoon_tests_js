// Real-world example for IB MoonBit API - JavaScript/Node.js target
// This demonstrates connecting to IB API and retrieving account data

test "javascript_realworld_example" {
  println("=== IB MoonBit API - JavaScript/Node.js Real-World Example ===")
  println("Target: JavaScript/Node.js")
  println("Library: ibmoonjs")
  println("")
  
  // Create IB API instance
  println("Creating IB API instance...")
  let api = new_ib_api("127.0.0.1", 7496, 1)
  println("✓ IB API instance created")
  println("")
  
  // Try to connect
  println("Attempting to connect to IB TWS/Gateway...")
  match api_connect(api) {
    Ok(api) => {
      println("✓ Connected to IB API successfully!")
      println("")
      
      // Example 1: Get Managed Accounts
      println("--- Example 1: Get Managed Accounts ---")
      let api = on_managed_accounts(api, fn(accounts : String) {
        println("  Managed Accounts: " + accounts)
      })
      
      match get_managed_accounts(api) {
        Ok(_) => {
          println("  ✓ Managed accounts requested")
          
          // Process messages
          for i = 0; i < 10; i = i + 1 {
            match api_process_messages(api) {
              Ok(_) => {}
              Err(_e) => {
                // Ignore errors during message processing
              }
            }
          }
        }
        Err(_) => {
          println("  ✗ Failed")
        }
      }
      println("")
      
      // Example 2: Get Account Summary
      println("--- Example 2: Get Account Summary ---")
      let api = on_account_summary(api, fn(_req_id : Int, account : String, tag : String, value : String, currency : String) {
        println("  Account: " + account + " | " + tag + " = " + value + " " + currency)
      })
      
      match get_account_summary(api, "$LEDGER") {
        Ok(_) => {
          println("  ✓ Account summary requested")
          
          // Process messages
          for i = 0; i < 15; i = i + 1 {
            match api_process_messages(api) {
              Ok(_) => {}
              Err(_e) => {
                // Ignore errors during message processing
              }
            }
          }
        }
        Err(_) => {
          println("  ✗ Failed")
        }
      }
      println("")
      
      // Example 3: Get Positions
      println("--- Example 3: Get Positions ---")
      let api = on_position(api, fn(account : String, contract : Contract, position : Double, avg_cost : Double) {
        let symbol = match contract.symbol {
          Some(s) => s
          None => "Unknown"
        }
        println("  " + account + " | " + symbol + " | Position: " + double_to_int(position).to_string() + " | Avg Cost: " + double_to_int(avg_cost).to_string())
      })
      
      match get_positions(api) {
        Ok(_) => {
          println("  ✓ Positions requested")
          
          // Process messages
          for i = 0; i < 15; i = i + 1 {
            match api_process_messages(api) {
              Ok(_) => {}
              Err(_e) => {
                // Ignore errors during message processing
              }
            }
          }
        }
        Err(_) => {
          println("  ✗ Failed")
        }
      }
      println("")
      
      // Disconnect
      println("Disconnecting from IB API...")
      match api_disconnect(api) {
        Ok(_) => {
          println("✓ Disconnected successfully")
        }
        Err(_) => {
          println("✗ Disconnect failed")
        }
      }
    }
    Err(_) => {
      println("✗ Connection failed")
      println("")
      println("JavaScript/Node.js Target Notes:")
      println("- Uses Node.js net module for socket communication")
      println("- Supports async/await patterns")
      println("- Ideal for Node.js backend services")
      println("- Can be used in cloud functions and serverless environments")
      println("")
      println("Troubleshooting:")
      println("1. Ensure IB TWS or Gateway is running on port 7496")
      println("2. Enable API connections in TWS/Gateway settings")
      println("3. Ensure client ID (1) is not already in use")
      println("4. Check firewall and network settings")
    }
  }
  
  println("")
  println("=== JavaScript/Node.js Example Complete ===")
}