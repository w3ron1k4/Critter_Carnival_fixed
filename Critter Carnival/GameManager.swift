//
//  GameManager.swift
//  Critter Carnival
//
//  Created by GitHub Copilot on 21/12/2025.
//

import Foundation
import SpriteKit

class GameManager {
    static let shared = GameManager()

    private init() {}
    
    

    // MARK: Character Selection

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

    var currentCharacter: GameCharacter {
        if let selected = selectedCharacter {
            return selected
        } else if let firstUnlocked = firstUnlockedCharacterID() {
            return GameCharacter(imageName: firstUnlocked)
        } else {
            fatalError("No unlocked characters available.")
        }
    }
    
    
    
    private let equippedItemsKey = "equippedItems"

    var equippedItems: Set<String> {
        get {
            let saved = UserDefaults.standard.stringArray(forKey: equippedItemsKey) ?? []
            return Set(saved)
        }
        set {
            UserDefaults.standard.set(Array(newValue), forKey: equippedItemsKey)
        }
    }

    func equipItem(_ itemName: String) {
        var items = equippedItems
        items.insert(itemName)
        equippedItems = items
    }

    func unequipItem(_ itemName: String) {
        var items = equippedItems
        items.remove(itemName)
        equippedItems = items
    }

    func isEquipped(_ itemName: String) -> Bool {
        equippedItems.contains(itemName)
    }


    
    // MARK: Score and Progress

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
        currentScore = 0
    }

    func addToScore(_ points: Int = 7) {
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
        
        if totalPointsEarned > 300 {
            level = 4
        } else if totalPointsEarned > 200 {
            level = 3
        } else if totalPointsEarned > 100 {
            level = 2
        } else {
            level = 1
        }
    }

    func shouldLevelUp() -> Bool {
        return GameConstants.Game.levelUpScores.contains(currentScore)
    }
    //MARK: Music
    
    static func playMusic(named fileName: String, in scene: SKScene) {
            let music = SKAudioNode(fileNamed: fileName)
            music.autoplayLooped = true
            scene.addChild(music)
        }
    
    
    
}

