import SwiftUI
import SwiftData
struct ContentView: View {
    @State private var newHabit = false
    @State private var details = false
    var body: some View {
        NavigationStack{
            ZStack{
                Color(red: 0.96, green: 0.94, blue: 0.90)
                    .ignoresSafeArea()
                HomeView(newHabit: $newHabit,details: $details)

            }
            
        }
    }
}



struct HomeView: View{
    @Binding var newHabit: Bool
    @Binding var details: Bool
    @Query private var habits: [Habit]
    var body: some View {
        VStack{
            HStack(spacing: 30){
                Image("IOS_Logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 60,height: 60)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                Text(Date.now.formatted(date: .long, time: .omitted))
                    .padding()
                    .opacity(0.60)
                    .font(.system(size:15,weight: .thin, design: .serif))
                Button{
                    newHabit = true
                }label: {
                    Image(systemName: "plus")
                        .font(.system(size: 20,weight: .bold))
                        .foregroundStyle(Color(red: 0.13, green: 0.55, blue: 0.13))
                        .padding()
                        .background(Color.green.opacity(0.1))
                        .clipShape(Circle())
                }
                .navigationDestination(isPresented:$newHabit){
                    AddHabitView()
                }

            }
            HStack(spacing: 35){
                Text("M")
                Text("T")
                Text("W")
                Text("T")
                Text("F")
                Text("S")
                Text("S")
                    
            }
            .padding(20)
            
            List{
                ForEach(habits.filter{!$0.completed}){habit in
                    
                    Button{
                        habit.completed = true
                    }label: {
                        VStack{
                            Text(habit.name)
                                .bold()
                            let weekdays = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]
                            ForEach(0..<7, id: \.self){index in
                                if habit.days[index]{
                                    Text(weekdays[index])
                                }
                            }
                            Text(habit.time)
                        }
                        
                    }
                    
                    
                    
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.green.opacity(0.1))
            
            Button{
                details = true
            }label: {
                Text("Streak Tracker")
                    .font(.system(size: 20,weight: .bold))
                    .foregroundStyle(Color(red: 0.13, green: 0.55, blue: 0.13))
                    .padding(20)
                    .background(Color.green.opacity(0.1))
            }
            .navigationDestination(isPresented:$details){
                Details()
            }
            
            Spacer()
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Habit.self, inMemory: true)
}

