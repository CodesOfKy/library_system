<?php
set_time_limit(0);
require __DIR__ . '/rfid_hash.php';

$port = "COM10"; // cShange this to your arduino port

exec("mode $port: BAUD=9600 PARITY=N data=8 stop=1 xon=off");
$serial = fopen("\\\\.\\" . $port, "r");
if (!$serial) {
    die("Cannot open $port. Close the Serial Monitor and check the port.\n");
}
sleep(2); // Arduino restarts when the port opens

$conn = new mysqli("localhost", "root", "", "arduino_db");
if ($conn->connect_error) {
    die("DB connection failed: " . $conn->connect_error . "\n");
}

$fixed = rfid_migrate($conn);   // hash any old raw UIDs in students / teachers
if ($fixed > 0) echo "Hashed $fixed old UID(s).\n";

// rfid_logs keeps the raw UID (it is wiped every few minutes anyway).
// Clear anything left from the old hashed version so it is not read as a raw UID.
$conn->query("DELETE FROM rfid_logs");

echo "Waiting for cards...\n";

while (true) {
    $line = trim(fgets($serial));
    if ($line !== "" && ctype_xdigit($line)) {
        $line = strtoupper($line);   // rfid_logs keeps the raw UID (temporary table, auto-cleaned)
        $stmt = $conn->prepare("INSERT INTO rfid_logs (uid) VALUES (?)");
        $stmt->bind_param("s", $line);
        $stmt->execute();
        echo "Saved UID: $line\n";
    }
}