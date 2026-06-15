//
//  SecondViewController.swift
//  Task1
//
//  Created by Noureldeen Osama on 15/06/2026.
//

import UIKit

class SecondViewController: UIViewController {
    
    var viewModel : ProductsViewModel
    init(viewModel : ProductsViewModel){
        self.viewModel = viewModel
        super.init(nibName: "SecondViewController", bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        viewModel.didUpdateProducts = { [weak self] in
            guard let self = self else { return }
            print(self.viewModel.products)
        }
        viewModel.loadProducts()
    }
}
