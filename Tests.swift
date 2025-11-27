import Testing
import Foundation

#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

let port = 9876
let request = {
    var req = URLRequest(url: URL(string: "http://localhost:\(port)/login")!)
    req.httpMethod = "POST"
    return req
}()

@Test
func asyncData() async throws {
    let session = URLSession(configuration: .ephemeral)
    let (data, response) = try await session.data(for: request)
    let httpResponse = response as! HTTPURLResponse

    #expect(httpResponse.statusCode == 200)
    #expect(String(data: data, encoding: .utf8) == "You are logged in.")
}

@Test
func dataTaskWithDelegate() async throws {
    class DummyDelegate: NSObject, URLSessionTaskDelegate, @unchecked Sendable {}

    let session = URLSession(configuration: .ephemeral)
    let delegate = DummyDelegate()
    let (data, response): (Data, URLResponse) = try await withCheckedThrowingContinuation { continuation in
        let task = session.dataTask(with: request) { (data, response, error) in
            if let error = error {
                continuation.resume(throwing: error)
            } else {
                continuation.resume(returning: (data!, response!))
            }
        }
        task.delegate = delegate
        task.resume()
    }

    let httpResponse = response as! HTTPURLResponse

    #expect(httpResponse.statusCode == 200)
    #expect(String(data: data, encoding: .utf8) == "You are logged in.")
}

@Test
func dataTaskWithoutDelegate() async throws {
    let session = URLSession(configuration: .ephemeral)
    let (data, response): (Data, URLResponse) = try await withCheckedThrowingContinuation { continuation in
        let task = session.dataTask(with: request) { (data, response, error) in
            if let error = error {
                continuation.resume(throwing: error)
            } else {
                continuation.resume(returning: (data!, response!))
            }
        }
        task.delegate = nil
        task.resume()
    }
    let httpResponse = response as! HTTPURLResponse

    #expect(httpResponse.statusCode == 200)
    #expect(String(data: data, encoding: .utf8) == "You are logged in.")
}
