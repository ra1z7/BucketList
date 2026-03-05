//
//  ContentView.swift
//  BucketList
//
//  Created by Purnaman Rai (College) on 28/01/2026.
//

import MapKit
import SwiftUI

struct ContentView: View {
    @State private var viewModel = ViewModel()
    
    var body: some View {
        if viewModel.isUnlocked {
            ZStack {
                MapReader { proxy in
                    Map(position: $viewModel.mapCameraPosition) {
                        ForEach(viewModel.locations) { location in
                            Annotation(location.name, coordinate: location.coordinate) {
                                Button { } label: {
                                    Image(systemName: "heart.circle")
                                        .resizable()
                                        .frame(width: 44, height: 44)
                                        .background(.white)
                                        .foregroundStyle(.red)
                                        .clipShape(.circle)
                                        .onLongPressGesture {
                                            viewModel.selectedPlace = location
                                        }
                                }
                            }
                        }
                    }
                    .mapStyle(viewModel.selectedStyle.mapStyle)
                    .id(viewModel.selectedStyle)
                    .animation(.easeInOut(duration: 1), value: viewModel.selectedStyle)
                    .onMapCameraChange { mapCameraUpdateContext in
                        viewModel.mapCameraPosition = MapCameraPosition.region(mapCameraUpdateContext.region)
                    }
                    .onTapGesture { screenPosition in
                        if let mapCoordinate = proxy.convert(screenPosition, from: .local) {
                            viewModel.addLocation(at: mapCoordinate)
                        }
                    }
                    .sheet(item: $viewModel.selectedPlace) { unwrappedSelectedPlace in
                        EditView(location: unwrappedSelectedPlace) { updatedLocation in
                            viewModel.updateLocation(to: updatedLocation)
                        }
                    }
                }
                
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        
                        Menu {
                            Picker("Choose Map Style", selection: $viewModel.selectedStyle) {
                                ForEach(MapStyleSelection.allCases) { mapStyle in
                                    Text(mapStyle.rawValue).tag(mapStyle)
                                }
                            }
                            .labelsVisibility(.visible)
                        } label: {
                            Label("Change Map Style", systemImage: "map")
                                .labelStyle(.iconOnly)
                                .padding()
                                .background(.ultraThinMaterial, in: Circle())
                                .tint(.primary)
                                .shadow(radius: 5)
                        }
                        .padding()
                    }
                }
            }
        } else {
            ContentUnavailableView {
                Label("Places Locked", systemImage: "lock")
            } description: {
                Text("Please authenticate yourself to see your places.")
            } actions: {
                Button("Unlock", action: viewModel.authenticate)
                    .buttonStyle(.borderedProminent)
            }
            .alert(viewModel.authenticationErrorTitle, isPresented: $viewModel.isShowingAuthenticationError) {
                Button("Okay", role: .cancel) { }
            } message: {
                Text(viewModel.authenticationErrorMessage)
            }
        }
    }
}

#Preview {
    ContentView()
}
