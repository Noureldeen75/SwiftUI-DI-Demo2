//
//  ProductsViewModel.swift
//  Task1
//
//  Created by Noureldeen Osama on 14/06/2026.
//

import Foundation

class ProductsViewModel{
    private let productsUseCase: ProductsUseCase
    
    var products : [Product] = []
    var didUpdateProducts: (() -> Void)?
    
    init(productsUseCase: ProductsUseCase) {
        self.productsUseCase = productsUseCase
    }
    
    func loadProducts() {
        self.products = productsUseCase.execute()
        self.didUpdateProducts?()
    }
}
