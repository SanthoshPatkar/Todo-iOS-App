//
//  ListItemView.swift
//  TodoAPP
//
//  Created by Santhosh G Patkar on 15/08/25.
//

import SwiftUI

struct ListItemView: View {
    let item: Item
    var body: some View {
        HStack {
            Image(systemName: item.isCompleted ? "checkmark.circle" : "circle")
                .foregroundStyle(item.isCompleted ? Color.green : Color.red)
            Text(item.title)
            Spacer()
        }
        .font(.title3)
    }
}

#Preview {
    let item = Item(title: "this is first text ", isCompleted: true)
    ListItemView(item: item)
}
