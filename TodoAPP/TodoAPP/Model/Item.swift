//
//  Item.swift
//  TodoAPP
//
//  Created by Santhosh G Patkar on 15/08/25.
//

import Foundation


struct Item: Identifiable, Codable {
    var id: String = UUID().uuidString
    let title: String
    var isCompleted: Bool
}
