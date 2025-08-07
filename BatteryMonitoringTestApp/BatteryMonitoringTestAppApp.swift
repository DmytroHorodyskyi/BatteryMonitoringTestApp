//
//  BatteryMonitoringTestAppApp.swift
//  BatteryMonitoringTestApp
//
//  Created by Dmytro Horodyskyi on 07.08.2025.
//

import SwiftUI
import BatteryMonitoringModule

@main
struct BatteryMonitoringTestAppApp: App {
    
    //MARK: Properties
    let batteryMonitoringManager = BatteryMonitoringManagerImpl()
    
    //MARK: Body
    var body: some Scene {
        WindowGroup {
            TestView(batteryMonitoringManager: batteryMonitoringManager)
        }
    }
}
