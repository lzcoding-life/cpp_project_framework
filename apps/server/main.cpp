#include <dlfcn.h>
#include <iostream>
#include "core/core.h"

int main()
{
    std::cout << "server starting" << std::endl;

    // load plugin from plugins folder next to binary
    const char* plugin_path = "plugin_example.so"; // relative to working dir
    void* handle = dlopen(plugin_path, RTLD_LAZY);
    if(!handle)
    {
        std::cerr << "load plugin failed: " << dlerror() << std::endl;
        return 1;
    }

    using Create = core::Plugin* (*)();
    auto create = (Create)dlsym(handle, "create_plugin");
    if(!create)
    {
        std::cerr << "symbol not found: " << dlerror() << std::endl;
        return 2;
    }

    core::Plugin* plugin = create();
    plugin->run();
    delete plugin;

    dlclose(handle);
    return 0;
}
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
