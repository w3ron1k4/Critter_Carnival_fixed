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
        
        let playButton = SKSpriteNode(imageNamed: "playButton")
        playButton.position = CGPoint(x: size.width / 2, y: size.height / 2)
        addChild(playButton)
        
        let background = SKSpriteNode(imageNamed: "mapBackground")
        background.position = CGPoint(x: self.size.width/2, y: self.size.height/2)
        background.zPosition = 0
        self.addChild(background)
        
        let gameName1 = SKLabelNode(fontNamed: "Rye-Regular")
        gameName1.text = "Critter Carnival"
        gameName1.fontSize = 40
        gameName1.fontColor = .white
        gameName1.position = CGPoint(x: self.size.width/2, y: self.size.height/2 + 100)
        gameName1.zPosition = 1
        self.addChild(gameName1)
        
        let gameName2 = SKLabelNode(fontNamed: "Rye-Regular")
        gameName2.text = "by Weronika"
        gameName2.fontSize = 30
        gameName2.fontColor = .white
        gameName2.position = CGPoint(x: self.size.width/2, y: self.size.height/2 + 50)
        gameName2.zPosition = 1
        self.addChild(gameName2)
        
        
        
        let startGame = SKLabelNode(fontNamed: "Rye-Regular")
        startGame.text = "Tap to start"
        startGame.fontSize = 30
        startGame.fontColor = .white
        startGame.position = CGPoint(x: self.size.width/2, y: self.size.height/2 - 50)
        startGame.zPosition = 1
        startGame.name = "playButton"
        self.addChild(startGame)
        
        let startGame2 = SKLabelNode(fontNamed: "Rye-Regular")
        startGame2.text = "Tap to start"
        startGame2.fontSize = 30
        startGame2.fontColor = .white
        startGame2.position = CGPoint(x: self.size.width/2, y: self.size.height/2 - 150)
        startGame2.zPosition = 1
        startGame2.name = "playButton2"
        self.addChild(startGame2)
        
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        
        for touch: AnyObject in touches {
            
            let pointOfTouch = touch.location(in: self)
            //                  where was touched on the screen
            let nodeITapped = atPoint(pointOfTouch)
            //                  what node was pushed
            
            if nodeITapped.name == "playButton" {
                //              if the node is called this
                
                let sceneToMoveTo = GameScene(size: self.size)
                sceneToMoveTo.scaleMode = self.scaleMode
                let myTransition = SKTransition.fade(withDuration: 0.5)
                self.view!.presentScene(sceneToMoveTo, transition: myTransition)
                
                
            }
            if nodeITapped.name == "playButton2" {
                //              if the node is called this
                
                let sceneToMoveTo = GameCCandyScene(size: self.size)
                sceneToMoveTo.scaleMode = self.scaleMode
                let myTransition = SKTransition.fade(withDuration: 0.5)
                self.view!.presentScene(sceneToMoveTo, transition: myTransition)
                
                
            }
            //add other games and their buttons on the map
            
            
        }
        
    }
}
