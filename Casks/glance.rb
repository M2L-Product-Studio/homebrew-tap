cask "glance" do
  version "1.0.0"
  sha256 "6386f39bb9695e89cd7163f261f2346afc667eda7c90a5849dbf3c0aba77ffc2"

  url "https://github.com/bymatheus/glance/releases/download/v#{version}/Glance-#{version}.zip"
  name "Glance"
  desc "Minimal menu bar monitor for CPU and RAM"
  homepage "https://github.com/bymatheus/glance"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Glance.app"

  uninstall quit: "io.github.bymatheus.glance"

  zap trash: "~/Library/Preferences/io.github.bymatheus.glance.plist"

  caveats <<~EOS
    Glance is not notarized by Apple. If macOS blocks it on first launch,
    right-click Glance.app in Finder and choose Open, or run:
      xattr -dr com.apple.quarantine #{appdir}/Glance.app
  EOS
end
