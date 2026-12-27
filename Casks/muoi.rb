cask "muoi" do
  version "1.1.3"
  sha256 "05ed97f8da4f34dcc90f855511a532e6d6f1e6d1b03884028e84f87b0ae5a265"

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
