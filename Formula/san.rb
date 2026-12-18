class San < Formula
  desc "Minimal overhead, maximum agent: a fast, open agent harness for the terminal"
  homepage "https://github.com/genai-io/san"
  # No explicit `version`: it is scanned from the literal release tag in the
  # URLs below (v1.26.0), so the audit "version redundant" check stays quiet.
  license "Apache-2.0"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/genai-io/san/releases/download/v1.26.0/san_darwin_arm64.tar.gz"
      sha256 "2a9e21f664310b492dae3d7ea9401d59d4a1c7b60d3515f4153ec5bc5ed1e5b7"
    else
      url "https://github.com/genai-io/san/releases/download/v1.26.0/san_darwin_amd64.tar.gz"
      sha256 "015ee65252a2b4e81b142794ee900133ba33941403e50692cdd15a7c40349d0e"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/genai-io/san/releases/download/v1.26.0/san_linux_arm64.tar.gz"
      sha256 "b51971604af57864fdb605ff6236b281056f5d9e2e30c972fc110fd7e014cb79"
    else
      url "https://github.com/genai-io/san/releases/download/v1.26.0/san_linux_amd64.tar.gz"
      sha256 "1c1e61c0a01b9450670ccfee5075a0996e2192d92d7bf05cb52edc2d36a54b9e"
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
