//
//  ContentView.swift
//  WeatherForecast
//  Fixed: Dayforecast moved to top-level
//
//  Created by Yashwanth V on 28/08/26.
//

import SwiftUI

struct ForecastDay {
    let day: String
    let high: Int
    let low: Int
    let isRainy: Bool
}

struct ContentView: View {
    let forecastDays: [ForecastDay] = [
        ForecastDay(day: "MON", high: 43, low: 23, isRainy: true),
        ForecastDay(day: "TUE", high: 33, low: 20, isRainy: false),
        ForecastDay(day: "WED", high: 38, low: 22, isRainy: false),
        ForecastDay(day: "THU", high: 41, low: 24, isRainy: true),
        ForecastDay(day: "FRI", high: 39, low: 21, isRainy: false),
        ForecastDay(day: "SAT", high: 36, low: 19, isRainy: true),
        ForecastDay(day: "SUN", high: 35, low: 18, isRainy: false)
    ]
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(forecastDays, id: \.day) { day in
                    Dayforecast(day: day.day, high: day.high, low: day.low, isRainy: day.isRainy)
                }
            }
            .padding(.horizontal)
        }
    }
}

struct Dayforecast: View {
    let day: String
    let high: Int
    let low: Int
    let isRainy: Bool
    
    var iconName: String {
        if isRainy {return "cloud.rain.fill"}
        else {return "sun.max.fill"}
    }
    
    var iconColor: Color {
        if isRainy {
            return Color.blue
        } else {
            return Color.orange
        }
    }
    
    var body: some View {
        VStack(spacing: 10) {
            Text(day).font(.headline)
            Image(systemName: iconName)
                .foregroundStyle(iconColor).font(.title)
            Text("high: \(high)°C").opacity(0.7)
                .fontWeight(.semibold)
            Text("low: \(low)°C").fontWeight(.semibold).opacity(0.7)
        }
        .padding()
        .background(Color.gray.opacity(0.3))
        .cornerRadius(12)
    }
}

#Preview {
    ContentView()
}
