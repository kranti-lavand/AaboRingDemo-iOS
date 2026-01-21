//
//  Untitled.swift
//  AaboRingDemo
//
//  Created by Techind on 20/01/26.
//

import AaboRingSDK

extension AaboRingConnectionStatus {
    var description: String {
        switch self {
        case .disconnected: return "Disconnected"
        case .connecting: return "Connecting"
        case .connected: return "Connected"
        case .ready: return "Ready"
        case .failed: return "Failed"
        case .unauthorized: return "Unauthorized"
        @unknown default: return "Unknown"
        }
    }
}
