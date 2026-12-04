//
//  GameOverScene.swift
//  Critter Carnival
//
//  Created by Weronika on 18/11/2025.
//

import Foundation
import SpriteKit

class GameOverScene: SKScene {
    override func didMove(to view: SKView) {
        setupBackground()
        setupLabels()
        setupButtons()
        recordHighScore()
        recordTotalPoints()
        starsFalling()
        
        GameManager.playMusic(
               named: GameConstants.Music.gameOver,
               in: self
        )
    }

    var finalScore: Int = 0
    
    
    private func setupBackground() {
        addChild(createBackground(imageName: GameConstants.Images.background))
    }
    
   

    private func setupLabels() {
        addChild(createLabel(
            text: "Game Over",
            fontSize: GameConstants.Layout.gameOverFontSize,
            position: CGPoint(x: size.width * 0.5, y: size.height * 0.75)
        ))

        addChild(createLabel(
            text: "Score: \(GameManager.shared.currentScore)",
            fontSize: GameConstants.Layout.scoreFontSize,
            position: CGPoint(x: size.width / 2, y: size.height * 0.55)
        ))
    }

    private func starsFalling() {
        let spawn = SKAction.run {
            [weak self] in//don't hold in memory if it's gone
            guard let self = self else { return }
            
            let sprite = SKSpriteNode(imageNamed: "StarsFalling")
            sprite.zPosition = 2
            sprite.position = CGPoint(
                x: size.width / 2,
                y: size.height + sprite.size.height
            )
            
            addChild(sprite)
            
            let fall = SKAction.moveTo(
                y: -sprite.size.height,
                duration: 12
            )
            
            let remove = SKAction.removeFromParent()
            sprite.run(.sequence([fall, remove]))
        }
        
        let wait = SKAction.wait(forDuration: 3.5)
        
        run(.repeat(.sequence([spawn, wait]), count: 2))
    }
    
    
    private func setupButtons() {
        addChild(createLabel(
            text: "Restart",
            fontSize: GameConstants.Layout.scoreFontSize,
            position: CGPoint(x: size.width * 0.5, y: size.height * 0.3),
            name: "restartButton"
        ))

        addChild(createLabel(
            text: "Exit...",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width * GameConstants.Layout.exitButtonPosition.x,
                              y: size.height * GameConstants.Layout.exitButtonPosition.y),
            name: "exitButton"
        ))
    }

    private func recordHighScore() {
        GameManager.shared.updateHighScore()

        addChild(createLabel(
            text: "High Score: \(GameManager.shared.highScore)",
            fontSize: GameConstants.Layout.scoreFontSize,
            position: CGPoint(x: size.width / 2, y: size.height * 0.45)
        ))
    }
    
    private func recordTotalPoints() {
        GameManager.shared.updateTotalPointsEarned()

        addChild(createLabel(
            text: "Total Points: \(GameManager.shared.totalPointsEarned)",
            fontSize: GameConstants.Layout.scoreFontSize,
            position: CGPoint(x: size.width / 2, y: size.height * 0.50)
        ))
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        handleTouch(touches) { nodeName in
            switch nodeName {
            case "restartButton":
                GameManager.shared.resetScore()
                self.transitionToScene(GameScene(size: self.size))
            case "exitButton":
                self.transitionToScene(MapScene(size: self.size))
            default:
                break
            }
        }
    }
}
