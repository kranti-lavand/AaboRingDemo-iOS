//
//  RingManager.swift
//  AaboRingDemo
//
//  Created by Techind on 20/01/26.
//

import Foundation
import AaboRingSDK

class RingManager: NSObject, ObservableObject {

    static let shared = RingManager()

    @Published var discoveredRings: [AaboRingBleService] = []
    @Published var connectionStatus: AaboRingConnectionStatus = .disconnected
    @Published var sdkVersion: String = "Unknown"

    override init() {
        super.init()
        AaboRing.shared.delegate = self
        AaboRing.shared.bluetoothDelegate = self
    }

    func initializeSDK() {
        AaboRing.shared.initializeRingSDK(company: "Aabo")
        print("SDK Initialized")
    }
    
    
    func fetchSdkVersion() {
        let version = AaboRing.shared.getRingSdkVersion()
        DispatchQueue.main.async {
            self.sdkVersion = version
        }
    }

    func startScan() {
        discoveredRings.removeAll()
        AaboRing.shared.startRingDiscovery()
        print("Started scanning")
    }

    func stopScan() {
        AaboRing.shared.stopRingDiscovery()
    }

    func connect(service: AaboRingBleService) {
        AaboRing.shared.connectRingDevice(service)
    }

    func disconnect() {
        AaboRing.shared.disconnectRingDevice()
    }
}

extension RingManager: AaboRingDelegate {

    func didDiscoverDevices(_ devices: [AaboRingBleService]) {
        DispatchQueue.main.async {
            self.discoveredRings = devices
        }
    }

    func didUpdateConnectionStatus(_ status: AaboRingConnectionStatus) {
        DispatchQueue.main.async {
            self.connectionStatus = status
            print("Connection status:", status)
        }
    }
    

    func didUpdateMeasurement(_ measurement: AaboRingMeasurement) {
        print("Heart Rate:", measurement.heartRate)
    }
}

extension RingManager: AaboRingBluetoothDelegate {

    func didUpdateBluetoothState(_ state: AaboRingBluetoothState) {
        print("Bluetooth state:", state)
    }

    func didConnectDevice(_ device: AaboRingBleService) {
        print("Connected to:", device.macAddress)
    }

    func didDisconnectDevice(_ device: AaboRingBleService) {
        print("Disconnected:", device.macAddress)
    }
}
