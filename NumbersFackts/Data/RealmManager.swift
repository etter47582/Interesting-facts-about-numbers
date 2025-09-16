//(c) Copyright PopAppFactory 2023


import RealmSwift
import Foundation

class RealmManager {
  private let realm: Realm

  init() {
    do {
      realm = try Realm()
    } catch {
      fatalError("Error initializing Realm: \(error)")
    }
  }

  // MARK: - Load

  func loadFacts() -> [FactModel] {
    let objects = realm.objects(FactObject.self)
      .sorted(byKeyPath: "createdAt", ascending: false)
    return objects.map { FactModel(from: $0) }
  }

  // MARK: - Save

  func saveFact(numberText: String, factText: String) {
    let object = FactObject(numberText: numberText, factText: factText)
    do {
      try realm.write {
        realm.add(object)
      }
    } catch {
      print("Saving error: \(error)")
    }
  }

  // MARK: - Delete

  func deleteFact(by id: UUID) {
    if let obj = realm.object(ofType: FactObject.self, forPrimaryKey: id) {
      do {
        try realm.write {
          realm.delete(obj)
        }
      } catch {
        print("Delete error: \(error)")
      }
    }
  }
}
