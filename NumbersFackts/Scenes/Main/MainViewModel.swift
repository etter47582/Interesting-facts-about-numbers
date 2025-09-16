//(c) Copyright PopAppFactory 2023


import Foundation


@MainActor
class MainViewModel: ObservableObject {
  @Published var inputNumber: String = ""
  @Published var history: [FactModel] = []
  @Published var isLoading: Bool = false
  @Published var errorMessage: String?

  private let realmManager = RealmManager()

  init() {
    loadHistory()
  }

  func loadHistory() {
    history = realmManager.loadFacts()
  }

  func fetchFactForInput() async {
    let trimmed = inputNumber.trimmingCharacters(in: .whitespacesAndNewlines)
    guard !trimmed.isEmpty else {
      errorMessage = "Enter a number"
      return
    }
    await fetchFact(for: trimmed)
  }

  func fetchRandomFact() async {
    await fetchRandom()
  }

  private func fetchFact(for number: String) async {
    isLoading = true
    errorMessage = nil
    do {
      let fact = try await NumbersAPI.fetchFact(for: number)
      realmManager.saveFact(numberText: number, factText: fact)
      loadHistory()
    } catch {
      errorMessage = "Error: \(error.localizedDescription)"
    }
    isLoading = false
  }

  private func fetchRandom() async {
    isLoading = true
    errorMessage = nil
    do {
      let fact = try await NumbersAPI.fetchRandomMathFact()
      let firstToken = fact.split(separator: " ").first.map(String.init) ?? "random"
      realmManager.saveFact(numberText: firstToken, factText: fact)
      loadHistory()
    } catch {
      errorMessage = "Error: \(error.localizedDescription)"
    }
    isLoading = false
  }

  func delete(at offsets: IndexSet) {
    for index in offsets {
      let item = history[index]
      realmManager.deleteFact(by: item.id)
    }
    loadHistory()
  }
}

