class San < Formula
  desc "Minimal overhead, maximum agent: a fast, open agent harness for the terminal"
  homepage "https://github.com/genai-io/san"
  # No explicit `version`: it is scanned from the literal release tag in the
  # URLs below (v1.25.9), so the audit "version redundant" check stays quiet.
  license "Apache-2.0"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/genai-io/san/releases/download/v1.25.9/san_darwin_arm64.tar.gz"
      sha256 "4893d930baa59958e6f87c9c08eaf1b2b689ffd9419aa8e1f3add09a598369d0"
    else
      url "https://github.com/genai-io/san/releases/download/v1.25.9/san_darwin_amd64.tar.gz"
      sha256 "84a294260afcc12c74ae2b528a4d765ae279c308355f4c10bb67cd45309c117a"
    end
  elsif OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/genai-io/san/releases/download/v1.25.9/san_linux_arm64.tar.gz"
      sha256 "06e5cfa0fb33c0385a8825f7f264bc4264cb3a60b7386aa5ebe5fe3f24808720"
    else
      url "https://github.com/genai-io/san/releases/download/v1.25.9/san_linux_amd64.tar.gz"
      sha256 "aa57c62a45558d775804708effe614d27c439c7461b96a9c880bf485f4be9d80"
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
