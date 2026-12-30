cask "muoi" do
  version "1.4.0"
  sha256 "d349651c7045f9013d1fea883be77e34dab807aecc7292eb2f9e31408b026da4"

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
