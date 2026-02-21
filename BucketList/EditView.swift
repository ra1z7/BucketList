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
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Location Details") {
                    TextField("Place Name", text: $name)
                    TextField("Descriptiong", text: $description)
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
        }
    }
    /*
    init(location: Location) {
        self.location = location
        name = location.name
        description = location.description
    }
     */
    
    init(location: Location, onSave: @escaping (Location) -> Void) {
        self.location = location
        self.onSave = onSave
        _name = State(initialValue: location.name)
        _description = State(initialValue: location.description)
    }
    
    // In Swift, using @escaping is a fancy way of saying: "This function isn't going to be used right this second; we're going to store it in a variable and call it later (when the user hits Save)." Without @escaping, Swift would assume the function is finished the moment the init is done, which would crash our app when we tried to save later.
}

#Preview {
    EditView(location: .example) { _ in }
}
