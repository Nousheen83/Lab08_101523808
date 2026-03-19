import SwiftUI

struct ContentView: View {
    
    @State private var output: Int = 0
    @State private var step: Int = 1
    
    var body: some View {
        VStack(spacing: 20) {
            
            // Logo
            Text("App Logo")
                .font(.title)
                .padding()
            
            // Output Display
            Text("Output: \(output)")
                .font(.largeTitle)
                .padding()
                .border(Color.black, width: 2)
            
            // Buttons Row
            HStack(spacing: 20) {
                
                Button("+") {
                    output += step
                }
                .frame(width: 80, height: 50)
                .background(Color.green)
                .foregroundColor(.white)
                
                Button("-") {
                    output -= step
                }
                .frame(width: 80, height: 50)
                .background(Color.red)
                .foregroundColor(.white)
            }
            
            // Step Button
            Button(action: {
                step = (step == 1) ? 2 : 1
            }) {
                Text("Step = \(step)")
                    .frame(width: 200, height: 50)
                    .background(Color.orange)
                    .foregroundColor(.white)
            }
            
            // Reset Button
            Button(action: {
                output = 0
            }) {
                Text("Reset")
                    .frame(width: 200, height: 50)
                    .background(Color.gray)
                    .foregroundColor(.white)
            }
        }
        .padding()
    }
}