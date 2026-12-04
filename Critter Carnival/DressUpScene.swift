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
        
        setupBackground()
        setupExitButton()
        GameManager.playMusic(
               named: GameConstants.Music.shopSound,
               in: self
        )
        setupPlayer()
        setupItems()
    }
    
    
    private var player = SKSpriteNode()
    
    private var equippedShirt: SKSpriteNode?
    private var equippedPants: SKSpriteNode?
    private var equippedHat: SKSpriteNode?
    
    
    private func setupExitButton() {
        addChild(createLabel(
            text: "Exit...",
            fontSize: GameConstants.Layout.buttonFontSize,
            position:CGPoint(x: size.width * GameConstants.Layout.exitButtonPosition.x,
                             y: size.height * GameConstants.Layout.exitButtonPosition.y),
            name: "exitButton"
        ))
    }
    
    private func setupBackground() {
        addChild(createBackground(imageName: GameConstants.Images.shopBackground))
    }
    
    private func setupPlayer() {
        player = GameManager.shared.currentCharacter.makeSprite()

        player.setScale(GameConstants.Physics.playerScale)
        player.position = CGPoint(x: size.width / 2, y: size.height * 0.78)
        player.zPosition = 1
        player.physicsBody = SKPhysicsBody(rectangleOf: player.size)
        player.physicsBody?.affectedByGravity = false
        addChild(player)
    }
    
    func setupItems() {
        
        let itemImages = [
            "Overalls", "shirt", "hat",
            "item4", "item5",
            "item6", "item7", "item8",
            "item9", "item10",
            "item11", "item12", "item13",
            "item14", "item15",
            "item16", "item17", "item18",
            "item19", "item20",
            "item21", "item22", "item23",
            "item24", "item25"
        ]
        
        let columns = 4
        let rows = 5
        
        let itemSize = CGSize(width: 230, height: 230)
        let spacing: CGFloat = 0
        
        let totalWidth = CGFloat(columns) * itemSize.width + CGFloat(columns - 1) * spacing
        let totalHeight = CGFloat(rows) * itemSize.height + CGFloat(rows - 1) * spacing
        
        let startX = size.width / 2 - totalWidth / 2 + itemSize.width / 2
        let startY = size.height * 0.4 + totalHeight / 2 - itemSize.height / 2
        
        for index in 0..<min(itemImages.count, columns * rows) {
            
            let row = index / columns
            let column = index % columns
            
            let texture = SKTexture(imageNamed: itemImages[index])
            let item = SKSpriteNode(texture: texture, size: itemSize)
            
            let x = startX + CGFloat(column) * (itemSize.width + spacing)
            let y = startY - CGFloat(row) * (itemSize.height + spacing)
            
            item.position = CGPoint(x: x, y: y)
            item.setScale(1)
            item.zPosition = 2
            item.name = itemImages[index]
            
            addChild(item)
        }
    }

  /*  private func rebuildCharacterAppearance() {

        // Remove all clothing children
        player.removeAllChildren()

        for itemName in GameManager.shared.equippedItems {

            let clothing = SKSpriteNode(imageNamed: itemName)
            clothing.setScale(1.0)
            clothing.zPosition = 1

            switch itemName {

            case "shirt":
                clothing.position = CGPoint(x: 0, y: 0)

            case "Overalls":
                clothing.position = CGPoint(x: 0, y: -player.size.height * 0.18)

            case "hat":
                clothing.position = CGPoint(x: 0, y: player.size.height * 0.35)

            default:
                break
            }

            player.addChild(clothing)
        }
    }*/
    
    private func equipItem(named itemName: String) {

        if GameManager.shared.isEquipped(itemName) {
            GameManager.shared.unequipItem(itemName)
        } else {
            GameManager.shared.equipItem(itemName)
        }

        player.removeFromParent()

            player = GameManager.shared.currentCharacter.makeSprite()
            player.setScale(GameConstants.Physics.playerScale)
            player.position = CGPoint(x: size.width / 2, y: size.height * 0.78)
            player.zPosition = 1
            player.physicsBody = SKPhysicsBody(rectangleOf: player.size)
            player.physicsBody?.affectedByGravity = false

            addChild(player)
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        handleTouch(touches) { nodeName in
            switch nodeName {
            case "exitButton":
                self.transitionToScene(MapScene(size: self.size))
            case "Overalls", "pants", "hat":
                if let name = nodeName {
                    self.equipItem(named: name)
                }
            default:
                break
            }
        }
    }
}
