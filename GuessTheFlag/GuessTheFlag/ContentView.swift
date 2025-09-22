//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by Dagosh on 20.08.2025.
//

import SwiftUI

struct ContentView: View {
    @State private var countries = [
        "Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Poland",
        "Spain", "UK", "US",
    ].shuffled()
    @State private var correctAnswer = Int.random(in: 0...3)
    @State private var showingScore = false
    @State private var scoreTitle = ""
    @State private var score = 0
    @State private var hightScore = 0
    var body: some View {
        ZStack {
            RadialGradient(
                stops: [
                    .init(color: .blue, location: 0.3),
                    .init(color: .black, location: 0.6),
                ], center: .top, startRadius: 200, endRadius: 1400)

            VStack {
                Spacer()
                Text("Guess the Flag")
                    .font(.largeTitle.weight(.bold))
                    .foregroundStyle(.white)
                    .padding()
                Text("Tap the flag of")
                    .font(.subheadline.weight(.heavy))
                    .foregroundStyle(.white)
                
                VStack(spacing: 30) {
                    Text(countries[correctAnswer])
                        .foregroundStyle(.white)
                        .font(.largeTitle.weight(.semibold))

                    ForEach(0..<4) { number in
                        Button {
                            flagTapped(number)
                        } label: {
                            Image(countries[number])
                                .cornerRadius(15)
                                .shadow(radius: 15)
                            
                        }
                    }

                }
                Spacer()
                Spacer()
                Text("Score: \(score)")
                    .foregroundStyle(.white)
                    .font(.title.bold())
                Text("Hight score: \(hightScore)")
                    .foregroundStyle(.white)
                    .font(.headline.bold())
                Spacer()
                
            }
        }
        .alert(scoreTitle, isPresented: $showingScore) {
            Button("Continue", action: newgame)
        } message: {
            Text("Your score is \(score)")
            
        }
        .ignoresSafeArea()
    }
    func flagTapped(_ number: Int) {
        if number == correctAnswer {
            askQuestion()
            score += 100
        } else {
            scoreTitle = "This is \(countries[number])"
            showingScore = true
            
        }

    }
    func askQuestion() {
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
    }
    
    func newgame (){
        if score > hightScore{
            hightScore = score
        }
        score = 0
    }
}

#Preview {
    ContentView()
}
