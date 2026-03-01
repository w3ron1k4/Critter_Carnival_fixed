//
//  ButtonAnimations.swift
//  Critter Carnival
//
//  Created by Weronika on 21/02/2026.
//
import SpriteKit

class ButtonAnimations {
    
    /*func addTwinklingStars(to button: SKSpriteNode) {
        
        for _ in 0..<3 {
            
            let star = SKSpriteNode(imageNamed: "star")
            star.position = CGPoint(
                x: CGFloat.random(in: -button.size.width/2...button.size.width/2),
                y: CGFloat.random(in: -button.size.height/2...button.size.height/2)
            )
            
            star.zPosition = 10   // above button graphics
            star.alpha = 0.0
            
            button.addChild(star)
            
            let fadeIn = SKAction.fadeAlpha(to: 1.0, duration: 0.6)
            let fadeOut = SKAction.fadeAlpha(to: 0.0, duration: 0.6)
            let wait = SKAction.wait(forDuration: Double.random(in: 0.3...1.2))
            
            let sequence = SKAction.sequence([wait, fadeIn, fadeOut])
            let repeatForever = SKAction.repeatForever(sequence)
            
            star.run(repeatForever)
        }
    }*/
    
    func addAnimationCandy(to button: SKSpriteNode) {
            
            let candy = SKSpriteNode(imageNamed: "CandyIconFront")
        candy.position = .zero
            
        candy.zPosition = 6
        candy.alpha = 1.0
            
            
            let randomDuration = Double.random(in: 1.0...1.4)
            
            let rotateRight = SKAction.rotate(byAngle: 0.05, duration: randomDuration)
            rotateRight.timingMode = .easeInEaseOut
            let rotateLeft = rotateRight.reversed()
            rotateLeft.timingMode = .easeInEaseOut
        
        let scaleUp = SKAction.scale(by: 1.02, duration: randomDuration)
        scaleUp.timingMode = .easeInEaseOut
        let scaleDown = SKAction.scale(by: 1.0 / 1.02, duration: randomDuration)
        scaleDown.timingMode = .easeInEaseOut
            
            let sequence = SKAction.group([
                SKAction.sequence([scaleUp, scaleDown]),
                SKAction.sequence([rotateRight, rotateLeft])
                ])
            let repeatForever = SKAction.repeatForever(sequence)
            
            candy.run(repeatForever)
            button.addChild(candy)
        }
    
    func addAnimationCandyBalloon(to button: SKSpriteNode) {
            
        let candyBalloon = SKSpriteNode(imageNamed: "CandyIconBackBack")
        candyBalloon.position = .zero
            
        candyBalloon.zPosition = 2
        candyBalloon.alpha = 1.0
            
        let randomHeight = CGFloat.random(in: 10...20)
        let randomDuration = Double.random(in: 1.5...2.4)
            
        let moveUp = SKAction.moveBy(x: 0, y: randomHeight, duration: randomDuration)
        moveUp.timingMode = .easeInEaseOut
        let moveDown = moveUp.reversed()
            
            let sequence = SKAction.group([
                SKAction.sequence([moveUp, moveDown])
                ])
            let repeatForever = SKAction.repeatForever(sequence)
            
            candyBalloon.run(repeatForever)
            button.addChild(candyBalloon)
        }
    
    
    func addAnimationBalloon(to button: SKSpriteNode) {
            
        let balloon = SKSpriteNode(imageNamed: "DucksIconFront")
        balloon.position = CGPoint(x: 0, y: -button.size.height * 0.49)
            
        balloon.anchorPoint = CGPoint(x: 0.5, y: 0.0)
        balloon.zPosition = 6
        balloon.alpha = 1.0
            
        let randomDuration = Double.random(in: 0.8...1.2)
            let rotateRight = SKAction.rotate(byAngle: 0.02, duration: randomDuration)
            rotateRight.timingMode = .easeInEaseOut
            let rotateLeft = rotateRight.reversed()
            rotateLeft.timingMode = .easeInEaseOut
            let swingSequence = SKAction.sequence([rotateRight, rotateLeft])
            let swingForever = SKAction.repeatForever(swingSequence)
            
            let bounceHeight = CGFloat.random(in: 8...12)
            let bounceDuration = Double.random(in: 1.0...2.0)
            let moveUp = SKAction.moveBy(x: 0, y: bounceHeight, duration: bounceDuration)
            moveUp.timingMode = .easeInEaseOut
            let moveDown = moveUp.reversed()
            let bounceSequence = SKAction.sequence([moveUp, moveDown])
            let bounceForever = SKAction.repeatForever(bounceSequence)
            
            let group = SKAction.group([swingForever, bounceForever])
            balloon.run(group)
            button.addChild(balloon)
        }
    
    func addAnimationDress(to button: SKSpriteNode) {
            
        let dress = SKSpriteNode(imageNamed: "ShopIconFront")
        dress.position = CGPoint(x: 0, y: button.size.height * 0.35)
            
        dress.anchorPoint = CGPoint(x: 0.5, y: 0.8)
        dress.zPosition = 6
        dress.alpha = 1.0
            
        let randomDuration = Double.random(in: 1.0...2.0)
            let rotateRight = SKAction.rotate(byAngle: 0.045, duration: randomDuration)
            rotateRight.timingMode = .easeInEaseOut
            let rotateLeft = rotateRight.reversed()
            rotateLeft.timingMode = .easeInEaseOut
            let swingSequence = SKAction.sequence([rotateRight, rotateLeft])
            let swingForever = SKAction.repeatForever(swingSequence)
            

            
            let group = SKAction.group([swingForever])
            dress.run(group)
            button.addChild(dress)
        }
    
    func addLock(to button: SKSpriteNode, imageName: String, blockerName: String) {

        let lockOverlay = SKSpriteNode(imageNamed: imageName)
        lockOverlay.position = .zero
        lockOverlay.zPosition = 9
        button.addChild(lockOverlay)

        let touchBlocker = SKSpriteNode(color: .clear, size: button.size)
        touchBlocker.position = .zero
        touchBlocker.name = blockerName
        touchBlocker.zPosition = 10
        button.addChild(touchBlocker)
    }
    
    
}


