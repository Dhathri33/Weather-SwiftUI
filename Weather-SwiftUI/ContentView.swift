//
//  ContentView.swift
//  Weather-SwiftUI
//
//  Created by Dhathri Bathini on 10/1/25.
//

import SwiftUI

struct ContentView: View {

    private let forecast: [(String, String, String)] = [
        ("TUE", "cloud.sun.rain.fill", "74"),
        ("WED", "sun.max.fill",        "88"),
        ("THU", "wind.snow",           "55"),
        ("FRI", "sunset.fill",         "60"),
        ("SAT", "snowflake",           "25"),
    ]

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.blue.opacity(1), Color.cyan.opacity(0.1)],
                startPoint: .topLeading, endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 28) {
                Text("Cupertino, CA")
                    .font(.title).bold()
                    .foregroundStyle(.white)
                    .padding(.top, 30)

                Image(systemName: "cloud.sun.fill")
                    .foregroundStyle(.white, .yellow)
                    .font(.system(size: 110))
                    .padding(.top, 30)
                
                Text("76°")
                    .font(.system(size: 72, weight: .semibold))
                    .foregroundStyle(.white)

                HStack(spacing: 35) {
                    ForEach(forecast, id: \.0) { day, icon, temp in
                        VStack(spacing: 16) {
                            Text(day)
                                .font(.system(size: 18)).bold()
                                .foregroundStyle(.white.opacity(0.85))
                            Image(systemName: icon)
                                .foregroundStyle(.white, .yellow)
                                .font(.title)
                                .frame(width: 32, height: 32)
                            Text("\(temp)°F")
                                .font(.system(size: 20, weight: .semibold)).bold()
                                .foregroundStyle(.white)
                        }
                    }
                }
                Spacer()

                Button("Change Day Time") { }
                    .fontWeight(.semibold)
                    .padding(.vertical, 12)
                    .frame(width: 260)
                    .background(.white)
                    .foregroundStyle(Color.blue)
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                Spacer()
            }
            .padding(.horizontal)
        }
    }
}

#Preview { ContentView() }
