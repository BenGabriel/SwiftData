//
//  Model.swift
//  SwiftDataProject
//
//  Created by Gabriel on 11/04/2026.
//

import Foundation

struct UserModel: Identifiable {
    var id = UUID()
    var name: String
}

struct PostModel: Identifiable {
    var id = UUID()
    var title: String;
    var description: String
}

