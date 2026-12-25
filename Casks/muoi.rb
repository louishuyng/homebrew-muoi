cask "muoi" do
  version "1.0.0"
  sha256 "d961e349d7b5d6a3f3d746b7d67d343f47843123a07039531987a64e26161db1"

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
