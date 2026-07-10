<?php
error_reporting(E_ALL);
ini_set('display_errors', 0);
header('Content-Type: application/json');

require 'db.php';

$message = trim($_POST['message'] ?? '');
$sender  = 'local_user';

if ($message === '') {
    echo json_encode(['reply' => '']);
    exit;
}

// ----- Session management -----
function getSession($phone, $conn) {
    $stmt = $conn->prepare("SELECT state, category FROM user_sessions WHERE phone = ?");
    $stmt->bind_param("s", $phone);
    $stmt->execute();
    $res = $stmt->get_result();
    $row = $res->fetch_assoc();
    $stmt->close();
    return $row;
}

function setSession($phone, $state, $category, $conn) {
    $stmt = $conn->prepare("INSERT INTO user_sessions (phone, state, category) VALUES (?, ?, ?) ON DUPLICATE KEY UPDATE state = VALUES(state), category = VALUES(category)");
    $stmt->bind_param("sss", $phone, $state, $category);
    $stmt->execute();
    $stmt->close();
}

// ----- FAQ helpers -----
function getCategoryQuestions($category, $conn) {
    $stmt = $conn->prepare("SELECT id, question FROM faq WHERE category = ? ORDER BY id");
    $stmt->bind_param("s", $category);
    $stmt->execute();
    $res = $stmt->get_result();
    $questions = [];
    while ($row = $res->fetch_assoc()) $questions[] = $row;
    $stmt->close();
    return $questions;
}

function getAnswerById($id, $conn) {
    $stmt = $conn->prepare("SELECT answer FROM faq WHERE id = ?");
    $stmt->bind_param("i", $id);
    $stmt->execute();
    $res = $stmt->get_result();
    $ans = $res->fetch_assoc()['answer'] ?? null;
    $stmt->close();
    return $ans;
}

function getRelated($id, $conn) {
    $stmt = $conn->prepare("SELECT faq.id, faq.question FROM related_questions JOIN faq ON related_questions.related_question_id = faq.id WHERE related_questions.question_id = ?");
    $stmt->bind_param("i", $id);
    $stmt->execute();
    $res = $stmt->get_result();
    $related = [];
    while ($row = $res->fetch_assoc()) $related[] = $row;
    $stmt->close();
    return $related;
}

function searchFAQ($text, $conn) {
    $text = strtolower(trim($text));
    
    $esc = $conn->real_escape_string($text);
    $res = $conn->query("SELECT answer FROM faq WHERE keywords LIKE '%$esc%' LIMIT 1");
    if ($res && $res->num_rows > 0) {
        return $res->fetch_assoc()['answer'];
    }
    
    $res = $conn->query("SELECT answer FROM faq WHERE question LIKE '%$esc%' LIMIT 1");
    if ($res && $res->num_rows > 0) {
        return $res->fetch_assoc()['answer'];
    }
    
    $words = explode(' ', $text);
    $words = array_filter($words, function($w) { return strlen($w) > 1; });
    
    if (empty($words)) return null;
    
    $conds = [];
    foreach ($words as $w) {
        $esc = $conn->real_escape_string($w);
        $conds[] = "(keywords LIKE '%$esc%' OR question LIKE '%$esc%')";
    }
    
    $where = implode(' AND ', $conds);
    $res = $conn->query("SELECT answer FROM faq WHERE $where LIMIT 1");
    if ($res && $res->num_rows > 0) {
        return $res->fetch_assoc()['answer'];
    }
    
    $where = implode(' OR ', $conds);
    $res = $conn->query("SELECT answer FROM faq WHERE $where LIMIT 1");
    return $res->fetch_assoc()['answer'] ?? null;
}

// ----- Main processing -----
$session = getSession($sender, $conn);
$lowerMsg = strtolower($message);

// Command: /q{id}
if (preg_match('/^\/q(\d+)$/i', $message, $m)) {
    $ans = getAnswerById((int)$m[1], $conn);
    echo json_encode(['reply' => $ans ? "📖 *Answer:*\n$ans" : "Question not found."]);
    exit;
}

// Reset to menu
if ($lowerMsg === 'menu') {
    setSession($sender, 'main_menu', null, $conn);
    echo json_encode(['reply' => "🔥 *Main Menu:*\n\n1️⃣ About the Amendment\n2️⃣ Newly Added Rules\n3️⃣ Mandatory Compliance\n4️⃣ ACMS & IoT\n5️⃣ Building Owner Responsibilities\n6️⃣ Fire & Life Safety Auditor\n7️⃣ SOPs\n8️⃣ Citizen Awareness\n9️⃣ Department Information\n\n📌 Type a number or ask any question."]);
    exit;
}

