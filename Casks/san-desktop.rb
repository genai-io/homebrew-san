cask "san-desktop" do
  version "1.26.0"
  sha256 "805423a3478f13d45f50ed5064ab215031f6c3d04cc702e61d4f79cc540b93fc"

  url "https://github.com/genai-io/san-desktop/releases/download/v1.26.0/San-darwin-arm64.dmg"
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
