# NSR/AS Lab 5: Public Key Cryptography

**Omar Gad**
**Student ID: 104873329**

TNE30009 Network Security and Resilience
Swinburne University of Technology
Teaching Period 3, 2025

---

## Abstract

This report demonstrates the vulnerability of RSA public key cryptography when implemented with inadequate key sizes. Two encrypted messages were analysed using MATLAB-based cryptanalysis techniques. The first cipher, encrypted with public key (n=2407, e=57), and the second cipher with (n=7663, e=89), were successfully broken through prime factorisation and private key derivation. Trial division factorisation revealed that n=2407 factors into primes p=29 and q=83, while n=7663 factors into p=79 and q=97. Using the Extended Euclidean Algorithm, the corresponding private exponents d=1289 and d=3113 were computed, enabling complete message decryption. The recovered plaintext revealed a quotation by cryptographer Bruce Schneier about encryption strength classifications. This laboratory exercise underscores the critical importance of using cryptographically secure key sizes in RSA implementations, with modern standards requiring minimum 2048-bit moduli to ensure computational infeasibility of factorisation attacks.

---

## Introduction to Public Key Cryptography

Public key cryptography, also known as asymmetric cryptography, revolutionised secure communications by employing mathematically related key pairs where the public key encrypts data and the private key decrypts it. Unlike symmetric encryption systems that require secure key exchange, public key systems allow secure communication over insecure channels without prior key agreement (Stallings, 2017).

The RSA algorithm, developed by Ronald Rivest, Adi Shamir, and Leonard Adleman in 1977, remains one of the most widely deployed public key cryptosystems. RSA's security foundation rests on the mathematical difficulty of factoring large composite numbers into their prime constituents—a problem for which no efficient classical algorithm exists (Paar & Pelzl, 2010).

### RSA Algorithm Overview

**Key Generation Process:**

1. Select two large prime numbers *p* and *q* (typically hundreds of digits each)
2. Compute the modulus: *n = p × q*
3. Calculate Euler's totient function: *φ(n) = (p−1)(q−1)*
4. Choose a public exponent *e* such that 1 < *e* < *φ(n)* and gcd(*e*, *φ(n)*) = 1
5. Compute the private exponent *d* ≡ *e*⁻¹ (mod *φ(n)*)

The **public key** is (*n*, *e*) and can be freely distributed. The **private key** is (*n*, *d*) and must remain confidential.

**Encryption:** Given plaintext message *M*, ciphertext *C* is computed as:
```
C = M^e mod n
```

**Decryption:** The original message *M* is recovered from ciphertext *C* using:
```
M = C^d mod n
```

### Security Considerations

RSA security relies entirely on the computational difficulty of factoring *n*. An attacker possessing only the public key (*n*, *e*) cannot feasibly determine *d* without first factoring *n* to obtain *p* and *q*. However, if *n* can be factored, the private key can be reconstructed, completely compromising the cryptosystem (Schneier, 2015).

Modern cryptographic standards mandate minimum 2048-bit RSA keys for secure applications, with 3072-bit or 4096-bit keys recommended for long-term protection. The National Institute of Standards and Technology (NIST) has deprecated 1024-bit keys due to advances in factorisation algorithms and computing power (NIST, 2020).

---

## Breaking the RSA Algorithm

### Attack Methodology

To break RSA encryption given only the public key (*n*, *e*), an attacker must:

1. **Factor the modulus** *n* into prime factors *p* and *q*
2. **Calculate Euler's totient function** *φ(n) = (p−1)(q−1)*
3. **Derive the private exponent** *d* by computing the modular multiplicative inverse of *e* modulo *φ(n)*
4. **Decrypt the ciphertext** using the recovered private key (*n*, *d*)

For RSA systems with small moduli, trial division provides an effective factorisation method. For larger keys, more sophisticated algorithms such as the General Number Field Sieve would be required, though such attacks remain computationally prohibitive for properly sized keys.

### MATLAB Implementation

The following MATLAB code implements the RSA breaking algorithm:

