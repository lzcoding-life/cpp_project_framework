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

// If this plugin is linked statically into the binary, register it at static init
#include "core/plugin_registry.h"
REGISTER_PLUGIN(create_plugin)
