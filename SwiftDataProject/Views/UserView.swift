//
//  UserView.swift
//  SwiftDataProject
//
//  Created by Gabriel on 11/04/2026.
//

import SwiftUI
import SwiftData

struct UserView: View {
    @Query var dataUsers: [User]
    
    @State private var showAddUser = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.white
                    .ignoresSafeArea()
                
                VStack(alignment: .leading) {
                    HStack {
                        Text("Users")
                            .font(.system(size: 30, weight: .bold))
                        
                        Spacer()
                        
                        Button {
                            showAddUser = true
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
                            if dataUsers.isEmpty {
                                Text("No Users")
                            } else {
                                ForEach(dataUsers) { user in
                                    UserRow(user: user)
                                }
                            }
                        }
                        .padding(.top)
                    }
                }
                .padding(.horizontal)
              
            }.sheet(isPresented: $showAddUser) {
                AddUserView()
            }
        }
    }
}

struct UserRow: View {
    @Environment(\.modelContext) private var context
    let user: User

    var body: some View {
        NavigationLink(destination: PostView(user: user)) {
            SwipeableRow(height: 60) {
                context.delete(user)
                try? context.save()
            } content: {
                Text(user.name)
                    .font(.subheadline)
                    .foregroundStyle(Color.black)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 16)
            }
            .id(user.id)
        }
    }
}


struct AddUserView : View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    
    @State private var name  = ""
    @State private var email = ""
    
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Name", text: $name)
                TextField("Email", text: $email)
            }
            .navigationTitle("New Author")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let user = User(email: email, name: name)
                        context.insert(user)
                        try? context.save()
                        dismiss()
                    }
                    .disabled(name.isEmpty || email.isEmpty)
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}


#Preview {
    UserView()
}
