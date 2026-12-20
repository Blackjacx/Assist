//
//  ASCService+BetaTesterAdd.swift
//  ASC
//
//  Created by Assist contributors.
//

import Foundation
import ASCKit
import Engine

/// Endpoint that creates a beta tester assigned to one beta group.
/// Mirrors the internal `AscEndpoint.addBetaTester` of ASCKit which cannot
/// be reused since it is not public.
private enum CreateBetaTesterEndpoint {
    case create(email: String, firstName: String, lastName: String, groupId: String)
}

extension CreateBetaTesterEndpoint: Endpoint {

    var url: URL? {
        nil
    }

    var host: String {
        "api.appstoreconnect.apple.com"
    }

    var port: Int? {
        nil
    }

    var path: String {
        "/v1/betaTesters"
    }

    var queryItems: [URLQueryItem] {
        []
    }

    var method: HTTPMethod {
        .post
    }

    var parameters: [String: Any]? {
        switch self {
        case let .create(email, firstName, lastName, groupId):
            return [
                "data": [
                    "type": "betaTesters",
                    "attributes": [
                        "email": email,
                        "firstName": firstName,
                        "lastName": lastName,
                    ],
                    "relationships": [
                        "betaGroups": [
                            "data": [
                                ["type": "betaGroups", "id": groupId]
                            ]
                        ]
                    ]
                ]
            ]
        }
    }

    var shouldAuthorize: Bool {
        true
    }

    var timeout: TimeInterval {
        30
    }

    func headers() async -> [String: String]? {
        var headers: [String: String] = [
            "Content-Type": "application/json",
        ]

        do {
            let token = try await ASCService.createAccessToken()
            headers["Authorization"] = "Bearer \(token)"
        } catch {
            print(error)
        }
        return headers
    }

    func jsonDecode<T: Decodable>(_ type: T.Type, from data: Data) throws -> T {
        do {
            return try Json.decoder.decode(T.self, from: data)
        } catch {
            return try Json.decoder.decode(DataWrapper<T>.self, from: data).data
        }
    }
}

extension ASCService {

    /// Creates a beta tester assigned to groups matching the given group
    /// names. When app IDs are given the groups are additionally restricted
    /// to these apps which makes the group names unique per app.
    /// - parameters:
    ///  - email: The email of the new beta tester.
    ///  - first: The first name of the new beta tester.
    ///  - last: The last name of the new beta tester.
    ///  - groupNames: The names of the groups the tester is assigned to.
    ///  - appIds: Optional Apple app IDs restricting the matching groups.
    ///  - outputType: Controls the printed output of the requests.
    static func addBetaTester(
        email: String,
        first: String,
        last: String,
        groupNames: [String],
        appIds: [String],
        outputType: OutputType,
    ) async throws {
        typealias ResultType = BetaTester

        // create filters for group names
        var groupFilters: [Filter] = [
            Filter(key: BetaGroup.FilterKey.name, value: groupNames.joined(separator: ","))
        ]

        // additionally restrict the groups to the given app IDs.
        // The correct filter key is "app" (singular) as documented in
        // https://developer.apple.com/documentation/appstoreconnectapi/get-v1-betagroups
        if !appIds.isEmpty {
            groupFilters.append(
                Filter(key: "app", value: appIds.joined(separator: ","))
            )
        }

        let betaGroups: [BetaGroup] = try await list(
            filters: groupFilters,
            outputType: .none,
        )

        guard !betaGroups.isEmpty else {
            throw AscError.invalidInput(
                "No beta groups found for names \(groupNames) and app IDs \(appIds)."
            )
        }

        var results: [ResultType] = []
        var errors: [Error] = []

        await withTaskGroup(of: Result<ResultType, Error>.self) { group in
            for betaGroup in betaGroups {
                let endpoint = CreateBetaTesterEndpoint.create(
                    email: email,
                    firstName: first,
                    lastName: last,
                    groupId: betaGroup.id
                )

                group.addTask {
                    do {
                        return .success(
                            try await Network.shared.request(
                                endpoint: endpoint,
                                outputType: outputType,
                            )
                        )
                    } catch {
                        return .failure(error)
                    }
                }
            }

            for await result in group {
                switch result {
                case .success(let result): results.append(result)
                case .failure(let error): errors.append(error)
                }
            }
        }

        if !errors.isEmpty {
            throw AscError.requestFailed(underlyingErrors: errors)
        }
    }
}
