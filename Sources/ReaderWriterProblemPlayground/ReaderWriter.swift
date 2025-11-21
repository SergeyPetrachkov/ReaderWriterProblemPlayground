protocol ReaderWriter<Value>: Sendable {
    associatedtype Value

    func write<R>(_ body: (inout Value) -> R) -> R
    func read() -> Value
}
