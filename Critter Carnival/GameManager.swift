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

    var currentScore = 0

    var highScore: Int {
        get {
            return UserDefaults.standard.integer(forKey: "highScoreSaved")
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "highScoreSaved")
        }
    }

    func resetScore() {
        currentScore = 0
    }

    func addToScore(_ points: Int = 1) {
        currentScore += points
    }

    func updateHighScore() {
        if currentScore > highScore {
            highScore = currentScore
        }
    }

    func shouldLevelUp() -> Bool {
        return GameConstants.Game.levelUpScores.contains(currentScore)
    }
}
