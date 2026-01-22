import SecondCLibrary

public func useSecondStruct() {
    let first = SecondCLibrary.MyStruct(value: 12.5)
    SecondCLibrary.SecondCLibrary_MyStruct_print(first)
}
