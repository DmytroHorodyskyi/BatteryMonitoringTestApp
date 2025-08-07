//
//  TaskTimerService.swift
//  BatteryMonitoringModule
//
//  Created by Dmytro Horodyskyi on 07.08.2025.
//

import Foundation

protocol TaskTimerService {
    func setup(completion: @escaping () -> ())
    func setTimer()
    func stopTimer()
}

final class TaskTimerServiceImpl: TaskTimerService {
    
    //MARK: Properties
    private var timer: Timer?
    private var completion: (() -> ())?

}

//MARK: - Private methods
private extension TaskTimerServiceImpl {
    
    @objc func performCompletion() {
        completion?()
    }
}

//MARK: - Public methods
extension TaskTimerServiceImpl {
    
    func setup(completion: @escaping () -> ()) {
        self.completion = completion
    }
    
    func setTimer() {
        stopTimer() 
        
        let newTimer = Timer.scheduledTimer(
            timeInterval: 120,
            target: self,
            selector: #selector(performCompletion),
            userInfo: nil,
            repeats: true
        )
        timer = newTimer
        RunLoop.main.add(newTimer, forMode: .common)
    }
    
    
    func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
}
