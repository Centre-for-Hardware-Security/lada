#pragma once

#include "hal_core/defines.h"

#include <filesystem>
#include <string>
#include <unordered_map>

namespace hal::dataflow
{
    struct kdNode {
        kdNode* left, right;

    };

    class kdTree {
        public:
            kdTree() = default;
            
            void searchkdTree();

        private:

    }
}