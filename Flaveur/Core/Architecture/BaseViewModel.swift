//
//  BaseViewModel.swift
//  Flaveur
//
//  Created by mac on 31/05/26.
//

import Foundation

/// A structural placeholder type representing an operation that completes successfully without returning data.
struct EmptyResponse: Equatable {}

/// Unified base ViewModel providing reactive loading, error, and async task execution state.
@MainActor
class BaseViewModel<DataType: Equatable>: ObservableObject {
    @Published var state: ViewState<DataType> = .idle
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var showErrorAlert: Bool = false

    /// Executes an async throwing operation while keeping loading and error states synchronized.
    @discardableResult
    func executeTask<T>(
        _ task: () async throws -> T,
        onSuccess: ((T) -> Void)? = nil
    ) async -> Bool {
        isLoading = true
        errorMessage = nil
        state = .loading

        defer {
            isLoading = false
        }

        do {
            let result = try await task()
            if let typedResult = result as? DataType {
                state = .success(typedResult)
            } else if DataType.self == EmptyResponse.self, let empty = EmptyResponse() as? DataType {
                state = .success(empty)
            }
            onSuccess?(result)
            return true
        } catch let error as NetworkError {
            handleErrorMessage(error.errorDescription ?? "Network request failed.")
            return false
        } catch {
            handleErrorMessage(error.localizedDescription)
            return false
        }
    }

    private func handleErrorMessage(_ message: String) {
        errorMessage = message
        showErrorAlert = true
        state = .error(message)
    }
}
