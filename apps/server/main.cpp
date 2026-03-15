#include <iostream>
#include "core/core.h"
#include "utils/utils.h"

int main()
{
    std::cout << "Server starting...\n";
    core::say_hello();
    int s = utils::add(2, 3);
    std::cout << "2+3=" << s << "\n";
    return 0;
}
