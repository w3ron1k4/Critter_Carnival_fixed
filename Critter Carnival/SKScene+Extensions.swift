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
        fontColor: UIColor = .white,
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
