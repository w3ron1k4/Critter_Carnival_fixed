//
//  GameCharacter.swift
//  Critter Carnival
//
//  Created by Weronika on 04/02/2026.
//

import SpriteKit

class GameCharacter {

    // Keep the asset name private to this type
    private let imageName: String
    

    // Public, stable identifier for persistence/selection
    var id: String { return imageName }

    init(imageName: String) {
        self.imageName = imageName
    }

    func makeSprite() -> SKSpriteNode {
        let sprite = SKSpriteNode(imageNamed: imageName)
        sprite.name = "character"

        if sprite.texture == nil {
            print("WARNING: Image '\(imageName)' not found in assets!")
            sprite.color = .red
            sprite.size = CGSize(width: 100, height: 100)
        }

        applyEquippedItems(to: sprite)
        
        addIdleBounce(to: sprite)

        return sprite
    }
    
    private func applyEquippedItems(to sprite: SKSpriteNode) {

        for itemName in GameManager.shared.equippedItems {

            let clothing = SKSpriteNode(imageNamed: itemName)
            clothing.zPosition = 2

            switch itemName {

            case "shirt":
                clothing.position = CGPoint(x: 0, y: 0)

            case "Overalls":
                clothing.position = CGPoint(x: 0, y: 0)

            case "hat":
                clothing.position = CGPoint(x: 0, y: sprite.size.height * 0.35)

            default:
                break
            }

            sprite.addChild(clothing)
        }
    }
    
    func addIdleBounce(to node: SKSpriteNode) {
        
        let randomDuration = Double.random(in: 1.0...1.4)
        let randomHeight = CGFloat.random(in: 3...6)
        
        let moveUp = SKAction.moveBy(x: 0, y: randomHeight, duration: randomDuration)
        moveUp.timingMode = .easeInEaseOut
        let moveDown = moveUp.reversed()
        
        let scaleUp = SKAction.scale(by: 1.02, duration: randomDuration)
        scaleUp.timingMode = .easeInEaseOut
        let scaleDown = SKAction.scale(by: 1.0 / 1.02, duration: randomDuration)
        scaleDown.timingMode = .easeInEaseOut
        
        let rotateRight = SKAction.rotate(byAngle: 0.02, duration: randomDuration)
        rotateRight.timingMode = .easeInEaseOut
        let rotateLeft = rotateRight.reversed()
        rotateLeft.timingMode = .easeInEaseOut
        
        let group = SKAction.group([
            SKAction.sequence([moveUp, moveDown]),
            SKAction.sequence([scaleUp, scaleDown]),
            SKAction.sequence([rotateRight, rotateLeft])
        ])
        
        node.run(SKAction.repeatForever(group), withKey: "idleBounce")
    }
}

