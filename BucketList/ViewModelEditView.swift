//
//  ViewModelEditView.swift
//  BucketList
//
//  Created by Purnaman Rai (College) on 14/03/2026.
//

import Foundation

extension EditView {
    enum LoadingState {
        case loading, loaded, failed
    }

    @Observable
    class ViewModel {
        var name: String
        var description: String

        private(set) var pages = [Page]()
        private(set) var loadingState = LoadingState.loading

        // We hold a reference to the original location so we can copy its coordinates when building the Wikipedia URL, and so we can produce a correctly updated Location on save.
        private let location: Location
        
        var userEditedLocation: Bool {
            location.name != name || location.description != description
        }

        init(location: Location) {
            self.location = location
            name = location.name
            description = location.description
        }

        // Builds a new Location that carries the edits the user made.
        // The caller is responsible for persisting the result.
        func buildUpdatedLocation() -> Location {
            var updated = location
            updated.id = UUID() // force a new identity so the map re-renders the annotation
            updated.name = name
            updated.description = description
            return updated
        }

        func fetchNearbyPlaces() async {
            let urlString = "https://en.wikipedia.org/w/api.php?ggscoord=\(location.latitude)%7C\(location.longitude)&action=query&prop=coordinates%7Cpageimages%7Cpageterms&colimit=50&piprop=thumbnail&pithumbsize=500&pilimit=50&wbptterms=description&generator=geosearch&ggsradius=10000&ggslimit=50&format=json"

            guard let url = URL(string: urlString) else {
                print("Bad URL: \(urlString)")
                loadingState = .failed
                return
            }

            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                let result = try JSONDecoder().decode(Result.self, from: data)
                pages = result.query.pages.values.sorted() // Comparable conformance on Page handles ordering
                loadingState = .loaded
            } catch {
                loadingState = .failed
            }
        }
    }
}
