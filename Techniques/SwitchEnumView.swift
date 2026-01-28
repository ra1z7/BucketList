//
//  SwitchEnumView.swift
//  BucketList
//
//  Created by Purnaman Rai (College) on 28/01/2026.
//

import SwiftUI

struct LoadingView: View {
    var body: some View {
        Text("Loading...")
    }
}

struct CompleteView: View {
    var body: some View {
        Text("Complete.")
    }
}

struct FailedView: View {
    var body: some View {
        Text("Failed!")
    }
}

struct SwitchEnumView: View {
    enum LoadingState {
        case loading, complete, failed
    }
    
    @State private var loadingState = LoadingState.complete
    
    var body: some View {
        switch loadingState {
        case .loading:
            LoadingView()
        case .complete:
            CompleteView()
        case .failed:
            FailedView()
        }
    }
}

#Preview {
    SwitchEnumView()
}
