class San < Formula
  desc "Minimal overhead, maximum agent: a fast, open agent harness for the terminal"
  homepage "https://github.com/genai-io/san"
  # No explicit `version`: it is scanned from the literal release tag in the
  # URLs below (v1.25.7), so the audit "version redundant" check stays quiet.
  license "Apache-2.0"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/genai-io/san/releases/download/v1.25.7/san_darwin_arm64.tar.gz"
      sha256 "642f4adf1c03f449622b605b9e9dab437bfe8d0434c1748936312c3854952eb7"
    else
      url "https://github.com/genai-io/san/releases/download/v1.25.7/san_darwin_amd64.tar.gz"
      sha256 "9ca373b0816a26b5d7d86adb3e40a326c0aded14ea58d5999eb33dd832159fe4"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/genai-io/san/releases/download/v1.25.7/san_linux_arm64.tar.gz"
      sha256 "68f8fdc5642645858dbced147dba144ba717d7cd83ed386c49e3c8f5615e0bfa"
    else
      url "https://github.com/genai-io/san/releases/download/v1.25.7/san_linux_amd64.tar.gz"
      sha256 "7c55e552a8385a16e696495ab5cd2ba2427b4d02a67493f73af04dffdb5a5294"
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
