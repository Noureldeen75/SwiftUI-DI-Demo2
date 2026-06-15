//
//  ProductsUseCase.swift
//  Task1
//
//  Created by Noureldeen Osama on 14/06/2026.
//

import Foundation

protocol ProductsUseCase{
    func execute() -> [Product]
}

class ProductsUseCaseImp: ProductsUseCase{
    private let repository: ProductsRepository
    
    init(repository: ProductsRepository) {
        self.repository = repository
    }

    func execute() -> [Product] {
        return repository.getProducts()
    }
}
