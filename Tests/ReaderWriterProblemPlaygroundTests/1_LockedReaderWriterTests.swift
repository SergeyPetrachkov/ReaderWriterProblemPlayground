import Foundation
import ReaderWriterProblemPlayground
import Testing

struct LockedReaderWriterTests{

    @Test
    func array_concurrentPerform() {
        let sut = LockedReaderWriter(value: [Int]())
        DispatchQueue.concurrentPerform(iterations: 10) { iteration in
            sut.write { array in
                print("Writing to \(array) from: ", Thread.current)
                array.append(iteration)
            }
            sut.read { array in
                print("Reading \(array) from: ", Thread.current)
                return array
            }
        }
    }

    @Test
    func array_taskGroup() async {
        let sut = LockedReaderWriter(value: [Int]())
        await withTaskGroup { group in
            for iteration in 0..<10 {
                group.addTask {
                    sut.write { array in
                        print("Writing to \(array) from: ", Thread.current)
                        array.append(iteration)
                    }
                    sut.read { array in
                        print("Reading \(array) from: ", Thread.current)
                        return array
                    }
                }
            }
        }
    }

    @Test
    func int_concurrentPerform() {
        let sut = LockedReaderWriter(value: 0)
        DispatchQueue.concurrentPerform(iterations: 10) { iteration in
            sut.write { value in
                print("Writing to \(value) from: ", Thread.current)
                value += 1
            }
            sut.read { value in
                print("Reading \(value) from: ", Thread.current)
                return value
            }
        }
    }

    @Test
    func int_taskGroup() async {
        let sut = LockedReaderWriter(value: 0)
        await withTaskGroup { group in
            for _ in 0..<10 {
                group.addTask {
                    sut.write { value in
                        print("Writing to \(value) from: ", Thread.current)
                        value += 1
                    }
                    sut.read { value in
                        print("Reading \(value) from: ", Thread.current)
                        return value
                    }
                }
            }
        }
    }

    @Test
    func deadlock() {
        let sut = LockedReaderWriter(value: 0)
        sut.write { value in
            let iMakeAMistakeAndReadValueLikeThis = sut.read { $0 }
            value = iMakeAMistakeAndReadValueLikeThis + 1
        }
    }
}

