//
//  ListViewViewModel.swift
//  TodoAPP
//
//  Created by Santhosh G Patkar on 15/08/25.
//

import Foundation


class ListViewViewModel: ObservableObject {
    @Published  var items: [Item] = [] {
        didSet {
            saveItem()
        }
    }
    private let itemKey = "item_key"
    init() {
        getItems()
    }
    
    func getItems() {
        guard let data = UserDefaults.standard.data(forKey: itemKey),
        let items = try? JSONDecoder().decode([Item].self, from: data) else { return }
        self.items.append(contentsOf: items)
    }
    
    func onDeleteItem(indexSet: IndexSet) {
        items.remove(atOffsets: indexSet)
    }
    
    func onMoveItem(indexSet: IndexSet, index: Int) {
       items.move(fromOffsets: indexSet, toOffset: index)
    }
    
    func onUpdateItem(_ item: Item) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index].isCompleted.toggle()
        }
    }
    
    func saveItem() {
        if let data = try? JSONEncoder().encode(items) {
            UserDefaults.standard.set(data, forKey: itemKey)
        }
    }
}
