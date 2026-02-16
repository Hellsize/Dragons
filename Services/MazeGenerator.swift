//
//  MazeGenerator.swift
//  Dragons

import Foundation

class MazeGenerator {
    
    /// Генерирует связный прямоугольный лабиринт размером rows × cols
    static func generate(rows: Int, cols: Int) -> [Room] {
        // 1. Создаём двумерный массив комнат
        var grid: [[Room]] = []
        
        for i in 0..<rows {
            var row: [Room] = []
            for j in 0..<cols {
                row.append(Room(x: i, y: j))
            }
            grid.append(row)
        }
        
        // 2. Строим связный лабиринт с помощью DFS
        buildMazeWithDFS(grid: grid, rows: rows, cols: cols)
        
        // 3. Добавляем ключ и сундук в случайные комнаты
        placeItems(in: grid.flatMap { $0 })
        
        // 4. Возвращаем плоский список всех комнат
        return grid.flatMap { $0 }
    }
    
    /// Строит идеальный лабиринт (без циклов, все комнаты связаны)
    private static func buildMazeWithDFS(grid: [[Room]], rows: Int, cols: Int) {
        // Стек для DFS (храним координаты)
        var stack: [(x: Int, y: Int)] = []
        
        // Множество посещённых координат в формате "x,y"
        var visited: Set<String> = []
        
        // Начинаем со случайной комнаты
        let startX = Int.random(in: 0..<rows)
        let startY = Int.random(in: 0..<cols)
        
        visited.insert("\(startX),\(startY)")
        stack.append((startX, startY))
        
        // Пока есть комнаты в стеке
        while !stack.isEmpty {
            guard let (currentX, currentY) = stack.last else { break }
            let currentRoom = grid[currentX][currentY]
            
            // Находим всех непосещённых соседей
            let neighbors = getUnvisitedNeighbors(x: currentX, y: currentY, in: grid, rows: rows, cols: cols, visited: visited)
            
            if !neighbors.isEmpty {
                // Выбираем случайного соседа
                let (nx, ny, direction) = neighbors.randomElement()!
                let neighborRoom = grid[nx][ny]
                
                // Прорубаем дверь в обе стороны
                currentRoom.addDoor(to: neighborRoom, direction: direction)
                
                // Помечаем соседа как посещённого и добавляем в стек
                visited.insert("\(nx),\(ny)")
                stack.append((nx, ny))
            } else {
                // Нет непосещённых соседей — возвращаемся назад
                stack.removeLast()
            }
        }
        
        // Проверка: все ли комнаты посетили?
        if visited.count != rows * cols {
            print("Внимание: DFS не посетил все комнаты! Посещено \(visited.count) из \(rows * cols)")
            // На всякий случай добавляем недостающие связи
            fixUnconnectedRooms(grid: grid, rows: rows, cols: cols, visited: visited)
        }
    }
    
    /// Возвращает список непосещённых соседей координат с направлениями
    private static func getUnvisitedNeighbors(x: Int, y: Int, in grid: [[Room]], rows: Int, cols: Int, visited: Set<String>) -> [(Int, Int, Direction)] {
        var neighbors: [(Int, Int, Direction)] = []
        
        // Север (x-1, y)
        if x > 0 {
            let coord = "\(x-1),\(y)"
            if !visited.contains(coord) {
                neighbors.append((x-1, y, .north))
            }
        }
        
        // Юг (x+1, y)
        if x < rows - 1 {
            let coord = "\(x+1),\(y)"
            if !visited.contains(coord) {
                neighbors.append((x+1, y, .south))
            }
        }
        
        // Запад (x, y-1)
        if y > 0 {
            let coord = "\(x),\(y-1)"
            if !visited.contains(coord) {
                neighbors.append((x, y-1, .west))
            }
        }
        
        // Восток (x, y+1)
        if y < cols - 1 {
            let coord = "\(x),\(y+1)"
            if !visited.contains(coord) {
                neighbors.append((x, y+1, .east))
            }
        }
        
        return neighbors
    }
    
    /// Исправляет несвязность, если вдруг остались непосещённые комнаты
    private static func fixUnconnectedRooms(grid: [[Room]], rows: Int, cols: Int, visited: Set<String>) {
        // Проходим по всем комнатам
        for i in 0..<rows {
            for j in 0..<cols {
                let coord = "\(i),\(j)"
                if !visited.contains(coord) {
                    // Нашли непосещённую комнату — связываем с ближайшей посещённой
                    let room = grid[i][j]
                    
                    // Пробуем связать с соседом сверху
                    if i > 0 && visited.contains("\(i-1),\(j)") {
                        room.addDoor(to: grid[i-1][j], direction: .north)
                    }
                    // Или снизу
                    else if i < rows-1 && visited.contains("\(i+1),\(j)") {
                        room.addDoor(to: grid[i+1][j], direction: .south)
                    }
                    // Или слева
                    else if j > 0 && visited.contains("\(i),\(j-1)") {
                        room.addDoor(to: grid[i][j-1], direction: .west)
                    }
                    // Или справа
                    else if j < cols-1 && visited.contains("\(i),\(j+1)") {
                        room.addDoor(to: grid[i][j+1], direction: .east)
                    }
                }
            }
        }
    }
    
    /// Размещает ключ и сундук в случайных комнатах
    private static func placeItems(in rooms: [Room]) {
        guard rooms.count >= 2 else { return }
        
        var availableRooms = rooms
        
        // Кладём ключ в случайную комнату
        let keyRoomIndex = Int.random(in: 0..<availableRooms.count)
        availableRooms[keyRoomIndex].items.append(Item(type: .key))
        
        // Убираем эту комнату из доступных для сундука
        availableRooms.remove(at: keyRoomIndex)
        
        // Кладём сундук в другую случайную комнату
        let chestRoomIndex = Int.random(in: 0..<availableRooms.count)
        availableRooms[chestRoomIndex].items.append(Item(type: .chest))
        
        
    }
}
