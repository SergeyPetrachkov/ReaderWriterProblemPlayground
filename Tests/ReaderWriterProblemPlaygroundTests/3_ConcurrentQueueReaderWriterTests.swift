import Testing
import Foundation
import ReaderWriterProblemPlayground

struct ConcurrentQueueReaderWriterTests {

    let iterations = 10

    @Test
    func array_concurrentPerform() {
        let sut = ConcurrentQueueReaderWriter(value: [Int]())
        DispatchQueue.concurrentPerform(iterations: iterations) { iteration in
            sut.write { array in
                print(iteration)
                array.append(iteration)
            }
            sut.read()
        }
        print(sut.read())
    }

    @Test
    func array_taskGroup() async {
        let sut = ConcurrentQueueReaderWriter(value: [Int]())
        await withTaskGroup { group in
            for iteration in 0..<iterations {
                group.addTask {
                    sut.write { array in
                        print(iteration)
                        array.append(iteration)
                    }
                }
                group.addTask {
                    sut.read()
                }
            }
        }
        print(sut.read())
    }

    @Test
    func int_concurrentPerform() {
        let sut = ConcurrentQueueReaderWriter(value: 0)
        DispatchQueue.concurrentPerform(iterations: iterations) { iteration in
            sut.write { value in
                value += 1
            }
            sut.read()
        }
        #expect(sut.read() == iterations)
    }

    @Test
    func int_taskGroup() async {
        let sut = ConcurrentQueueReaderWriter(value: 0)
        await withTaskGroup { group in
            for _ in 0..<iterations {
                group.addTask {
                    sut.write { value in
                        value += 1
                    }
                    sut.read()
                }
            }
        }
        #expect(sut.read() == iterations)
    }

    @Test
    func deadlock() async throws {
        let sut = ConcurrentQueueReaderWriter(value: 0)

        sut.write { value in
            let iMakeAMistakeAndReadValueLikeThis = sut.read()
            value = iMakeAMistakeAndReadValueLikeThis + 1
        }
    }
}