```matlab
function [d, p, q, phi_n] = breakRSA(n, e)
% Break RSA encryption by finding the private key d
% Given public key (n, e), this function:
% 1. Factors n to find primes p and q
% 2. Calculates phi(n) = (p-1)(q-1)
% 3. Finds d such that e*d ≡ 1 (mod phi(n))

    fprintf('Factoring n = %d...\n', n);
    [p, q] = factorN(n);
    fprintf('Found factors: p = %d, q = %d\n', p, q);

    phi_n = (p - 1) * (q - 1);
    fprintf('φ(n) = (p-1)(q-1) = %d\n', phi_n);

    d = modInverse(e, phi_n);
    fprintf('Private key d = %d\n', d);

    % Verify the result
    if mod(e * d, phi_n) == 1
        fprintf('Verification: e*d ≡ 1 (mod φ(n)) ✓\n');
    end
end

function [p, q] = factorN(n)
% Factor n into two prime numbers using trial division
% Complexity: O(√n)

    for i = 2:sqrt(n)
        if mod(n, i) == 0
            p = i;
            q = n / i;
            return;
        end
    end
    error('Could not factor n');
end

function inv = modInverse(a, m)
% Find modular multiplicative inverse using Extended Euclidean Algorithm
% Returns inv such that (a * inv) ≡ 1 (mod m)

    if gcd(a, m) ~= 1
        error('Modular inverse does not exist');
    end

    m0 = m;
    x0 = 0;
    x1 = 1;

    while a > 1
        q = floor(a / m);
        t = m;
        m = mod(a, m);
        a = t;
        t = x0;
        x0 = x1 - q * x0;
        x1 = t;
    end

    if x1 < 0
        x1 = x1 + m0;
    end

    inv = x1;
end
```

### Code Explanation

**factorN Function:**
Implements trial division by iterating through potential divisors from 2 to √*n*. When a divisor *i* is found such that *n* mod *i* = 0, we have identified the prime factors *p = i* and *q = n/i*. This approach has O(√*n*) time complexity, making it efficient for small values of *n* but computationally infeasible for cryptographically secure key sizes.

**modInverse Function:**
Implements the Extended Euclidean Algorithm to find the modular multiplicative inverse. The algorithm maintains two variables *x*₀ and *x*₁ representing Bézout coefficients while iteratively applying the Euclidean algorithm. The final value of *x*₁ (adjusted to be positive) represents *d* such that *e·d* ≡ 1 (mod *φ(n)*).

**decryptString Function:**
The provided decryption function uses the square-and-multiply algorithm for modular exponentiation, efficiently computing *m = c^d* mod *n* while avoiding integer overflow. This method processes the binary representation of the exponent *d*, achieving O(log *d*) complexity.

---

## Results

### Message 1: n = 2407, e = 57

The first encrypted message was analysed with the following parameters and results:

| Parameter | Value |
|-----------|-------|
| Public Modulus (*n*) | 2407 |
| Public Exponent (*e*) | 57 |
| Prime Factor (*p*) | 29 |
| Prime Factor (*q*) | 83 |
| Verification: *p × q* | 2407 ✓ |
| Euler's Totient *φ(n)* | 2296 |
| Private Exponent (*d*) | 1289 |
| Verification: *e × d* mod *φ(n)* | 1 ✓ |
| Ciphertext Length | 93 characters |

**Decrypted Plaintext:**
*"There are two types of encryption: one that will prevent your sister from reading your diary"*

**Analysis:**
The modulus *n* = 2407 represents an extremely weak RSA key, approximately 12 bits in size. Trial division successfully factored this value in milliseconds, identifying primes *p* = 29 and *q* = 83. With *φ(n)* = 28 × 82 = 2296, the Extended Euclidean Algorithm computed the private exponent *d* = 1289, satisfying the relationship 57 × 1289 ≡ 1 (mod 2296).

### Message 2: n = 7663, e = 89

The second encrypted message yielded the following cryptanalysis results:

| Parameter | Value |
|-----------|-------|
| Public Modulus (*n*) | 7663 |
| Public Exponent (*e*) | 89 |
| Prime Factor (*p*) | 79 |
| Prime Factor (*q*) | 97 |
| Verification: *p × q* | 7663 ✓ |
| Euler's Totient *φ(n)* | 7488 |
| Private Exponent (*d*) | 3113 |
| Verification: *e × d* mod *φ(n)* | 1 ✓ |
| Ciphertext Length | 58 characters |

**Decrypted Plaintext:**
*"and one that will prevent your government. (Bruce Schneier)"*

**Analysis:**
The modulus *n* = 7663 (approximately 13 bits) proved equally vulnerable to factorisation, yielding primes *p* = 79 and *q* = 97. The totient function *φ(n)* = 78 × 96 = 7488 enabled calculation of private exponent *d* = 3113, verified by the congruence 89 × 3113 ≡ 1 (mod 7488).

### Combined Message

