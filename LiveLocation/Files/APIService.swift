//
//  APIService.swift
//  LiveLocation
//
//  Created by ReNote Ai on 26/11/25.
//


import Foundation
import CoreLocation

class APIService {
    
    static let shared = APIService()
    
    private init() {}
    
    func sendLiveLocation(location: CLLocation) {
        let url = URL(string: "https://1989659a958d.ngrok-free.app/location/update")!
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        
        let body: [String: Any] = [
            "deliveryBoyId": "delivery_boy_001",
            "lat": location.coordinate.latitude,
            "long": location.coordinate.longitude,
            "timestamp": Date().timeIntervalSince1970,
        ]
        
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        
        URLSession.shared.dataTask(with: request) { _, response, error in
            if let error = error {
                print("❌ API Error:", error.localizedDescription)
            } else {
                print("📡 Sent live location:", body)
            }
        }.resume()
    }
}
