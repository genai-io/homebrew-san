class San < Formula
  desc "Minimal overhead, maximum agent: a fast, open agent harness for the terminal"
  homepage "https://github.com/genai-io/san"
  # No explicit `version`: it is scanned from the literal release tag in the
  # URLs below (v1.25.8), so the audit "version redundant" check stays quiet.
  license "Apache-2.0"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/genai-io/san/releases/download/v1.25.8/san_darwin_arm64.tar.gz"
      sha256 "91dc5e74af03e65aedb174aac316b320e14bd30230a9c6e282cc6df59fef84d3"
    else
      url "https://github.com/genai-io/san/releases/download/v1.25.8/san_darwin_amd64.tar.gz"
      sha256 "7c98487e9322bde86b1be53a23dcb2fdee35237294a8e5400d4a68b70b0a09c0"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/genai-io/san/releases/download/v1.25.8/san_linux_arm64.tar.gz"
      sha256 "b8db87cd125ba3a0d77300bbc284ca3129f2595cc595fdea621ef45f4567e233"
    else
      url "https://github.com/genai-io/san/releases/download/v1.25.8/san_linux_amd64.tar.gz"
      sha256 "d1e7545578af9ac832e84fb3a7ce312c6f87367261d43a59279ca1a2b9bd1ce8"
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
