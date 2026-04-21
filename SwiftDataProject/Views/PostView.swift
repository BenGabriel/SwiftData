//
//  PostView.swift
//  SwiftDataProject
//
//  Created by Gabriel on 11/04/2026.
//

import SwiftUI
import SwiftData

struct PostView: View {
    @Environment(\.modelContext) private var context
    
    var user: User
    @State private var showAddPost = false
    
    var body: some View {
        ZStack {
            Color.white
                .ignoresSafeArea()
            
            VStack(alignment: .leading) {
                HStack {
                    Text("\(user.name)'s Posts")
                        .font(.system(size: 30, weight: .bold))
                    
                    Spacer()
                    
                    Button {
                        showAddPost = true
                    } label: {
                        ZStack {
                            Circle()
                                .fill(.black)
                                .frame(width: 36, height: 36)
                            
                            Image(systemName: "plus")
                                .foregroundStyle(.white)
                        }
                    }
                }
                
                
                ScrollView(showsIndicators: false) {
                    VStack {
                        if user.posts.isEmpty {
                            Text("No Post")
                        } else {
                            ForEach(user.posts) { post in
                                PostRow(user: user, post: post)
                            }
                        }
                    }
                    .padding(.top)
                }
            }
        }
        .padding(.horizontal)
        .sheet(isPresented: $showAddPost) {
            AddPost(user: user)
        }
    }
}

struct PostRow: View {
    
    @Environment(\.modelContext) private var context
    var user: User
    var post: Post
    
    var body: some View {
        NavigationLink(destination: CommentView(post: post)) {
            SwipeableRow (height: 150) {
                user.posts.removeAll{$0.id == post.id}
                context.delete(post)
                try? context.save()
            } content: {
                HStack (alignment: .top, spacing: 10){
                    Circle()
                        .fill(.black)
                        .frame(width: 14, height: 14)
                        .offset(x: 0, y: 3)
                    
                    VStack (alignment: .leading, spacing: 10){
                        Text(post.title)
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundStyle(Color.black)
                        
                        Text(post.body)
                            .font(.subheadline)
                            .foregroundStyle(Color.black)
                            .multilineTextAlignment(.leading)
                        
                    }
                }
                .padding(.all, 14)
                
            }
            .id(post.id)
        }
    }
}

struct AddPost: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    
    var user: User
    
    @State private var title  = ""
    @State private var desc  = ""
    
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Title", text: $title)
                TextField("Description", text: $desc)
            }
            .navigationTitle("New Post")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let post = Post(title: title, body: desc)
                        post.author = user
                        user.posts.append(post)
                        context.insert(post)
                        try? context.save()
                        dismiss()
                    }
                    .disabled(title.isEmpty || desc.isEmpty)
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}
