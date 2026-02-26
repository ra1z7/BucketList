//
//  EditView.swift
//  BucketList
//
//  Created by Purnaman Rai (College) on 18/02/2026.
//

import SwiftUI

struct EditView: View {
    var location: Location
    var onSave: (Location) -> Void
    
    @Environment(\.dismiss) private var dismiss
    
    @State private var name: String
    @State private var description: String
    
    @State private var pages = [Page]()
    @State private var loadingState = LoadingState.loading
    
    enum LoadingState {
        case loading, loaded, failed
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Location Details") {
                    TextField("Place Name", text: $name)
                    TextField("Description", text: $description)
                }
                
                Section("Nearby...") {
                    switch loadingState {
                    case .loading:
                        Text("Loading...")
                        
                    case .loaded:
                        ForEach(pages, id: \.pageid) { page in
                            VStack(alignment: .leading) {
                                Text(page.title)
                                    .font(.headline)
                                Text(page.description)
                                    .font(.callout)
                            }
                        }
                        
                    case .failed:
                        Text("Couldn't Load Nearby Places...")
                    }
                }
            }
            .navigationTitle("Edit Place Details")
            .toolbar {
                Button("Save") {
                    var updatedLocation = location
                    updatedLocation.id = UUID() // force new identity so the map updates
                    updatedLocation.name = name
                    updatedLocation.description = description
                    
                    onSave(updatedLocation)
                    dismiss()
                }
            }
            .task {
                await fetchNearbyPlaces()
            }
        }
    }
    
    init(location: Location, onSave: @escaping (Location) -> Void) {
        self.location = location
        self.onSave = onSave
        _name = State(initialValue: location.name)
        _description = State(initialValue: location.description)
    }
    
    // In Swift, using @escaping is a fancy way of saying: "This function isn't going to be used right this second; we're going to store it in a variable and call it later (when the user hits Save)." Without @escaping, Swift would assume the function is finished the moment the init is done, which would crash our app when we tried to save later.
    
    func fetchNearbyPlaces() async {
        let urlString = "https://en.wikipedia.org/w/api.php?ggscoord=\(location.latitude)%7C\(location.longitude)&action=query&prop=coordinates%7Cpageimages%7Cpageterms&colimit=50&piprop=thumbnail&pithumbsize=500&pilimit=50&wbptterms=description&generator=geosearch&ggsradius=10000&ggslimit=50&format=json"
        
        guard let url = URL(string: urlString) else {
            print("Bad URL: \(urlString)")
            return
        }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let result = try JSONDecoder().decode(Result.self, from: data)
            pages = result.query.pages.values.sorted() // We can use parameter-less sorted(), cause we made it conform to Comparable
            loadingState = .loaded
        } catch {
            loadingState = .failed
        }
    }
}

#Preview {
    EditView(location: .example) { _ in }
}
