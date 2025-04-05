//
//  UIButton+ActionClosure.swift
//  OnboardingExample
//
//  Created by Developer on 05.04.2025.
//

import UIKit

typealias EmptyClosureType = () -> Void
typealias BoolClosureType = (Bool) -> Void

private final class ActionClosureWrapper: NSObject {

    let closure: EmptyClosureType?

    init(closure: EmptyClosureType?) {
        self.closure = closure
    }
}

extension UIButton {

    private struct AssociatedKeys {
        static var primaryActionClosure: Int = 0
    }

    var primaryActionClosure: EmptyClosureType? {
        get {
            let wrapper: ActionClosureWrapper? = objc_getAssociatedObject(self, &AssociatedKeys.primaryActionClosure) as? ActionClosureWrapper
            return wrapper?.closure
        }
        set {
            objc_setAssociatedObject(self, &AssociatedKeys.primaryActionClosure, ActionClosureWrapper(closure: newValue), .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
            self.addTarget(self, action: #selector(onPrimaryAction(_:)), for: .primaryActionTriggered)
        }
    }

    @objc private func onPrimaryAction(_ sender: UIButton) {
        primaryActionClosure?()
    }
}

