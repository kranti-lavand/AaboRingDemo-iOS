//
//  ContentView.swift
//  AaboRingDemo
//
//  Created by Techind on 20/01/26.
//

import SwiftUI

struct ContentView: View {

    @StateObject private var manager = RingManager.shared

    var body: some View {
        NavigationView {
            VStack(spacing: 20) {

                Text("Aabo Ring Demo")
                    .font(.largeTitle)

                Text("Status: \(manager.connectionStatus.description)")
                    .foregroundColor(.blue)
                
                Text("SDK Version: \(manager.sdkVersion)")
                    .font(.caption)
                    .foregroundColor(.gray)

                Button("Initialize SDK") {
                    manager.initializeSDK()
                }
                
                Button("Get SDK Version") {
                    manager.fetchSdkVersion()
                }


                Button("Scan Rings") {
                    manager.startScan()
                }

                List(manager.discoveredRings, id: \.macAddress) { ring in
                    VStack(alignment: .leading) {
                        Text(ring.advDataLocalName ?? "Aabo Ring")
                        Text("RSSI: \(ring.rssi)")
                            .font(.caption)
                    }
                    .onTapGesture {
                        manager.connect(service: ring)
                    }
                }
            }
            .padding()
        }
    }
}
