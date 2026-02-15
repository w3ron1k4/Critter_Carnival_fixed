//
//  MapScene.swift
//  Critter Carnival
//
//  Created by Weronika on 27/11/2025.
//

import Foundation
import SpriteKit

class MapScene: SKScene {

    var currentCharacter: GameCharacter?
    var characterSprite: SKSpriteNode?
    var currentCharacterSprite: SKSpriteNode?
    var isMenuVisible = false
    
    override func didMove(to view: SKView) {
        setupBackground()
        setupTitles()
        setupGameButtons()
        
        // If a character was already selected previously, show it.
        if let persisted = GameManager.shared.selectedCharacter {
            showCharacter(persisted)
        } else {
            // Otherwise show the first available by default.
            showCharacter(GameManager.shared.availableCharacters[0])
        }
    }

    private func setupBackground() {
        addChild(createBackground(imageName: GameConstants.Images.mapBackground))
    }

    private func setupTitles() {
        addChild(createLabel(
            text: "Critter Carnival \(GameManager.shared.level)",
            fontSize: GameConstants.Layout.titleFontSize,
            position: CGPoint(x: size.width / 2, y: size.height / 2 + GameConstants.Layout.titleYOffset)
        ))

        addChild(createLabel(
            text: "Points: \(GameManager.shared.totalPointsEarned)",
            fontSize: GameConstants.Layout.subtitleFontSize,
            position: CGPoint(x: size.width / 2, y: size.height / 2 + GameConstants.Layout.subtitleYOffset)
        ))
    }
    
    private func setupGameButtons() {
        addChild(createImageButton(
            imageName: "DucksIcon",
            position: CGPoint(x: size.width * 0.35, y: size.height * 0.3),
            name: "DucksButton")
        )
        
        if let ducksButton = self.childNode(withName: "DucksButton") as? SKSpriteNode,
               GameManager.shared.level < 0 {
                
                let lockOverlay = SKSpriteNode(imageNamed: "lock_icon")
                lockOverlay.position = .zero
                lockOverlay.zPosition = 5
                ducksButton.addChild(lockOverlay)

                let touchBlocker = SKSpriteNode(color: .clear, size: ducksButton.size)
                touchBlocker.position = .zero
                touchBlocker.name = "DucksButtonBlocked"
                touchBlocker.zPosition = 6
                ducksButton.addChild(touchBlocker)
            }

        addChild(createImageButton(
            imageName: "CandyIcon",
            position: CGPoint(x: size.width * 0.65, y: size.height * 0.4),
            name: "CandyButton")
        )
        
        if let candyButton = self.childNode(withName: "CandyButton") as? SKSpriteNode,
               GameManager.shared.level < 2 {
                
                let lockOverlay = SKSpriteNode(imageNamed: "lock_icon2")
                lockOverlay.position = .zero
                lockOverlay.zPosition = 5
                candyButton.addChild(lockOverlay)

                let touchBlocker = SKSpriteNode(color: .clear, size: candyButton.size)
                touchBlocker.position = .zero
                touchBlocker.name = "CandyButtonBlocked"
                touchBlocker.zPosition = 6
                candyButton.addChild(touchBlocker)
            }
        
        addChild(createLabel(
            text: "Baloons Game",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width / 2, y: size.height / 2 - 100),
            name: "playButton3"
        ))
        
        addChild(createLabel(
            text: "Dress-up Game",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width / 2, y: size.height / 2 - 200),
            name: "playButton4"
        ))
        
        if GameManager.shared.availableCharacters.count < GameManager.shared.level {
            addChild(createLabel(
                text: "Wheel of fortune",
                fontSize: GameConstants.Layout.buttonFontSize,
                position: CGPoint(x: size.width / 2, y: size.height / 2 + 300),
                name: "playButton5"
            ))
        }
    }
    
    /*var availableCharacters: [GameCharacter] = [
        GameCharacter(imageName: "CharacterBunny"),
        GameCharacter(imageName: "CharacterDuck"),
        GameCharacter(imageName: "CharacterSquirrel"),
        GameCharacter(imageName: "CharacterRaccoon")
    ]
    */
    
    func showCharacter(_ character: GameCharacter) {
        currentCharacterSprite?.removeFromParent()

        let sprite = character.makeSprite()
        sprite.position = CGPoint(x: size.width / 2, y: size.height * 0.1)
        sprite.setScale(0.9)
        sprite.zPosition = 8

        addChild(sprite)
        currentCharacterSprite = sprite
        currentCharacter = character
        print("Character displayed: \(character.id)")
    }
    
    func showCharacterMenu() {
        guard !isMenuVisible else { return }
        isMenuVisible = true
    
        let startX = size.width / 2 - 300
        let y = size.height / 2 - 350
    
        for (index, character) in GameManager.shared.availableCharacters.enumerated() {
            let sprite = character.makeSprite()
            sprite.name = "characterMenu_\(index)"
            sprite.position = CGPoint(x: startX + CGFloat(index) * 200, y: y)
            sprite.setScale(0.7)
            sprite.zPosition = 8
    
            addChild(sprite)
        }
    }

    func removeCharacterMenu() {
        isMenuVisible = false

        children
            .filter { $0.name?.starts(with: "characterMenu_") == true }
            .forEach { $0.removeFromParent() }
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        handleTouch(touches) { nodeName in
            switch nodeName {
            case "DucksButton":
                self.transitionToScene(GameScene(size: self.size))
            case "CandyButton":
                self.transitionToScene(GameCCandyScene(size: self.size))
            case "playButton3":
                self.transitionToScene(GameBaloonsScene(size: self.size))
            case "playButton4":
                self.transitionToScene(DressUpScene(size: self.size))
            case "playButton5":
                self.transitionToScene(WheelOfFortune(size: self.size))
            case "character":
                self.showCharacterMenu()
            case let name? where name.starts(with: "characterMenu_"):
                let indexString = name.replacingOccurrences(of: "characterMenu_", with: "")
                if let index = Int(indexString), GameManager.shared.availableCharacters.indices.contains(index) {
                    let selectedCharacter = GameManager.shared.availableCharacters[index]
                    self.showCharacter(selectedCharacter)
                    // FIX: selectedCharacter is read-only; use setter API.
                    GameManager.shared.setSelectedCharacter(selectedCharacter)
                    self.removeCharacterMenu()
                }
            default:
                break
            }
        }
    }
}
