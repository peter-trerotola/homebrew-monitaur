cask "monitaur" do
  version "2.5.2"
  sha256 "544592c86a192c2120e488517e34d5e0ddf96d5a13fa25e8c963467906ed112f"

  url "https://github.com/peter-trerotola/monitaur/releases/download/v#{version}/monitaur_#{version}_darwin_all.tar.gz"
  name "monitaur"
  desc "Eats every event stream, spits out only what you want - token-free event waiting for AI agents"
  homepage "https://github.com/peter-trerotola/monitaur"

  binary "monitaur"

  # The binary is a universal static build, but it is not yet signed or
  # notarized, so Gatekeeper would block the first run. The checksum above
  # is the integrity guarantee; drop the quarantine flag after staging.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{staged_path}/monitaur"],
                   must_succeed: false
  end
end
