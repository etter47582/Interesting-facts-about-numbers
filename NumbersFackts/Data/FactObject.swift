//(c) Copyright PopAppFactory 2023


import Foundation
import RealmSwift

class FactObject: Object, Identifiable {
  @Persisted(primaryKey: true) var id: UUID
  @Persisted var numberText: String
  @Persisted var factText: String
  @Persisted var createdAt: Date

  convenience init(numberText: String, factText: String) {
    self.init()
    self.id = UUID()
    self.numberText = numberText
    self.factText = factText
    self.createdAt = Date()
  }
}
