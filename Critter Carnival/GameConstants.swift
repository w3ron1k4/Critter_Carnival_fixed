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
        static let titleFontSize: CGFloat = 35
        static let subtitleFontSize: CGFloat = 30
        static let buttonFontSize: CGFloat = 30
        static let gameOverFontSize: CGFloat = 50
        static let scoreFontSize: CGFloat = 40

        static let titleYOffset: CGFloat = 100
        static let subtitleYOffset: CGFloat = 50
        static let buttonYOffset: CGFloat = 150
        
        static let exitButtonPosition = CGPoint(x: 0.73, y: 0.055)
    }
    
    struct Music{
        static let gameOver = "gameOverSound.mp3"
        static let mapSound = "mapSound.flac"
        static let gameSound = "gameSound.wav"
        static let happyMusic = "happyMusic.aiff"
        static let shopSound = "ShopSound.wav"
    }

    struct Physics {
        static let playerScale: CGFloat = 0.9
        static let enemyScale: CGFloat = 1.0
        static let bulletScale: CGFloat = 0.5
    }
    
    struct Characters {
        static let defaultScale: CGFloat = 0.9
        static let minimizedScale: CGFloat = 0.7
       }

    struct Game {
        static let transitionDuration: TimeInterval = 0.5
        static let initialLives = 5
        static let levelUpScores = [10, 25, 50]
        static let levelDurations: [TimeInterval] = [1.2, 1.0, 0.8, 0.5]
        static let enemyMoveDuration: TimeInterval = 3.5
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
        static let startBackground = "StartBackground"
        static let shopBackground = "BackgroundShop"
        static let theWheelBackground = "TheWheelBackground"
    }
}
