//
//  SKScene+Extensions.swift
//  Critter Carnival
//
//  Created by GitHub Copilot on 21/12/2025.
//

import SpriteKit

extension SKScene {

   
    func transitionToScene(_ scene: SKScene, duration: TimeInterval = GameConstants.Game.transitionDuration) {
        scene.scaleMode = scaleMode
        let transition = SKTransition.fade(withDuration: duration)
        view?.presentScene(scene, transition: transition)
    }

    struct mainColor {
        static let primaryLabelColor = UIColor(
            red: 98.0 / 255.0,
            green: 64.0 / 255.0,
            blue: 124.0 / 255.0,
            alpha: 1.0
        )
        
        static let secondaryLabelColor = UIColor(
            red: 244.0 / 255.0,
            green: 195.0 / 255.0,
            blue: 116.0 / 255.0,
            alpha: 1.0
        )
    }
    
    func createLabel(
        text: String,
        fontSize: CGFloat,
        position: CGPoint,
        name: String? = nil,
        fontName: String = "Rye-Regular",
        fontColor: UIColor = mainColor.primaryLabelColor,
        zPosition: CGFloat = 46,
        horizontalAlignment: SKLabelHorizontalAlignmentMode = .center
    ) -> SKLabelNode {
        let label = SKLabelNode(fontNamed: fontName)
        label.text = text
        label.fontSize = fontSize
        label.fontColor = fontColor
        label.position = position
        label.zPosition = zPosition
        label.name = name
        label.horizontalAlignmentMode = horizontalAlignment
        return label
    }
    
    func createLabel2(
        text: String,
        fontSize: CGFloat,
        position: CGPoint,
        name: String? = nil,
        fontName: String = "Rye-Regular",
        fontColor: UIColor = .white,
        zPosition: CGFloat = 46,
        horizontalAlignment: SKLabelHorizontalAlignmentMode = .center
    ) -> SKLabelNode {
        let label = SKLabelNode(fontNamed: fontName)
        label.text = text
        label.fontSize = fontSize
        label.fontColor = fontColor
        label.position = position
        label.zPosition = zPosition
        label.name = name
        label.horizontalAlignmentMode = horizontalAlignment
        return label
    }
    
    func createImageButton(
        imageName: String,
        position: CGPoint,
        name: String,
        scale: CGFloat = 0.9
    ) -> SKSpriteNode {
        let button = SKSpriteNode(imageNamed: imageName)
        button.position = position
        button.name = name
        button.setScale(scale)
        button.zPosition = 4
        button.isUserInteractionEnabled = false   // important in SKScene
        return button
    }
    

    // MARK: - Background Creation
    func createBackground(imageName: String, zPosition: CGFloat = 0) -> SKSpriteNode {
        let background = SKSpriteNode(imageNamed: imageName)
        background.size = size
        background.position = CGPoint(x: size.width / 2, y: size.height / 2)
        background.zPosition = zPosition
        return background
    }

    // MARK: - Safe Touch Handling
    func handleTouch(_ touches: Set<UITouch>, handler: (String?) -> Void) {
        guard let touch = touches.first else { return }
        let nodeITapped = atPoint(touch.location(in: self))
        handler(nodeITapped.name)
    }
}
