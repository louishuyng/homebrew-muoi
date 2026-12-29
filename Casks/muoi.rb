cask "muoi" do
  version "1.2.1"
  sha256 "948226d6eb003a25a94e9db92f649e9c9ce6bd4447bde19b12638789ab8f839c"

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
