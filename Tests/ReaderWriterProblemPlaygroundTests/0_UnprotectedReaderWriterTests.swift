import Testing
import Foundation
import ReaderWriterProblemPlayground

struct UnprotectedGenericTests {

    let iterations = 10000

    @Test
    func testWriteAndReadInt() {
        let sut = UnprotectedReaderWriter<Int>(value: 0)
        DispatchQueue.concurrentPerform(iterations: iterations) { index in
            //trace()
            sut.write { currentValue in currentValue += 1 }
            sut.read()
        }
        print(sut.read())
    }

    // This will crash!
    @Test
    func testWriteAndReadString() {
        let sut = UnprotectedReaderWriter<String>(value: "")
        DispatchQueue.concurrentPerform(iterations: iterations) { index in
            //trace()
            sut.write { currentValue in currentValue += "1" }
            sut.read()
        }
        print(sut.read())
    }

    // This will crash!
    @Test
    func testWriteAndReadArray() {
        let sut = UnprotectedReaderWriter<[Int]>(value: [0])
        DispatchQueue.concurrentPerform(iterations: iterations) { index in
            //trace()
            sut.write { currentValue in
                currentValue[0] += 1
            }
            sut.read()
        }
        print(sut.read())
    }

    @Test
    func testWriteAndReadInlineArray() {
        if #available(macOS 26.0, iOS 26.0, *) {
            let sut = UnprotectedReaderWriter<InlineArray<1, Int>>(value: [0])
            DispatchQueue.concurrentPerform(iterations: iterations) { index in
                //trace()
                sut.write { currentValue in
                    currentValue[0] += 1
                }
                sut.read()
            }
            print(sut.read())
        } else {
            // Fallback on earlier versions
        }
    }
}

struct UnprotectedReaderWriterIntTests {
    let sut = UnprotectedIntReaderWriter()
    let iterations = 10000

    @Test
    func testWriteAndRead() {
        DispatchQueue.concurrentPerform(iterations: iterations) { index in
            //trace()
            sut.write()
            sut.read()
        }
    }

    @Test
    func testWriteAndReadAsync() async {
        await withTaskGroup { group in
            for _ in 0..<iterations {
                group.addTask {
                    //trace()
                    sut.write()
                }
                group.addTask {
                    //trace()
                    sut.read()
                }
            }
        }
    }
}

struct UnprotectedReaderWriterArrayTests {
    let sut = UnprotectedArrayReaderWriter()
    let iterations = 10000

    @Test
    func testWriteAndRead() {
        DispatchQueue.concurrentPerform(iterations: iterations) { index in
            //trace()
            sut.write()
            sut.read()
        }
    }

    @Test
    func testWriteAndReadAsync() async {
        await withTaskGroup { group in
            for _ in 0..<iterations {
                group.addTask {
                    //trace()
                    sut.write()
                }
                group.addTask {
                    //trace()
                    sut.read()
                }
            }
        }
    }
}

struct UnprotectedReaderWriterStringTests {
    let sut = UnprotectedStringReaderWriter()
    let iterations = 10000

    @Test
    func testWriteAndRead() {
        DispatchQueue.concurrentPerform(iterations: iterations) { index in
            //trace()
            sut.write()
            sut.read()
        }
    }

    @Test
    func testWriteAndReadAsync() async {
        await withTaskGroup { group in
            for _ in 0..<iterations {
                group.addTask {
                    //trace()
                    sut.write()
                }
                group.addTask {
                    //trace()
                    sut.read()
                }
            }
        }
    }
}


func trace(line: Int = #line, function: StaticString = #function) {
    print(function, "line: \(line)", Thread.current)
}

