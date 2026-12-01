//
//  Details.swift
//  Cub_Start_IOS_Project
//
//  Created by Khalil Dahlman on 11/29/26.
//

import SwiftUI
import SwiftData
struct Details: View{
    @Query private var habits: [Habit]
    var body: some View{
        ZStack{
            Color(red: 0.96, green: 0.94, blue: 0.90)
                .ignoresSafeArea()
            VStack(spacing: 20){
                Text("Daily Progress")
                    .font(.largeTitle)
                Spacer()
                Text("\(habits.filter{$0.completed}.count)")
                Text("Completed")
                Spacer()
                Text("\(habits.filter{!$0.completed}.count)")
                Text("Remaining")
                Spacer()
            }
            
        }
        
        
        
        
    }
}
