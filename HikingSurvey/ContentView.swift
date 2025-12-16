//
//  ContentView.swift
//  HikingSurvey
//
//  Created by McKenzie, Cameron - Student on 12/15/25.
//

import SwiftUI

struct ContentView: View {
    @FocusState private var textFieldIsFocused: Bool
    @State var responses: [Response] = []
    @State private var responseText = ""
    
    var scorer = Scorer()
    
    func saveResponse(text: String) {
        let score = scorer.score(text)
        let response = Response(text: text, score: score)
        responses.insert(response, at: 0)
    }
    
    var body: some View {
        VStack {
            Text("Opinions on Social Media")
                .frame(maxWidth: .infinity)
                .font(.title)
                .padding(.top, 24)
            
            ScrollView {
                ChartView(responses: responses)
                
                ForEach(responses) { response in
                    ResponseView(response: response)
                }
            }
            
            HStack {
                    TextField(
                        "What do you think about social media?",
                        text: $responseText,
                        axis: .vertical
                    )

                
                .textFieldStyle(.roundedBorder)
                .lineLimit(5)
                .focused($textFieldIsFocused)
                
                Button("Done") {
                    guard !responseText.isEmpty else { return }
                    saveResponse(text: responseText)
                    responseText = ""
                    textFieldIsFocused = false
                }
                .padding(.horizontal, 4)
            }
            .padding(.bottom, 8)
        }
        .padding(.horizontal)
        .background(Color(white: 0.94))
        .onAppear {
            for response in Response.sampleResponses {
                saveResponse(text: response)
            }
        }
    }
}

#Preview {
    ContentView()
}
