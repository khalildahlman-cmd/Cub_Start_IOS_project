//
//  AddHabitView.swift
//  Cub_Start_IOS_Project
//
//  Created by Khalil Dahlman on 11/15/26.
//
import SwiftUI

import SwiftData

struct AddHabitView: View {
    //@Binding var habits: [Habit]
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    @State private var habitName = ""
    @State private var selectedDays = [false,false,false,false,false,false,false]
    let day = ["M","T","W","T","F","S","S"]
    @State private var selectedTime = "5 minutes"
    var body: some View {
        ZStack{
            Color(red: 0.96, green: 0.94, blue: 0.90)
                .ignoresSafeArea()
            VStack{
                HStack{
                    Button {
                        dismiss()
                    } label: {
                        Text("Cancel")
                            .padding()
                            .opacity(0.60)
                            .font(.system(size:15,weight: .thin, design: .serif))
                            .foregroundStyle(Color(red: 0.13, green: 0.55, blue: 0.13))
                            .background(Color.green.opacity(0.1))
                            .clipShape(Ellipse())
                    }
                    .padding()
                    Spacer()
                    Text("New Habit")
                        .padding()
                        .font(.system(size:15,weight: .thin, design: .serif))
                        .offset(x:-45)
                        .bold()
                    
                    Spacer()
                }
                
                HStack{
                    Text("Name Your Habit")
                        .padding(20)
                        .font(.system(size:15,weight: .thin, design: .serif))
                    Spacer()
                }
                HStack{
                    Spacer()
                    TextField("Enter habit", text: $habitName)
                        .padding()
                        .background(.white)
                        .cornerRadius(10)
                    Spacer()
                }
                HStack{
                    Text("How many days of the week?")
                        .bold()
                        .padding()
                    Spacer()
                }
                
                VStack{
                    HStack{
                        Text("Repeat")
                        Spacer()
                    }
                    HStack{
                        ForEach(0..<day.count, id: \.self){index in
                            Button{
                                selectedDays[index].toggle()
           
                            }label: {
                                Text(day[index])
                                    .padding()
                                    .foregroundStyle(Color.green)
                                    .background(selectedDays[index] ? Color.green.opacity(0.4) : Color.green.opacity(0.1))
                                    .clipShape(Circle())
                            }
                            
                        }
                    }
                    HStack{
                        Text("Daily goal")
                            .padding()
                        Spacer()
                        Picker("Time", selection: $selectedTime){
                            Text("5 minutes").tag("5 minutes")
                            Text("10 minutes").tag("10 minutes")
                            Text("15 minutes").tag("15 minutes")
                            Text("20 minutes").tag("20 minutes")

                            
                        }
                        .pickerStyle(.menu)
                    }
                    
                }
                .padding()
                .background(.white)
                .cornerRadius(15)
                
                HStack{
                    Button{
                        let newHabit = Habit(name: habitName,completed: false, days:selectedDays, time:selectedTime)
                        context.insert(newHabit)
                        dismiss()
                    }label: {
                        Text("Create Habit")
                            .padding()
                            .opacity(0.60)
                            .font(.system(size:15,weight: .thin, design: .serif))
                            .foregroundStyle(Color(red: 0.13, green: 0.55, blue: 0.13))
                            .background(Color.green.opacity(0.1))
                            .clipShape(Ellipse())
                    }
                }
                Spacer()
            }
            
        }
        
        .navigationBarBackButtonHidden(true)
    }
}
