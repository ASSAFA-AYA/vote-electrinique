// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Vote {
    // Structure d'un candidat
    struct Candidat {
        uint id;
        string nom;
        uint nbVotes;
    }

    // Liste des candidats
    Candidat[] public candidats;

    // Empêche le double vote : une adresse (wallet) = un seul vote
    mapping(address => bool) public aVote;

    // Constructeur : on initialise les candidats au déploiement
    constructor(string[] memory _nomsCandidats) {
        for (uint i = 0; i < _nomsCandidats.length; i++) {
            candidats.push(Candidat({
                id: i,
                nom: _nomsCandidats[i],
                nbVotes: 0
            }));
        }
    }

    // Fonction pour voter
    function voter(uint _candidatId) public {
        // 1. Vérifier que l'électeur n'a pas déjà voté
        require(!aVote[msg.sender], "Vous avez deja vote !");
        // 2. Vérifier que le candidat existe
        require(_candidatId < candidats.length, "Candidat invalide.");

        // 3. Enregistrer que cette adresse a voté
        aVote[msg.sender] = true;
        // 4. Ajouter 1 vote au candidat choisi
        candidats[_candidatId].nbVotes++;
    }

    // Fonction pour récupérer tous les candidats et leurs votes
    function getCandidats() public view returns (Candidat[] memory) {
        return candidats;
    }
}