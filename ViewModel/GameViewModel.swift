//
//  GameViewModel.swift
//  Dragons

import Foundation

class GameViewModel {
    
    // Публикуемые свойства (для View)
    private(set) var roomDescription: String = ""
    private(set) var message: String = ""
    private(set) var gameState: GameState = .playing
    
    // Приватные данные
    private var player: Player
    private var allRooms: [Room]
    
    init(rows: Int, cols: Int, maxSteps: Int) {
        // Генерируем лабиринт
        self.allRooms = MazeGenerator.generate(rows: rows, cols: cols)
        
        // Выбираем стартовую комнату
        let startRoom = allRooms[0]
        self.player = Player(startRoom: startRoom, maxSteps: maxSteps)
        
        // Обновляем описание
        updateRoomDescription()
    }
    
    /// Перемещение в направлении
    func move(direction: Direction) {
        guard gameState == .playing else { return }
        
        if player.move(to: direction) {
            // Успешно переместились
            message = ""
            checkLoss()
            updateRoomDescription()
        } else {
            // Нет двери
            message = "There is no door to the \(direction.rawValue)"
        }
    }
    
    /// Взять предмет
    func getItem(itemName: String) {
        guard gameState == .playing else { return }
        
        // Ищем предмет в комнате
        guard let item = player.currentRoom.items.first(where: { $0.name == itemName }) else {
            message = "There is no \(itemName) here"
            return
        }
        
        // Пытаемся взять предмет
        if player.takeItem(item) {
            message = "You took the \(itemName)"
        } else {
            // Если не получилось — это сундук
            message = "You cannot take the chest! It's too heavy (or locked)."
        }
        
        updateRoomDescription()
    }
    
    /// Бросить предмет
    func dropItem(itemName: String) {
        guard gameState == .playing else { return }
        
        // Ищем предмет в инвентаре
        guard let item = player.inventory.first(where: { $0.name == itemName }) else {
            message = "You don't have \(itemName)"
            return
        }
        
        // Пытаемся бросить предмет
        if player.dropItem(item) {
            message = "You dropped the \(itemName)"
        } else {
            message = "You cannot drop that for some reason."
        }
        
        updateRoomDescription()
    }
    
    /// Открыть сундук
    func openChest() {
        guard gameState == .playing else { return }
        
        // Проверяем, есть ли сундук в комнате
        guard player.hasChestInRoom() else {
            message = "There is no chest here"
            return
        }
        
        // Проверяем, есть ли ключ
        if player.hasItem(type: .key) {
            gameState = .won
            message = "🎉 You opened the chest and found the Holy Grail! YOU WIN! 🎉"
        } else {
            message = "The chest is locked. You need a key."
        }
    }
    
    /// Проверка на поражение (кончились шаги)
    private func checkLoss() {
        if player.stepsLeft <= 0 {
            gameState = .lost
            message = "💀 You starved to death... GAME OVER 💀"
        }
    }
    
    /// Обновление описания текущей комнаты
    private func updateRoomDescription() {
        let room = player.currentRoom
        
        // Формируем список направлений
        let directions = room.availableDirections
            .map { $0.rawValue }
            .sorted()
            .joined(separator: ", ")
        
        // Формируем список предметов (показываем всё, включая сундук)
        let items = room.items
            .map { $0.name }
            .joined(separator: ", ")
        
        let itemsDisplay = items.isEmpty ? "nothing" : items
        
        // Собираем описание
        roomDescription = """
        You are in the room [\(room.x),\(room.y)].
        There are \(room.doors.count) doors: [\(directions)].
        Items in the room: [\(itemsDisplay)]
        Steps left: \(player.stepsLeft)
        """
        
        // Если в комнате есть сундук, добавляем подсказку
        if player.hasChestInRoom() {
            roomDescription += "\n(There's a chest here. You can 'open' it if you have the key.)"
        }
    }
}
