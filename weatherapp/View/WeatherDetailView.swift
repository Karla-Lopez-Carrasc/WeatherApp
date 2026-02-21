//
//  WeatherDetailView.swift
//  weatherapp
//
//  Created by Karla Lopez on 21/02/26.
//


import SwiftUI
import MapKit

struct WeatherDetailView: View {
    
    let location: Location
    
    @StateObject private var viewModel = WeatherViewModel()
    @ObservedObject private var favoritesManager = FavoritesManager.shared
    
    @State private var isCelsius = true
    @Environment(\.dismiss) var dismiss
    @State private var cameraPosition: MapCameraPosition = .automatic
    
    var isDay: Bool {
        viewModel.weather?.current.is_day == 1
    }
    
    var backgroundColor: Color {
        isDay ? Color(hex: "#87CEEB") : Color(hex: "#191970")
    }
    
    var textColor: Color {
        isDay ? .black : .white
    }
    
    var body: some View {
        
        ZStack {
            backgroundColor
                .ignoresSafeArea()
            
            VStack(spacing: 25) {
                
                if viewModel.isLoading {
                    ProgressView()
                        .scaleEffect(1.5)
                }
                
                if let weather = viewModel.weather {
                    
                    // REGION
                    Text(weather.location.region)
                        .font(.title2)
                        .bold()
                        .foregroundColor(textColor)
                    
                        Picker("", selection: $isCelsius) {
                        Text("C").tag(true)
                        Text("F").tag(false)
                    }
                    .pickerStyle(.segmented)
                    .frame(width: 120)
                    
                    // Icono + Temp + UV
                    HStack(spacing: 20) {
                        
                        AsyncImage(url: URL(string: "https:\(weather.current.condition.icon)")) { image in
                            image
                                .resizable()
                                .frame(width: 70, height: 70)
                        } placeholder: {
                            ProgressView()
                        }
                        
                        Text(
                            isCelsius
                            ? "\(weather.current.temp_c, specifier: "%.0f")°"
                            : "\(weather.current.temp_f, specifier: "%.0f")°"
                        )
                        .font(.system(size: 60))
                        .bold()
                        .foregroundColor(textColor)
                        
                        VStack {
                            Text("UV:")
                                .font(.caption)
                            Text("\(weather.current.uv)")
                                .font(.headline)
                        }
                        .foregroundColor(textColor)
                    }
                    // Hora local
                    Text(formatDate(weather.location.localtime))
                        .font(.subheadline)
                        .foregroundColor(textColor)
                    
                    
                    // MAPA
                    Map(position: $cameraPosition) {
                        Marker(
                            weather.location.name,
                            coordinate: CLLocationCoordinate2D(
                                latitude: weather.location.lat,
                                longitude: weather.location.lon
                            )
                        )
                    }
                    .frame(height: 250)
                    .cornerRadius(20)
                    
                    Text("Last update: \(formatDate(weather.current.last_updated))")
                        .font(.caption)
                        .foregroundColor(textColor)
                    
                    Spacer()
                }
            }
            .padding()
        }
        .navigationTitle(viewModel.weather?.location.name ?? location.nombre)
        .navigationBarTitleDisplayMode(.inline)
        
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    favoritesManager.toggleFavorite(location.nombre)
                } label: {
                    Image(systemName:
                            favoritesManager.isFavorite(location.nombre)
                          ? "star.fill"
                          : "star"
                    )
                }
            }
        }
        
        .alert("Error",
               isPresented: Binding(
                get: { viewModel.errorMessage != nil },
                set: { _ in viewModel.errorMessage = nil }
               )) {
            Button("OK") {
                dismiss()
            }
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
        
        .task {
            await viewModel.fetchWeather(for: location.nombre)
            
            if let weather = viewModel.weather {
                cameraPosition = .region(
                    MKCoordinateRegion(
                        center: CLLocationCoordinate2D(
                            latitude: weather.location.lat,
                            longitude: weather.location.lon
                        ),
                        span: MKCoordinateSpan(latitudeDelta: 0.5, longitudeDelta: 0.5)
                    )
                )
            }
        }
    }
    
    func formatDate(_ dateString: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm"
        
        if let date = formatter.date(from: dateString) {
            let outputFormatter = DateFormatter()
            outputFormatter.dateFormat = "dd/MM/yyyy HH:mm"
            return outputFormatter.string(from: date)
        }
        
        return dateString
    }
}


extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let r = Double((int >> 16) & 0xFF) / 255.0
        let g = Double((int >> 8) & 0xFF) / 255.0
        let b = Double(int & 0xFF) / 255.0
        self.init(red: r, green: g, blue: b)
    }
}


#Preview {
    WeatherDetailView(
        location: Location(id: 1, nombre: "London")
    )
}
