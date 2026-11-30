<?php
// Finds students who are probably the same person as the one being registered.
// Used by register.php. Pure functions (no database), so they are easy to test.

// "  Ma.  JOSÉ-Luis " -> "ma jose luis"
// Ignores capital letters, accents, periods, dashes, apostrophes and extra spaces.
function name_norm($text) {
    $text = mb_strtolower(trim($text), 'UTF-8');
    $text = strtr($text, [
        'á' => 'a', 'à' => 'a', 'â' => 'a', 'ä' => 'a', 'ã' => 'a', 'å' => 'a',
        'é' => 'e', 'è' => 'e', 'ê' => 'e', 'ë' => 'e',
        'í' => 'i', 'ì' => 'i', 'î' => 'i', 'ï' => 'i',
        'ó' => 'o', 'ò' => 'o', 'ô' => 'o', 'ö' => 'o', 'õ' => 'o',
        'ú' => 'u', 'ù' => 'u', 'û' => 'u', 'ü' => 'u',
        'ñ' => 'n', 'ç' => 'c',
    ]);
    $text = preg_replace('/[^\p{L}\p{N}]+/u', ' ', $text);
    return trim($text);
}

// Same middle name? A single letter counts as the initial of a longer name ("A" = "Alvarez").
// An empty middle name never matches anything.
function middle_same($a, $b) {
    if ($a === '' || $b === '') return false;
    if ($a === $b) return true;
    if (mb_strlen($a) === 1) return mb_substr($b, 0, 1) === $a;
    if (mb_strlen($b) === 1) return mb_substr($a, 0, 1) === $b;
    return false;
}

function name_words($first, $middle, $last) {
    $words = preg_split('/\s+/', trim("$first $middle $last"), -1, PREG_SPLIT_NO_EMPTY);
    sort($words);
    return implode(' ', $words);
}

// Compares the new name with the saved students ($rows = first_name, middle_name, last_name).
// Returns ['level' => 'none'|'warn'|'block', 'reason' => text].
//   block = almost certainly the same person, registration is refused
//   warn  = could be a different person, the student has to confirm
function name_check(array $rows, $first, $middle, $last) {
    $f = name_norm($first);
    $m = name_norm($middle);
    $l = name_norm($last);
    $words = name_words($f, $m, $l);
    $warn = null;

    foreach ($rows as $r) {
        $ef = name_norm($r['first_name']);
        $em = name_norm($r['middle_name']);
        $el = name_norm($r['last_name']);

        // ---- block ----
        if ($f === $ef && $l === $el) {
            return ['level' => 'block', 'reason' => 'same first and last name'];
        }
        if ($f === $el && $l === $ef) {
            return ['level' => 'block', 'reason' => 'same name with the first and last name swapped'];
        }
        if ($words === name_words($ef, $em, $el)) {
            return ['level' => 'block', 'reason' => 'same name written in a different order or in different boxes'];
        }

        // ---- warn (keep the first one found) ----
        if ($warn) continue;
        if ($f === $ef && middle_same($m, $em)) {
            $warn = 'same first and middle name';
        } elseif ($l === $el && middle_same($m, $em) && $f !== $ef) {
            $warn = 'same middle and last name';
        } elseif ($l === $el && $f !== '' && $ef !== ''
                  && explode(' ', $f)[0] === explode(' ', $ef)[0]) {
            $warn = 'same last name and the same first word of the first name';
        }
    }

    return $warn ? ['level' => 'warn', 'reason' => $warn] : ['level' => 'none', 'reason' => ''];
}
