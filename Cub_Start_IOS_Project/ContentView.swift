import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack{
            Color(red: 0.96, green: 0.94, blue: 0.90)
                .ignoresSafeArea()
            VStack{
                HStack{
                    Text("Monday, November 2")
                        .padding()
                        .opacity(0.75)
                        .font(.system(size:15,weight: .thin, design: .serif))
                }
                Spacer()
            }
        }
        

    }
}

#Preview {
    ContentView()
}

