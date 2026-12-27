cask "vicinae-mambattu" do
  version "0.31.2.2"
  sha256 "f48ea91fb813f9d0bb0396e75de912dd6f79441a9cb8eee42bdcc47c04896d08"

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
