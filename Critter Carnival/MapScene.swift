//
//  MapScene.swift
//  Critter Carnival
//
//  Created by Weronika on 27/11/2025.
//

/*
 Drawing your map (image or colored background)

 Placing buttons (or clickable nodes) on the screen

 Detecting when the user taps one of those buttons

 Deciding which game to start
 
 
 
 
 
 
 
 */
import Foundation
import SpriteKit

class MapScene: SKScene {

    override func didMove(to view: SKView) {
        setupBackground()
        setupTitles()
        setupGameButtons()
    }

    private func setupBackground() {
        addChild(createBackground(imageName: GameConstants.Images.mapBackground))
    }

    private func setupTitles() {
        addChild(createLabel(
            text: "Critter Carnival",
            fontSize: GameConstants.Layout.titleFontSize,
            position: CGPoint(x: size.width / 2, y: size.height / 2 + GameConstants.Layout.titleYOffset)
        ))

        addChild(createLabel(
            text: "by Weronika",
            fontSize: GameConstants.Layout.subtitleFontSize,
            position: CGPoint(x: size.width / 2, y: size.height / 2 + GameConstants.Layout.subtitleYOffset)
        ))
    }

    private func setupGameButtons() {
        addChild(createLabel(
            text: "Shoot the Ducks",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width / 2, y: size.height / 2 - 50),
            name: "playButton"
        ))

        addChild(createLabel(
            text: "Cotton Candy Game",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width / 2, y: size.height / 2 - GameConstants.Layout.buttonYOffset),
            name: "playButton2"
        ))
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        handleTouch(touches) { nodeName in
            switch nodeName {
            case "playButton":
                self.transitionToScene(GameScene(size: self.size))
            case "playButton2":
                self.transitionToScene(GameCCandyScene(size: self.size))
            default:
                break
            }
        }
    }
}
