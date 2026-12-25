cask "bloodtty" do
  version "1.0.1"
  sha256 "83d341a2d965e0ee9bf827a5aea37f9fb4e0f89ff1510b15947af5272598b09f"

  url "https://github.com/zaghloulme/bloodtty/releases/download/v#{version}/Bloodtty-#{version}-macos-universal.dmg",
      verified: "github.com/zaghloulme/bloodtty/"
  name "Bloodtty"
  desc "Fast native GPU-accelerated terminal emulator"
  homepage "https://github.com/zaghloulme/bloodtty"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false
  depends_on macos: ">= :sequoia"

  app "Bloodtty.app"

  caveats <<~EOS
    Bloodtty requires macOS 15 or later.
    Release builds are Developer ID signed and Apple-notarized.
    Homebrew 7 rejects unsigned casks that fail Gatekeeper checks; if
    Gatekeeper blocks an ad-hoc build, install it with scripts/install.sh.
    This release is signed and notarized for installation with Homebrew.
  EOS
end
