import SwiftUI

struct DeckPickerView: View {
    @EnvironmentObject var storage: Storage
    @State private var showingAddDeck = false

    var body: some View {
        NavigationStack {
            List(storage.decks) { deck in
                NavigationLink(value: deck) {
                    HStack {
                        Text(deck.emoji)
                        Text(deck.name)
                    }
                }
            }
            .navigationTitle("Decks")
            .navigationDestination(for: Deck.self) { deck in
                CardGameView(deck: deck)
            }
            .toolbar {
                Button {
                    showingAddDeck = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $showingAddDeck) {
                AddDeckView()
                    .environmentObject(storage)
            }
        }
    }
}

struct CardGameView: View {
    let deck: Deck
    @EnvironmentObject var storage: Storage
    @State private var current: Card?
    @State private var showingAddCard = false

    var body: some View {
        VStack(spacing: 20) {
            Text(deck.title)
                .font(.largeTitle)
                .bold()

            RoundedRectangle(cornerRadius: 20)
                .fill(Color.white)
                .shadow(radius: 5)
                .overlay {
                    if let current = current {
                        Text(current.text)
                            .font(.title2)
                            .padding()
                            .multilineTextAlignment(.center)
                    } else {
                        Text("No cards yet")
                            .foregroundColor(.gray)
                            .italic()
                    }
                }
                .frame(height: 200)
                .padding(.horizontal)

            HStack(spacing: 30) {
                Button("Previous") {
                    if let current {
                        current = storage.previousCard(before: current, in: deck)
                    }
                }
                .disabled(current == nil)

                Button("Next") {
                    if let current {
                        current = storage.nextCard(after: current, in: deck)
                    }
                }
                .disabled(current == nil)
            }

            Button("Add Question") {
                showingAddCard = true
            }
            .padding(.top, 30)
            .buttonStyle(.borderedProminent)
        }
        .padding()
        .onAppear {
            current = storage.firstCard(in: deck)
        }
        .sheet(isPresented: $showingAddCard) {
            AddCardView(deck: deck)
                .environmentObject(storage)
        }
        .background(Color(deck.color))
        .ignoresSafeArea()
    }
}

struct AddCardView: View {
    let deck: Deck
    @EnvironmentObject var storage: Storage
    @Environment(\.dismiss) var dismiss
    @State private var text = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Question") {
                    TextEditor(text: $text)
                        .frame(minHeight: 100)
                }
            }
            .navigationTitle("Add Card")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        storage.addCard(to: deck, text: text)
                        dismiss()
                    }
                    .disabled(text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct AddDeckView: View {
    @EnvironmentObject var storage: Storage
    @Environment(\.dismiss) var dismiss
    @State private var name = ""
    @State private var emoji = ""
    @State private var colorHex = "#"

    var isNameValid: Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var isEmojiValid: Bool {
        emoji.isEmpty || emoji.unicodeScalars.count == 1
    }

    var isColorValid: Bool {
        colorHex.hasPrefix("#") && colorHex.count == 7
    }

    var canSave: Bool {
        isNameValid && isEmojiValid && isColorValid
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Name") {
                    TextField("Name", text: $name)
                        .autocapitalization(.words)
                }

                Section("Emoji") {
                    TextField("Emoji (optional)", text: $emoji)
                        .disableAutocorrection(true)
                        .textInputAutocapitalization(.never)
                }

                Section("Color Hex") {
                    TextField("#RRGGBB", text: $colorHex)
                        .disableAutocorrection(true)
                        .textInputAutocapitalization(.never)
                        .autocapitalization(.none)
                }
            }
            .navigationTitle("Add Deck")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let validEmoji = isEmojiValid ? emoji : ""
                        storage.addDeck(name: name, emoji: validEmoji, colorHex: colorHex)
                        dismiss()
                    }
                    .disabled(!canSave)
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    DeckPickerView()
        .environmentObject(Storage.shared)
}
