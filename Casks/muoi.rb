cask "muoi" do
  version "1.1.4"
  sha256 "f3cf7b5be3131cbe191569f7b0fe449f1ede26c3bc48bc664b009709db872688"

  url "https://github.com/louishuyng/muoi/releases/download/v#{version}/Muoi-#{version}.dmg"
  name "Muỗi"
  desc "Keyboard launcher, clipboard history and notes"
  homepage "https://github.com/louishuyng/muoi"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Muoi.app"

  uninstall quit: "dev.louishuyng.muoi"

  zap trash: [
    "~/Library/Application Support/dev.louishuyng.muoi",
    "~/Library/Preferences/dev.louishuyng.muoi.plist",
  ]
end