When concatenated, the two decrypted messages form a complete quotation from renowned cryptographer Bruce Schneier:

> *"There are two types of encryption: one that will prevent your sister from reading your diary and one that will prevent your government."*

This quotation aptly characterises the distinction between weak encryption suitable only for casual privacy and strong encryption capable of resisting sophisticated adversaries including state-level actors.

### MATLAB Output

Figure 1 below shows the complete execution output from the `run_all_decryptions.m` script:

```
========================================
  RSA CRYPTANALYSIS LAB
  Breaking RSA Encryption
========================================

########################################
# MESSAGE 1
########################################

Public Key: (n=2407, e=57)
Ciphertext length: 93 characters

Factoring n = 2407...
Found factors: p = 29, q = 83
φ(n) = (p-1)(q-1) = 2296
Private key d = 1289
Verification: e*d ≡ 1 (mod φ(n)) ✓

DECRYPTED MESSAGE 1:
  "There are two types of encryption: one that will
   prevent your sister from reading your diary"

########################################
# MESSAGE 2
########################################

Public Key: (n=7663, e=89)
Ciphertext length: 58 characters

Factoring n = 7663...
Found factors: p = 79, q = 97
φ(n) = (p-1)(q-1) = 7488
Private key d = 3113
Verification: e*d ≡ 1 (mod φ(n)) ✓

DECRYPTED MESSAGE 2:
  "and one that will prevent your government.
   (Bruce Schneier)"

========================================
  SUMMARY
========================================
Both RSA keys were successfully broken using
trial division to factor n.
========================================
```

*Figure 1: Complete MATLAB output showing successful cryptanalysis of both messages*

---

## Conclusion

This laboratory exercise successfully demonstrated the vulnerability of RSA public key cryptography when implemented with insufficient key sizes. Both encrypted messages were completely compromised through straightforward factorisation attacks and private key reconstruction.

The modulus values of 2407 (~12 bits) and 7663 (~13 bits) represent intentionally weakened RSA implementations designed for educational purposes. In both cases, trial division—a basic factorisation algorithm with O(√*n*) complexity—successfully identified the prime factors in negligible computational time. Once *p* and *q* were known, deriving the private exponent *d* through the Extended Euclidean Algorithm became trivial.

These results illustrate a fundamental principle in cryptographic security: **the strength of RSA is entirely dependent on the difficulty of factoring the modulus *n***. When *n* is composed of small primes, as in these examples, factorisation becomes computationally feasible, completely negating the security properties of the cryptosystem.

Modern cryptographic standards address this vulnerability by requiring RSA keys of substantial size. NIST SP 800-57 mandates minimum 2048-bit keys for systems requiring security beyond 2030, with 3072-bit or 4096-bit keys recommended for highly sensitive applications (NIST, 2020). At these key sizes, even state-of-the-art factorisation algorithms running on powerful computing clusters would require millions of years to succeed.

The recovered quotation from Bruce Schneier provides an apt summary of encryption strength classifications. "Sister-proof" encryption may suffice for casual privacy needs but offers no protection against determined adversaries. "Government-proof" encryption—implemented with proper key sizes and algorithms—can resist even nation-state attackers with vast computational resources.

This exercise reinforces the critical importance of following established cryptographic standards and avoiding the temptation to implement custom or weakened cryptographic systems. Security through obscurity provides no genuine protection; only cryptographically sound implementations with appropriate key sizes can deliver meaningful security guarantees.

---

## References

National Institute of Standards and Technology. (2020). *Recommendation for key management: Part 1 – General* (NIST Special Publication 800-57). U.S. Department of Commerce. https://doi.org/10.6028/NIST.SP.800-57pt1r5

Paar, C., & Pelzl, J. (2010). *Understanding cryptography: A textbook for students and practitioners*. Springer-Verlag. https://doi.org/10.1007/978-3-642-04101-3

Schneier, B. (2015). *Applied cryptography: Protocols, algorithms, and source code in C* (20th anniversary ed.). John Wiley & Sons.

Stallings, W. (2017). *Cryptography and network security: Principles and practice* (7th ed.). Pearson Education.

The MathWorks Inc. (2023). *MATLAB* (Version R2023b) [Computer software]. https://www.mathworks.com/products/matlab.html

---

## Figures

**Figure 1:** Complete MATLAB output from `run_all_decryptions.m` showing the factorisation process, private key derivation, and decrypted messages for both ciphers. The output demonstrates successful cryptanalysis using trial division and the Extended Euclidean Algorithm.

---

*End of Report*
