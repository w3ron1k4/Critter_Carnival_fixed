//
//  GameBaloonsScene.swift
//  Critter Carnival
//
//  Created by Weronika on 24/01/2026.
//

import SpriteKit
import GameplayKit

class GameBaloonsScene: SKScene {
    
    override func didMove(to view: SKView) {
        backgroundColor = .cyan
        setupExitButton()
        spawnBalloons()
    }
    
    private func setupExitButton() {
        addChild(createLabel(
            text: "Exit",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width / 2, y: size.height / 7 - GameConstants.Layout.buttonYOffset),
            name: "exitButton"
        ))
    }
    
    func spawnBalloons() {
        let balloonNames = ["balloon1", "balloon2", "balloon3"]
        let positionsX: [CGFloat] = [size.width * 0.2, size.width * 0.5, size.width * 0.8]
        let possibleDurations: [TimeInterval] = [3, 4, 5] // random duration for each balloon
        
        for i in 0..<3 {
            let balloon = SKSpriteNode(imageNamed: balloonNames[i])
            balloon.name = "balloon"
            balloon.position = CGPoint(x: positionsX[i], y: -balloon.size.height/2)
            addChild(balloon)
            
            // Pick a random duration
            let duration = possibleDurations.randomElement()!
            
            // Move to top in the random duration
            let moveUp = SKAction.moveTo(y: size.height + balloon.size.height/2, duration: duration)
            let remove = SKAction.removeFromParent()
            let sequence = SKAction.sequence([moveUp, remove])
            balloon.run(sequence)
        }
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)
        let nodesAtPoint = nodes(at: location)
        
        for node in nodesAtPoint {
            if let nodeName = node.name {
                switch nodeName {
                    
                case "balloon":
                    // Pop the balloon
                    node.removeFromParent()
                    
                case "exitButton":
                    self.transitionToScene(MapScene(size: self.size))
                    
                default:
                    break
                }
            }
        }
    }
}

