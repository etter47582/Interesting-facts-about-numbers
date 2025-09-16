//(c) Copyright PopAppFactory 2023


import Foundation

enum NumbersAPIError: Error {
  case badURL
  case requestFailed
  case invalidResponse
}

struct NumbersAPI {
  static let base = "http://numbersapi.com"

  static func fetchFact(for number: String) async throws -> String {
    guard let url = URL(string: "\(base)/\(number)") else {
      throw NumbersAPIError.badURL
    }
    return try await fetchText(from: url)
  }

  static func fetchRandomMathFact() async throws -> String {
    guard let url = URL(string: "\(base)/random/math") else {
      throw NumbersAPIError.badURL
    }
    return try await fetchText(from: url)
  }

  private static func fetchText(from url: URL) async throws -> String {
    let (data, response) = try await URLSession.shared.data(from: url)
    guard let http = response as? HTTPURLResponse, 200...299 ~= http.statusCode else {
      throw NumbersAPIError.invalidResponse
    }
    guard let str = String(data: data, encoding: .utf8) else {
      throw NumbersAPIError.requestFailed
    }
    return str
  }
}
