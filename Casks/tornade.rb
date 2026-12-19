cask "tornade" do
  version "0.3.1"
  sha256 "803d8254cff5ae0c5ea314dd8dd016cdb5dcf05a0a8f26aa65e1fdf316645ba5"

  url "https://github.com/fcamblor/homebrew-tap/releases/download/tornade-v#{version}/Tornade_v#{version}_macos-arm64.app.zip"
  name "Tornade"
  desc "Local-first Agentic Development Environment"
  homepage "https://fcamblor.github.io/tornade/"

  # The app updates itself (Settings > Updates).
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "Tornade_v#{version}.app", target: "Tornade.app"

  # Ad-hoc signed, not notarized (no paid Developer account): macOS blocks the quarantined
  # app. Running `brew install` is the user's explicit opt-in, so the quarantine is lifted.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Tornade.app"]
  end

  zap trash: "~/Library/Application Support/dev.ade.app"
end
