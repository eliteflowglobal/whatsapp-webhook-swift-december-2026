import XCTest
@testable import WhatsAppWebhook

final class WhatsAppWebhookTests: XCTestCase {
    func testDecodesTextMessage() throws {
        let json = """
        {"object":"whatsapp_business_account","entry":[{"id":"1","changes":[{"field":"messages","value":{"messaging_product":"whatsapp","messages":[{"from":"919999999999","id":"wamid.1","timestamp":"1798540000","type":"text","text":{"body":"Hello"}}]}}]}]}
        """
        let envelope = try JSONDecoder().decode(WhatsAppWebhookEnvelope.self, from: Data(json.utf8))
        XCTAssertEqual(envelope.textMessages.first?.text?.body, "Hello")
    }
}
