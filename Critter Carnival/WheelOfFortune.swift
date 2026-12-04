//
//  WheelOfFortune.swift
//  Critter Carnival
//
//  Created by Weronika on 14/02/2026.
//

import SpriteKit

class WheelOfFortune: SKScene {
    
    var wheel: SKSpriteNode!
    var isSpinning = false
    var prizes: [GameCharacter] = []
    private let startLabel = SKLabelNode(fontNamed: "Rye-Regular")
    private let exitLabel = SKLabelNode(fontNamed: "Rye-Regular")

    override func didMove(to view: SKView) {
        setupBackground()
        setupGameButtons()
        GameManager.playMusic(
               named: GameConstants.Music.happyMusic,
               in: self
        )
        
        wheel = SKSpriteNode(imageNamed: "TheWheel")
        wheel.position = CGPoint(x: size.width / 2, y: size.height / 2)
        wheel.zPosition = 1
        addChild(wheel)
        
    
        
        let allPrizes: [GameCharacter] = [
                   GameCharacter(imageName: "CharacterBunny"),
                   GameCharacter(imageName: "CharacterDuck"),
                   GameCharacter(imageName: "CharacterSquirrel"),
                   GameCharacter(imageName: "CharacterRaccoon")
               ]
               prizes = allPrizes.filter { char in
                   !GameManager.shared.availableCharacters.contains(where: { $0.id == char.id })
               }
    }
    
    private func setupBackground() {
        addChild(createBackground(imageName: GameConstants.Images.theWheelBackground, zPosition: 0))
    }
    
    func spinWheel() {
        if prizes.isEmpty { return }
        if isSpinning { return }
           isSpinning = true
        
        let segments = prizes.count
        let segmentAngle = 2 * CGFloat.pi / CGFloat(segments)
        
        let prizeIndex = Int.random(in: 0..<prizes.count)
        let wonCharacter = prizes[prizeIndex]
        GameManager.shared.addCharacter(wonCharacter)
        
        let fullRotations = 4 * 2 * CGFloat.pi
        let targetAngle = fullRotations - (CGFloat(prizeIndex) * segmentAngle)
        
        let spinAction = SKAction.rotate(toAngle: targetAngle, duration: 4.0, shortestUnitArc: false)
        spinAction.timingMode = .easeOut
        
        wheel.run(spinAction) {
            let characterImage = SKSpriteNode(imageNamed: wonCharacter.id)
            characterImage.position = CGPoint(x: self.size.width / 2, y: self.size.height * 0.65)
                  characterImage.zPosition = 70
                  self.addChild(characterImage)
            
            self.prizes.remove(at: prizeIndex)
            self.showResultPopup(prize: wonCharacter.id)
            self.isSpinning = false
        }
    }
    
    private func setupGameButtons() {
    
        let startButton = createImageButton(
            imageName: "StartButton",
            position: CGPoint(x: size.width / 2, y: size.height * 0.1),
            name: "SpinButton"
        )
        startButton.zPosition = 45
        addChild(startButton)
            
        startLabel.text = "SPIN THE WHEEL!"
        startLabel.fontSize = 35
        startLabel.fontColor = mainColor.primaryLabelColor
        startLabel.horizontalAlignmentMode = .center
        startLabel.verticalAlignmentMode = .center
        startLabel.zPosition = 46
        startLabel.position = .zero
            
        startButton.addChild(startLabel)
        

    }
    
    func showResultPopup(prize: String) {
        
        let imageNode = SKSpriteNode(imageNamed: "LevelUpBackground")
        imageNode.position = CGPoint(x: size.width / 2, y: size.height / 2)
        imageNode.zPosition = 50
        addChild(imageNode)
        
        
        /*addChild(createLabel2(
            text: "Claim the prize",
            fontSize: 35,
            position: CGPoint(x: size.width / 2, y: size.height / 2 - 70),
            name: "exitButton",
            zPosition: 51
        ))*/
        
        let exitButton = createImageButton(
            imageName: "StartButton",
            position: CGPoint(x: size.width / 2, y: size.height * 0.5),
            name: "exitButton"
        )
        exitButton.zPosition = 52
        addChild(exitButton)
            
        exitLabel.text = "CLAIM THE PRIZE!"
        exitLabel.fontSize = 35
        exitLabel.fontColor = mainColor.primaryLabelColor
        exitLabel.horizontalAlignmentMode = .center
        exitLabel.verticalAlignmentMode = .center
        exitLabel.zPosition = 54
        exitLabel.position = .zero
            
        exitButton.addChild(exitLabel)
        
        
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)
        let nodesAtPoint = nodes(at: location)

        for node in nodesAtPoint {
            if node.name == "SpinButton" {
                spinWheel()
                childNode(withName: "SpinButton")?.removeFromParent()
            }
            if node.name == "closePopup" {
                self.childNode(withName: "popupOverlay")?.removeFromParent()
                self.childNode(withName: "popupWindow")?.removeFromParent()
            }
            if node.name == "exitButton" {
                self.transitionToScene(MapScene(size: self.size))
            }
        }
    }
}
