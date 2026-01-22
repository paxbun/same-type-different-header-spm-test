#include "FirstCLibrary.h"
#include <stdio.h>

void FirstCLibrary_MyStruct_print(MyStruct s) {
    printf("MyStruct { value = %d }\n", s.value);
}