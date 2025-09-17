//(c) Copyright PopAppFactory 2023


import SwiftUI

struct MainView: View {
  @StateObject var vm = MainViewModel()

  @State private var showDetail: Bool = false
  @State private var selectedFact: FactModel?

  var body: some View {
    NavigationView {
      VStack {
        VStack(spacing: 12) {
          TextField("Enter number", text: $vm.inputNumber)
            .keyboardType(.numbersAndPunctuation)
            .textFieldStyle(RoundedBorderTextFieldStyle())
            .padding(.horizontal)

          HStack {
            GeometryReader { geometry in
              Button(action: { Task { await vm.fetchFactForInput() } }) {
                Text("Get fact")
                  .frame(maxWidth: .infinity, maxHeight: geometry.size.height)
                  .padding()
                  .background(Color.blue)
                  .foregroundColor(.white)
                  .cornerRadius(8)
              }
            }
            Button(action: { Task { await vm.fetchRandomFact() } }) {
              Text("Get fact about random number")
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.gray)
                .foregroundColor(.white)
                .cornerRadius(8)
            }

          }
          .fixedSize(horizontal: false, vertical: true)
          .padding(.horizontal)
        }
        .padding(.top)

        Divider().padding(.vertical, 8)

        List {
          ForEach(vm.history) { item in
            Button {
              selectedFact = item
            } label: {
              VStack(alignment: .leading) {
                Text(item.numberText)
                  .font(.headline)
                Text(item.factText)
                  .lineLimit(1)
                  .font(.subheadline)
                  .foregroundColor(.secondary)
              }
            }
          }
          .onDelete(perform: vm.delete)
        }
      }
      .navigationTitle("Interesting facts")
      .toolbar { EditButton() }
      .sheet(item: $selectedFact) { fact in
        DetailView(viewModel: DetailViewModel(fact: fact))
      }
      .alert(isPresented: Binding(
        get: { vm.errorMessage != nil },
        set: { if !$0 { vm.errorMessage = nil } }
      )) {
        Alert(
          title: Text("Error"),
          message: Text(vm.errorMessage ?? ""),
          dismissButton: .default(Text("ОК"))
        )
      }
    }
  }
}
