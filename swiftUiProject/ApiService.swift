//
//  ApiService.swift
//  Task1
//
//  Created by Noureldeen Osama on 14/06/2026.
//

import Foundation

class ApiService{
    static let shared = ApiService()
    init() {}
    func fetchProducts() -> [Product] {
        return [
            Product(name: "Product 1"),
            Product(name: "Product 2"),
            Product(name: "Product 3")
        ]
    }
}
