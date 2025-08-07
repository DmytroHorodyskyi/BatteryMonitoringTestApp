// The Swift Programming Language
// https://docs.swift.org/swift-book

import UIKit

@MainActor
public protocol BatteryMonitoringManager: AnyObject {
    func startMonitoring()
    func stopMonitoring()
}

@MainActor
public final class BatteryMonitoringManagerImpl: BatteryMonitoringManager {
    
    //MARK: Properties
    private let batteryService: BatteryService
    private let networkService: NetworkService
    private let taskTimerService: TaskTimerService
    
    private var backgroundTask: UIBackgroundTaskIdentifier = .invalid
    private var isMonitoring = false
    
    //MARK: Initialization
    public init() {
        self.batteryService = BatteryServiceImpl()
        self.networkService = NetworkServiceImpl()
        self.taskTimerService = TaskTimerServiceImpl()
        taskTimerService.setup(completion: { [weak self] in
            self?.fetchAndSend()
        })
    }
    
    init(
        batteryService: BatteryService,
        networkService: NetworkService,
        taskTimerService: TaskTimerService
    ) {
        self.batteryService = batteryService
        self.networkService = networkService
        self.taskTimerService = taskTimerService
        taskTimerService.setup(completion: { [weak self] in
            self?.fetchAndSend()
        })
    }
}

//MARK: - Private methods
private extension BatteryMonitoringManagerImpl {
    
    func fetchAndSend() {
        let info = batteryService.getBatteryInfo()
        networkService.sendBatteryInfo(info)
    }

    func startBackgroundTask() {
        backgroundTask = UIApplication.shared.beginBackgroundTask(withName: "BatteryBackgroundTask") { [weak self] in
            guard let self else { return }
            UIApplication.shared.endBackgroundTask(self.backgroundTask)
            self.backgroundTask = .invalid
        }
    }

    func endBackgroundTaskIfNeeded() {
        if backgroundTask != .invalid {
            UIApplication.shared.endBackgroundTask(backgroundTask)
            backgroundTask = .invalid
        }
    }
}

//MARK: - Public methods
public extension BatteryMonitoringManagerImpl {
    
    func startMonitoring() {
        guard !isMonitoring else { return }
        isMonitoring = true

        startBackgroundTask()
        fetchAndSend()
        taskTimerService.setTimer()
    }

    func stopMonitoring() {
        taskTimerService.stopTimer()
        isMonitoring = false
        endBackgroundTaskIfNeeded()
    }
}
