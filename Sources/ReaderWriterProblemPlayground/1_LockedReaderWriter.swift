import os

public struct LockedReaderWriter<Value>: Sendable {

    // Uses os_unfair_lock under the hood. It's not a recursive lock.
    // Attempting to lock it again from the same thread while the lock is already locked will crash.
    let value: OSAllocatedUnfairLock<Value>

    public init(value: Value) {
        self.value = .init(uncheckedState: value)
    }

    /// Write a value. Don't call `read` or nested `write` inside of the body closure. This will lead to a deadlock.
    public func write<R>(_ body: (inout Value) throws -> R) rethrows -> R {
        try value.withLockUnchecked(body)
    }

    /// Read the current value. Don't call `read` or nested `write` inside of the body closure. This will lead to a deadlock.
    @discardableResult
    public func read<R>(_ body: (Value) throws -> R) rethrows -> R {
        try value.withLockUnchecked { try body($0) }
    }
}

