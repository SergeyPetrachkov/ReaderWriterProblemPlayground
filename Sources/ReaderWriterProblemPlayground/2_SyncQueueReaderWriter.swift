import Dispatch

public final class SyncQueueReaderWriter<Value: Sendable>: ReaderWriter {

    private let queue = DispatchQueue(
        label: "SyncQueueReaderWriter"
    )

    private nonisolated(unsafe) var value: Value

    public init(value: Value) {
        self.value = value
    }

    /// Write a value. Don't call `read` or nested `write` function inside of the `body` closure. This will lead to a deadlock.
    public func write<R>(_ body: (inout Value) -> R) -> R {
        queue.sync {
            body(&value)
        }
    }

    /// Read a value. Don't call this function from inside the synchronization queue. This will lead to a deadlock.
    @discardableResult
    public func read() -> Value {
        queue.sync {
            value
        }
    }
}

