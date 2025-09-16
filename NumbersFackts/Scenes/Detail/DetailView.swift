//(c) Copyright PopAppFactory 2023


import SwiftUI

struct DetailView: View {
  @ObservedObject var viewModel: DetailViewModel
  @Environment(\.presentationMode) var presentation

  var body: some View {
    NavigationView {
      VStack(alignment: .leading, spacing: 16) {
        Text(viewModel.fact.numberText)
          .font(.largeTitle)
          .bold()
        ScrollView {
          Text(viewModel.fact.factText)
            .font(.body)
            .padding(.bottom, 20)
        }
        Spacer()
      }
      .padding()
      .navigationBarTitle("Fact", displayMode: .inline)
      .navigationBarItems(trailing: Button("Close") {
        presentation.wrappedValue.dismiss()
      })
    }
  }
}
