//
//  GameScene.swift
//  Critter Carnival
//
//  Created by Weronika S on 30/10/2025.
//

import SpriteKit
import GameplayKit


class GameScene: SKScene, SKPhysicsContactDelegate {

    private let scoreLabel = SKLabelNode(fontNamed: "Rye-Regular")
    private let livesLabel = SKLabelNode(fontNamed: "Rye-Regular")
    private let ammoLabel = SKLabelNode(fontNamed: "Rye-Regular")
    private let exitLabel = SKLabelNode(fontNamed: "Rye-Regular")
    private let tapLabel = SKLabelNode(fontNamed: "Rye-Regular")
    
    private var player = SKSpriteNode()
    private let tapToStartLabel = SKLabelNode(fontNamed: "Rye-Regular")
    private var backgroundNode: SKSpriteNode?

    private var levelNumber = 0
    private var livesNumber = 5
    private var ammoNumber = 20

    private let bulletSound = SKAction.playSoundFileNamed("ToyGunSound.wav", waitForCompletion: false)
    private let explosionSound = SKAction.playSoundFileNamed("PoofSound", waitForCompletion: false)

    private enum GameState {
        case preGame, inGame, postGame
    }
    private var currentGameState = GameState.preGame

    private struct PhysicsCategories {
        static let None: UInt32 = 0
        static let Player: UInt32 = 0b1
        static let Bullet: UInt32 = 0b10
        static let Enemy: UInt32 = 0b100
    }

    private let gameArea: CGRect

