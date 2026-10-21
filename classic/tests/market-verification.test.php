<?php
declare(strict_types=1);

// Isolated fixture only. Never load production Config/session/database.
final class Config { public static function secret(): string { return 'offline-fixture-not-a-release-secret'; } }
require __DIR__ . '/../../Web/newmarket/market/app/Services/CaptchaService.php';
require __DIR__ . '/../server-handoff/MarketHumanVerification.php';
$_SESSION = [];

function check_test(bool $ok, string $message): void {
    if (!$ok) throw new RuntimeException($message);
}
function solve_fixture(array $challenge): string {
    $p = $challenge['parameters'];
    for ($counter = 0; $counter < 1000000; $counter++) {
        $derived = hash('sha256', hex2bin($p['salt']) . hex2bin($p['nonce']) . pack('N', $counter));
        $derived = substr($derived, 0, $p['keyLength']);
        if (str_starts_with($derived, $p['keyPrefix']))
            return json_encode(['challenge'=>$challenge, 'solution'=>['counter'=>$counter, 'derivedKey'=>$derived]], JSON_THROW_ON_ERROR);
    }
    throw new RuntimeException('fixture unsolved');
}
if (($argv[1] ?? '') === '--issue') {
    echo json_encode(CaptchaService::altchaChallenge(), JSON_THROW_ON_ERROR);
    exit;
}
if (($argv[1] ?? '') === '--verify-stdin') {
    $payload = stream_get_contents(STDIN);
    check_test(MarketHumanVerification::verifyBody(['altcha'=>$payload])['ok'], 'Java proof rejected by real PHP verifier');
    check_test(MarketHumanVerification::verifyBody(['altcha'=>$payload])['code'] === 'replayed', 'replay accepted');
    echo "Java/PHP interoperability and replay rejection passed\n";
    exit;
}
check_test(!MarketHumanVerification::verifyBody([])['ok'], 'missing payload accepted');
check_test(!MarketHumanVerification::verifyBody(['altcha'=>[]])['ok'], 'array accepted');
check_test(!MarketHumanVerification::verifyBody(['altcha'=>str_repeat('x',32769)])['ok'], 'oversize accepted');
$proof = solve_fixture(CaptchaService::altchaChallenge());
check_test(MarketHumanVerification::verifyBody(['altcha'=>$proof])['ok'], 'valid proof rejected');
check_test(MarketHumanVerification::verifyBody(['altcha'=>$proof])['code'] === 'replayed', 'replay accepted');
$data = json_decode(solve_fixture(CaptchaService::altchaChallenge()), true);
$data['challenge']['signature'] = str_repeat('0',64);
check_test(MarketHumanVerification::verifyBody(['altcha'=>json_encode($data)])['code']==='invalid_signature', 'tampered signature accepted');
$challenge = CaptchaService::altchaChallenge();
$challenge['parameters']['expiresAt'] = time()-60;
$challenge['signature'] = hash_hmac('sha256',json_encode($challenge['parameters'], JSON_UNESCAPED_SLASHES),hash_hmac('sha256','altcha-v1',Config::secret()));
check_test(MarketHumanVerification::verifyBody(['altcha'=>solve_fixture($challenge)])['code']==='expired', 'expired proof accepted');
echo "PHP verification: valid/missing/type/size/signature/expired/replay passed\n";
