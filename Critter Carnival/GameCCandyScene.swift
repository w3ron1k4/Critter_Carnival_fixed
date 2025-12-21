//
//  GameCCandyScene.swift
//  Critter Carnival
//
//  Created by Weronika on 15/12/2025.
//

import Foundation
import SpriteKit

class GameCCandyScene: SKScene {
    override func didMove(to view: SKView) {
        setupBackground()
        setupExitButton()
    }

    private func setupBackground() {
        addChild(createBackground(imageName: GameConstants.Images.candyBackground))
    }

    private func setupExitButton() {
        addChild(createLabel(
            text: "Exit",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width / 2, y: size.height / 2 - GameConstants.Layout.buttonYOffset),
            name: "exitButton"
        ))
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        handleTouch(touches) { nodeName in
            if nodeName == "exitButton" {
                self.transitionToScene(MapScene(size: self.size))
            }
        }
    }
}
