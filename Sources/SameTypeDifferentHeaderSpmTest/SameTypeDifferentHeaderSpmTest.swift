import FirstCLibrary
import SecondCLibrary

print("=== FirstCLibrary ===")

let first = FirstCLibrary.MyStruct(value: 5)
FirstCLibrary.FirstCLibrary_MyStruct_print(first)

print("=== SecondCLibrary ===")

let second = SecondCLibrary.MyStruct(value: 12.4)
SecondCLibrary.SecondCLibrary_MyStruct_print(second)
