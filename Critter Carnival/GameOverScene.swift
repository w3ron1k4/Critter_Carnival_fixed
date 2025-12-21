//
//  GameOverScene.swift
//  Critter Carnival
//
//  Created by Weronika on 18/11/2025.
//

import Foundation
import SpriteKit

class GameOverScene: SKScene {
    override func didMove(to view: SKView) {
        
        let background = SKSpriteNode(imageNamed: "background")
        background.position = CGPoint(x: self.size.width/2, y: self.size.height/2)
        background.zPosition = 0
        self.addChild(background)
        
        let gameOverLabel = SKLabelNode(fontNamed: "Rye-Regular")
        gameOverLabel.text = "Game Over"
        gameOverLabel.fontSize = 100
        gameOverLabel.fontColor = .white
        gameOverLabel.position = CGPoint(x: self.size.width*0.5, y: self.size.height*0.7)
        gameOverLabel.zPosition = 1
        self.addChild(gameOverLabel)
        
        let scoreLabel = SKLabelNode(fontNamed: "Rye-Regular")
        scoreLabel.text = "Score: \(gameScore)"
        scoreLabel.fontSize = 50
        scoreLabel.fontColor = .white
        scoreLabel.position = CGPoint(x: self.size.width/2, y: self.size.height*0.55)
        scoreLabel.zPosition = 1
        self.addChild(scoreLabel)
        
        let exit = SKLabelNode(fontNamed: "Rye-Regular")
        exit.text = "Exit"
        exit.fontSize = 30
        exit.fontColor = .white
        exit.position = CGPoint(x: self.size.width/2, y: self.size.height/2 - 150)
        exit.zPosition = 1
        exit.name = "exitButton"
        self.addChild(exit)
        
        //RECORD HIGHEST SCORE
        let defaults = UserDefaults()
        var highScoreNumber = defaults.integer(forKey: "highScoreSaved")
        
        if gameScore > highScoreNumber {
            highScoreNumber = gameScore
            defaults.set(highScoreNumber, forKey: "highScoreSaved")
        }
        
        let highScoreLabel = SKLabelNode(fontNamed: "Rye-Regular")
        highScoreLabel.text = "High Score: \(highScoreNumber)"
        highScoreLabel.fontSize = 50
        highScoreLabel.fontColor = .white
        highScoreLabel.zPosition = 1
        highScoreLabel.position = CGPoint(x: self.size.width/2, y: self.size.height*0.45)
        
        let restartLabel = SKLabelNode(fontNamed: "Rye-Regular")
        restartLabel.text = "Restart"
        restartLabel.fontSize = 50
        restartLabel.fontColor = .white
        restartLabel.zPosition = 1
        restartLabel.position = CGPoint(x: self.size.width*0.5, y: self.size.height*0.3)
        self.addChild(restartLabel)
        
        
        
        //make play again button work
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
