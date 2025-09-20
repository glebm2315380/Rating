//
//  RatingApp.swift
//  Rating
//
//  Created by Глеб Моргунов on 12.09.25.
//

import SwiftUI

@main
struct RatingApp: App {
	@State private var reportViewModel = ReportViewModel(amountOfStars: 3, showAlert: true)
    var body: some Scene {
        WindowGroup {
			NavigationStack {
				ReportView(viewModel: reportViewModel)
			}
        }
    }
}
