//
//  Direction.swift
//  Dragons

import Foundation

/// Направления движения (стороны света)
enum Direction: String, CaseIterable {
    case north = "N"
    case south = "S"
    case west = "W"
    case east = "E"
    
    /// Возвращает противоположное направление
    func opposite() -> Direction {
        switch self {
        case .north: return .south
        case .south: return .north
        case .west: return .east
        case .east: return .west
        }
    }
}
