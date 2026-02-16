//
//  GameState.swift
//  Dragons

import Foundation

/// Состояние игры
enum GameState {
    case playing      // игра продолжается
    case won          // победа (нашли Грааль)
    case lost         // поражение (кончились шаги)
}
