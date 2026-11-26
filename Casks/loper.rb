cask "loper" do
  version "0.1.32"
  sha256 "bef25f8f0141e82b58e7571b05f4e391141f9ae1c83b1f8839f1e32d1a53ba01"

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
