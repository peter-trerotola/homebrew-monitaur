cask "monitaurus" do
  version "2.1.0"
  sha256 "9af5e90ce280719335f840e39e6fda6df69a5c5a8a53d77e26245baa0f3515e1"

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
