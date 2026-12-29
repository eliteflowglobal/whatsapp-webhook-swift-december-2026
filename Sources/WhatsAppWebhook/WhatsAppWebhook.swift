import Foundation

/// A minimal model for a WhatsApp Cloud API webhook envelope.
public struct WhatsAppWebhookEnvelope: Decodable, Sendable {
    public let object: String
    public let entry: [Entry]

    public struct Entry: Decodable, Sendable {
        public let id: String
        public let changes: [Change]
    }

    public struct Change: Decodable, Sendable {
        public let field: String
        public let value: Value
    }

    public struct Value: Decodable, Sendable {
        public let messagingProduct: String?
        public let messages: [Message]?
        public let statuses: [Status]?

        private enum CodingKeys: String, CodingKey {
            case messagingProduct = "messaging_product"
            case messages
            case statuses
        }
    }

    public struct Message: Decodable, Sendable {
        public let from: String
        public let id: String
        public let timestamp: String
        public let type: String
        public let text: TextBody?
    }

    public struct TextBody: Decodable, Sendable {
        public let body: String
    }

    public struct Status: Decodable, Sendable {
        public let id: String
        public let status: String
        public let timestamp: String
        public let recipientId: String?

        private enum CodingKeys: String, CodingKey {
            case id, status, timestamp
            case recipientId = "recipient_id"
        }
    }

    /// All incoming text messages in the envelope, in payload order.
    public var textMessages: [Message] {
        entry.flatMap(\.changes).flatMap { $0.value.messages ?? [] }.filter { $0.text != nil }
    }
}
