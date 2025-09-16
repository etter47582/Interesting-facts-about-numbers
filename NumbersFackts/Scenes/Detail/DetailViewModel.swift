//(c) Copyright PopAppFactory 2023


import Foundation

@MainActor
class DetailViewModel: ObservableObject {
  @Published var fact: FactModel

  init(fact: FactModel) {
    self.fact = fact
  }
}
