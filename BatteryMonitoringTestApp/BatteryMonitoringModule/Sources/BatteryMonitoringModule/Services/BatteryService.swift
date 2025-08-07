//
//  BatteryService.swift
//  BatteryMonitoringModule
//
//  Created by Dmytro Horodyskyi on 07.08.2025.
//

import UIKit

protocol BatteryService {
    func getBatteryInfo() -> BatteryInfo
}

@MainActor
final class BatteryServiceImpl: @preconcurrency BatteryService {
    
    //MARK: Initialization
    init() {
        UIDevice.current.isBatteryMonitoringEnabled = true
    }
}

//MARK: - Methods
extension BatteryServiceImpl {
    
    func getBatteryInfo() -> BatteryInfo {
        let level = UIDevice.current.batteryLevel
        let timestamp = ISO8601DateFormatter().string(from: Date())
        return BatteryInfo(
            level: level,
            timestamp: timestamp
        )
    }
}