// Main menu state
if (!$session || $session['state'] === 'main_menu') {
    $menuMap = ['1'=>'Amendment','2'=>'New Rules','3'=>'Compliance','4'=>'ACMS','5'=>'Responsibilities','6'=>'Inspector','7'=>'SOP','8'=>'Citizen','9'=>'Department'];
    if (isset($menuMap[$message])) {
        $cat = $menuMap[$message];
        setSession($sender, 'category', $cat, $conn);
        $questions = getCategoryQuestions($cat, $conn);
        if (empty($questions)) {
            echo json_encode(['reply' => "No questions found in this category. Type *menu* to go back."]);
            exit;
        }
        $txt = "*$cat* – Select a question:\n";
        foreach ($questions as $i => $q) {
            $txt .= ($i+1) . ". " . $q['question'] . "\n";
        }
        $txt .= "\n🔹 Reply with the number, or type *menu* to go back.";
        echo json_encode(['reply' => $txt]);
        exit;
    }
    
    // ==========================================
    // Category name matching (case-insensitive)
    // ==========================================
    $categoryNames = [
        // Amendment
        'amendment' => 'Amendment',
        'about the amendment' => 'Amendment',
        'about amendment' => 'Amendment',
        
        // New Rules
        'new rules' => 'New Rules',
        'newly added rules' => 'New Rules',
        'newly added' => 'New Rules',
        'new rule' => 'New Rules',
        
        // Compliance
        'compliance' => 'Compliance',
        'mandatory compliance' => 'Compliance',
        'compliances' => 'Compliance',
        
        // ACMS
        'acms' => 'ACMS',
        'iot' => 'ACMS',
        'acms & iot' => 'ACMS',
        'acms and iot' => 'ACMS',
        'acms iot' => 'ACMS',
        'automated monitoring' => 'ACMS',
        'monitoring' => 'ACMS',
        
        // Responsibilities
        'responsibilities' => 'Responsibilities',
        'building owner' => 'Responsibilities',
        'building owner responsibilities' => 'Responsibilities',
        'owner responsibilities' => 'Responsibilities',
        'owner' => 'Responsibilities',
        'responsibility' => 'Responsibilities',
        
        // Inspector / Auditor
        'inspector' => 'Inspector',
        'auditor' => 'Inspector',
        'fire & life safety auditor' => 'Inspector',
        'fire and life safety auditor' => 'Inspector',
        'fire auditor' => 'Inspector',
        'auditors' => 'Inspector',
        'inspectors' => 'Inspector',
        'fire safety auditor' => 'Inspector',
        'life safety auditor' => 'Inspector',
        
        // SOP
        'sop' => 'SOP',
        'sops' => 'SOP',
        'procedures' => 'SOP',
        'procedure' => 'SOP',
        'standard operating procedure' => 'SOP',
        'standard operating procedures' => 'SOP',
        
        // Citizen
        'citizen' => 'Citizen',
        'citizen awareness' => 'Citizen',
        'citizens' => 'Citizen',
        'public' => 'Citizen',
        'public awareness' => 'Citizen',
        'for citizens' => 'Citizen',
        
        // Department
        'department' => 'Department',
        'departments' => 'Department',
        'government' => 'Department',
        'fire department' => 'Department',
        'department information' => 'Department',
        'fire service' => 'Department',
        'fire services' => 'Department',
        'fire and emergency services' => 'Department',
        'mfes' => 'Department',
        
        // FAQ
        'faq' => 'FAQ',
        'faqs' => 'FAQ',
        'frequently asked questions' => 'FAQ',
        'common questions' => 'FAQ',
        'general' => 'FAQ'
    ];
    
    if (isset($categoryNames[$lowerMsg])) {
        $cat = $categoryNames[$lowerMsg];
        setSession($sender, 'category', $cat, $conn);
        $questions = getCategoryQuestions($cat, $conn);
        if (empty($questions)) {
            echo json_encode(['reply' => "No questions found in this category. Type *menu* to go back."]);
            exit;
        }
        $txt = "*$cat* – Select a question:\n";
        foreach ($questions as $i => $q) {
            $txt .= ($i+1) . ". " . $q['question'] . "\n";
        }
        $txt .= "\n🔹 Reply with the number, or type *menu* to go back.";
        echo json_encode(['reply' => $txt]);
        exit;
    }
    
    // Fallback: keyword search
    $ans = searchFAQ($message, $conn);
    echo json_encode(['reply' => $ans ? "📖 *Answer:*\n$ans" : "I didn't understand. Type *menu* for options."]);
    exit;
}

// Category state
if ($session['state'] === 'category' && $session['category']) {
    $questions = getCategoryQuestions($session['category'], $conn);
    if (empty($questions)) {
        echo json_encode(['reply' => "No questions found. Type *menu* to go back."]);
        exit;
    }
    if (is_numeric($message) && $message > 0 && $message <= count($questions)) {
        $qId = $questions[$message-1]['id'];
        $ans = getAnswerById($qId, $conn);
        $reply = "📖 *Answer:*\n$ans";
        $related = getRelated($qId, $conn);
        if (!empty($related)) {
            $reply .= "\n\n🔹 *Related Questions:*";
            foreach ($related as $r) {
                $reply .= "\n– " . $r['question'] . " (type /q" . $r['id'] . ")";
            }
        }
        echo json_encode(['reply' => $reply]);
        exit;
    }
    // If user types text while in category, try searching
    $ans = searchFAQ($message, $conn);
    if ($ans) {
        setSession($sender, 'main_menu', null, $conn);
        echo json_encode(['reply' => "📖 *Answer:*\n$ans\n\nType *menu* to see all options."]);
    } else {
        echo json_encode(['reply' => "Invalid selection. Reply with a number from the list, or type *menu* to go back."]);
    }
    exit;
}

echo json_encode(['reply' => "Type *menu* to see options."]);
?>