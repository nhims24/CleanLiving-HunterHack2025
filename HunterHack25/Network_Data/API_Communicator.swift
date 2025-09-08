//
//  API_Communicator.swift
//  HunterHack25
//
//  Created by Linh Yui on 5/3/25.
//

import Foundation

class APICommunicator {
    static let shared = APICommunicator()
    private let baseURL = "http://127.0.0.1:5000" // Replace with your server URL
    
    private init() {}
    
    func fetch<T: Decodable>(endpoint: Endpoint, parameters: [String: Any]? = nil) async throws -> T {
        var components = URLComponents(string: baseURL + endpoint.path)!
        
        if let params = parameters {
            components.queryItems = params.map { URLQueryItem(name: $0.key, value: "\($0.value)") }
        }
        
        let request = URLRequest(url: components.url!)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw APIError.invalidResponse
        }
        
        return try JSONDecoder().decode(T.self, from: data)
    }
    
    func post<T: Encodable, U: Decodable>(endpoint: Endpoint, body: T) async throws -> U {
        var request = URLRequest(url: URL(string: baseURL + endpoint.path)!)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(body)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw APIError.invalidResponse
        }
        
        return try JSONDecoder().decode(U.self, from: data)
    }
}

enum APIError: Error {
    case invalidURL
    case invalidResponse
    case decodingError
    case unknown(Error)
}
