//
//  GameCharacter.swift
//  Critter Carnival
//
//  Created by Weronika on 04/02/2026.
//

import SpriteKit

class GameCharacter {

    // Keep the asset name private to this type
    private let imageName: String
    

    // Public, stable identifier for persistence/selection
    var id: String { return imageName }

    init(imageName: String) {
        self.imageName = imageName
    }

    func makeSprite() -> SKSpriteNode {
        let sprite = SKSpriteNode(imageNamed: imageName)
        sprite.name = "character"
        
        if sprite.texture == nil {
            print("WARNING: Image '\(imageName)' not found in assets!")
            sprite.color = .red
            sprite.size = CGSize(width: 100, height: 100)
        }
        
        return sprite
    }
}

