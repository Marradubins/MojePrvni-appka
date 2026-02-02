import SwiftUI
import Foundation

struct Card: Identifiable, Codable, Hashable {
    let id: UUID
    let text: String
    let createdAt: Date
    let deckID: UUID
}

struct Deck: Identifiable, Codable, Hashable {
    let id: UUID
    let name: String
    let emoji: String
    let colorHex: String

    var color: Color {
        Color(hex: colorHex) ?? .accentColor
    }
}

extension Color {
    init?(hex: String) {
        var hexString = hex.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()

        if hexString.hasPrefix("#") {
            hexString.removeFirst()
        }

        guard hexString.count == 6 else {
            return nil
        }

        var rgbValue: UInt64 = 0
        guard Scanner(string: hexString).scanHexInt64(&rgbValue) else {
            return nil
        }

        let red = Double((rgbValue & 0xFF0000) >> 16) / 255.0
        let green = Double((rgbValue & 0x00FF00) >> 8) / 255.0
        let blue = Double(rgbValue & 0x0000FF) / 255.0

        self.init(red: red, green: green, blue: blue)
    }
}

struct SampleData {
    static let decks: [Deck] = [
        Deck(
            id: UUID(uuidString: "D1000000-0000-0000-0000-000000000001")!,
            name: "Spicy",
            emoji: "🌶",
            colorHex: "#E74C3C"
        ),
        Deck(
            id: UUID(uuidString: "D2000000-0000-0000-0000-000000000002")!,
            name: "Rodinné",
            emoji: "👨‍👩‍👧‍👦",
            colorHex: "#27AE60"
        ),
        Deck(
            id: UUID(uuidString: "D3000000-0000-0000-0000-000000000003")!,
            name: "Ze života",
            emoji: "🌍",
            colorHex: "#2980B9"
        )
    ]

    static let cards: [Card] = [
        // Spicy (deckID: D1000000-0000-0000-0000-000000000001)
        Card(
            id: UUID(uuidString: "C1000001-0000-0000-0000-000000000001")!,
            text: "Never have I ever kissed someone on the first date",
            createdAt: Date(),
            deckID: decks[0].id
        ),
        Card(
            id: UUID(uuidString: "C1000002-0000-0000-0000-000000000002")!,
            text: "Never have I ever sent a flirty text to the wrong person",
            createdAt: Date(),
            deckID: decks[0].id
        ),
        Card(
            id: UUID(uuidString: "C1000003-0000-0000-0000-000000000003")!,
            text: "Never have I ever had a one-night stand",
            createdAt: Date(),
            deckID: decks[0].id
        ),
        Card(
            id: UUID(uuidString: "C1000004-0000-0000-0000-000000000004")!,
            text: "Never have I ever lied about my relationship status",
            createdAt: Date(),
            deckID: decks[0].id
        ),
        Card(
            id: UUID(uuidString: "C1000005-0000-0000-0000-000000000005")!,
            text: "Never have I ever hooked up with someone I met online",
            createdAt: Date(),
            deckID: decks[0].id
        ),

        // Rodinné (deckID: D2000000-0000-0000-0000-000000000002)
        Card(
            id: UUID(uuidString: "C2000001-0000-0000-0000-000000000001")!,
            text: "Never have I ever lied to my parents",
            createdAt: Date(),
            deckID: decks[1].id
        ),
        Card(
            id: UUID(uuidString: "C2000002-0000-0000-0000-000000000002")!,
            text: "Never have I ever broken a family heirloom",
            createdAt: Date(),
            deckID: decks[1].id
        ),
        Card(
            id: UUID(uuidString: "C2000003-0000-0000-0000-000000000003")!,
            text: "Never have I ever stayed out past curfew",
            createdAt: Date(),
            deckID: decks[1].id
        ),
        Card(
            id: UUID(uuidString: "C2000004-0000-0000-0000-000000000004")!,
            text: "Never have I ever had a family argument in public",
            createdAt: Date(),
            deckID: decks[1].id
        ),
        Card(
            id: UUID(uuidString: "C2000005-0000-0000-0000-000000000005")!,
            text: "Never have I ever borrowed money from a family member",
            createdAt: Date(),
            deckID: decks[1].id
        ),

        // Ze života (deckID: D3000000-0000-0000-0000-000000000003)
        Card(
            id: UUID(uuidString: "C3000001-0000-0000-0000-000000000001")!,
            text: "Never have I ever missed a flight",
            createdAt: Date(),
            deckID: decks[2].id
        ),
        Card(
            id: UUID(uuidString: "C3000002-0000-0000-0000-000000000002")!,
            text: "Never have I ever lost my phone",
            createdAt: Date(),
            deckID: decks[2].id
        ),
        Card(
            id: UUID(uuidString: "C3000003-0000-0000-0000-000000000003")!,
            text: "Never have I ever worked a job I hated",
            createdAt: Date(),
            deckID: decks[2].id
        ),
        Card(
            id: UUID(uuidString: "C3000004-0000-0000-0000-000000000004")!,
            text: "Never have I ever gone on a spontaneous trip",
            createdAt: Date(),
            deckID: decks[2].id
        ),
        Card(
            id: UUID(uuidString: "C3000005-0000-0000-0000-000000000005")!,
            text: "Never have I ever cooked a meal for more than 10 people",
            createdAt: Date(),
            deckID: decks[2].id
        )
    ]
}
