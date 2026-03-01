////
////  GameCCandyScene.swift
////  Critter Carnival
////
////  Created by Weronika on 15/12/2025.


import SpriteKit
import Foundation

class GameCCandyScene: SKScene {

    var redAmount: CGFloat = 0.0
    var greenAmount: CGFloat = 0.0
    var blueAmount: CGFloat = 0.0

    var colorPreviewSquare: SKSpriteNode!
    private let goalLabel = SKLabelNode(fontNamed: "Rye-Regular")
    private let pressLabel = SKLabelNode(fontNamed: "Rye-Regular")

    var candyColor: UIColor {
        UIColor(red: redAmount, green: greenAmount, blue: blueAmount, alpha: 1.0)
    }
    
    var goalColor: UIColor!
    
    let goalColors: [UIColor] = [
        UIColor(red: 0.76, green: 0.88, blue: 0.72, alpha: 1.0),   // yellow rgba(255, 250, 194)
        UIColor(red: 0.97, green: 0.74, blue: 0.83, alpha: 1.0),   // pink rgba(248, 189, 211)
        UIColor(red: 0.816, green: 0.737, blue: 0.863, alpha: 1.0),  //  rgba(208, 188, 220)
        UIColor(red: 0.757, green: 0.910, blue: 0.984, alpha: 1.0),//rgba(193, 232, 251)
        UIColor(red: 0.95, green: 0.38, blue: 0.48, alpha: 1.0),//rgba(242, 97, 122)
        UIColor(red: 0.95, green: 0.57, blue: 0.73, alpha: 1.0),//rgba(242, 144, 185)
        UIColor(red: 0.94, green: 0.40, blue: 0.65, alpha: 1.0),//rgba(239, 103, 166)
        UIColor(red: 0.76, green: 0.88, blue: 0.72, alpha: 1.0),//rgba(194, 224, 183)
        UIColor(red: 0.99, green: 0.76, blue: 0.40, alpha: 1.0),//rgba(253, 193, 102)
        UIColor(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0),
        UIColor(red: 0.61, green: 0.50, blue: 0.73, alpha: 1.0)//rgba(255, 255, 255)
        //rgba(156, 127, 186)
    ]

    private let explosionSound = SKAction.playSoundFileNamed("PoofSound", waitForCompletion: false)
    
    private var player = SKSpriteNode()
    

    override func didMove(to view: SKView) {
        setupBackground()
        setupExitButton()
        setupStartButton()
        setupRedButton()
        setupGreenButton()
        setupBlueButton()
        setupPlayer()
        setupColorPreviewSquare()
        showGoalColorSquare()
        
        GameManager.playMusic(
               named: GameConstants.Music.mapSound,
               in: self
        )
    }

    // MARK: Setup functions

