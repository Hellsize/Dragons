//
//  main.swift
//  Dragons
//


import Foundation

func getPositiveInt(prompt: String, defaultValue: Int) -> Int {
    print(prompt, terminator: "")
    guard let input = readLine(), let value = Int(input), value > 0 else {
        print("Invalid input. Using default \(defaultValue).")
        return defaultValue
    }
    return value
}

// Получаем размеры лабиринта
let rows = getPositiveInt(prompt: "Enter number of rows: ", defaultValue: 4)
let cols = getPositiveInt(prompt: "Enter number of columns: ", defaultValue: 4)

// Спрашиваем лимит шагов
print("Enter step limit (or press Enter for default 20): ", terminator: "")
let stepsInput = readLine() ?? ""
let maxSteps = Int(stepsInput) ?? 20

print("\nGenerating maze \(rows)x\(cols) with \(maxSteps) step limit...\n")

// Создаём и запускаем игру
let viewModel = GameViewModel(rows: rows, cols: cols, maxSteps: maxSteps)
let view = ConsoleView(viewModel: viewModel)
view.run()
