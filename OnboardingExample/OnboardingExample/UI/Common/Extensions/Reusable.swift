//
//  Reusable.swift
//  OnboardingExample
//
//  Created by Developer on 03.04.2025.
//

import UIKit

protocol NibRepresentable {
    static var identifier: String { get }
}

protocol TableViewCellConfigurable: NibRepresentable {
    func configure(with viewModel: IViewModel?)
}

protocol IViewModel {}

extension UIView: NibRepresentable {
    class var identifier: String {
        return String(describing: self)
    }
}

// swiftlint:disable force_cast
extension UICollectionView {
    func dequeueCell<T: UICollectionViewCell>(_ type: T.Type, indexPath: IndexPath) -> T {
        return self.dequeueReusableCell(
            withReuseIdentifier: type.identifier,
            for: indexPath) as! T
    }

    func registerCell<T: UICollectionViewCell>( _ type: T.Type) {
        self.register(type, forCellWithReuseIdentifier: type.identifier)
    }

    func registerHeader<T: UICollectionReusableView>(_ type: T.Type) {
        self.register(
            type,
            forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader,
            withReuseIdentifier: type.identifier)
    }

    func registerFooter<T: UICollectionReusableView>(_ type: T.Type) {
        self.register(
            type,
            forSupplementaryViewOfKind: UICollectionView.elementKindSectionFooter,
            withReuseIdentifier: type.identifier)
    }
}

extension UITableView {
    func dequeueCell<T: UITableViewCell>(_ type: T.Type, indexPath: IndexPath) -> T {
        return self.dequeueReusableCell(
            withIdentifier: type.identifier,
            for: indexPath) as! T
    }
    
    func dequeueCell<T: TableViewCellConfigurable>(_ type: T.Type, viewModel: IViewModel?, indexPath: IndexPath) -> T {
        let cell: T = dequeueReusableCell(withIdentifier: type.identifier, for: indexPath) as! T
        cell.configure(with: viewModel)
        return cell
    }

    func registerCell<T: UITableViewCell>( _ type: T.Type) {
        self.register(type, forCellReuseIdentifier: type.identifier)
    }

    func registerHeader<T: UITableViewHeaderFooterView>(_ type: T.Type) {
        self.register(
            UITableViewHeaderFooterView.self,
            forHeaderFooterViewReuseIdentifier: type.identifier)
    }
}
// swiftlint:enable force_cast
