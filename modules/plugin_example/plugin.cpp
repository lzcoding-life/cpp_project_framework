#include "core/plugin.h"
#include <iostream>

class ExamplePlugin : public core::Plugin
{
public:
    void run() override
    {
        std::cout << "plugin running" << std::endl;
    }
};

extern "C" core::Plugin* create_plugin()
{
    return new ExamplePlugin();
}
