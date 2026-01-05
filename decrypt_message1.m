% Script to decrypt the first RSA-encrypted message
% Public key: n = 2407, e = 57

clear; clc;

fprintf('=== Breaking RSA Encryption - Message 1 ===\n\n');

% Public key
n = 2407;
e = 57;

% Ciphertext
c = [2050 2296 640 479 640 2377 1274 479 640 2377 2395 194 476 2377 2395 602 2014 640 1205 2377 476 1888 2377 640 1142 1421 479 602 2014 2395 586 476 1142 749 2377 476 1142 640 2377 2395 2296 1274 2395 2377 194 586 1285 1285 2377 2014 479 640 1904 640 1142 2395 2377 602 476 540 479 2377 1205 586 1205 2395 640 479 2377 1888 479 476 2011 2377 479 640 1274 1741 586 1142 1019 2377 602 476 540 479 2377 1741 586 1274 479 602 2377];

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
