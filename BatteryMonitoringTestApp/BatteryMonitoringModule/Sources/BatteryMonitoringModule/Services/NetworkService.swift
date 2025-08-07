//
//  NetworkService.swift
//  BatteryMonitoringModule
//
//  Created by Dmytro Horodyskyi on 07.08.2025.
//

import Foundation

protocol NetworkService {
    func sendBatteryInfo(_ info: BatteryInfo)
}

final class NetworkServiceImpl: NetworkService {
    
    //MARK: Properties
    private let urlString = "https://jsonplaceholder.typicode.com/posts"
    private let urlSession = URLSession.shared
}

//MARK: - Methods
extension NetworkServiceImpl {
    
    func sendBatteryInfo(_ info: BatteryInfo) {
        guard let url = URL(string: urlString)
        else { return }

        do {
            let jsonData = try JSONEncoder().encode(info)
            let base64String = jsonData.base64EncodedString()
            let payload = ["data": base64String]
            let bodyData = try JSONSerialization.data(withJSONObject: payload)

            var request = URLRequest(url: url)
            request.httpMethod = "POST"
            request.setValue(
                "application/json",
                forHTTPHeaderField: "Content-Type"
            )
            request.httpBody = bodyData

            urlSession.dataTask(with: request) { data, response, error in
                if let error = error {
                    print("Failed to send battery info:", error)
                } else {
                    print("Battery info sent successfully.")
                    guard let data else { return }
                    print("Response:\n" + String(decoding: data, as: UTF8.self))
                }
            }.resume()
        } catch {
            print("Encoding failed:", error)
        }
    }
}