    override init(size: CGSize) {
        let maxAspectRatio: CGFloat = 16.0 / 9.0
        let playableWidth = size.height / maxAspectRatio
        let margin = (size.width - playableWidth) / 2
        gameArea = CGRect(x: margin, y: 0, width: playableWidth, height: size.height)
        super.init(size: size)
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    
    
    
    
    override func didMove(to view: SKView) {
        setupScene()
    }

    private func setupScene() {
        GameManager.shared.resetScore()
        physicsWorld.contactDelegate = self

        setupBackground()
        setupPlayer()
        setupLabels()
        setupTapToStartLabel()
        
        GameManager.playMusic(
               named: GameConstants.Music.mapSound,
               in: self
        )
    }

    private func setupBackground() {
        addChild(createBackground(imageName: GameConstants.Images.gameBackground, zPosition: 0))
        addChild(createBackground(imageName: GameConstants.Images.gameBackground1, zPosition: 3))
    }

    private func setupPlayer() {
        player = GameManager.shared.currentCharacter.makeSprite()

        player.setScale(GameConstants.Physics.playerScale)
        player.position = CGPoint(x: size.width / 2, y: size.height * 0.2)
        player.zPosition = 8
        player.physicsBody = SKPhysicsBody(rectangleOf: player.size)
        player.physicsBody?.affectedByGravity = false
        player.physicsBody?.categoryBitMask = PhysicsCategories.Player
        player.physicsBody?.collisionBitMask = PhysicsCategories.None
        player.physicsBody?.contactTestBitMask = PhysicsCategories.Enemy
        addChild(player)
    }

    private func setupLabels() {
        scoreLabel.text = "Score: 0"
        scoreLabel.fontSize = GameConstants.Layout.titleFontSize
        scoreLabel.fontColor = SKScene.mainColor.primaryLabelColor
        scoreLabel.horizontalAlignmentMode = .left
        scoreLabel.position = CGPoint(x: size.width * 0.25, y: size.height * 0.92)
        scoreLabel.zPosition = 15
        addChild(scoreLabel)

        livesLabel.text = "Lives: \(livesNumber)"
        livesLabel.fontSize = GameConstants.Layout.titleFontSize
        livesLabel.fontColor = SKScene.mainColor.primaryLabelColor
        livesLabel.horizontalAlignmentMode = .right
        livesLabel.position = CGPoint(x: size.width * 0.7, y: size.height * 0.92)
        livesLabel.zPosition = 15
        addChild(livesLabel)
        
        ammoLabel.text = "Ammo: \(ammoNumber)"
        ammoLabel.fontSize = GameConstants.Layout.titleFontSize
        ammoLabel.fontColor = SKScene.mainColor.primaryLabelColor
        ammoLabel.horizontalAlignmentMode = .left
        ammoLabel.position = CGPoint(x: size.width * 0.25, y: size.height * 0.9)
        ammoLabel.zPosition = 15
        addChild(ammoLabel)
        
        exitLabel.text = "Exit..."
        exitLabel.fontSize = GameConstants.Layout.buttonFontSize
        exitLabel.fontColor = SKScene.mainColor.primaryLabelColor
        exitLabel.position = CGPoint(x: size.width * GameConstants.Layout.exitButtonPosition.x,
                                     y: size.height * GameConstants.Layout.exitButtonPosition.y)
        exitLabel.name = "exitButton"
        exitLabel.zPosition = 45
        addChild(exitLabel)
    }

    private func setupTapToStartLabel() {
        backgroundNode = SKSpriteNode(imageNamed: "TranslucentBackground")
        backgroundNode!.size = CGSize(width: size.width, height: size.height)
        backgroundNode!.position = CGPoint(x: size.width / 2, y: size.height / 2)
        backgroundNode!.zPosition = 50
        addChild(backgroundNode!)
        
        /*tapToStartLabel.text = "Tap to begin"
        tapToStartLabel.fontSize = GameConstants.Layout.scoreFontSize
        tapToStartLabel.fontColor = SKScene.mainColor.primaryLabelColor
        tapToStartLabel.position = CGPoint(x: size.width / 2, y: size.height / 2)
        tapToStartLabel.zPosition = 21
        addChild(tapToStartLabel)*/
        
        let tapButton = createImageButton(
        imageName: "StartButton",
        position: CGPoint(x: size.width / 2, y: size.height * 0.57),
        name: "tapButton"
        )
        tapButton.zPosition = 52
        addChild(tapButton)
            
        tapLabel.text = "TAP TO BEGIN"
        tapLabel.fontSize = 40
        tapLabel.fontColor = mainColor.primaryLabelColor
        tapLabel.horizontalAlignmentMode = .center
        tapLabel.verticalAlignmentMode = .center
        tapLabel.zPosition = 54
        tapLabel.position = .zero
            
        tapButton.addChild(tapLabel)
    }

    
    
    
    
    private func startGame() {
        currentGameState = .inGame
        //tapToStartLabel.run(SKAction.sequence([.fadeOut(withDuration: 0.5), .removeFromParent()]))
        
        if let tapButton = childNode(withName: "tapButton") {
            tapButton.removeFromParent()
        }
        
        backgroundNode?.removeFromParent()
        backgroundNode = nil
        
        startNewLevel()
    }

    private func startNewLevel() {
        levelNumber += 1
        let levelDuration: TimeInterval = GameConstants.Game.levelDurations[min(levelNumber - 1, GameConstants.Game.levelDurations.count - 1)]

        let spawn = SKAction.run(spawnEnemy)
        let waitToSpawn = SKAction.wait(forDuration: levelDuration)
        let spawnSequence = SKAction.sequence([waitToSpawn, spawn])
        run(.repeatForever(spawnSequence), withKey: "spawningEnemies")
    }

    private func spawnEnemy() {
        let yPositions: [CGFloat] = [
            gameArea.minY + gameArea.height * 0.4,
            gameArea.minY + gameArea.height * 0.5,
            gameArea.minY + gameArea.height * 0.59,
            gameArea.minY + gameArea.height * 0.69
        ]
        
        //Ducks are moving from left to right only
        
        let randomY = yPositions.randomElement()!

        let startPoint = CGPoint(x: -size.width * 0.2, y: randomY)
        let endPoint = CGPoint(x: size.width * 1.2, y: randomY)

        let enemy = SKSpriteNode(imageNamed: GameConstants.Images.enemy)
        enemy.name = "Enemy"
        enemy.setScale(GameConstants.Physics.enemyScale)
        enemy.position = startPoint
        enemy.zPosition = 2
        enemy.physicsBody = SKPhysicsBody(rectangleOf: enemy.size)
        enemy.physicsBody?.affectedByGravity = false
        enemy.physicsBody?.categoryBitMask = PhysicsCategories.Enemy
        enemy.physicsBody?.collisionBitMask = PhysicsCategories.None
        enemy.physicsBody?.contactTestBitMask = PhysicsCategories.Player | PhysicsCategories.Bullet
        addChild(enemy)

        let moveEnemy = SKAction.move(to: endPoint, duration: GameConstants.Game.enemyMoveDuration)
        let deleteEnemy = SKAction.removeFromParent()
        let loseALifeAction = SKAction.run(loseALife)
        enemy.run(.sequence([moveEnemy, deleteEnemy, loseALifeAction]))
    }

    private func loseALife() {
        livesNumber -= 1
        livesLabel.text = "Lives: \(livesNumber)"

        if livesNumber == 0 {
            runGameOver()
        }
    }
    
    private func loseAmmo(){
        ammoNumber -= 1
        ammoLabel.text = "Ammo: \(ammoNumber)"
        
        if ammoNumber == 0 {
               runGameOver()
        }
    }

    private func runGameOver() {
        currentGameState = .postGame
        removeAllActions()
        enumerateChildNodes(withName: "Bullet") { node, _ in
            node.removeAllActions()
        }
        enumerateChildNodes(withName: "Enemy") { node, _ in
            node.removeAllActions()
        }
        run(.sequence([.wait(forDuration: 1), .run { self.transitionToScene(GameOverScene(size: self.size)) }]))
    }

    
    
    // MARK: - touchesBegan
    
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        handleTouch(touches) { nodeName in
            if nodeName == "exitButton" {
                runGameOver()
            }
        }

        if currentGameState == .preGame {//runs on EVERY touch, not the button
            startGame()
        } else if currentGameState == .inGame {
            fireBullet()
            loseAmmo()
        }
    }

    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard currentGameState == .inGame, let touch = touches.first else { return }

