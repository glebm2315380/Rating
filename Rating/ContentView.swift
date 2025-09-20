import SwiftUI

struct ContentView: View {
	@State private var amountOfStars: Int = 5
	
	var body: some View {
		VStack(spacing: .zero) {
			bodyView
		}
		.padding(.horizontal, 16)
		.frame(maxWidth: .infinity, maxHeight: .infinity)
		.background(.userGreen)
}
	
	private var bodyView: some View {
			VStack {
				ratingContainer
				textCotainer
				buttonsCotainer
			}
			.padding(.horizontal, 16)
			.padding(.vertical, 32)
			.background(.white)
			.foregroundStyle(.white)
			.clipShape(.rect(cornerRadius: 8))
	}
	
	private var ratingContainer: some View {
		HStack(spacing: -14) {
			ForEach(0..<amountOfStars, id: \.self) {stars in
				Image(systemName: "star.fill")
			}
			.foregroundStyle(.star)
			.font(.system(size: 25))
			.frame(width: 50, height: 32)
		}
	}
	
	private var textCotainer: some View {
		VStack(spacing: 16) {
			Text("Rate our app")
				.padding(.top, 32)
				.font(.system(size: 30))
				.font(.title)
				.fontWeight(.semibold)
				.foregroundStyle(.black)
			
			Text("Consequat velit qui adipisicing sunt do reprehenderit ad laborum tempor ullamco exercitation. Ullamco tempor adipisicing et voluptate duis sit esse aliqua esse ex dolore esse. Consequat velit qui adipisicing sunt.")
				.padding(.bottom, 45)
				.font(.system(size: 16))
				.multilineTextAlignment(.center)
				.foregroundStyle(.gray)
				}
	}
	
	private var buttonsCotainer: some View {
		VStack(spacing: 18) {
			Button {
				print("clicked")
			} label: {
				Text("I love it!")
			}
			.padding(.vertical,16)
			.frame(maxWidth: .infinity)
			.font(.callout)
			.fontWeight(.semibold)
			.background(.userGreen)
			.clipShape(.rect(cornerRadius: 100))
			
			Button {
				print("got to know")
			} label : {
				Text("Don’t like the app? Let us know.")
					.foregroundStyle(.userGreen)
					.fontWeight(.semibold)
					
			}
		}
	}
}

#Preview {
	ContentView()
}
