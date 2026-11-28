import MLXLMCommon
import XCTest

final class ToolCallDecodingTests: XCTestCase {
  func testMultilineToolCallDecodesWhenStreamed() {
    let processor = ToolCallProcessor()
    let chunks = [
      "<tool_call>\n",
      "{\n",
      "  \"name\": \"get_weather_data\",\n",
      "  \"arguments\": {\n",
      "    \"location\": \"New Delhi\"\n",
      "  }\n",
      "}\n",
      "</tool_call>",
    ]

    for chunk in chunks {
      _ = processor.processChunk(chunk)
    }

    XCTAssertEqual(processor.toolCalls.count, 1)
    XCTAssertEqual(processor.toolCalls.first?.function.name, "get_weather_data")
    XCTAssertEqual(processor.toolCalls.first?.function.arguments["location"], .string("New Delhi"))
  }
}
