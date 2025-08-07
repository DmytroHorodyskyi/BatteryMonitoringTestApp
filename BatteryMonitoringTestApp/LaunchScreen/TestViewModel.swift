//
//  TestViewModel.swift
//  BatteryMonitoringTestApp
//
//  Created by Dmytro Horodyskyi on 07.08.2025.
//

import BatteryMonitoringModule

final class TestViewModel {
    
    //MARK: Prooperties
    private let batteryMonitoringManager: BatteryMonitoringManager
    
    init(batteryMonitoringManager: BatteryMonitoringManager) {
        self.batteryMonitoringManager = batteryMonitoringManager
    }
}

//MARK: - Methods
extension TestViewModel {
    
    @MainActor
    func startMonitoring() {
        batteryMonitoringManager.startMonitoring()
    }
    
    @MainActor
    func stopMonitoring() {
        batteryMonitoringManager.stopMonitoring()
    }
}
