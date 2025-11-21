import ReaderWriterProblemPlayground
import Testing

struct ActorReaderWriterTests {

    let iterations = 10

    @Test
    func array_taskGroup() async {
        let sut = ActorReaderWriter(value: [Int]())
        await withTaskGroup { group in
            for iteration in 0..<iterations {
                group.addTask {
                    await sut.write { array in
                        print(iteration)
                        array.append(iteration)
                    }
                }
                group.addTask {
                    _ = await sut.read()
                }
            }
        }
        let finalValue = await sut.read()
        print(finalValue)
    }

    @Test
    func noDeadlock() async throws {
        let sut = ActorReaderWriter(value: 0)

        await sut.write { value in
            // this will not even compile
            //let iMakeAMistakeAndReadValueLikeThis = sut.read()
            value += 1
        }
    }
}
