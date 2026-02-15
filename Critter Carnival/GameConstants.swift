//
//  GameConstants.swift
//  Critter Carnival
//
//  Created by GitHub Copilot on 21/12/2025.
//

import Foundation
import CoreGraphics

struct GameConstants {
    struct Layout {
        static let titleFontSize: CGFloat = 40
        static let subtitleFontSize: CGFloat = 30
        static let buttonFontSize: CGFloat = 30
        static let gameOverFontSize: CGFloat = 100
        static let scoreFontSize: CGFloat = 50
        static let tapToStartFontSize: CGFloat = 100

        static let titleYOffset: CGFloat = 100
        static let subtitleYOffset: CGFloat = 50
        static let buttonYOffset: CGFloat = 150
    }

    struct Physics {
        static let playerScale: CGFloat = 0.8
        static let enemyScale: CGFloat = 1.0
        static let bulletScale: CGFloat = 0.5
    }

    struct Game {
        static let transitionDuration: TimeInterval = 0.5
        static let initialLives = 5
        static let levelUpScores = [10, 25, 50]
        static let levelDurations: [TimeInterval] = [1.2, 1.0, 0.8, 0.5]
        static let enemyMoveDuration: TimeInterval = 4.0
        static let bulletMoveDuration: TimeInterval = 1.0
    }

    struct Audio {
        static let bulletSoundFile = "ToyGunSound.wav"
        static let explosionSoundFile = "PoofSound"
    }

    struct Images {
        //static let player = "playerCharacter2"
        static let enemy = "DuckImage"
        static let bullet = "StarsShooting"
        static let explosion = "explosionPoof"
        static let mapBackground = "BackgroundTest "
        static let gameBackground = "DucksBackgroundBack"
        static let gameBackground1 = "DucksBackgroundFront"
        static let candyBackground = "CandyBackgroundBack"
        static let candyBackground1 = "CandyBackgroundFront"
        static let background = "GameOverBackground"
    }
}
