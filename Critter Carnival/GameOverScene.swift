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
    }

    private func setupBackground() {
        addChild(createBackground(imageName: GameConstants.Images.background))
    }

    private func setupLabels() {
        addChild(createLabel(
            text: "Game Over",
            fontSize: GameConstants.Layout.gameOverFontSize,
            position: CGPoint(x: size.width * 0.5, y: size.height * 0.7)
        ))

        addChild(createLabel(
            text: "Score: \(GameManager.shared.currentScore)",
            fontSize: GameConstants.Layout.scoreFontSize,
            position: CGPoint(x: size.width / 2, y: size.height * 0.55)
        ))
    }

    private func setupButtons() {
        addChild(createLabel(
            text: "Restart",
            fontSize: GameConstants.Layout.scoreFontSize,
            position: CGPoint(x: size.width * 0.5, y: size.height * 0.3),
            name: "restartButton"
        ))

        addChild(createLabel(
            text: "Exit",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width / 2, y: size.height / 2 - GameConstants.Layout.buttonYOffset),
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
