//
//  DataModel.swift
//  SwiftDataProject
//
//  Created by Gabriel on 15/04/2026.
//

import Foundation
import SwiftData


@Model
class User {
    @Attribute(.unique) var email: String
    var name: String
    @Relationship(deleteRule: .cascade) var posts: [Post] = []
    
    init(email: String, name: String) {
        self.email = email
        self.name = name
    }
    
}

@Model
class Post {
    var title: String
    var body: String
    var author: User?
    @Relationship(deleteRule: .cascade) var comments:[Comment] = []
    
    init(title: String, body: String) {
        self.title = title
        self.body = body
    }
}

@Model
class Comment {
    var body: String
    var posts: Post?
    
    init(body: String) {
        self.body = body
    }
    
}
