% Master script to decrypt both RSA-encrypted messages
% This script breaks RSA encryption for two different messages
% and demonstrates the vulnerability of using small prime numbers

clear; clc;

fprintf('========================================\n');
fprintf('  RSA CRYPTANALYSIS LAB\n');
fprintf('  Breaking RSA Encryption\n');
fprintf('========================================\n\n');

%% Message 1: n=2407, e=57
fprintf('\n');
fprintf('########################################\n');
fprintf('# MESSAGE 1\n');
fprintf('########################################\n\n');

n1 = 2407;
e1 = 57;
c1 = [2050 2296 640 479 640 2377 1274 479 640 2377 2395 194 476 2377 2395 602 2014 640 1205 2377 476 1888 2377 640 1142 1421 479 602 2014 2395 586 476 1142 749 2377 476 1142 640 2377 2395 2296 1274 2395 2377 194 586 1285 1285 2377 2014 479 640 1904 640 1142 2395 2377 602 476 540 479 2377 1205 586 1205 2395 640 479 2377 1888 479 476 2011 2377 479 640 1274 1741 586 1142 1019 2377 602 476 540 479 2377 1741 586 1274 479 602 2377];

fprintf('Public Key: (n=%d, e=%d)\n', n1, e1);
fprintf('Ciphertext length: %d characters\n\n', length(c1));

[d1, p1, q1, phi_n1] = breakRSA(n1, e1);

fprintf('\nRSA Key Information:\n');
fprintf('  Prime factors: p = %d, q = %d\n', p1, q1);
fprintf('  φ(n) = %d\n', phi_n1);
fprintf('  Private key: d = %d\n\n', d1);

plaintext1 = decryptString(n1, d1, c1);
fprintf('DECRYPTED MESSAGE 1:\n');
fprintf('  "%s"\n\n', plaintext1);

%% Message 2: n=7663, e=89
fprintf('\n');
fprintf('########################################\n');
fprintf('# MESSAGE 2\n');
fprintf('########################################\n\n');

n2 = 7663;
e2 = 89;
c2 = [2980 3647 1145 7023 4485 3647 7130 7023 6069 5363 2980 6069 7023 3911 2971 5943 5943 7023 1889 5561 7130 454 7130 3647 6069 7023 3243 4485 2957 5561 7023 5465 4485 454 7130 5561 3647 1883 7130 3647 6069 656 7023 6689 2206 5561 2957 4580 7130 7023 6238 4580 5363 3647 7130 2971 5561 1603];

fprintf('Public Key: (n=%d, e=%d)\n', n2, e2);
fprintf('Ciphertext length: %d characters\n\n', length(c2));

[d2, p2, q2, phi_n2] = breakRSA(n2, e2);

fprintf('\nRSA Key Information:\n');
fprintf('  Prime factors: p = %d, q = %d\n', p2, q2);
fprintf('  φ(n) = %d\n', phi_n2);
fprintf('  Private key: d = %d\n\n', d2);

plaintext2 = decryptString(n2, d2, c2);
fprintf('DECRYPTED MESSAGE 2:\n');
fprintf('  "%s"\n\n', plaintext2);

%% Summary
fprintf('\n');
fprintf('========================================\n');
fprintf('  SUMMARY\n');
fprintf('========================================\n\n');

fprintf('Message 1:\n');
fprintf('  Public key: (n=%d, e=%d)\n', n1, e1);
fprintf('  Private key: d=%d\n', d1);
fprintf('  Factors: p=%d, q=%d\n', p1, q1);
fprintf('  Plaintext: "%s"\n\n', plaintext1);

fprintf('Message 2:\n');
fprintf('  Public key: (n=%d, e=%d)\n', n2, e2);
fprintf('  Private key: d=%d\n', d2);
fprintf('  Factors: p=%d, q=%d\n', p2, q2);
fprintf('  Plaintext: "%s"\n\n', plaintext2);

fprintf('========================================\n');
fprintf('CONCLUSION:\n');
fprintf('Both RSA keys were successfully broken using\n');
fprintf('trial division to factor n. This demonstrates\n');
fprintf('the importance of using sufficiently large\n');
fprintf('prime numbers in RSA encryption.\n');
fprintf('========================================\n');
