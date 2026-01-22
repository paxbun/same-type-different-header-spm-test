#include "SecondCLibrary.h"
#include <stdio.h>

void SecondCLibrary_MyStruct_print(MyStruct s) {
    printf("MyStruct { value = %lf }\n", s.value);
}