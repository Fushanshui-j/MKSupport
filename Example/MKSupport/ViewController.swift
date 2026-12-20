//
//  ViewController.swift
//  MKSupport
//

import UIKit

class ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
    }
}

func mkExampleRootViewController() -> UIViewController {
    UINavigationController(rootViewController: MKDemoController())
}
