//
//  Item.swift
//  Dragons

import Foundation

/// Типы предметов в игре
enum ItemType: String {
    case key = "key"
    case chest = "chest"

}

/// Предмет, который можно поднять, бросить или использовать
struct Item {
    let type: ItemType
    
    // Для удобства вывода
    var name: String {
        return type.rawValue
    }
}
