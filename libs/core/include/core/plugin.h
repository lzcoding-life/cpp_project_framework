#pragma once

namespace core {

class Plugin
{
public:
    virtual ~Plugin() = default;
    virtual void run() = 0;
};

} // namespace core
