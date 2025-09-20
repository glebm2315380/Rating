import SwiftUI

struct ReportView: View {
	@State private var viewModel: ReportViewModel
	
	init(viewModel: ReportViewModel) {
		_viewModel = State(wrappedValue: viewModel)
	}
	
	var body: some View {
		VStack(spacing: .zero) {
			bodyView
		}
		.padding(.horizontal, 16)
		.frame(maxWidth: .infinity, maxHeight: .infinity)
		.background(.userGreen)
	}
	
	private var bodyView: some View {
		VStack(spacing: 45) {
			headerContainer
			buttonsContainer
		}
		.padding(.horizontal, 16)
		.padding(.vertical, 32)
		.background(.white)
		.clipShape(.rect(cornerRadius: 8))
		.alert(
			"Thank You!",
			isPresented: $viewModel.showAlert,
			actions: {
				Button("No problem", role: .destructive) {
					print("Ok!")
				}
			},
			message: {
				Text("We love you too!")
			}
		)
		.sheet(isPresented: $viewModel.showSheet) {
			NavigationStack {
				ReportSheet {
					viewModel.dissmissFeedback()
				}
			}
		}
	}
	
	private var headerContainer: some View {
		VStack(spacing: 32) {
			ratingContainer
			textContainer
		}
	}
	
	private var ratingContainer: some View {
		HStack(spacing: 8) {
			ForEach(0..<viewModel.amountOfStars, id: \.self) { stars in
				Image(systemName: "star.fill")
					.foregroundStyle(.star)
					.font(.system(size: 32))
					.frame(width: 32, height: 32)
			}
		}
	}
	
	private var textContainer: some View {
		VStack(spacing: 16) {
			Text("Rate our app")
				.font(.title)
				.fontWeight(.semibold)
				.foregroundStyle(.black)
			
			Text("Consequat velit qui adipisicing sunt do reprehenderit ad laborum tempor ullamco exercitation. Ullamco tempor adipisicing et voluptate duis sit esse aliqua esse ex dolore esse. Consequat velit qui adipisicing sunt.")
				.font(.callout)
				.multilineTextAlignment(.center)
				.foregroundStyle(.gray)
		}
	}
	
	private var buttonsContainer: some View {
		VStack(spacing: 18) {
			Button {
				viewModel.loveRating()
			} label: {
				Text("I love it!")
					.foregroundStyle(.white)
					.font(.callout)
					.fontWeight(.semibold)
					.padding(.vertical, 16)
			}
			.frame(maxWidth: .infinity)
			.background(.userGreen)
			.clipShape(.rect(cornerRadius: 100))
			
			Button {
				viewModel.showFeedback()
			} label : {
				Text("Don’t like the app? Let us know.")
					.foregroundStyle(.userGreen)
					.fontWeight(.semibold)
				
			}
		}
	}
}

#Preview {
	ReportView(viewModel: .init(showSheet: true))
}
