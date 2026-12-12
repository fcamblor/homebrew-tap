cask "tornade" do
  version "0.1.3"
  sha256 "356e20af03cea78d7add11f0679b7d11262825406bc1c038e6cd2c4632dec853"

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
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Tornade.app"],
        writable_paths: ["Tornade.app"],
        writable_base:  :appdir
  end

  zap trash: "~/Library/Application Support/dev.ade.app"
end
