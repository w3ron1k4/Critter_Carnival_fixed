//
//  GameManager.swift
//  Critter Carnival
//
//  Created by GitHub Copilot on 21/12/2025.
//

import Foundation

class GameManager {
    static let shared = GameManager()

    private init() {}

    // MARK: - Character Selection (persisted and read-only to consumers)

    private let selectedCharacterKey = "selectedCharacterID"

    // Persisted identifier (GameCharacter.id used as ID)
    private var selectedCharacterID: String? {
        get {
            UserDefaults.standard.string(forKey: selectedCharacterKey)
        }
        set {
            if let value = newValue {
                UserDefaults.standard.set(value, forKey: selectedCharacterKey)
            } else {
                UserDefaults.standard.removeObject(forKey: selectedCharacterKey)
            }
        }
    }

    // Public, read-only access to the selected character
    var selectedCharacter: GameCharacter? {
        guard let id = selectedCharacterID else { return nil }
        return GameCharacter(imageName: id)
    }

    // Single setter API to set/replace the selection (call from MapScene)
    func setSelectedCharacter(_ character: GameCharacter) {
        selectedCharacterID = character.id
    }

    // Optional helper to clear the selection (if you ever add a "change character" flow)
    func clearSelectedCharacter() {
        selectedCharacterID = nil
    }

    // MARK: - Score and Progress

    var currentScore = 0

    var highScore: Int {
        get {
            return UserDefaults.standard.integer(forKey: "highScoreSaved")
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "highScoreSaved")
        }
    }
    
    var totalPointsEarned: Int {
        get {
            return UserDefaults.standard.integer(forKey: "totalPointsEarned")
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "totalPointsEarned")
        }
    }
    
    var level: Int {
        get {
            return UserDefaults.standard.integer(forKey: "level")
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "level")
        }
    }
    
    
    
    private let unlockedCharactersKey = "unlockedCharacterIDs"

    private var unlockedCharacterIDs: [String] {
        get {
            // Return saved array, or default characters if nothing is saved yet
            UserDefaults.standard.stringArray(forKey: unlockedCharactersKey) ?? [
                "CharacterBunny"
            ]
        }
        set {
            UserDefaults.standard.set(newValue, forKey: unlockedCharactersKey)
        }
    }
    
    func firstUnlockedCharacterID() -> String? {
        return unlockedCharacterIDs.first
    }
    
    var availableCharacters: [GameCharacter]{ unlockedCharacterIDs.map { GameCharacter(imageName: $0) }}
    
    
    func addCharacter(_ character: GameCharacter) {
        var ids = unlockedCharacterIDs
        if !ids.contains(character.id) {
            ids.append(character.id)
            unlockedCharacterIDs = ids
        }
    }


    
    
    func resetScore() {
        currentScore = 1
    }

    func addToScore(_ points: Int = 1) {
        currentScore += points
    }

    func updateHighScore() {
        if currentScore > highScore {
            highScore = currentScore
        }
    }
    
    
    /*func addCharacter(_ character: GameCharacter) {
        availableCharacters.append(character)
    }*/
    
    func updateTotalPointsEarned() {
        totalPointsEarned += currentScore
        
        if totalPointsEarned > 100 {
            level = 4
        } else if totalPointsEarned > 50 {
            level = 3
        } else if totalPointsEarned > 35 {
            level = 2
        } else {
            level = 1
        }
    }

    func shouldLevelUp() -> Bool {
        return GameConstants.Game.levelUpScores.contains(currentScore)
    }
}
//add more levels
