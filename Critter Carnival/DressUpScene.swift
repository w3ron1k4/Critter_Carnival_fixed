//
//  DressUpScene.swift
//  Critter Carnival
//
//  Created by Weronika on 24/01/2026.
//

import SpriteKit

class DressUpScene: SKScene {
    
    override func didMove(to view: SKView) {
        backgroundColor = .cyan
        
        setupExitButton()
        setupPlayer()
        setupItems()
    }
    
    
    private var player = SKSpriteNode()
    
    private var equippedShirt: SKSpriteNode?
    private var equippedPants: SKSpriteNode?
    private var equippedHat: SKSpriteNode?
    
    
    private func setupExitButton() {
        addChild(createLabel(
            text: "Exit",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width / 2, y: size.height / 7 - GameConstants.Layout.buttonYOffset),
            name: "exitButton"
        ))
    }
    
    private func setupPlayer() {
        if let selected = GameManager.shared.selectedCharacter {
            player = selected.makeSprite()
        } else {
            player = SKSpriteNode(imageNamed: "playerCharacter2")
        }

        player.setScale(GameConstants.Physics.playerScale)
        player.position = CGPoint(x: size.width / 2, y: size.height / 7)
        player.zPosition = 1
        player.physicsBody = SKPhysicsBody(rectangleOf: player.size)
        player.physicsBody?.affectedByGravity = false
        addChild(player)
    }
    
    func setupItems() {
        let itemImages = ["pants", "shirt", "hat"]
        let itemSize = CGSize(width: 100, height: 100)
        
        // Vertical spacing
        let totalHeight = CGFloat(itemImages.count) * itemSize.height + CGFloat(itemImages.count - 1) * 20
            var startY = size.height / 2 + totalHeight / 2 - itemSize.height / 2
        
        for i in 0..<itemImages.count {
             let texture = SKTexture(imageNamed: itemImages[i])
             let item = SKSpriteNode(texture: texture, size: itemSize)
             
             item.position = CGPoint(x: size.width * 0.75, y: startY)
             item.name = itemImages[i]   // cleaner naming
             addChild(item)
             
            // Move to next vertical position
            startY -= itemSize.height + 20
        }
    }
    
    private func equipItem(named itemName: String) {
        
        // Create sprite from tapped item image
        let clothing = SKSpriteNode(imageNamed: itemName)
        clothing.position = player.position
        clothing.setScale(player.xScale)
        clothing.zPosition = player.zPosition + 1
        
        switch itemName {
            
        case "shirt":
            equippedShirt?.removeFromParent()
            equippedShirt = clothing
            addChild(equippedShirt!)
            
        case "pants":
            equippedPants?.removeFromParent()
            equippedPants = clothing
            addChild(equippedPants!)
            
        case "hat":
            equippedHat?.removeFromParent()
            equippedHat = clothing
            
            // Slight vertical adjustment so hat sits higher
            equippedHat!.position.y += player.size.height * 0.35
            equippedHat!.zPosition = player.zPosition + 2
            
            addChild(equippedHat!)
            
        default:
            break
        }
    }

    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        handleTouch(touches) { nodeName in
            switch nodeName {
            case "exitButton":
                self.transitionToScene(MapScene(size: self.size))
            case "shirt", "pants", "hat":
                if let name = nodeName {
                    self.equipItem(named: name)
                }
            default:
                break
            }
        }
    }
}
