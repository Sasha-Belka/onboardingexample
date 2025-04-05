//
//  BaseCollectionViewCell.swift
//  CuttyAlias
//
//  Created by Developer on 05.02.2024.
//

import UIKit

protocol BaseCollectionViewCell: UICollectionViewCell {
    func configure(with model: CellModel)
}

public extension CellModel {
    
    func createCollectionCell(
        collectionView: UICollectionView,
        indexPath: IndexPath
    ) -> UICollectionViewCell {
        
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: reuseIdentifier,
            for: indexPath
        ) as? BaseCollectionViewCell else {
            return UICollectionViewCell()
        }
        
        cell.configure(with: self)
        return cell
    }
}
