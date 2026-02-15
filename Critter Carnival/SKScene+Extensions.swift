//
//  SKScene+Extensions.swift
//  Critter Carnival
//
//  Created by GitHub Copilot on 21/12/2025.
//

import SpriteKit

extension SKScene {

    // MARK: - Scene Transitions
    func transitionToScene(_ scene: SKScene, duration: TimeInterval = GameConstants.Game.transitionDuration) {
        scene.scaleMode = scaleMode
        let transition = SKTransition.fade(withDuration: duration)
        view?.presentScene(scene, transition: transition)
    }

    // MARK: - Label Creation
    func createLabel(
        text: String,
        fontSize: CGFloat,
        position: CGPoint,
        name: String? = nil,
        fontName: String = "Rye-Regular",
        fontColor: UIColor = .init(red: 98 / 255, green: 64 / 255, blue: 124 / 255, alpha: 1),
        zPosition: CGFloat = 1,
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
        button.zPosition = 2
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
