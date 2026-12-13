cask "monitaurus" do
  version "2.2.0"
  sha256 "144d3cd2e6d6d646951a86fa4838e5c592bdcf665be24419cb464bdfe09627e4"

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
