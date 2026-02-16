//
//  ConsoleView.swift
//  Dragons

import Foundation

class ConsoleView {
    
    private let viewModel: GameViewModel
    
    init(viewModel: GameViewModel) {
        self.viewModel = viewModel
    }
    
    /// Запуск основного цикла игры
    func run() {
        print("Find the key and open the chest!")
        print("Commands: N, S, W, E, get [item], drop [item], open")
        print()
        
        // Игровой цикл
        while viewModel.gameState == .playing {
            // Выводим описание комнаты
            print(viewModel.roomDescription)
            
            // Если есть сообщение, выводим его
            if !viewModel.message.isEmpty {
                print("> \(viewModel.message)")
            }
            
            // Запрашиваем команду
            print("\n> ", terminator: "")
            guard let input = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines),
                  !input.isEmpty else {
                continue
            }
            
            // Разбираем команду
            processCommand(input)
        }
        
        // Финальное сообщение
        print("\n" + viewModel.message)
    }
    
    /// Обработка введённой команды
    private func processCommand(_ input: String) {
        let parts = input.split(separator: " ", maxSplits: 1).map(String.init)
        let command = parts.first?.uppercased() ?? ""
        let argument = parts.count > 1 ? parts[1].lowercased() : ""
        
        switch command {
        case "N":
            viewModel.move(direction: .north)
        case "S":
            viewModel.move(direction: .south)
        case "W":
            viewModel.move(direction: .west)
        case "E":
            viewModel.move(direction: .east)
        case "GET":
            guard !argument.isEmpty else {
                print("What do you want to get?")
                return
            }
            viewModel.getItem(itemName: argument)
        case "DROP":
            guard !argument.isEmpty else {
                print("What do you want to drop?")
                return
            }
            viewModel.dropItem(itemName: argument)
        case "OPEN":
            viewModel.openChest()
        default:
            print("Unknown command. Try: N, S, W, E, get [item], drop [item], open")
        }
    }
}
