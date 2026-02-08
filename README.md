# Završni ispit – Projektni zadatak (TomcCoin)
Predmet: Informacijska sigurnost i blockchain tehnologije

## 1. Opis zadatka
Potrebno je izraditi pametni ugovor u Solidityju koji implementira jednostavan token sustav:
- ukupna količina tokena definira se pri implementaciji (deploy)
- prijenos tokena između adresa (transfer)
- provjera stanja tokena za adresu (balanceOf)
- osnovne informacije o tokenu (ime, kratica, decimals)
- funkcije dostupne samo vlasniku ugovora: mint i burn

Testiranje je provedeno na lokalnoj Ganache testnoj mreži, uz korištenje Remix Desktop alata.

---

## 2. Implementacija pametnog ugovora (TomcCoin)

### 2.1. Osnovne informacije o tokenu
Token definira sljedeće javno dostupne varijable:
- `name = "TomcCoin"`
- `symbol = "TMC"`
- `decimals = 18`

### 2.2. Vlasnik ugovora (owner)
Vlasnik ugovora je adresa koja deploya ugovor (`msg.sender` u konstruktoru).
Funkcije `mint` i `burn` zaštićene su modifierom `onlyOwner`, koji sprječava pozivanje funkcija od strane drugih adresa.

Poruka pri pokušaju poziva bez ovlasti:
- "Samo vlasnik moze pokrenuti ovu funkciju"

### 2.3. Ukupna ponuda i inicijalna distribucija
Ukupna ponuda tokena se postavlja u konstruktoru:
- `totalSupply = initialSupply`
Svi inicijalni tokeni se dodjeljuju vlasniku:
- `balances[owner] = initialSupply`

### 2.4. Provjera stanja (balanceOf)
Funkcija `balanceOf(address)` vraća broj tokena koje određena adresa posjeduje, čitajući vrijednost iz `balances` mappinga.

### 2.5. Prijenos tokena (transfer)
Funkcija `transfer(address to, uint256 amount)` omogućuje slanje tokena:
- provjerava da pošiljatelj ima dovoljno tokena (`require`)
- smanjuje stanje pošiljatelja i povećava stanje primatelja
- emitira `Transfer` event

Poruka ako nema dovoljno tokena:
- "Nemate dovoljno tokena"

### 2.6. Mint (povećanje ponude) – samo owner
Funkcija `mint(address to, uint256 amount)`:
- povećava `totalSupply`
- povećava stanje adrese `to`
- emitira `Mint` event

### 2.7. Burn (smanjenje ponude) – samo owner
Funkcija `burn(uint256 amount)`:
- provjerava ima li owner dovoljno tokena za spaljivanje
- smanjuje owner balans i `totalSupply`
- emitira `Burn` event

Poruka ako owner nema dovoljno tokena:
- "Nema dovoljno tokena za spaljivanje"

---

## 3. Testiranje na Ganache mreži

### 3.1. Okruženje
- Ganache (lokalna testna mreža), chainId: 5777
- Remix Desktop (External HTTP Provider: http://127.0.0.1:7545)
- Solidity compiler: 0.8.20, EVM Version: Paris

Napomena: Remix je pokušao “Sourcify verification”, ali to nije moguće na lokalnom chainId 5777 (nije greška ugovora).

### 3.2. Stvaranje tokena (deploy)
Parametar konstruktoru:
- `initialSupply = 100`

Rezultati nakon deploya:
- `totalSupply = 100`
- `balanceOf(owner) = 100`

Deploy transakcija:
- Tx hash: 0xb01f59bc0314106466a5c7ba8bb84b28e8336dc65da0d6f46d5c6611921c3a09

Owner adresa:
- 0xB93708A62157A02AEa089f3052159046A82Dd3f0

### 3.3. Transfer (prijenos tokena)
Primatelj (Account 2):
- 0x783BBfDc659AAaF3D3c5760E14544620407e484C

Stanje prije transfera:
- balance(owner) = 100
- balance(account2) = 0

Izvršena transakcija:
- transfer(account2, 15)
- Tx hash: 0x423f5977f77cf06e9fa4c45bc6f76bdc13c033be8a544d15c2e81002d6b23ee1

Stanje nakon transfera:
- balance(owner) = 85
- balance(account2) = 15
- totalSupply = 100 (ne mijenja se kod transfera)

### 3.4. Mint (povećanje ponude)
Izvršena transakcija:
- mint(account2, 20)
- Tx hash: 0x29a828367ed55445a2372dcda34a2377b5b568706857dbc429ba31d0d79c19bc

Stanje nakon mint-a:
- totalSupply = 120
- balance(owner) = 85
- balance(account2) = 35

### 3.5. Burn (smanjenje ponude)
Izvršena transakcija:
- burn(10)
- Tx hash: 0xf92b5e624514885949be160a3f99910146038974b78c07edabdb836405c18f4b

Stanje nakon burn-a:
- totalSupply = 110
- balance(owner) = 75
- balance(account2) = 35

---

## 4. Bonus – Web3.js sučelje (index.html)
Kao bonus izrađeno je jednostavno web sučelje (`index.html`) koje omogućuje:
- spajanje na Ganache RPC (`http://127.0.0.1:7545`)
- prikaz metapodataka tokena (name/symbol/decimals), `totalSupply` i owner adrese
- `balanceOf` za proizvoljnu adresu
- `transfer`, `mint`, `burn` kroz UI

### Pokretanje bonusa
1. Pokrenuti Ganache (Quickstart Ethereum).
2. Deployati ugovor u Remixu.
3. U `index.html` po potrebi ažurirati:
   - `CONTRACT_ADDRESS` (adresa deployanog ugovora)
4. Otvoriti `index.html`.

---

## 5. Zaključak
Ugovor TomcCoin implementira sve tražene funkcionalnosti token sustava te je ispravno testiran na Ganache mreži, uključujući provjere stanja prije i nakon transakcija.