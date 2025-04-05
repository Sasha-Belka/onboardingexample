//
//  CellModel.swift
//  CuttyAlias
//
//  Created by Developer on 05.02.2024.
//

import Foundation

public protocol CellModel {
    var cellClass: AnyClass { get }
}

public extension CellModel {
    var reuseIdentifier: String { String(describing: cellClass) }
}
