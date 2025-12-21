//
//  GameCCandyScene.swift
//  Critter Carnival
//
//  Created by Weronika on 15/12/2025.
//

import Foundation
import SpriteKit

class GameCCandyScene: SKScene {
    override func didMove(to view: SKView){
        
        let background = SKSpriteNode(imageNamed: "CandyFlossGameBackground")
        background.size = self.size
        background.position = CGPoint(x: self.size.width/2, y: self.size.height/2)
        background.zPosition = 0
        self.addChild(background)
        
        let exit = SKLabelNode(fontNamed: "Rye-Regular")
        exit.text = "Exit"
        exit.fontSize = 30
        exit.fontColor = .white
        exit.position = CGPoint(x: self.size.width/2, y: self.size.height/2 - 150)
        exit.zPosition = 1
        exit.name = "exitButton"
        self.addChild(exit)
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        
        for touch: AnyObject in touches {
            
            let pointOfTouch = touch.location(in: self)
            //                  where was touched on the screen
            let nodeITapped = atPoint(pointOfTouch)
            //                  what node was pushed
            
            if nodeITapped.name == "exitButton" {
                //              if the node is called this
                
                let sceneToMoveTo = MapScene(size: self.size)
                sceneToMoveTo.scaleMode = self.scaleMode
                let myTransition = SKTransition.fade(withDuration: 0.5)
                self.view!.presentScene(sceneToMoveTo, transition: myTransition)
                
            }
        }
    }
}
