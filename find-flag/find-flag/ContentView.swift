//
//  FindFlag.swift
//
//  Created by Alan on 02/10/2025.
//

import SwiftUI




struct FindFlag: View {
    @State private var countries: [String] = ["estonia", "france", "germany", "ireland", "italy", "nigeria", "poland", "russia", "spain","uk", "us"].shuffled()
    @State private var flagChoosen : Int = Int.random(in: 0...2)
    
    @State private var response : String = ""
    @State private var showAlert : Bool = false
    
    @State private var score: Int = 0
    @State private var tentative: Int = 0
    
    var body: some View {
        ZStack{
            VStack(spacing: 30){
                VStack{
                    Text("Tap on the flag of")
                        .font(.title2.weight(.medium))
                    Text(countries[flagChoosen])
                        .font(.title.weight(.semibold))
                }
                
                .foregroundStyle(.black)
                VStack(spacing: 20){
                    ForEach(0..<3){ flag in
                        Button{
                            flagTapped(flag)
                        }label: {
                            Image(countries[flag])
                                .shadow(radius:5)
                        }
                    }
                }
                VStack{
                    Text("Actual score : \(score)")
                    Text("Tentative : \(tentative)")
                }
                Button("Reset", role: .destructive){
                    resetScore()
                }.buttonStyle(.bordered)
               
            }
            
            
        }
        .alert(response, isPresented: $showAlert){
            Button("OK"){
                new_question()
            }
        }
        
       
    }
    func resetScore(){
        tentative=0
        score=0
        new_question()
    }
    func flagTapped(_ number: Int){
        
        if number == flagChoosen{
            response = "Correct"
            score += 1
        } else{
            response = "Wrong"
            
        }
        tentative += 1
        showAlert = true
        
    }
    func new_question(){
        countries.shuffle()
        flagChoosen = Int.random(in: 0...2)
    }
    
}

#Preview {
    FindFlag()
}
