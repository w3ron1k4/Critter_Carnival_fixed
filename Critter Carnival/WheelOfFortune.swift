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

    override func didMove(to view: SKView) {
        backgroundColor = .cyan
        
        wheel = SKSpriteNode(imageNamed: "wheelImage") // your wheel asset name
            wheel.position = CGPoint(x: size.width / 2, y: size.height / 2)
            addChild(wheel)
        
        setupGameButtons()
        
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
            print("Player won \(wonCharacter)")
            //i want to add a line here that will add the won prize to the inventory
            self.prizes.remove(at: prizeIndex)
            self.showResultPopup(prize: wonCharacter.id)
            self.isSpinning = false
        }
    }
    
    private func setupGameButtons() {
        addChild(createLabel(
            text: "Wheel of fortune",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width / 2, y: size.height / 2 + 300),
            name: "SpinButton"
        ))
        
        addChild(createLabel(
            text: "Exit",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width / 2, y: size.height / 7 - GameConstants.Layout.buttonYOffset),
            name: "exitButton",
            zPosition: 5
        ))
    }
    
    func showResultPopup(prize: String) {
        
        // Dark overlay background
        let overlay = SKSpriteNode(color: UIColor.black.withAlphaComponent(0.6),
                                   size: size)
        overlay.position = CGPoint(x: size.width / 2, y: size.height / 2)
        overlay.zPosition = 100
        overlay.name = "popupOverlay"
        addChild(overlay)
        
        // Popup frame
        let popup = SKSpriteNode(color: .white,
                                 size: CGSize(width: 300, height: 200))
        popup.position = CGPoint(x: size.width / 2, y: size.height / 2)
        popup.zPosition = 101
        popup.name = "popupWindow"
        popup.setScale(0)
        addChild(popup)
        
        let scaleUp = SKAction.scale(to: 1.0, duration: 0.3)
        scaleUp.timingMode = .easeOut
        popup.run(scaleUp)
        
        // Prize label
        let prizeLabel = SKLabelNode(text: "You won \(prize)!")
        prizeLabel.fontColor = .black
        prizeLabel.fontSize = 24
        prizeLabel.position = CGPoint(x: 0, y: 0)
        prizeLabel.verticalAlignmentMode = .center
        popup.addChild(prizeLabel)
        
        let closeButton = SKLabelNode(text: "OK")
        closeButton.fontColor = .red
        closeButton.fontSize = 20
        closeButton.position = CGPoint(x: 0, y: -60)
        closeButton.name = "closePopup"
        popup.addChild(closeButton)
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)
        let nodesAtPoint = nodes(at: location)

        for node in nodesAtPoint {
            if node.name == "SpinButton" {
                spinWheel()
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
