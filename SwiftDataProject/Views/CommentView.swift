//
//  CommentView.swift
//  SwiftDataProject
//
//  Created by Gabriel on 11/04/2026.
//

import SwiftUI

struct CommentView: View {
    @Environment(\.modelContext) private var context
    
    var post: Post
    @State private var showAddComment = false
    
    var body: some View {
        ZStack {
            Color.white
                .ignoresSafeArea()
            
            VStack(alignment: .leading) {
                HStack {
                    Text("\(post.title)")
                        .font(.system(size: 30, weight: .bold))
                    
                    Spacer()
                    
                    Button {
                        showAddComment = true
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
                        HStack (alignment: .top, spacing: 10){
                            Circle()
                                .fill(.black)
                                .frame(width: 14, height: 14)
                                .offset(x: 0, y: 3)
                            
                            Text(post.body)
                                .font(.subheadline)
                                .foregroundStyle(Color.black)
                                .multilineTextAlignment(.leading)
                            
                            Spacer()
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.all, 16)
                        .background(.white)
                        .padding(.horizontal, 2)
                        .cornerRadius(8)
                        .shadow(color: .black.opacity(0.15), radius: 3, x: 0, y: 2)
                        
                        if post.comments.isEmpty {
                            Text("No Comment, add Comments")
                                .font(.subheadline)
                                .foregroundStyle(Color(hex: "#aaaaaa"))
                                .padding(.top, 40)
                        } else {
                            ForEach(post.comments) { comment in
                                HStack (alignment: .top, spacing: 10){
                                    Circle()
                                        .fill(.blue)
                                        .frame(width: 12, height: 12)
                                        .offset(x: 0, y: 3)
                                    
                                    Text(comment.body)
                                        .font(.subheadline)
                                        .foregroundStyle(Color.black)
                                        .multilineTextAlignment(.leading)
                                    
                                    Spacer()
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.all, 16)
                                .background(.white)
                                .padding(.leading, 14)
                                .padding(.trailing, 2)
                                .cornerRadius(8)
                                .shadow(color: .black.opacity(0.15), radius: 3, x: 0, y: 2)
                            }
                        }
                    }
                    .padding(.top)
                }
            }
        }
        .padding(.horizontal)
        .sheet(isPresented: $showAddComment) {
            AddComment(post: post)
        }
    }
}


struct AddComment: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    
    var post: Post
    
    @State private var text = ""
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Comment", text: $text)
            }
            .navigationTitle("Add Comment")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let comment = Comment(body: text)
                        comment.posts = post
                        post.comments.append(comment)
                        context.insert(comment)
                        try? context.save()
                        dismiss()
                    }
                    .disabled(text.isEmpty)
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}


#Preview {
    let user = User(email: "alice@email.com", name: "Alice")
    let post = Post(title: "My First Post", body: "This is the body of the post")
    CommentView(post: post )
}
