#include <yaml-cpp/yaml.h>

int main() {
    auto docs = YAML::LoadAll("service: &svc {port: 443}\ncopy: *svc\n---\n[1, 2]");
    if (docs.size() != 2 || docs[1][1].as<int>() != 2)
        return 1;
    docs[0]["service"]["port"] = 8443;
    const auto round_trip = YAML::Load(YAML::Dump(docs[0]));
    if (round_trip["copy"]["port"].as<int>() != 8443)
        return 2;
    try {
        (void)YAML::Load("ports: [");
    } catch (const YAML::ParserException&) {
        return 0;
    }
    return 3;
}
