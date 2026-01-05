% Script to decrypt the second RSA-encrypted message
% Public key: n = 7663, e = 89

clear; clc;

fprintf('=== Breaking RSA Encryption - Message 2 ===\n\n');

% Public key
n = 7663;
e = 89;

% Ciphertext
c = [2980 3647 1145 7023 4485 3647 7130 7023 6069 5363 2980 6069 7023 3911 2971 5943 5943 7023 1889 5561 7130 454 7130 3647 6069 7023 3243 4485 2957 5561 7023 5465 4485 454 7130 5561 3647 1883 7130 3647 6069 656 7023 6689 2206 5561 2957 4580 7130 7023 6238 4580 5363 3647 7130 2971 5561 1603];

fprintf('Public Key: (n=%d, e=%d)\n', n, e);
fprintf('Ciphertext length: %d characters\n\n', length(c));

% Break RSA to find private key d
[d, p, q, phi_n] = breakRSA(n, e);

fprintf('\n=== RSA Key Information ===\n');
fprintf('Prime factors: p = %d, q = %d\n', p, q);
fprintf('Verification: p * q = %d (should equal n = %d)\n', p*q, n);
fprintf('φ(n) = %d\n', phi_n);
fprintf('Private key: d = %d\n\n', d);

% Decrypt the message
fprintf('=== Decrypting Message ===\n');
plaintext = decryptString(n, d, c);

fprintf('\nDecrypted message:\n');
fprintf('"%s"\n\n', plaintext);
