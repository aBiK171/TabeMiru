//
//  NetworkError.swift
//  TabeMiru
//
//  Created by Abboskhon Rakhimov on 18/08/26.
//

import Foundation

enum NetworkError: Error {

    case unauthorized
    case notFound
    case badResponse
    case serverError(String)
}
