//
//  ReportSheet.swift
//  Rating
//
//  Created by Захар Литвинчук on 20.09.2025.
//

import SwiftUI

struct ReportSheet: View {
	@State private var text: String = ""
	var action: () -> Void
	
	var body: some View {
		bodyView
			.navigationTitle("Feedback")
			.presentationDragIndicator(.visible)
	}
	
	private var bodyView: some View {
		Form {
			Section {
				TextField("What you didn't like in our app?", text: $text)

				Toggle("Include logs",isOn: .constant(true))

				Button("Send") {
					action()
				}
			}
		}
	}
	
}

#Preview {
	ReportSheet {
		print("Report send successfully!")
	}
}
