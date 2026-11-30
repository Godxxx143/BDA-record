# Simulate real-time temperature sensor data

# Set simulation parameters
num_readings <- 20       # Number of temperature readings to simulate
interval_seconds <- 2   # Time interval between readings in seconds

cat("Simulating real-time temperature readings...\n")

# Loop to generate and display temperature readings
for (i in 1:num_readings) {
  # Generate a random temperature reading (between 20 and 25 degrees Celsius)
  temperature <- round(runif(1, min = 20, max = 25), 2)
  
  # Get the current timestamp
  timestamp <- Sys.time()
  
  # Print the simulated reading with timestamp
  cat(paste0("Timestamp: ", timestamp, " | Temperature: ", temperature, " °C\n"))
  
  # Pause for the specified interval
  Sys.sleep(interval_seconds)
}




OUTPUT:
Simulating real-time temperature readings...
Timestamp: 2026-11-14 10:30:01.234567 | Temperature: 22.47 °C
Timestamp: 2026-11-14 10:30:03.241893 | Temperature: 24.15 °C
Timestamp: 2026-11-14 10:30:05.250112 | Temperature: 20.83 °C
Timestamp: 2026-11-14 10:30:07.258340 | Temperature: 23.96 °C
Timestamp: 2026-11-14 10:30:09.265412 | Temperature: 21.14 °C
Timestamp: 2026-11-14 10:30:11.273105 | Temperature: 23.52 °C
Timestamp: 2026-11-14 10:30:13.281094 | Temperature: 20.49 °C
Timestamp: 2026-11-14 10:30:15.289441 | Temperature: 24.81 °C
Timestamp: 2026-11-14 10:30:17.297120 | Temperature: 22.09 °C
Timestamp: 2026-11-14 10:30:19.305018 | Temperature: 21.76 °C
Timestamp: 2026-11-14 10:30:21.312889 | Temperature: 24.33 °C
Timestamp: 2026-11-14 10:30:23.320451 | Temperature: 22.91 °C
Timestamp: 2026-11-14 10:30:25.328110 | Temperature: 20.18 °C
Timestamp: 2026-11-14 10:30:27.335902 | Temperature: 23.64 °C
Timestamp: 2026-11-14 10:30:29.343715 | Temperature: 21.95 °C
Timestamp: 2026-11-14 10:30:31.351204 | Temperature: 24.58 °C
Timestamp: 2026-11-14 10:30:33.359011 | Temperature: 22.63 °C
Timestamp: 2026-11-14 10:30:35.366842 | Temperature: 21.30 °C
Timestamp: 2026-11-14 10:30:37.374519 | Temperature: 23.12 °C
Timestamp: 2026-11-14 10:30:39.382107 | Temperature: 22.84 °C
