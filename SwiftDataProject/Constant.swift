//
//  Constant.swift
//  SwiftDataProject
//
//  Created by Gabriel on 11/04/2026.
//

import Foundation
import SwiftUI



extension Color {
    static let brandPrimary = Color(hex: "#3B32E3")
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 6: // RGB
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}


var PostData:[PostModel] = [
    PostModel(title: "House", description: "Lorem Ipsum is placeholder or 'dummy' text used in printing, typesetting, and web design to demonstrate graphic elements (fonts, layouts) without using meaningful content"),
    PostModel(title: "Car", description: "Lorem Ipsum is placeholder or 'dummy' text used in printing, typesetting, and web design to demonstrate graphic elements (fonts, layouts) without using meaningful content"),
    PostModel(title: "Money", description: "Lorem Ipsum is placeholder or 'dummy' text used in printing, typesetting, and web design to demonstrate graphic elements (fonts, layouts) without using meaningful content"),
    PostModel(title: "Land", description: "Lorem Ipsum is placeholder or 'dummy' text used in printing, typesetting, and web design to demonstrate graphic elements (fonts, layouts) without using meaningful content")
]
