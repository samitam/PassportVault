//
//  WalletHomeView.swift
//  PassportVault
//
//  Created by samita mandwe on 5/28/26.
//
import Foundation
import SwiftUI
import Combine

struct WalletHomeView: View {

    @StateObject var viewModel: WalletViewModel

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 20) {
                    ForEach(viewModel.documents) { document in
                        PassportCardView(document: document)
                    }
                }
                .padding()
            }
            .navigationTitle("PassportVault")
            .task {
                await viewModel.loadDocuments()
            }
        }
    }
}
