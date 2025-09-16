//(c) Copyright PopAppFactory 2023


import Foundation

struct FactModel: Identifiable, Equatable {
  let id: UUID
  let numberText: String
  let factText: String
  let createdAt: Date
}

extension FactModel {
  init(from object: FactObject) {
    self.id = object.id
    self.numberText = object.numberText
    self.factText = object.factText
    self.createdAt = object.createdAt
  }
}
