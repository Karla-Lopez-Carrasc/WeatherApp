//
//  LocationListView.swift
//  weatherapp
//
//  Created by Karla Lopez on 21/02/26.
//


//
//  MainTabView.swift
//  weatherapp
//

import SwiftUI

struct LocationListView: View {
    
    @EnvironmentObject var viewModel: LocationViewModel
    
    var body: some View {
        
        NavigationStack {
            
            List(viewModel.locations) { location in
                
                NavigationLink {
                    WeatherDetailView(location: location)
                } label: {
                    HStack {
                        Image(location.nombre)
                            .resizable()
                            .frame(width: 40, height: 25)
                            .cornerRadius(4)
                        
                        Text(location.nombre)
                            .font(.headline)
                    }
                }
            }
            .navigationTitle("Ubicaciones")
        }
    }
}

#Preview {
    LocationListView()
}
