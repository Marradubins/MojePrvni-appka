import Foundation

final class Storage: ObservableObject {
    @Published var decks: [Deck] = []
    @Published var cards: [Card] = []

    static let shared = Storage()

    private init() {
        if let loadedDecks = try? loadDecks(),
           let loadedCards = try? loadCards() {
            DispatchQueue.main.async {
                self.decks = loadedDecks
                self.cards = loadedCards
            }
        } else {
            DispatchQueue.main.async {
                self.decks = SampleData.decks
                self.cards = SampleData.cards
                self.saveDecks()
                self.saveCards()
            }
        }
    }

    func cards(in deck: Deck) -> [Card] {
        cards.filter { $0.deckId == deck.id }
    }

    func addCard(text: String, to deck: Deck) {
        let newCard = Card(id: UUID(), deckId: deck.id, text: text, createdAt: Date())
        DispatchQueue.main.async {
            self.cards.append(newCard)
            self.saveCards()
        }
    }

    func addDeck(name: String, emoji: String, colorHex: String) {
        let newDeck = Deck(id: UUID(), name: name, emoji: emoji, colorHex: colorHex, createdAt: Date())
        DispatchQueue.main.async {
            self.decks.append(newDeck)
            self.saveDecks()
        }
    }

    func removeCard(_ card: Card) {
        DispatchQueue.main.async {
            self.cards.removeAll { $0.id == card.id }
            self.saveCards()
        }
    }

    func removeDeck(_ deck: Deck) {
        DispatchQueue.main.async {
            self.decks.removeAll { $0.id == deck.id }
            self.cards.removeAll { $0.deckId == deck.id }
            self.saveDecks()
            self.saveCards()
        }
    }

    func nextCard(after current: Card?, in deck: Deck) -> Card? {
        let deckCards = cards(in: deck)
        guard !deckCards.isEmpty else { return nil }
        guard let current = current else { return deckCards.first }

        if let currentIndex = deckCards.firstIndex(where: { $0.id == current.id }) {
            let nextIndex = (currentIndex + 1) % deckCards.count
            return deckCards[nextIndex]
        } else {
            return deckCards.first
        }
    }

    // MARK: - Persistence Helpers

    private var decksURL: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0].appendingPathComponent("decks.json")
    }

    private var cardsURL: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0].appendingPathComponent("cards.json")
    }

    private func loadDecks() throws -> [Deck] {
        let data = try Data(contentsOf: decksURL)
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try decoder.decode([Deck].self, from: data)
    }

    private func loadCards() throws -> [Card] {
        let data = try Data(contentsOf: cardsURL)
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        return try decoder.decode([Card].self, from: data)
    }

    private func saveDecks() {
        DispatchQueue.global(qos: .background).async {
            do {
                let encoder = JSONEncoder()
                encoder.dateEncodingStrategy = .iso8601
                encoder.outputFormatting = [.prettyPrinted]
                let data = try encoder.encode(self.decks)
                try data.write(to: self.decksURL, options: [.atomicWrite])
            } catch {
                // Handle error silently or add logging if desired
            }
        }
    }

    private func saveCards() {
        DispatchQueue.global(qos: .background).async {
            do {
                let encoder = JSONEncoder()
                encoder.dateEncodingStrategy = .iso8601
                encoder.outputFormatting = [.prettyPrinted]
                let data = try encoder.encode(self.cards)
                try data.write(to: self.cardsURL, options: [.atomicWrite])
            } catch {
                // Handle error silently or add logging if desired
            }
        }
    }
}
