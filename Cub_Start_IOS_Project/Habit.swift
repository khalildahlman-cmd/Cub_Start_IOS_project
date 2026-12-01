//
//  Habit.swift
//  Cub_Start_IOS_Project
//
//  Created by Khalil Dahlman on 11/29/26.
//
import SwiftUI
import SwiftData
@Model
class Habit {
    var name: String
    var completed: Bool
    var days: [Bool]
    var time: String
    
    init(name: String, completed: Bool, days: [Bool], time: String) {
        self.name = name
        self.completed = completed
        self.days = days
        self.time = time
    }
}
