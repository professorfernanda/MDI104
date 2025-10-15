//
//  ContentView.swift
//  MDI104
//
//  Created by Murillo, Fernanda on 9/9/25.
//

import SwiftUI

struct ContentView: View {
    
    let specialists: [Specialist] = [
        Specialist(name: "Fernanda Murillo", specialty: "Lashes", salaryRange: "$200 - $500", rating: 4.39, image: "person.crop.square.fill"),
        Specialist(name: "Fabiola Murillo", specialty: "Lashes", salaryRange: "$200 - $500", rating: 4.39, image: "person"),
        Specialist(name: "María Murillo", specialty: "Lashes", salaryRange: "$200 - $500", rating: 4.39, image: "person")
    ]
    
    
    var body: some View {
        
        ZStack {
            Color.background
                .ignoresSafeArea() // Makes it cover the whole screen
            
            VStack (spacing: 40) {
                // MARK: - Title and Search Box
                VStack (spacing: 20){
                    
                    Text("Find Your \n Beauty Specialist!")
                        .font(.title)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(Color.white)
                        .fontWeight(.bold)
                    
                    TextField("Search for beauty specialists...", text: .constant(""))
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                    
                }
                .padding(.horizontal, 40)
                // MARK: - END Title and Search Box
                
                // MARK: - Categories and Top Specialist
                VStack (spacing: 40){
                    // MARK: - Categories
                    VStack (spacing: 30) {
                        
                        HStack {
                            Text("Categories")
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Spacer()
                            
                            NavigationLink(destination: EmptyView()) {
                                Text("See all")
                                    .foregroundColor(Color.background)
                                    .font(.headline)
                            }
                        }
                        .padding(.horizontal, 20)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            
                            HStack (spacing: 30){
                                Circle()
                                    .frame(width: 80)
                                
                                Circle()
                                    .frame(width: 80)
                                
                                Circle()
                                    .frame(width: 80)
                                
                                Circle()
                                    .frame(width: 80)
                                
                                Circle()
                                    .frame(width: 80)
                            }
                            
                        }
                        .padding(.horizontal, 20)
                    }
                    // MARK: - Top Specialist
                    
                    VStack (alignment: .leading, spacing: 30){
                        
                        Text("Top Specialist")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        ScrollView {
                            VStack (spacing: 30){
                                ForEach(specialists) { specialist in
                                    CategoryView(specialist: specialist)
                                }
                                
                                
                                Rectangle()
                                    .frame(width: .infinity, height: 100)
                                
                                Rectangle()
                                    .frame(width: .infinity, height: 100)
                                
                                Rectangle()
                                    .frame(width: .infinity, height: 100)
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                }
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.surface)
                // MARK: - END Categories and Top Specialist
            }
        } // ZStack - Background
    } // Body
} // View

#Preview {
    ContentView()
}