    private func setupBackground() {
        addChild(createBackground(imageName: GameConstants.Images.candyBackground, zPosition: 0))
        addChild(createBackground(imageName: GameConstants.Images.candyBackground1, zPosition: 5))
    }
    
    
    private func setupPlayer() {
        player = GameManager.shared.currentCharacter.makeSprite()

        player.setScale(GameConstants.Physics.playerScale)
        player.position = CGPoint(x: size.width / 2, y: size.height * 0.46)
        player.zPosition = 1
        player.physicsBody = SKPhysicsBody(rectangleOf: player.size)
        player.physicsBody?.affectedByGravity = false
        addChild(player)
    }

    
    private func setupExitButton() {
        addChild(createLabel(
            text: "Exit...",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width * GameConstants.Layout.exitButtonPosition.x,
                              y: size.height * GameConstants.Layout.exitButtonPosition.y),
            name: "exitButton",
            zPosition: 6
        ))
    }
    
    private func setupStartButton() {
        /*addChild(createLabel(
            text: "Press to Start The Machine",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width / 2, y: size.height / 5.5 - GameConstants.Layout.buttonYOffset),
            name: "startButton",
            zPosition: 6
        ))*/
        let pressButton = createImageButton(
        imageName: "StartButton",
        position: CGPoint(x: size.width / 2, y: size.height * 0.1),
        name: "startButton"
        )
        pressButton.zPosition = 6
        addChild(pressButton)
            
        pressLabel.text = "START THE MACHINE"
        pressLabel.fontSize = 30
        pressLabel.fontColor = mainColor.primaryLabelColor
        pressLabel.horizontalAlignmentMode = .center
        pressLabel.verticalAlignmentMode = .center
        pressLabel.zPosition = 6
        pressLabel.position = .zero
            
        pressButton.addChild(pressLabel)
    }
    
    

    private func setupRedButton() {
        addChild(createLabel(
            text: "Red",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width * 0.34, y: size.height * 0.23),
            name: "redButton",
            zPosition: 6
        ))
    }

    private func setupGreenButton() {
        addChild(createLabel(
            text: "Green",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width * 0.46, y: size.height * 0.2),
            name: "greenButton",
            zPosition: 6
        ))
    }

    private func setupBlueButton() {
        addChild(createLabel(
            text: "Blue",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width * 0.73, y: size.height * 0.22),
            name: "blueButton",
            zPosition: 6
        ))
    }

   private func setupColorPreviewSquare() {
        colorPreviewSquare = SKSpriteNode(color: candyColor, size: CGSize(width: 300, height: 40))
        colorPreviewSquare.position = CGPoint(x: size.width / 2, y: size.height * 0.428)
        colorPreviewSquare.zPosition = 4
        addChild(colorPreviewSquare)
    }
    
    
    
    
    
    
    
    
    
    
    
    
    
    private func startTheMachine() {
        let score = evaluateColorMatch()

        
        let square = SKSpriteNode(
            color: candyColor,
            size: CGSize(width: size.width, height: size.height)
        )
        square.position = CGPoint(x: size.width / 2, y: size.height / 2)
        square.zPosition = 19
        addChild(square)
        
        let imageNode = SKSpriteNode(imageNamed: "CandyResultImage")
        imageNode.size = CGSize(width: size.width, height: size.height)
        imageNode.position = CGPoint(x: size.width / 2, y: size.height / 2)
        imageNode.zPosition = 20
        addChild(imageNode)
        
        let resultLabel = createLabel(
               text: "\(text)",
               fontSize: GameConstants.Layout.buttonFontSize,
               position: CGPoint(x: size.width / 2, y: size.height / 3),
               name: "ResultLabel",
               zPosition: 21
           )
           addChild(resultLabel)

        //show the image
        
        let wait = SKAction.wait(forDuration: 2.5)
        let remove = SKAction.removeFromParent()
        let sequence = SKAction.sequence([wait, remove])
        
        square.run(sequence)
        imageNode.run(sequence)
        resultLabel.run(sequence)
        
        run(.sequence([.wait(forDuration: 2), .run { self.transitionToScene(GameOverCCandyScene(size: self.size)) }]))
    }
    
    
    /*     func showGoalColorSquare() {
     goalColor = randomGoalColor()

     let square = SKSpriteNode(
         color: goalColor,
         size: CGSize(width: 900, height: 900)
     )
     square.position = CGPoint(x: size.width / 2, y: size.height / 2)
     square.zPosition = 19
     addChild(square)
     
     let imageNode = SKSpriteNode(imageNamed: "CandyResultImage")
        imageNode.position = CGPoint(x: size.width / 2, y: size.height / 2)
        imageNode.zPosition = 20
        addChild(imageNode)

     let goalLabel = createLabel(
            text: "replicate this cotton candy",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width / 2, y: size.height / 3),
            name: "GoalLabel",
            zPosition: 21
        )
        addChild(goalLabel)
     
     let wait = SKAction.wait(forDuration: 2.0)
     let remove = SKAction.removeFromParent()
     let sequence = SKAction.sequence([wait, remove])
     
     square.run(sequence)
     imageNode.run(sequence)
     goalLabel.run(sequence)
 }
}*/
    
    

    
    private func animateAddColor(from startPosition: CGPoint) {
        
        let animationAddColor = SKSpriteNode(imageNamed: "StarsSmall")
        animationAddColor.position = startPosition
        animationAddColor.zPosition = 100
        animationAddColor.setScale(0.2)
        
        addChild(animationAddColor)
        
        let moveToCenter = SKAction.move(
            to: CGPoint(x: size.width / 2, y: size.height * 0.428),
            duration: 0.25
        )
        
        let scaleUp = SKAction.scale(to: 1.0, duration: 0.4)
        let group = SKAction.group([moveToCenter, scaleUp])
        
        let fadeOut = SKAction.fadeOut(withDuration: 0.2)
        let remove = SKAction.removeFromParent()
        
        let sequence = SKAction.sequence([group, fadeOut, remove])
        
        animationAddColor.run(sequence)
    }


    // MARK: Color functions

    func addRed() {
        redAmount = min(redAmount + 0.1, 1.0)
    }

    func addGreen() {
        greenAmount = min(greenAmount + 0.1, 1.0)
    }

    func addBlue() {
        blueAmount = min(blueAmount + 0.1, 1.0)
    }

    func updateCandyColor() {
        colorPreviewSquare.color = candyColor
    }
    
    
    

    // MARK: Touch handling

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        handleTouch(touches) { nodeName in
            switch nodeName {
            case "exitButton":
                self.transitionToScene(MapScene(size: self.size))
            case "redButton":
                self.addRed()
                self.updateCandyColor()
                if let redButton = childNode(withName: "redButton") {
                    animateAddColor(from: redButton.position)
                }
                self.run(self.explosionSound)
            case "greenButton":
                self.addGreen()
                self.updateCandyColor()
                if let greenButton = childNode(withName: "greenButton") {
                    animateAddColor(from: greenButton.position)
                }
                self.run(self.explosionSound)
            case "blueButton":
                self.addBlue()
                self.updateCandyColor()
                if let blueButton = childNode(withName: "blueButton") {
                    animateAddColor(from: blueButton.position)
                }
                self.run(self.explosionSound)
            case "startButton":
                self.startTheMachine()
            default:
                break
            }
        }
    }
    
    func rgb(from color: UIColor) -> (r: CGFloat, g: CGFloat, b: CGFloat) {
        var r: CGFloat = 0
        var g: CGFloat = 0
        var b: CGFloat = 0
        var a: CGFloat = 0

        color.getRed(&r, green: &g, blue: &b, alpha: &a)
        return (r, g, b)
    }
    
    var text = " "
    
    func evaluateColorMatch() -> Int {
        let candyRGB = rgb(from: candyColor)
        let goalRGB = rgb(from: goalColor)

        let redDiff = abs(candyRGB.r - goalRGB.r)
        let greenDiff = abs(candyRGB.g - goalRGB.g)
        let blueDiff = abs(candyRGB.b - goalRGB.b)

        let maxDifference = max(redDiff, greenDiff, blueDiff)

        var points = 0
        
        if maxDifference > 0.5 {
            text = "Try again!"
            points = 0
        } else if maxDifference > 0.4 {
            text = "60% accurate"
            points = 18
        } else if maxDifference > 0.3 {
            text = "70% accurate"
            points = 35
        } else if maxDifference > 0.25 {
            text = "75% accurate"
            points = 55
        } else if maxDifference > 0.2 {
            text = "80% accurate"
            points = 75
        } else if maxDifference > 0.15 {
            text = "85% accurate"
            points = 95
        } else if maxDifference > 0.1 {
            text = "90% accurate"
            points = 115
        } else if maxDifference > 0.05 {
            text = "95% accurate"
            points = 135
        } else {
            text = "100% accurate"
            points = 150
        }
        GameManager.shared.addToScore(points)

        return points
    }

    // MARK: Popup goal image

    func randomGoalColor() -> UIColor {
        goalColors.randomElement()!
    }

    func showGoalColorSquare() {
        goalColor = randomGoalColor()

        let square = SKSpriteNode(
            color: goalColor,
            size: CGSize(width: size.width, height: size.height)
        )
        square.position = CGPoint(x: size.width / 2, y: size.height / 2)
        square.zPosition = 19
        addChild(square)
        
        let imageNode = SKSpriteNode(imageNamed: "CandyResultImage")
        imageNode.size = CGSize(width: size.width, height: size.height)
        imageNode.position = CGPoint(x: size.width / 2, y: size.height / 2)
        imageNode.zPosition = 20
        addChild(imageNode)

        let goalLabel = createLabel(
               text: "replicate this cotton candy",
               fontSize: GameConstants.Layout.buttonFontSize,
               position: CGPoint(x: size.width / 2, y: size.height / 3),
               name: "GoalLabel",
               zPosition: 21
           )
           addChild(goalLabel)
        
        let wait = SKAction.wait(forDuration: 2.0)
        let remove = SKAction.removeFromParent()
        let sequence = SKAction.sequence([wait, remove])
        
        square.run(sequence)
        imageNode.run(sequence)
        goalLabel.run(sequence)
    }
}
