cask "loper" do
  version "0.1.33"
  sha256 "ebc90688f920aebd13bb5babc43f9cf2ab68c493556048f0f23fdac3acfce1a1"

  url "https://github.com/nomadcodelabs/loper-releases/releases/download/v#{version}/Loper_macOS_arm64.dmg"
  name "Loper"
  desc "Small, fast editor and viewer for code, config, logs, subtitles and PDFs"
  homepage "https://loperedit.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Loper.app"

  zap trash: [
    "~/Library/Application Support/dev.loper.editor",
    "~/Library/Application Support/Loper",
    "~/Library/Caches/dev.loper.editor",
    "~/Library/Preferences/dev.loper.editor.plist",
    "~/Library/Saved Application State/dev.loper.editor.savedState",
    "~/Library/WebKit/dev.loper.editor",
  ]
end
