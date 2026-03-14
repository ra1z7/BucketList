//
//  EditView.swift
//  BucketList
//
//  Created by Purnaman Rai (College) on 18/02/2026.
//

import SwiftUI

struct EditView: View {
    var onSave: (Location) -> Void

    @State private var viewModel: ViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                Section("Location Details") {
                    TextField("Place Name", text: $viewModel.name)
                    TextField("Description", text: $viewModel.description)
                }

                Section("Nearby...") {
                    switch viewModel.loadingState {
                    case .loading:
                        Text("Loading...")

                    case .loaded:
                        ForEach(viewModel.pages, id: \.pageid) { page in
                            Text("\(Text(page.title).font(.headline)): \(page.description)")
                        }

                    case .failed:
                        Text("Couldn't Load Nearby Places...")
                    }
                }
            }
            .navigationTitle("Edit Place Details")
            .toolbar {
                if viewModel.userEditedLocation {
                    Button("Save") {
                        onSave(viewModel.buildUpdatedLocation())
                        dismiss()
                    }
                } else {
                    Button("Cancel", role: .cancel) {
                        dismiss()
                    }
                }
            }
            .task {
                await viewModel.fetchNearbyPlaces()
            }
        }
    }

    init(location: Location, onSave: @escaping (Location) -> Void) {
        self.onSave = onSave
        _viewModel = State(initialValue: ViewModel(location: location))
    }

    // @escaping is needed because onSave isn't called immediately inside init
    // it's stored and invoked later when the user taps Save.
}

#Preview {
    EditView(location: .example) { _ in }
}
