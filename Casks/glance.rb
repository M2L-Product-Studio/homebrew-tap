cask "glance" do
  version "1.1.0"
  sha256 "48d7138a707ca0d6468f9b6f887ea54d197204f102f3b3fc974c5c7f58f1732b"

  url "https://github.com/M2L-Product-Studio/glance/releases/download/v#{version}/Glance-#{version}.zip"
  name "Glance"
  desc "Minimal menu bar monitor for CPU and RAM"
  homepage "https://github.com/M2L-Product-Studio/glance"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Glance.app"

  uninstall quit: [
    "io.github.bymatheus.glance",
    "studio.m2l.glance",
  ]

  zap trash: [
    "~/Library/Preferences/io.github.bymatheus.glance.plist",
    "~/Library/Preferences/studio.m2l.glance.plist",
  ]

  caveats <<~EOS
    Glance is not notarized by Apple yet, so macOS blocks it on first launch.
    Open System Settings > Privacy & Security and click "Open Anyway", or run:
      xattr -dr com.apple.quarantine #{appdir}/Glance.app
  EOS
end
