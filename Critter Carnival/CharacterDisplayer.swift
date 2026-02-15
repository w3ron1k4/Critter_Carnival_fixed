//
//  CharacterDisplayer.swift
//  Critter Carnival
//
//  Created by Weronika on 04/02/2026.
//

import SpriteKit

class CharacterDisplayer {

    private var characterSprite: SKSpriteNode?

    func show(
        character: GameCharacter,
        in scene: SKScene,
        position: CGPoint,
        scale: CGFloat = 0.5
    ) {
        characterSprite?.removeFromParent()

        let sprite = character.makeSprite()
        sprite.position = position
        sprite.setScale(scale)

        scene.addChild(sprite)
        characterSprite = sprite
    }
}
