import Byte
public import Coder
public import HTTP
public import HTTP_Router
import IETF_RFC_8259
public import IETF_RFC_9110
import JSON

extension E2B.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension E2B.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = E2B.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> E2B.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: E2B.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try E2B.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, code: explanation?.name ?? explanation?.code?.value.string, reason: explanation?.message)
    }

    public func serialize(_ output: E2B.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let code, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard code != nil || reason != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try E2B.Failure.Explanation.coder.serialize(E2B.Failure.Explanation(name: code, message: reason), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension E2B.Failure.Refusal: Swift.Equatable {}
extension E2B.Failure.Refusal: Swift.Hashable {}
