#include <iostream>
#include <string>
#include <tuple>
#include <map>


namespace {
    class TestObject {
        public:
            TestObject() = default;
            TestObject(const std::string& name): objName(name) {}
            std::string objName;
        private:
    };
}

int main(int argc, char* argv[]) {

    std::map<std::string, TestObject> testMap;

    for (int i = 0; i < 5; i++) {
        std::string name = "Object_" + std::to_string(i);
        testMap[name] = TestObject(name);
    }

    for (auto& pair : testMap) {
        TestObject& obj = pair.second;
        std::cout << obj.objName << std::endl;
        obj.objName = "Modified_" + obj.objName;
    }

    for (const auto& pair : testMap) {
        std::cout << pair.second.objName << std::endl;
    }

    return 0;
}
