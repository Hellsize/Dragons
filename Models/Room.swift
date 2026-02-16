//
//  Room.swift
//  Dragons

import Foundation

/// Комната в лабиринте
class Room {
    // Координаты
    let x: Int
    let y: Int
    
    // Предметы в комнате
    var items: [Item] = []
    
    // Двери: направление -> комната, в которую ведёт
    private(set) var doors: [Direction: Room] = [:]
    
    init(x: Int, y: Int) {
        self.x = x
        self.y = y
    }
    
    /// Добавляет двустороннюю связь между комнатами
    func addDoor(to neighbor: Room, direction: Direction) {
        // Прямая дверь
        doors[direction] = neighbor
        
        // Обратная дверь у соседа
        neighbor.doors[direction.opposite()] = self
    }
    
    /// Проверяет, есть ли дверь в указанном направлении
    func hasDoor(in direction: Direction) -> Bool {
        return doors[direction] != nil
    }
    
    /// Возвращает список направлений, в которые есть двери
    var availableDirections: [Direction] {
        return Array(doors.keys)
    }
}
