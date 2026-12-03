//
// Licensed under the terms set forth in the LICENSE.txt file available at
// https://openusd.org/license.
//

// finds each library and its plugInfo.json where swiftpm and swift-bundler put them

#include "pxr/pxrns.h"

#include "Arch/defines.h"
#include "Arch/library.h"
#include "Arch/symbols.h"
#include "Arch/systemInfo.h"
#include "Tf/fileUtils.h"
#include "Tf/pathUtils.h"
#include "Tf/stringUtils.h"

#include <cstring>
#include <string>
#include <unordered_map>
#include <vector>

PXR_NAMESPACE_OPEN_SCOPE

// folders to search for a plugInfo.json, relative to the one plug or the executable is in
std::vector<std::string>
Plug_GetSwiftPackageResources()
{
    return {
        // a build folder, with mac bundles, flat ios ones or what linux and windows get
        "*.bundle/Contents/Resources/",
        "*.bundle/",
        "*.resources/",
        // an app, whose resources sit beside its libraries and executable
        "../Resources/*.bundle/Contents/Resources/",
        "../Resources/*.bundle/",
        "../Resources/*.resources/",
        // swift-bundler wraps each mac bundle in another, pxrBundle opens the same nesting
        "../Resources/*.bundle/Contents/Resources/Contents/Resources/",
        "../*.bundle/",
        "../*.resources/",
    };
}

// the library beside this one named after a plugin, like libusd_usdVol.dylib for UsdVol
// a plugInfo.json can't name it, a build folder and an app keep their bundles in different places
std::string
Plug_FindSwiftPackageLibrary(const std::string &pluginName)
{
    // target names differ from the vanilla library names only by case
    static const std::unordered_map<std::string, std::string> libraries = []() {
        std::unordered_map<std::string, std::string> result;

        std::string binary;
        if (!ArchGetAddressInfo(
                reinterpret_cast<void*>(&Plug_FindSwiftPackageLibrary),
                &binary, nullptr, nullptr, nullptr)) {
            return result;
        }

        // a static build has no libraries beside it
        const std::string directory = TfGetPathName(binary);
        if (directory.empty() ||
            !TfStringEndsWith(binary, ARCH_LIBRARY_SUFFIX)) {
            return result;
        }

        std::vector<std::string> files, links;
        TfReadDir(directory, nullptr, &files, &links, nullptr);
        files.insert(files.end(), links.begin(), links.end());

        for (const std::string &file : files) {
            if (!TfStringEndsWith(file, ARCH_LIBRARY_SUFFIX)) {
                continue;
            }

            std::string name = TfStringToLowerAscii(
                file.substr(0, file.size() - strlen(ARCH_LIBRARY_SUFFIX)));
            for (const char *prefix : {"lib", "usd_"}) {
                if (TfStringStartsWith(name, prefix)) {
                    name = name.substr(strlen(prefix));
                }
            }
            result.emplace(name, directory + file);
        }
        return result;
    }();

    const auto it = libraries.find(TfStringToLowerAscii(pluginName));
    return it == libraries.end() ? std::string() : it->second;
}

PXR_NAMESPACE_CLOSE_SCOPE
