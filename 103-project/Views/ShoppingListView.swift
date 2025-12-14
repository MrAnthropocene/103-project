//
//  ShoppingListView.swift
//  103-project
//
//  Created by Saul Herrera on 12/8/25.
//

import SwiftUI

struct ShoppingListView: View {
    @State private var shoppingList: [String] = ["Eggs", "Bananas", "Milk", "Bread", "Cheese"]
    @State private var newItem: String = ""
    var body: some View {
            //
        NavigationView{
            ZStack{
                Color.gray.opacity(0.2)
                    .ignoresSafeArea()
                
                VStack{
                    Text("Grocery List")
                        .font(.largeTitle)
                        .foregroundStyle(Color.blue)
                        .padding()
                    
                    List{
                        ForEach(shoppingList, id: \.self){ item in
                            Text(item)
                        }
                    }
                    
                    HStack{
                        TextField("Add new shopping item...", text: $newItem)
                            .padding()
                            .overlay(
                                RoundedRectangle(
                                    cornerRadius: 20)
                                .stroke(Color.gray, lineWidth: 1)
                                .opacity(0.1)
                            )
                            .padding()
                        
                        Button(action: {
                            //Logic to add items to the list
                            if !newItem.isEmpty{
                                shoppingList.append(newItem)
                                newItem = ""
                            }
                        }){
                            Image(systemName: "arrowshape.up.fill")
                                .padding()
                                .background(Color.blue)
                                .foregroundStyle(Color.white)
                                .cornerRadius(30)
                        }
                    }
                }//END: VStack
            }//ZSTACK GRAY BACKGROUND
            .navigationBarTitle("Shopping List", displayMode: .inline)
            
            .toolbar {
                
                Menu{
                    Button("Sort: A -> Z"){
                        shoppingList.sort(by: <)
                    }
                    
                    Button("Reversed Order"){
                        shoppingList.sort(by: >)
                    }
                        
                }//END Menu
                label : {
                    Image(systemName: "arrow.up.arrow.down.circle")
                }//END: Label
                .padding(.horizontal,20)
            }//END: toolBar
        }//End: NavigationView
    }//END: body
}//END: ShoppingListView

#Preview {
    ShoppingListView()
}
