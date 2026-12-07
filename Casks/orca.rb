cask "orca" do
  arch arm: "arm64", intel: "x64"

  version "1.4.292"
  sha256 arm:   "2f4e51cbf6c12d781fcd7b6ba01994888f3eaf5dd93f998fb78034ac46d71205",
         intel: "88d40e0442d67fc29cf552b5fefc8db61d330bd139eb0424c000fdb6d362c68b"

  url "https://github.com/Mambattu/orca/releases/download/v#{version}/orca-macos-#{arch}.dmg"
  name "Orca"
  desc "Fork build of the IDE for orchestrating AI coding agents across terminals and worktrees"
  homepage "https://github.com/Mambattu/orca"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Let the in-app updater own updates between brew upgrades.
  auto_updates true
  conflicts_with cask: "orca@rc"
  depends_on macos: :ventura

  app "Orca.app"

  # Expose the symlink-resolving bundled CLI on PATH so headless hosts can use orca serve without the in-app installer.
  binary "#{appdir}/Orca.app/Contents/Resources/bin/orca"

  # depends_on can't say 13.4, and Homebrew upgrades auto_updates casks past the in-app updater's macOS gate.
  preflight_steps do
    run "/bin/sh", args: [
      "-c",
      'case "$(/usr/bin/sw_vers -productVersion)" in 13|13.[0-3]|13.[0-3].*) ' \
      'echo "Orca needs macOS 13.4 or later. Update macOS to upgrade Orca." >&2; exit 1;; esac',
    ]
  end

  # Zap app-created ~/.orca and Electron userData for a clean uninstall.
  zap trash: [
    "~/.orca",
    "~/Library/Application Support/Orca",
    "~/Library/Caches/com.stablyai.orca",
    "~/Library/Caches/com.stablyai.orca.ShipIt",
    "~/Library/HTTPStorages/com.stablyai.orca",
    "~/Library/Preferences/com.stablyai.orca.plist",
    "~/Library/Saved Application State/com.stablyai.orca.savedState",
  ]
end
