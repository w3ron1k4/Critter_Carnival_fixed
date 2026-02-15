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
    }

    // MARK: - Setup functions

    private func setupBackground() {
        addChild(createBackground(imageName: GameConstants.Images.candyBackground, zPosition: 0))
        addChild(createBackground(imageName: GameConstants.Images.candyBackground1, zPosition: 4))
    }
    
    private func setupPlayer() {
        if let selected = GameManager.shared.selectedCharacter {
            player = selected.makeSprite()
        } else {
            player = SKSpriteNode(imageNamed: "playerCharacter2")
        }

        player.setScale(GameConstants.Physics.playerScale)
        player.position = CGPoint(x: size.width / 2, y: size.height * 0.46)
        player.zPosition = 1
        player.physicsBody = SKPhysicsBody(rectangleOf: player.size)
        player.physicsBody?.affectedByGravity = false
        addChild(player)
    }

    private func setupExitButton() {
        addChild(createLabel(
            text: "Exit",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width / 2, y: size.height / 7 - GameConstants.Layout.buttonYOffset),
            name: "exitButton",
            zPosition: 5
        ))
    }
    
    private func setupStartButton() {
        addChild(createLabel(
            text: "Press to Start The Machine",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width / 2, y: size.height / 5.5 - GameConstants.Layout.buttonYOffset),
            name: "startButton",
            zPosition: 5
        ))
    }

    private func setupRedButton() {
        addChild(createLabel(
            text: "Red",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width * 0.34, y: size.height * 0.23),
            name: "redButton",
            zPosition: 5
        ))
    }

    private func setupGreenButton() {
        addChild(createLabel(
            text: "Green",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width * 0.46, y: size.height * 0.2),
            name: "greenButton",
            zPosition: 5
        ))
    }

    private func setupBlueButton() {
        addChild(createLabel(
            text: "Blue",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(x: size.width * 0.73, y: size.height * 0.22),
            name: "blueButton",
            zPosition: 5
        ))
    }

   private func setupColorPreviewSquare() {
        colorPreviewSquare = SKSpriteNode(color: candyColor, size: CGSize(width: 300, height: 40))
        colorPreviewSquare.position = CGPoint(x: size.width / 2, y: size.height * 0.428)
        colorPreviewSquare.zPosition = 2
        addChild(colorPreviewSquare)
    }
    
    private func startTheMachine() {
        let score = evaluateColorMatch()

        let resultLabel = createLabel(
            text: "\(text) Player scored: \(score)",
            fontSize: GameConstants.Layout.buttonFontSize,
            position: CGPoint(
                x: size.width / 2,
                y: size.height / 3
            ),
            name: "scoreLabel"
        )

        resultLabel.zPosition = 1000
        addChild(resultLabel)

        //show both the images
        
        let wait = SKAction.wait(forDuration: 2.0)
        let fadeOut = SKAction.fadeOut(withDuration: 0.5)
        let remove = SKAction.removeFromParent()
        resultLabel.run(SKAction.sequence([wait, fadeOut, remove]))
        
        run(.sequence([.wait(forDuration: 1), .run { self.transitionToScene(GameOverCCandyScene(size: self.size)) }]))
        
        //after that the points are added to the point pool
        //window saying play again or exit
    }

    // MARK: - Color functions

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
    
    
    

    // MARK: - Touch handling

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        handleTouch(touches) { nodeName in
            switch nodeName {
            case "exitButton":
                self.transitionToScene(MapScene(size: self.size))
            case "redButton":
                self.addRed()
                self.updateCandyColor()
                self.run(self.explosionSound)
            case "greenButton":
                self.addGreen()
                self.updateCandyColor()
                self.run(self.explosionSound)
            case "blueButton":
                self.addBlue()
                self.updateCandyColor()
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
            text = "Better luck next time!"
            points = 25
        } else if maxDifference > 0.3 {
            text = "Not quite!"
            points = 50
        } else if maxDifference > 0.25 {
            text = "Almost there!"
            points = 150
        } else if maxDifference > 0.2 {
            text = "Good job!"
            points = 250
        } else if maxDifference > 0.15 {
            points = 350
        } else if maxDifference > 0.1 {
            points = 400
        } else if maxDifference > 0.05 {
            points = 450
        } else {
            points = 500
        }
        GameManager.shared.addToScore(points)

        return points
    }

    // MARK: - Popup goal image

    func randomGoalColor() -> UIColor {
        goalColors.randomElement()!
    }

    func showGoalColorSquare() {
        goalColor = randomGoalColor()

        let square = SKSpriteNode(
            color: goalColor,
            size: CGSize(width: 120, height: 120)
        )
        square.position = CGPoint(x: size.width / 2, y: size.height / 2)
        square.zPosition = 1000
        addChild(square)

        let wait = SKAction.wait(forDuration: 2.0)
        let remove = SKAction.removeFromParent()
        square.run(SKAction.sequence([wait, remove]))
    }
}
//add a make cotton candy button
//compare mixed color with the goal color and calculate the points
//animation whatever
//frame with the score and pictures comparig the goal and result
//perfect/ close enough/ not good enough
//bungus eats or throws away if not accepted
