cask "monitaur" do
  version "2.3.0"
  sha256 "79518817f1134c80f3d91d34aa286619b3184829087a9c1744dd49d059db3ae6"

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
