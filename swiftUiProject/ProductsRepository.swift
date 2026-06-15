//
//  ProductsRepository.swift
//  Task1
//
//  Created by Noureldeen Osama on 14/06/2026.
//

import Foundation

protocol ProductsRepository{
    func getProducts() -> [Product]
}

class ProductsRepositoryImp: ProductsRepository{
    private let apiService: ApiService
    
    init(apiService: ApiService) {
        self.apiService = apiService
    }

    func getProducts() -> [Product] {
        return apiService.fetchProducts()
    }
}
