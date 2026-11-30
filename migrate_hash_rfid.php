<?php
// Run ONCE (browser: http://localhost/000CAPSTONE/migrate_hash_rfid.php) to hash the RFID UIDs
// that are already saved. Safe to run again: values that are already hashed are skipped.
require_once 'rfid_hash.php';
mysqli_report(MYSQLI_REPORT_OFF);

$conn = new mysqli("localhost", "root", "", "arduino_db");
if ($conn->connect_error) {
    die("Database connection failed");
}

// The hash is 64 characters, so the columns must be wider than the old 20 / 50
$conn->query("ALTER TABLE students  MODIFY rfid_uid varchar(64) NOT NULL");
$conn->query("ALTER TABLE teachers  MODIFY rfid_uid varchar(64) NOT NULL");

// rfid_logs is skipped on purpose: it keeps raw UIDs and wipes itself.
foreach ([['students', 'rfid_uid'], ['teachers', 'rfid_uid']] as [$table, $col]) {
    $done = 0;
    $res = $conn->query("SELECT id, $col AS v FROM $table");
    while ($row = $res->fetch_assoc()) {
        if (preg_match('/^[0-9a-f]{64}$/', $row['v'])) continue;   // already hashed
        $stmt = $conn->prepare("UPDATE $table SET $col = ? WHERE id = ?");
        $hash = rfid_hash($row['v']);
        $stmt->bind_param("si", $hash, $row['id']);
        $stmt->execute();
        $done++;
    }
    echo "$table: $done row(s) hashed<br>";
}
echo "Done. You can delete this file now.";
