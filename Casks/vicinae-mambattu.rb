cask "vicinae-mambattu" do
  version "0.31.2.1"
  sha256 "d165b2525c95e59dd887bd6fe16b56c98b0452b1922b445ddb23bf2d2d6c4311"

  url "https://github.com/Mambattu/vicinae/releases/download/v#{version}/Vicinae.dmg"
  name "Vicinae"
  desc "Fork build of the application launcher and command palette"
  homepage "https://github.com/Mambattu/vicinae"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Let the in-app updater own updates between brew upgrades.
  auto_updates true
  conflicts_with cask: "vicinae"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Vicinae.app"
  binary "#{appdir}/Vicinae.app/Contents/MacOS/vicinae-cli", target: "vicinae"

  zap trash: [
    "~/.cache/vicinae",
    "~/.config/vicinae",
    "~/.local/share/vicinae",
    "~/.local/state/vicinae",
    "~/Library/Caches/com.vicinaehq.Vicinae",
    "~/Library/Caches/vicinae",
    "~/Library/HTTPStorages/com.vicinaehq.Vicinae",
  ]
end
