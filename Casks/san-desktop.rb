cask "san-desktop" do
  version "1.26.2"
  sha256 "a886d4ec64a7b28e25b1ac78b8e76ac34fbc8e18a6adabc887c17b6b1e971d06"

  url "https://github.com/genai-io/san-desktop/releases/download/v1.26.2/San-darwin-arm64.dmg"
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
