//
//  Section.swift
//  UIKit for iOS 15
//
//  Created by Sai Kambampati on 11/7/21.
//

import Foundation
import UIKit

import UIKit

struct Section {
    var sectionTitle: String
    var sectionSubtitle: String
    var sectionDescription: String
    var sectionIcon: UIImage
    var sectionBanner: UIImage
}

let sections = [
    Section(
        sectionTitle: "Advanced Custom Layout",
        sectionSubtitle: "SwiftUI for iOS 15",
        sectionDescription: "Build an iOS app for iOS 15 with custom layouts.",
        sectionIcon: UIImage(named: "Logo SwiftUI")!,
        sectionBanner: UIImage(named: "Illustration 3")!
    ),
    Section(
        sectionTitle: "Coding the Home View",
        sectionSubtitle: "SwiftUI Concurrency",
        sectionDescription: "Learn about the formatted(date:time:) method and AsyncImage",
        sectionIcon: UIImage(named: "Logo SwiftUI")!,
        sectionBanner: UIImage(named: "Illustration 4")!
    ),
    Section(
        sectionTitle: "Colors and Shadows",
        sectionSubtitle: "Flutter for Designers",
        sectionDescription: "Read about the design guidelines and how you can use color to maximize your best views",
        sectionIcon: UIImage(named: "Logo Flutter")!,
        sectionBanner: UIImage(named: "Illustration 1")!
    )
]
