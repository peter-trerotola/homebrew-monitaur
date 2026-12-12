cask "monitaurus" do
  version "2.0.0"
  sha256 "f6aedc12a5dc33a75f226749bba9ee714c14d6dc89386a2e14732ad7e9601d2e"

  url "https://github.com/peter-trerotola/monitaurus/releases/download/v#{version}/monitaurus_#{version}_darwin_all.tar.gz"
  name "monitaurus"
  desc "Eats every event stream, spits out only what you want - token-free event waiting for AI agents"
  homepage "https://github.com/peter-trerotola/monitaurus"

  binary "monitaurus"

  # The binary is a universal static build, but it is not yet signed or
  # notarized, so Gatekeeper would block the first run. The checksum above
  # is the integrity guarantee; drop the quarantine flag after staging.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{staged_path}/monitaurus"],
                   must_succeed: false
  end
end
