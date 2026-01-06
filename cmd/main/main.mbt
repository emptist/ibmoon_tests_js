// Real-world example for IB MoonBit API - JavaScript/Node.js target
// This demonstrates connecting to IB API and retrieving account data

test "javascript_realworld_example" {
  println("=== IB MoonBit API - JavaScript/Node.js Real-World Example ===")
  println("Target: JavaScript/Node.js")
  println("Library: ibmoonjs")
  println("")
  
  // Create IB API instance
  println("Creating IB API instance...")
  let api = lib::new_ib_api("127.0.0.1", 7496, 1)
  println("✓ IB API instance created")
  println("")
  
  // Try to connect
  println("Attempting to connect to IB TWS/Gateway...")
  match lib::api_connect(api) {
    Ok(api) => {
      println("✓ Connected to IB API successfully!")
      println("")
      
      // Example 1: Get Managed Accounts
      println("--- Example 1: Get Managed Accounts ---")
      let api = lib::on_managed_accounts(api, fn(accounts : String) {
        println("  Managed Accounts: " + accounts)
      })
      
      match lib::get_managed_accounts(api) {
        Ok(_) => {
          println("  ✓ Managed accounts requested")
          
          // Process messages
          for i = 0; i < 10; i = i + 1 {
            match lib::api_process_messages(api) {
              Ok(_) => {}
              Err(e) => {
                // Ignore errors during message processing
              }
            }
          }
        }
        Err(e) => {
          println("  ✗ Failed")
        }
      }
      println("")
      
      // Example 2: Get Account Summary
      println("--- Example 2: Get Account Summary ---")
      let api = lib::on_account_summary(api, fn(req_id : Int, account : String, tag : String, value : String, currency : String) {
        println("  Account: " + account + " | " + tag + " = " + value + " " + currency)
      })
      
      match lib::get_account_summary(api, "$LEDGER") {
        Ok(_) => {
          println("  ✓ Account summary requested")
          
          // Process messages
          for i = 0; i < 15; i = i + 1 {
            match lib::api_process_messages(api) {
              Ok(_) => {}
              Err(e) => {
                // Ignore errors during message processing
              }
            }
          }
        }
        Err(e) => {
          println("  ✗ Failed")
        }
      }
      println("")
      
      // Example 3: Get Positions
      println("--- Example 3: Get Positions ---")
      let api = lib::on_position(api, fn(account : String, contract : lib::Contract, position : Double, avg_cost : Double) {
        let symbol = match contract.symbol {
          Some(s) => s
          None => "Unknown"
        }
        println("  " + account + " | " + symbol + " | Position: " + double_to_string(position) + " | Avg Cost: " + double_to_string(avg_cost))
      })
      
      match lib::get_positions(api) {
        Ok(_) => {
          println("  ✓ Positions requested")
          
          // Process messages
          for i = 0; i < 15; i = i + 1 {
            match lib::api_process_messages(api) {
              Ok(_) => {}
              Err(e) => {
                // Ignore errors during message processing
              }
            }
          }
        }
        Err(e) => {
          println("  ✗ Failed")
        }
      }
      println("")
      
      // Disconnect
      println("Disconnecting from IB API...")
      match lib::api_disconnect(api) {
        Ok(_) => {
          println("✓ Disconnected successfully")
        }
        Err(e) => {
          println("✗ Disconnect failed")
        }
      }
    }
    Err(e) => {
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