        let pointOfTouch = touch.location(in: self)
        let previousPointOfTouch = touch.previousLocation(in: self)
        let amountDragged = pointOfTouch.x - previousPointOfTouch.x

        player.position.x += amountDragged

        // Keep player within game area bounds
        let minX = gameArea.minX + player.size.width * 0.7
        let maxX = gameArea.maxX - player.size.width * 0.7
        player.position.x = max(minX, min(maxX, player.position.x))
    }

    private func fireBullet() {
        let bullet = SKSpriteNode(imageNamed: GameConstants.Images.bullet)
        bullet.name = "Bullet"
        bullet.setScale(GameConstants.Physics.bulletScale)
        bullet.position = player.position
        bullet.physicsBody = SKPhysicsBody(rectangleOf: bullet.size)
        bullet.physicsBody?.affectedByGravity = false
        bullet.physicsBody?.categoryBitMask = PhysicsCategories.Bullet
        bullet.physicsBody?.collisionBitMask = PhysicsCategories.None
        bullet.physicsBody?.contactTestBitMask = PhysicsCategories.Enemy
        bullet.zPosition = 500
        addChild(bullet)

        let moveBullet = SKAction.moveTo(y: size.height + bullet.size.height, duration: GameConstants.Game.bulletMoveDuration)
        bullet.run(.sequence([bulletSound, moveBullet, .removeFromParent()]))
    }

    private func random(min: CGFloat, max: CGFloat) -> CGFloat {
        return CGFloat.random(in: min...max)
    }

    func didBegin(_ contact: SKPhysicsContact) {
        let (body1, body2) = contact.bodyA.categoryBitMask < contact.bodyB.categoryBitMask ? (contact.bodyA, contact.bodyB) : (contact.bodyB, contact.bodyA)

        if body1.categoryBitMask == PhysicsCategories.Bullet && body2.categoryBitMask == PhysicsCategories.Enemy {
            GameManager.shared.addToScore()
            scoreLabel.text = "Score: \(GameManager.shared.currentScore)"
            spawnExplosion(at: body2.node?.position)
            body1.node?.removeFromParent()
            body2.node?.removeFromParent()

            // Check for level progression
            if GameManager.shared.shouldLevelUp() {
                startNewLevel()
            }
        }
    }

    private func spawnExplosion(at position: CGPoint?) {
        guard let position = position else { return }
        let explosion = SKSpriteNode(imageNamed: GameConstants.Images.explosion)
        explosion.position = position
        explosion.zPosition = 100
        explosion.setScale(0)
        addChild(explosion)
        explosion.run(.sequence([explosionSound, .scale(to: 1.2, duration: 0.2), .fadeOut(withDuration: 0.2), .removeFromParent()]))
    }
}
