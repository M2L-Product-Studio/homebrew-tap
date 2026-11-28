cask "glance" do
  version "1.0.0"
  sha256 "c8be61afa8c1f1efa73417073ffe0cec151df497292ec890831bbe79d39ba47e"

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
    Glance is not notarized by Apple. If macOS blocks it on first launch,
    right-click Glance.app in Finder and choose Open, or run:
      xattr -dr com.apple.quarantine #{appdir}/Glance.app
  EOS
end
