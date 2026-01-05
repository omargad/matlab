function [d, p, q, phi_n] = breakRSA(n, e)
% Break RSA encryption by finding the private key d
% Given public key (n, e), this function:
% 1. Factors n to find primes p and q
% 2. Calculates phi(n) = (p-1)(q-1)
% 3. Finds d such that e*d ≡ 1 (mod phi(n))
%
% Inputs:
%   n - the modulus (product of two primes)
%   e - the public exponent
%
% Outputs:
%   d - the private exponent
%   p, q - the prime factors of n
%   phi_n - Euler's totient function φ(n)

% Step 1: Factor n to find p and q
fprintf('Factoring n = %d...\n', n);
[p, q] = factorN(n);
fprintf('Found factors: p = %d, q = %d\n', p, q);

% Step 2: Calculate Euler's totient function
phi_n = (p - 1) * (q - 1);
fprintf('φ(n) = (p-1)(q-1) = %d\n', phi_n);

% Step 3: Find d using Extended Euclidean Algorithm
% d is the modular multiplicative inverse of e mod phi(n)
d = modInverse(e, phi_n);
fprintf('Private key d = %d\n', d);

% Verify the result
if mod(e * d, phi_n) == 1
    fprintf('Verification: e*d ≡ 1 (mod φ(n)) ✓\n');
else
    warning('Verification failed!');
end

end

function [p, q] = factorN(n)
% Factor n into two prime numbers p and q
% Uses trial division for small primes

    % Try dividing by small primes starting from 2
    for i = 2:sqrt(n)
        if mod(n, i) == 0
            p = i;
            q = n / i;
            return;
        end
    end

    % If no factor found, n might be prime (shouldn't happen in RSA)
    error('Could not factor n');
end

function inv = modInverse(a, m)
% Find modular multiplicative inverse of a mod m
% Using Extended Euclidean Algorithm
% Returns inv such that (a * inv) ≡ 1 (mod m)

    if gcd(a, m) ~= 1
        error('Modular inverse does not exist');
    end

    % Extended Euclidean Algorithm
    m0 = m;
    x0 = 0;
    x1 = 1;

    while a > 1
        % q is quotient
        q = floor(a / m);

        % m is remainder now, process same as Euclid's algo
        t = m;
        m = mod(a, m);
        a = t;

        % Update x0 and x1
        t = x0;
        x0 = x1 - q * x0;
        x1 = t;
    end

    % Make x1 positive
    if x1 < 0
        x1 = x1 + m0;
    end

    inv = x1;
end
