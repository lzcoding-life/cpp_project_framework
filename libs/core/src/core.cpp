#include "core/core.h"
#include <iostream>

namespace core {

void print_version()
{
    std::cout << "core version: " << version() << std::endl;
}

} // namespace core
#include "core/core.h"
#include <iostream>

namespace core {

void say_hello()
{
    std::cout << "Hello from libs::core" << std::endl;
}

} // namespace core
