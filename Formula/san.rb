class San < Formula
  desc "Minimal overhead, maximum agent: a fast, open agent harness for the terminal"
  homepage "https://github.com/genai-io/san"
  # No explicit `version`: it is scanned from the literal release tag in the
  # URLs below (v1.25.10), so the audit "version redundant" check stays quiet.
  license "Apache-2.0"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/genai-io/san/releases/download/v1.25.10/san_darwin_arm64.tar.gz"
      sha256 "47d0b0bc06ed73b6501e0df00b519dfa3aa743d29e03c3654a1c2da50e6f1a47"
    else
      url "https://github.com/genai-io/san/releases/download/v1.25.10/san_darwin_amd64.tar.gz"
      sha256 "f9b4c8ed00a3eaa107d507bd81e88fd574520b90fef16bdc0ff6969b190774ec"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/genai-io/san/releases/download/v1.25.10/san_linux_arm64.tar.gz"
      sha256 "7a37266fea17a87e1f21d6019e5dde3aabb994137abb116bbf3b456db976922d"
    else
      url "https://github.com/genai-io/san/releases/download/v1.25.10/san_linux_amd64.tar.gz"
      sha256 "39d71407daa50fddac9c794b27a347fc37ef05c884821fa022f5b9fdd0f8b30d"
    end
  else
    odie "Unsupported platform"
  end

  def install
    bin.install "san"
  end

  def caveats
    <<~EOS
      Upgrading is done with Homebrew:
        brew upgrade san

      Do not use the built-in `san update` command: it overwrites the binary
      in place, which would clobber the Homebrew-managed copy inside the
      Cellar and break `brew upgrade` bookkeeping.
    EOS
  end

  test do
    # Released binaries carry a v prefix ("san version v1.22.2") because the
    # Makefile versions them with `git describe --tags`.
    assert_match(/san version v?#{version}/, shell_output("#{bin}/san version"))
  end
end
