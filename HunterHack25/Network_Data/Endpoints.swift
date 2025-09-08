//
//  Endpoints.swift
//  HunterHack25
//
//  Created by Linh Yui on 5/3/25.
//

import Foundation

enum Endpoint {
    case getUserTasks(userId: String)
    case completeTask
    case getPollutionData(lat: Double, lon: Double)
    case getTips
    case setUserLocation
    
    var path: String {
        switch self {
        case .getUserTasks(let userId):
            return "/user/tasks?user_id=\(userId)"
        case .completeTask:
            return "/user/complete"
        case .getPollutionData(let lat, let lon):
            return "/pollution?lat=\(lat)&lon=\(lon)"
        case .getTips:
            return "/tips"
        case .setUserLocation:
            return "/user/location"
        }
    }
    
    var method: String {
        switch self {
        case .completeTask, .setUserLocation:
            return "POST"
        default:
            return "GET"
        }
    }
}

struct TaskCompletionRequest: Codable {
    let user_id: String
    let action_id: Int
}

struct LocationRequest: Codable {
    let user_id: String
    let lat: Double
    let lon: Double
}

struct DailyTask: Codable, Identifiable {
    let id: Int
    let description: String
    let points: Int
    let details: String
}

struct PollutionData: Codable {
    let aqi: Int
    let level: String
    let color: String
    let details: String
}

