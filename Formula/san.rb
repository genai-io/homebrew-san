class San < Formula
  desc "Minimal overhead, maximum agent: a fast, open agent harness for the terminal"
  homepage "https://github.com/genai-io/san"
  # No explicit `version`: it is scanned from the literal release tag in the
  # URLs below (v1.26.2), so the audit "version redundant" check stays quiet.
  license "Apache-2.0"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/genai-io/san/releases/download/v1.26.2/san_darwin_arm64.tar.gz"
      sha256 "527dcf2eb875beabaf4947190c866efdcf0e3fe7bf4bf2091a15e5e2ef7a91c1"
    else
      url "https://github.com/genai-io/san/releases/download/v1.26.2/san_darwin_amd64.tar.gz"
      sha256 "58f56f25685e516cf26fbc9aa45ade282d28308fc44c38540fe2a0dc40b88ada"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/genai-io/san/releases/download/v1.26.2/san_linux_arm64.tar.gz"
      sha256 "4fd40e73351917c3cadb83ba3400cd97ddee82ae386d4f7e827ad6651711af75"
    else
      url "https://github.com/genai-io/san/releases/download/v1.26.2/san_linux_amd64.tar.gz"
      sha256 "bc0c0e0ab86da8166f6211042265e599142486cd7e8987d084aef70da154636e"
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
