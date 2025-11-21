/// Datarace free, deadlock free reader-writer. But you can only use it via async-await.
public actor ActorReaderWriter<Value> {
    private var value: Value

    public init(value: Value) {
        self.value = value
    }

    public func write<R>(_ body: (inout Value) -> R) -> R {
        body(&value)
    }

    public func read() -> Value {
        value
    }
}
