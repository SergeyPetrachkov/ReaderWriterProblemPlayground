import Foundation

public final class UnprotectedReaderWriter<Value>: ReaderWriter {

    private nonisolated(unsafe) var mutableState: Value

    public init(value: Value) {
        self.mutableState = value
    }

    public func write<R>(_ body: (inout Value) -> R) -> R {
        body(&mutableState)
    }

    @discardableResult
    public func read() -> Value {
        mutableState
    }
}

public final class UnprotectedIntReaderWriter: @unchecked Sendable {

    private var mutableState: Int = 0

    public init() {

    }

    @discardableResult
    public func read() -> Int {
        mutableState
    }

    public func write() {
        mutableState += 1
    }
}

public final class UnprotectedArrayReaderWriter: @unchecked Sendable {

    private var mutableState: [Int] = []

    public init() {

    }

    @discardableResult
    public func read() -> [Int] {
        return (mutableState)
    }

    public func write() {
        mutableState.append(1)
    }
}

public final class UnprotectedStringReaderWriter: @unchecked Sendable {

    private var mutableState: String = ""

    public init() {

    }

    @discardableResult
    public func read() -> String {
        mutableState
    }

    public func write() {
        mutableState += "1"
    }
}

