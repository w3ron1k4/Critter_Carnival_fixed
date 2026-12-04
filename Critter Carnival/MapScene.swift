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
    
    private let startLabel = SKLabelNode(fontNamed: "Rye-Regular")
    private var happyMusic: SKAudioNode?

    
    override func didMove(to view: SKView) {
        setupBackground()
        setupTitles()
        setupGameButtons()
        
        GameManager.playMusic(
               named: GameConstants.Music.mapSound,
               in: self
        )
        
        if let persisted = GameManager.shared.selectedCharacter {
            showCharacter(persisted)
        } else {
            //in case no character was selected in the menu EVER
            showCharacter(GameManager.shared.availableCharacters[0])
        }
    }
    
    private func setupBackground() {
        addChild(createBackground(imageName: GameConstants.Images.mapBackground))
    }
    
    private func setupTitles() {
        addChild(createLabel(
            text: "LEVEL \(GameManager.shared.level)",
            fontSize: GameConstants.Layout.titleFontSize,
            position: CGPoint(x: size.width * 0.3, y: size.height * 0.93)
        ))
        
        addChild(createLabel(
            text: "POINTS: \(GameManager.shared.totalPointsEarned)",
            fontSize: GameConstants.Layout.titleFontSize,
            position: CGPoint(x: size.width * 0.7, y: size.height * 0.93)
        ))
        
        addChild(createImageButton(
            imageName: "PointsBackground",
            position: CGPoint(x: size.width * 0.5, y: size.height * 0.95),
            name: "BackButton")
        )
        
    }
    
    //Button overlay
    func addClickableOverlay(over node: SKSpriteNode, name: String, zPosition: CGFloat = 8) -> SKSpriteNode {
        
        let overlay = SKSpriteNode(color: .clear, size: node.size)
        
        
        overlay.position = .zero
        overlay.zPosition = zPosition
        overlay.name = name
        overlay.isUserInteractionEnabled = false
        
        node.addChild(overlay)
        
        return overlay
    }
    
    
    
    
    
    
    
    private func setupGameButtons() {
        addChild(createImageButton(
            imageName: "DucksIconBack",
            position: CGPoint(x: size.width * 0.35, y: size.height * 0.28),
            name: "DucksButton")
        )
        
        if let ducksButton = self.childNode(withName: "DucksButton") as? SKSpriteNode,
           GameManager.shared.level < 0 {
            
            let lock = ButtonAnimations()
            lock.addLock(to: ducksButton, imageName: "LockIcon", blockerName: "DucksButtonBlocker")
        }
        if let ducksButton = self.childNode(withName: "DucksButton") as? SKSpriteNode {
            let animator = ButtonAnimations()
            animator.addAnimationBalloon(to: ducksButton)
            
            _ = addClickableOverlay(over: ducksButton, name: "DucksButtonOverlay", zPosition: 8)
        }
        
        
        
        
        addChild(createImageButton(
            imageName: "CandyIconBack",
            position: CGPoint(x: size.width * 0.66, y: size.height * 0.4),
            name: "CandyButton")
        )
        
        if let candyButton = self.childNode(withName: "CandyButton") as? SKSpriteNode,
           GameManager.shared.level < 2 {
            
            let lock2 = ButtonAnimations()
            lock2.addLock(to: candyButton, imageName: "LockIcon", blockerName: "CandyButtonBlocker")
        }
        if let candyButton = self.childNode(withName: "CandyButton") as? SKSpriteNode {
            
            let animator2 = ButtonAnimations()
            animator2.addAnimationCandy(to: candyButton)
            let animator3 = ButtonAnimations()
            animator3.addAnimationCandyBalloon(to: candyButton)
            
         _ = addClickableOverlay(over: candyButton, name: "CandyButtonOverlay", zPosition: 8)
       }
        
        
        
        
        /*addChild(createLabel(
            text: "Baloons Game",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width / 2, y: size.height / 2 - 100),
            name: "playButton3"
        ))*/
        
        
        
        
        addChild(createImageButton(
            imageName: "ShopIconBack",
            position: CGPoint(x: size.width * 0.44, y: size.height * 0.61),
            name: "ShopButton")
        )
        
        if let shopButton = self.childNode(withName: "ShopButton") as? SKSpriteNode,
           GameManager.shared.level < 3 {
            
            let lock3 = ButtonAnimations()
            lock3.addLock(to: shopButton, imageName: "LockIcon", blockerName: "ShopButtonBlocker")
        }
        if let shopButton = self.childNode(withName: "ShopButton") as? SKSpriteNode {
            
            let animator4 = ButtonAnimations()
            animator4.addAnimationDress(to: shopButton)
            
            _ = addClickableOverlay(over: shopButton, name: "ShopButtonOverlay", zPosition: 8)
        }
        
        
        
        
        if GameManager.shared.availableCharacters.count < GameManager.shared.level {
            let popup = SKSpriteNode(imageNamed: "LevelUpBackground")
                popup.position = CGPoint(x: size.width / 2, y: size.height / 2)
                popup.zPosition = 45
                popup.name = "rewardPopup"
                addChild(popup)
            
            let music = SKAudioNode(fileNamed: "happyMusic.aiff")//Circus theme.aiff by robcro6010 -- https:/freesound.org/s/342153/ -- License: Creative Commons 0
               music.autoplayLooped = true
               addChild(music)
               happyMusic = music
            
            
            let startButton = createImageButton(
                imageName: "StartButton",
                position: CGPoint(x: size.width / 2, y: size.height * 0.5),
                name: "playButton5"
            )
            startButton.zPosition = 46
            addChild(startButton)
                
            startLabel.text = "CONTINUE"
            startLabel.fontSize = 50
            startLabel.fontColor = mainColor.primaryLabelColor
            startLabel.horizontalAlignmentMode = .center
            startLabel.verticalAlignmentMode = .center
            startLabel.zPosition = 50
            startLabel.position = .zero
                
            startButton.addChild(startLabel)
            
    
            
            let congratsLabel = createLabel2(
                text: "Congratulations!",
                fontSize: 50,
                position: CGPoint(x: 0, y: 190)
            )

            let levelUpLabel = createLabel2(
                text: "Level Up",
                fontSize: 50,
                position: CGPoint(x: 0, y: 120)
            )

            popup.addChild(congratsLabel)
            popup.addChild(levelUpLabel)
        
        }

    }
    
    
    
    
    func showCharacter(_ character: GameCharacter) {
        currentCharacterSprite?.removeFromParent()
        childNode(withName: "characterTapOverlay")?.removeFromParent()
        
        let sprite = character.makeSprite()
        sprite.position = CGPoint(x: size.width / 2, y: size.height * 0.1)
        sprite.setScale(GameConstants.Characters.defaultScale)//sprite.setScale(0.9)
        sprite.zPosition = 21
        
        addChild(sprite)
        currentCharacterSprite = sprite
        currentCharacter = character
        
        let overlay = SKSpriteNode(color: .clear, size: sprite.size)
        overlay.position = sprite.position
        overlay.zPosition = 30
        overlay.name = "characterTapOverlay"
        addChild(overlay)
        
        print("Character displayed: \(character.id)")
    }
    
    func showCharacterMenu() {
        guard !isMenuVisible else { return }
        isMenuVisible = true
        
        let background = SKSpriteNode(imageNamed: "TranslucentBackground")
        background.name = "characterMenu_background"
        background.position = CGPoint(x: size.width / 2, y: size.height / 2)
        background.zPosition = 20
        background.size = self.size
        addChild(background)
        
        let columns = 4
        let rows = 6
        let spacing: CGFloat = 200
        
        let totalWidth = CGFloat(columns - 1) * spacing
        let startX = size.width / 2 - totalWidth / 2
        let startY = size.height / 2 + 500
        
        for (index, character) in GameManager.shared.availableCharacters.enumerated() {
            
            let column = index % columns
            let row = index / columns
            if row >= rows { break }
            
            let container = SKNode()
            container.name = "characterMenu_\(index)"
            container.zPosition = 30
            
            let x = startX + CGFloat(column) * spacing
            let y = startY - CGFloat(row) * spacing
            container.position = CGPoint(x: x, y: y)
            
            let sprite = character.makeSprite()
            sprite.setScale(GameConstants.Characters.minimizedScale)
            sprite.position = .zero
            container.addChild(sprite)
            
            addChild(container)
        }
    }
    
    func removeCharacterMenu() {
        isMenuVisible = false
        
        children
            .filter { $0.name?.starts(with: "characterMenu_") == true }
            .forEach { $0.removeFromParent() }
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)
        
        if isMenuVisible {
            let touchedNodes = nodes(at: location)
            
            for node in touchedNodes {
                var current: SKNode? = node
                
                while let parent = current {
                    if let name = parent.name,
                       name.starts(with: "characterMenu_") {
                        
                        let indexString = name.replacingOccurrences(of: "characterMenu_", with: "")
                        if let index = Int(indexString),
                           GameManager.shared.availableCharacters.indices.contains(index) {
                            
                            let selectedCharacter = GameManager.shared.availableCharacters[index]
                            showCharacter(selectedCharacter)
                            GameManager.shared.setSelectedCharacter(selectedCharacter)
                            removeCharacterMenu()
                        }
                        return
                    }
                    current = parent.parent
                }
            }
            
            return  //when menu is open don't process other buttons
        }
        
        handleTouch(touches) { nodeName in
            switch nodeName {
            case "DucksButtonOverlay":
                if GameManager.shared.level >= 0 {
                    self.transitionToScene(GameScene(size: self.size))
                }
                
            case "CandyButtonOverlay":
                if GameManager.shared.level >= 2 {
                    self.transitionToScene(GameCCandyScene(size: self.size))
                }
                
            case "playButton3":
                self.transitionToScene(GameBaloonsScene(size: self.size))
                
            case "ShopButtonOverlay":
                if GameManager.shared.level >= 3 {
                    self.transitionToScene(DressUpScene(size: self.size))
                }
                
            case "playButton5":
                self.transitionToScene(WheelOfFortune(size: self.size))
                
            case "characterTapOverlay":
                self.showCharacterMenu()
                
            default:
                break
            }
        }
    }
}
