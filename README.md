# RSA Cryptanalysis Lab

## Overview
This repository contains MATLAB code for breaking RSA encryption with small key sizes, demonstrating the importance of using sufficiently large prime numbers in public-key cryptography.

## Assignment Details
**Course:** TNE30009 Network Security and Resilience
**Assignment:** Lab 5 - Public Key Cryptography
**Objective:** Break RSA encryption by factoring n and decrypt two encrypted messages

## Files

### Core Functions
- **`decryptString.m`** - Decrypts RSA-encrypted ciphertext using private key (n, d)
  - Uses modular exponentiation to compute m = c^d mod n
  - Converts numeric plaintext back to alphabetic characters

- **`breakRSA.m`** - Breaks RSA encryption by finding the private key
  - Factors n into prime numbers p and q using trial division
  - Calculates Euler's totient function φ(n) = (p-1)(q-1)
  - Finds private key d using Extended Euclidean Algorithm
  - Returns d such that e·d ≡ 1 (mod φ(n))

### Decryption Scripts
- **`decrypt_message1.m`** - Decrypts first message (n=2407, e=57)
- **`decrypt_message2.m`** - Decrypts second message (n=7663, e=89)
- **`run_all_decryptions.m`** - Master script that decrypts both messages

## How RSA Breaking Works

### Step 1: Factor n
The security of RSA depends on the difficulty of factoring large composite numbers. For small values of n, we can use trial division:
```matlab
for i = 2:sqrt(n)
    if mod(n, i) == 0
        p = i;
        q = n / i;
        return;
    end
end
```

### Step 2: Calculate φ(n)
Euler's totient function for n = p·q (where p and q are prime):
```
φ(n) = (p-1)·(q-1)
```

### Step 3: Find Private Key d
Find the modular multiplicative inverse of e modulo φ(n):
```
d ≡ e^(-1) (mod φ(n))
e·d ≡ 1 (mod φ(n))
```

This is computed using the Extended Euclidean Algorithm.

## Usage

### Run All Decryptions
```matlab
>> run_all_decryptions
```
This will:
1. Break both RSA keys
2. Display the factorization process
3. Show the private keys
4. Decrypt both messages
5. Display a summary

### Run Individual Decryptions
```matlab
>> decrypt_message1  % For first message
>> decrypt_message2  % For second message
```

### Use Functions Directly
```matlab
% Break RSA
[d, p, q, phi_n] = breakRSA(n, e);

% Decrypt message
plaintext = decryptString(n, d, ciphertext);
```

## Messages to Decrypt

### Message 1
- **Public Key:** n = 2407, e = 57
- **Ciphertext:** Array of 93 encrypted integers

### Message 2
- **Public Key:** n = 7663, e = 89
- **Ciphertext:** Array of 57 encrypted integers

## Expected Results

The code will:
1. Factor each n into prime factors p and q
2. Calculate φ(n) for each key
3. Compute the private key d
4. Decrypt the ciphertext to reveal the plaintext messages

## Security Analysis

### Why These Keys Are Weak
1. **Small modulus (n):** Both n values (2407 and 7663) are very small, making factorization trivial
2. **Small primes:** The prime factors are small enough to find through trial division in milliseconds
3. **Production RSA:** Modern RSA uses key sizes of 2048-4096 bits (600-1200 decimal digits)

### Key Takeaways
- RSA security depends on the difficulty of factoring large numbers
- Small prime numbers make RSA vulnerable to factorization attacks
- Real-world RSA implementations use primes that are hundreds of digits long
- This lab demonstrates why key size is critical in cryptography

## Implementation Notes

### Algorithm Efficiency
- **Trial Division:** O(√n) complexity - efficient for small n, impractical for large n
- **Modular Exponentiation:** The `decryptString` function uses the square-and-multiply algorithm to efficiently compute c^d mod n without overflow
- **Extended Euclidean Algorithm:** Efficiently finds modular multiplicative inverse in O(log m) time

### Character Encoding
The alphabet used for encoding/decoding:
```
ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz:().
```

## For the Lab Report

When writing your report, include:

1. **Introduction:** Brief explanation of RSA algorithm
   - Public key (n, e) for encryption
   - Private key (n, d) for decryption
   - Security based on difficulty of factoring n

2. **Breaking RSA:** Explain the three-step process
   - Factorization method (trial division)
   - Calculation of φ(n)
   - Finding d using Extended Euclidean Algorithm

3. **Results:** Include for each message
   - The prime factors p and q
   - The value of φ(n)
   - The private key d
   - The decrypted plaintext message

4. **Conclusion:**
   - Importance of large prime numbers
   - Why these examples are intentionally weak
   - Real-world RSA key sizes

## References

- Rivest, R. L., Shamir, A., & Adleman, L. (1978). A method for obtaining digital signatures and public-key cryptosystems. *Communications of the ACM, 21*(2), 120-126.
- Cormen, T. H., Leiserson, C. E., Rivest, R. L., & Stein, C. (2009). *Introduction to algorithms* (3rd ed.). MIT Press.

## Author
Lab assignment code for TNE30009 Network Security and Resilience
Original `decryptString.m` by Philip Branch
