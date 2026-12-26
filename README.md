# Vote Électronique Décentralisé (Blockchain)

## Description
Application de vote électronique basée sur la blockchain Ethereum. Le système garantit qu'une **adresse wallet (MetaMask) = 1 seul vote**, ce qui empêche le double vote et garantit l'intégrité des résultats.

## Technologies
- **Blockchain / Smart Contract** : Solidity, Remix IDE
- **Wallet / Identité** : MetaMask
- **Front-end** : React, `ethers.js`

## État d'avancement
- [x] Création et test du Smart Contract (`vote.sol`) sur Remix VM
- [x] Blocage automatique du double vote vérifié (`require(!aVote[msg.sender])`)
- [x] Export de l'ABI (`VoteABI.json`) sur GitHub
- [ ] Création de l'interface web (React) — *en cours (binôme)*
- [ ] Intégration Front-end + Smart Contract (`ethers.js` + MetaMask)

## Équipe (Répartition 50/50)
- **Aya** : Smart Contract (`vote.sol`), tests Remix, `VoteABI.json` & intégration `ethers.js`
- **Binôme** : Interface web (React), bouton Connect Wallet, affichage des candidats & CSS
