//
//  Course.swift
//  UIKit for iOS 15
//
//  Created by Sai Kambampati on 11/1/21.
//

import Foundation
import UIKit

struct Course {
    var courseTitle: String
    var courseSubtitle: String
    var courseDescription: String
    var courseIcon: UIImage
    var courseBanner: UIImage
    var courseAuthor: [String]? = nil
    var courseGradient: [CGColor]? = nil
    var courseBackground: UIImage? = nil
    var sections: [Section] = []
}

let handbooks = [
    Course(
        courseTitle: "SwiftUI Handbook",
        courseSubtitle: "80 sections - 9 hours",
        courseDescription: "Build an iOS app for iOS 15 with custom layouts, animations and more!",
        courseIcon: UIImage(named: "Logo SwiftUI")!,
        courseBanner: UIImage(named: "Illustration 2")!,
        courseAuthor: ["Stephanie Diep"],
        courseGradient: [
            UIColor(red: 0.387, green: 0.041, blue: 0.55, alpha: 1).cgColor,
            UIColor(red: 0.251, green: 0.555, blue: 0.835, alpha: 1).cgColor
        ],
        sections: sections
    ),
    Course(
        courseTitle: "React Hooks Handbook",
        courseSubtitle: "30 sections - 3 hours",
        courseDescription: "A comprehensive series of tutorials on React Hooks and more!",
        courseIcon: UIImage(named: "Logo React")!,
        courseBanner: UIImage(named: "Illustration 4")!,
        courseAuthor: ["Meng To, Stephanie Diep"],
        courseGradient: [
            UIColor(red: 0.51, green: 0.255, blue: 0.737, alpha: 1).cgColor,
            UIColor(red: 0.883, green: 0.283, blue: 0.523, alpha: 1).cgColor,
            UIColor(red: 0.984, green: 0.647, blue: 0.545, alpha: 1).cgColor
        ],
        sections: sections
    )
]

let courses = [
    Course(
        courseTitle: "SwiftUI Concurrency",
        courseSubtitle: "NEW VIDEO",
        courseDescription: "Build an iOS app for iOS 15 with custom layouts, animations and more!",
        courseIcon: UIImage(named: "Logo SwiftUI")!,
        courseBanner: UIImage(named: "Illustration 4")!,
        courseAuthor: ["Meng To"],
        courseBackground: UIImage(named: "Background 3"),
        sections: sections
    ),
    Course(
        courseTitle: "Flutter for Designers",
        courseSubtitle: "20 sections - 3 hours",
        courseDescription: "Build a Flutter app for iOS and Android with custom layouts, animations and more!",
        courseIcon: UIImage(named: "Logo Flutter")!,
        courseBanner: UIImage(named: "Illustration 1")!,
        courseAuthor: ["Sai Kambampati"],
        courseBackground: UIImage(named: "Background 4"),
        sections: sections
    ),
    Course(
        courseTitle: "React Hooks Advanced",
        courseSubtitle: "20 sections - 3 hours",
        courseDescription: "Build a React app with custom layouts, animations and more!",
        courseIcon: UIImage(named: "Logo React")!,
        courseBanner: UIImage(named: "Illustration 2")!,
        courseAuthor: ["Meng To"],
        courseBackground: UIImage(named: "Background 5"),
        sections: sections
    )
]
