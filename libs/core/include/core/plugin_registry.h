#pragma once
#include <vector>
#include <memory>

namespace core {

class Plugin;
using PluginFactory = Plugin* (*)();

void register_plugin(PluginFactory f);
const std::vector<PluginFactory>& get_registered_factories();

inline void register_plugin_static(PluginFactory f) { register_plugin(f); }

// Helper macro for static registration
#define REGISTER_PLUGIN(factory_fn) \
  namespace { static const bool _registered_##factory_fn = (core::register_plugin_static(factory_fn), true); }

} // namespace core
