cask "bloodtty" do
  version "1.0.3"
  sha256 "8efd551e360c6f08f86333bdd4a0c6687b4c6f04a1377ea9af9db1c731d8e9a4"

  url "https://github.com/zaghloulme/bloodtty/releases/download/v#{version}/Bloodtty-#{version}-macos-universal.dmg"
  name "Bloodtty"
  desc "Fast native GPU-accelerated terminal emulator"
  homepage "https://github.com/zaghloulme/bloodtty"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false
  depends_on macos: :sequoia

  app "Bloodtty.app"

  caveats <<~EOS
    Bloodtty requires macOS 15 or later.
    Release builds are Developer ID signed and Apple-notarized.
    Homebrew 7 rejects unsigned casks that fail Gatekeeper checks; if
    Gatekeeper blocks an ad-hoc build, install it with scripts/install.sh.
    This release is signed and notarized for installation with Homebrew.
  EOS
end
