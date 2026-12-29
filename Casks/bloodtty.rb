cask "bloodtty" do
  version "1.0.4"
  sha256 "d03d07994757c1606eb1f35b8933aea0b34c353091138f79e6dceec737fab34a"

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
