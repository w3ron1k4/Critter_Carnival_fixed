//
//  StartScene.swift
//  Critter Carnival
//
//  Created by Weronika on 16/02/2026.
//

import Foundation
import SpriteKit

class StartScene: SKScene {
    
    private let startLabel = SKLabelNode(fontNamed: "Rye-Regular")
    
    override func didMove(to view: SKView) {
        setupBackground()
        setupGameButtons()
    }
    private func setupBackground() {
        addChild(createBackground(imageName: GameConstants.Images.startBackground))
    }
    
    private func setupGameButtons() {
        
        let startButton = createImageButton(
            imageName: "StartButton",
            position: CGPoint(x: size.width / 2, y: size.height * 0.57),
            name: "startButton"
        )
        
        addChild(startButton)
        
        // Configure label
        startLabel.text = "START"
        startLabel.fontSize = 50
        startLabel.fontColor = mainColor.primaryLabelColor
        startLabel.horizontalAlignmentMode = .center
        startLabel.verticalAlignmentMode = .center
        startLabel.zPosition = 1
        startLabel.position = .zero   //label as a child of the button
        
        startButton.addChild(startLabel)
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        handleTouch(touches) { nodeName in
            switch nodeName {
            case "startButton":
                self.transitionToScene(MapScene(size: self.size))
            default:
                break
            }
        }
    }
}
