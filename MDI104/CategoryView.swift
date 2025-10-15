//
//  CategoryView.swift
//  MDI104
//
//  Created by Murillo, Fernanda on 9/9/25.
//

import SwiftUI

struct Specialist: Identifiable {
    var id = UUID()
    var name: String
    let specialty: String
    let salaryRange: String
    let rating: Double
    let image: String
}


struct CategoryView: View {
    
    let specialist: Specialist
    
    var body: some View {
        
        HStack {
            
            Image(systemName: specialist.image)
                .resizable()
                .scaledToFit()
                .frame(width: 40)
                .clipShape(.circle)
                .foregroundStyle(Color.background)
            
            VStack(alignment: .leading) {
                Text(specialist.name)
                    .font(.headline)
                    .foregroundStyle(Color.background)
                
                Text(specialist.specialty)
                    .font(.caption)
                    
                HStack {
                    Text(specialist.salaryRange)
                        .font(.caption)
                        .foregroundStyle(Color.gray)
                        .fontWeight(.bold)
                }
                
            }
            
            Spacer()
            
            VStack (spacing: 5){
                
                HStack {
                    Image(systemName: "star.fill")
                        .foregroundStyle(Color.yellow)
                        .font(.caption)
                    
                    Text(String(specialist.rating))
                        .font(.caption)
                        .fontWeight(.bold)
                }
                
                Button(action: {}) {
                    Text("Book")
                        .foregroundColor(.white)
                        .fontWeight(.bold)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 2)
                        .background(Color.background)
                        .cornerRadius(10)
                }
            }
        }
        .frame(width: .infinity, height: 80)
        .padding(.horizontal, 20)
        .background(Color.white.opacity(0.9))
        
    }
}

#Preview {
    
}
