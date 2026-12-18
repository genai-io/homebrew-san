cask "san-desktop" do
  version "1.26.1"
  sha256 "7a8e69b16ff70ddfb9399d8460ceb98ca2e7458d04bd99b8c5b290e3ee4580ca"

  url "https://github.com/genai-io/san-desktop/releases/download/v1.26.1/San-darwin-arm64.dmg"
  name "San"
  desc "A quiet, native home for San"
  homepage "https://github.com/genai-io/san-desktop"

  depends_on arch: :arm64

  app "San.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/San.app"]
  end

  zap trash: [
    "~/Library/Application Support/san-app",
    "~/Library/Caches/san-app",
  ]
end
