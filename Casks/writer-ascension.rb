cask "writer-ascension" do
  version "1.0.0"
  sha256 "ac9b362419d46f2d8d96fa1dc70041a1894febd3460f442588e89ac0ee6adb0e"

  url "https://github.com/ghazytp/writer-ascension/releases/download/v#{version}/Writer-Ascension-#{version}-arm64.zip"
  name "Writer Ascension"
  desc "Privacy-first menu bar writing companion with 25 pixel-art forms"
  homepage "https://github.com/ghazytp/writer-ascension"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "Writer Ascension.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/Writer Ascension.app"],
                   must_succeed: false
  end

  uninstall quit: "com.local.writerascension"

  zap trash: "~/Library/Application Support/WriterAscension"

  caveats <<~EOS
    Writer Ascension is an ad-hoc signed indie app (not Apple-notarized).
    On first launch, click the Menu Bar icon and press Grant to allow
    macOS Accessibility permission so it can count word breaks locally.
  EOS
end
