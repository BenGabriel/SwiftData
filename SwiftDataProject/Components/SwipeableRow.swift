//
//  SwipeableRow.swift
//  SwiftDataProject
//
//  Created by Gabriel on 11/04/2026.
//

import SwiftUI

struct SwipeableRow<Content: View>: View {
    let height: CGFloat
    let onDelete: () -> Void
    let content: () -> Content
    
    @State private var offset: CGFloat = 0
    
    init(height: CGFloat = 150, onDelete: @escaping () -> Void, @ViewBuilder content: @escaping () -> Content) {
        self.height = height
        self.onDelete = onDelete
        self.content = content
    }
    
    var body: some View {
        ZStack(alignment: .trailing) {
            
            // Red delete button underneath
            Button(action: onDelete) {
                Image(systemName: "trash.fill")
                    .font(.system(size: 20))
                    .foregroundColor(Color(hex:"#d70000"))
                    .frame(width: 60, height: height)
                    .background(Color(hex:"#ffc0c0"))
                    .cornerRadius(8)
            }
            
            content()
                .frame(maxWidth: .infinity, maxHeight: height)
                .background(.white)
                .cornerRadius(8)
                .shadow(color: .black.opacity(0.15), radius: 3, x: 0, y: 2)
                .offset(x: offset)
                .gesture(
                    DragGesture(minimumDistance: 20, coordinateSpace: .local)
                        .onChanged { v in
                            if v.translation.width < 0 {
                                offset = v.translation.width
                            }
                        }
                        .onEnded { v in
                            withAnimation(.spring()) {
                                offset = v.translation.width < -50 ? -90 : 0
                            }
                        }
                )
        }
        .padding(.horizontal, 2)
        .padding(.vertical, 2)
        .frame(height: height)
    }
}
