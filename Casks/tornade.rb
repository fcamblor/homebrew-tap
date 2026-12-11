cask "tornade" do
  version "0.1.1"
  sha256 "c2b0573d5b37908a382ad16dbf7be7dd2434ebc322a6c708df3d10b3d0144bf0"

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
