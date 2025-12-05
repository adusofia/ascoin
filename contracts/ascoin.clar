;; title: ascoin
;; version: 1.0.0
;; summary: ASCoin - A fungible token for the Stacks blockchain
;; description: ASCoin is a SIP-010 compliant fungible token with minting, burning, and transfer capabilities

;; traits
;; Implementing SIP-010 trait for fungible tokens

;; token definitions
(define-fungible-token ascoin)

;; constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-token-owner (err u101))
(define-constant err-insufficient-balance (err u102))
(define-constant err-invalid-amount (err u103))

;; Token metadata
(define-constant token-name "ASCoin")
(define-constant token-symbol "ASC")
(define-constant token-decimals u6)
(define-constant token-uri u"https://ascoin.io/token-metadata.json")

;; data vars
(define-data-var token-supply uint u0)

;; data maps
;;

;; SIP-010 Standard Functions

;; Transfer tokens
(define-public (transfer (amount uint) (sender principal) (recipient principal) (memo (optional (buff 34))))
  (begin
    (asserts! (is-eq tx-sender sender) err-not-token-owner)
    (asserts! (> amount u0) err-invalid-amount)
    (try! (ft-transfer? ascoin amount sender recipient))
    (match memo to-print (print to-print) 0x)
    (ok true)
  )
)

;; Get token name
(define-read-only (get-name)
  (ok token-name)
)

;; Get token symbol
(define-read-only (get-symbol)
  (ok token-symbol)
)

;; Get token decimals
(define-read-only (get-decimals)
  (ok token-decimals)
)

;; Get balance of an account
(define-read-only (get-balance (account principal))
  (ok (ft-get-balance ascoin account))
)

;; Get total supply
(define-read-only (get-total-supply)
  (ok (ft-get-supply ascoin))
)

;; Get token URI
(define-read-only (get-token-uri)
  (ok (some token-uri))
)

;; public functions

;; Mint new tokens (only contract owner)
(define-public (mint (amount uint) (recipient principal))
  (begin
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (asserts! (> amount u0) err-invalid-amount)
    (try! (ft-mint? ascoin amount recipient))
    (var-set token-supply (+ (var-get token-supply) amount))
    (ok true)
  )
)

;; Burn tokens
(define-public (burn (amount uint) (owner principal))
  (begin
    (asserts! (is-eq tx-sender owner) err-not-token-owner)
    (asserts! (> amount u0) err-invalid-amount)
    (asserts! (>= (ft-get-balance ascoin owner) amount) err-insufficient-balance)
    (try! (ft-burn? ascoin amount owner))
    (var-set token-supply (- (var-get token-supply) amount))
    (ok true)
  )
)

;; read only functions

;; Get contract owner
(define-read-only (get-owner)
  (ok contract-owner)
)

;; Check if address is contract owner
(define-read-only (is-owner (address principal))
  (ok (is-eq address contract-owner))
)

;; private functions
;;

