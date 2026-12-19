class San < Formula
  desc "Minimal overhead, maximum agent: a fast, open agent harness for the terminal"
  homepage "https://github.com/genai-io/san"
  # No explicit `version`: it is scanned from the literal release tag in the
  # URLs below (v1.26.1), so the audit "version redundant" check stays quiet.
  license "Apache-2.0"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/genai-io/san/releases/download/v1.26.1/san_darwin_arm64.tar.gz"
      sha256 "be1ebc266216a5cd19452b03a9548c37c2cbdb4c5a53656101230000faf35cb6"
    else
      url "https://github.com/genai-io/san/releases/download/v1.26.1/san_darwin_amd64.tar.gz"
      sha256 "7d6aee399d9bc94809f2cc616049f95b9395d0e7a5af06f2a64905cb2bd55a9f"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/genai-io/san/releases/download/v1.26.1/san_linux_arm64.tar.gz"
      sha256 "f81c14b3de8bbc47a8f0b5a43ee7701b2152db69b994f5610256bd44e1b2c232"
    else
      url "https://github.com/genai-io/san/releases/download/v1.26.1/san_linux_amd64.tar.gz"
      sha256 "d91db2e4f6fab0268435cf7a51287816222662daa847584183e64e17944e711d"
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
