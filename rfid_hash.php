<?php
// One place for the RFID hashing, so bridge.php, admin.php and the migration all agree.
// Registered cards (students / teachers) only store this hash, never the raw UID.
// The one exception is rfid_logs: it holds the raw UID of the latest scans for a few
// minutes (it is wiped automatically), and rfid_hash() is applied when it is read.
// IMPORTANT: if you change this key, every registered card stops matching.
const HASH_KEY = 'change-this-secret';

function rfid_hash($uid) {
    return hash_hmac('sha256', strtoupper(trim($uid)), HASH_KEY);
}

// Hashes any raw UIDs still saved in students / teachers (old data, restored backups).
// rfid_logs is skipped on purpose: it is meant to hold raw UIDs.
// bridge.php runs this every time it starts, so no manual step is needed.
// Rows that are already hashed are skipped. Returns how many rows were hashed.
function rfid_migrate($conn) {
    $total = 0;
    foreach ([['students', 'rfid_uid'], ['teachers', 'rfid_uid']] as [$table, $col]) {
        $conn->query("ALTER TABLE $table MODIFY $col varchar(64) NOT NULL");   // hash is 64 characters
        $res = $conn->query("SELECT id, $col AS v FROM $table");
        if (!$res) continue;
        while ($row = $res->fetch_assoc()) {
            if (preg_match('/^[0-9a-f]{64}$/', $row['v'])) continue;   // already hashed
            $stmt = $conn->prepare("UPDATE $table SET $col = ? WHERE id = ?");
            $hash = rfid_hash($row['v']);
            $stmt->bind_param("si", $hash, $row['id']);
            if ($stmt->execute()) $total++;
        }
    }
    return $total;
}
