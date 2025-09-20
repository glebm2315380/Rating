//
//  ReportViewModel.swift
//  Rating
//
//  Created by Захар Литвинчук on 20.09.2025.
//

import SwiftUI

@Observable
final class ReportViewModel {
	private(set) var amountOfStars: Int
	var showSheet: Bool
	var showAlert: Bool
	
	init(
		amountOfStars: Int = 3,
		showSheet: Bool = false,
		showAlert: Bool = false
	) {
		self.amountOfStars = amountOfStars
		self.showSheet = showSheet
		self.showAlert = showAlert
	}
	
	func loveRating() {
		withAnimation {
			amountOfStars = 5
		}
	}
	
	func showFeedback() {
		showSheet = true
	}
	
	func dissmissFeedback() {
		showSheet = false
	}
}
