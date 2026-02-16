//
//  Player.swift
//  Dragons

import Foundation

/// Игрок: положение, инвентарь, оставшиеся шаги
class Player {
    var currentRoom: Room
    var inventory: [Item] = []
    var stepsLeft: Int
    
    init(startRoom: Room, maxSteps: Int) {
        self.currentRoom = startRoom
        self.stepsLeft = maxSteps
    }
    
    /// Перемещение в другую комнату (если есть дверь)
    func move(to direction: Direction) -> Bool {
        guard let nextRoom = currentRoom.doors[direction] else {
            return false
        }
        currentRoom = nextRoom
        stepsLeft -= 1
        return true
    }
    
    /// Подобрать предмет из комнаты
    func takeItem(_ item: Item) -> Bool {
        // Запрещаем поднимать сундук
        guard item.type != .chest else {
            return false
        }
        
        // Ищем предмет в комнате
        guard let index = currentRoom.items.firstIndex(where: { $0.type == item.type }) else {
            return false  // предмета нет в комнате
        }
        
        // Удаляем из комнаты и добавляем в инвентарь
        currentRoom.items.remove(at: index)
        inventory.append(item)
        return true
    }
    
    /// Бросить предмет в текущую комнату
    func dropItem(_ item: Item) -> Bool {
        guard let index = inventory.firstIndex(where: { $0.type == item.type }) else {
            return false
        }
        
        inventory.remove(at: index)
        currentRoom.items.append(item)
        return true
    }
    
    /// Проверка наличия предмета в инвентаре
    func hasItem(type: ItemType) -> Bool {
        return inventory.contains { $0.type == type }
    }
    
    /// Проверить, есть ли сундук в текущей комнате
    func hasChestInRoom() -> Bool {
        return currentRoom.items.contains { $0.type == .chest }
    }
}
