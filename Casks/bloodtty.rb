cask "bloodtty" do
  version "1.0.5"
  sha256 "99b3934b5d77c1e50a7e9291fc2ff8de59ed6bc7b6757705147cc7d1c285683b"

  url "https://github.com/zaghloulme/bloodtty/releases/download/v#{version}/Bloodtty-#{version}-macos-universal.dmg"
  name "Bloodtty"
  desc "Native macOS terminal built in Blood"
  homepage "https://bloodtty.org"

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
