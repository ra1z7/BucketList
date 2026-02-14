//
//  BiometricAuthentication.swift
//  BucketList
//
//  Created by Purnaman Rai (College) on 14/02/2026.
//

import LocalAuthentication
import SwiftUI

// Apple requires that you explain why you’re using Face ID, because Face ID accesses sensitive biometric data. If we don't do this, the app will crash instantly when we try to use Face ID.
// Face ID explanation goes in Info.plist, However Touch ID explanation is passed in code. This explanation pops-up when biometric is asked.

struct BiometricAuthentication: View {
    @State private var isUnlocked = false
    
    var body: some View {
        VStack {
            if isUnlocked {
                Text("Unlocked")
            } else {
                Text("Locked")
            }
        }
        .onAppear(perform: authenticate)
    }
    
    func authenticate() {
        let context = LAContext() // This creates the interface to the Local Authentication framework.
        var error: NSError? // Swift usually uses the Error protocol, but here we must use the specific Objective-C class NSError. In Swift, we usually return errors. In Objective-C, we often passed an empty variable into the function, and the function would fill it up if something went wrong. The ampersand & tells Swift we are passing the address of the variable so it can be modified inside the function.
        
        if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
            let reason = "We need TouchID to unlock your data."
            
            context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reason) { success, authenticationError in
                if success {
                    print("Unlocked!")
                    isUnlocked = true
                } else {
                    print("Authentication failed")
                }
            }
        } else {
            print("No biometrics available")
        }
        
        // .canEvaluatePolicy: This checks the hardware. Does the device have Face ID/Touch ID? Is it enrolled? If not (like on an old iPod Touch), we skip the whole process to avoid crashing or freezing.
        
        // .evaluatePolicy: This is the actual pop-up. We pass in the reason string (used for Touch ID) and a closure (a block of code) that runs after the user scans their face or finger.
    }
}

#Preview {
    BiometricAuthentication()
}
