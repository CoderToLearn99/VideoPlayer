//
//  EnvironmentConfiguration.swift
//  VideoPlayer
//
//  Created by Kaveri Patil on 14/03/26.
//

enum EnvironmentConfiguration: Identifiable, CaseIterable {
    case baseURL
    
    var id: String {
        describingId
    }
    
    var key: String {
        switch self {
            case .baseURL:
            ParameterConstants.Environment.baseURL
        }
    }
}

