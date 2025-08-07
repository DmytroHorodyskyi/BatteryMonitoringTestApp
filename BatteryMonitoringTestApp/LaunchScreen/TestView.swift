//
//  TestView.swift
//  BatteryMonitoringTestApp
//
//  Created by Dmytro Horodyskyi on 07.08.2025.
//

import SwiftUI
import BatteryMonitoringModule

struct TestView: View {
    
    private let viewModel: TestViewModel
    
    var body: some View {
        VStack(spacing: 70) {
            Button("Start battery monitoring") {
                viewModel.startMonitoring()
            }
            .padding()
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(.blue, lineWidth: 1)
            )

            Button("Stop battery monitoring") {
                viewModel.stopMonitoring()
            }
            .padding()
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(.blue, lineWidth: 1)
            )
        }
        .padding()
    }
    
    init(batteryMonitoringManager: BatteryMonitoringManager) {
        viewModel = .init(batteryMonitoringManager: batteryMonitoringManager)
    }
}

#Preview {
    TestView(batteryMonitoringManager: BatteryMonitoringManagerImpl())
}
