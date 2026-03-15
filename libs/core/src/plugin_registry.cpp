#include "core/plugin_registry.h"
#include "core/plugin.h"

namespace core {

static std::vector<PluginFactory>& factories()
{
    static std::vector<PluginFactory> f;
    return f;
}

void register_plugin(PluginFactory f)
{
    factories().push_back(f);
}

const std::vector<PluginFactory>& get_registered_factories()
{
    return factories();
}

} // namespace core
