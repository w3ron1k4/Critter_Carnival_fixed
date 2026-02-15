//
//  GameState.swift
//  Critter Carnival
//
//  Created by Weronika on 04/02/2026.
//
import SpriteKit

class GameState {
    static let shared = GameState()

    private init() {}

    var selectedCharacter: GameCharacter?
}
