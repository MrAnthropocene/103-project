//
//  MoviesView.swift
//  MDI1-103
//

import SwiftUI

struct MoviesView: View {
    // ----------Variables & States----------
    @State private var movieList: Set<String> = ["Shrek 2", "Shrek 1"]
    @State private var newItem: String = ""
    @State private var isReverse: Bool = false
    @State private var isSortedAToZ: Bool = false
    @State var showAlert: Bool = false

    // ------Functions & Comp-variables------
    
    /// displayList
    
    
    var body: some View {
        // Header wraper
        NavigationView {
            
            // Background color wraper
            ZStack {
                Color.gray.opacity(0.1)
                    .ignoresSafeArea(.all)
                
                // Content
                VStack {
                    
                    Text("🍿 Fav Movies")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(.black)
                        .padding()
                    
                    Spacer()
                    
//                    List of Items
                    List {
                        ForEach(Array(movieList), id: \.self) { item in
                            Text(item)
                            
                        } /// END: shopingList ForEach
                    } /// END: List
                    .scrollContentBackground(.hidden)
                    .background(Color.clear)
                    
                    HStack {
                        TextField("Add Movie", text: $newItem)
                            .padding()
                            .background(.white)
                            .cornerRadius(20)
                            .overlay(
                                RoundedRectangle(cornerRadius:20)
                                    .stroke(Color.gray, lineWidth: 1)
                                    .opacity(0.2)
                            )
                            .padding()
                        
                        Button(action: {
                            // Logic to add an item to the shopingList
                            addMovie()
                        }) { Image(systemName: "plus")
                                .imageScale(.large)
                                .padding()
                                .background(.blue)
                                .foregroundStyle(.white)
                                .cornerRadius(30)
                        }
                    } /// END: HStack
                    .padding()
                    
                } /// END: VStack - Content
            } /// END: ZStack - Background
            
            // Navbar Title
            .navigationBarTitle("Movie List", displayMode: .inline)
            
            // Toolbar
            .toolbar {
                Menu {
                    Button("Sort: A -> Z"){
             }
                    
//                    Button("Reversed Order"){
//                        movieList.sorted(by: >)
//                    }
                } /// END: Menu
                label : {
                    Image(systemName: "arrow.up.arrow.down.circle")
                        .imageScale(.large)
                } /// END: Label
            } /// END: toolbar
            
        } /// END: NavigationView
        ///Alert
        .alert("Duplicate Movie",isPresented: $showAlert){
            Button("Ok", role: .cancel){}
        } message: {
            Text("The movie is already in your list")
        }
        
    } /// END: body
    func addMovie(){
        
        let trimmedMovie = newItem.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard !trimmedMovie.isEmpty else {return}
        
        if movieList.contains(trimmedMovie){
            showAlert = true
        }else{
            movieList.insert(trimmedMovie)
        }
        newItem = ""

    }
}

#Preview {
    MoviesView()
}
