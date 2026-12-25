class OpencodeRs < Formula
  desc "Independent Rust port of OpenCode"
  homepage "https://opencode-rs.github.io/"
  version "2.6.7-rs.2"
  license "MIT"
  on_macos do
    on_arm do
      url "https://github.com/Mohak-Singhal/opencode-rust/releases/download/v2.6.7-rs.2/opencode-rs-v2.6.7-rs.2-darwin-arm64.tar.gz"
      sha256 "7d3bdc7ca45e18a4585d5928db003c61e1f6ec048ee60ade615f7b514640a0ca"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Mohak-Singhal/opencode-rust/releases/download/v2.6.7-rs.2/opencode-rs-v2.6.7-rs.2-linux-x64.tar.gz"
      sha256 "44b25cca92a0c6f1ecfd90cd4a6af07e8ad6b952c1f77f5fb56f8d96122d9a49"
    end
  end
  def install
    # Homebrew strips a single top-level archive directory; tolerate both
    # layouts (files at buildpath root, or still inside the named folder).
    root = Dir["opencode-rs-v*-*"].find { |path| File.directory?(path) }
    cd(root || ".") do
      bin.install "opencode-rs", "opencode-rs-codemode-bun-worker", "opencode-rs-bun-fetch-worker"
      pkgshare.install "LICENSE", "LICENSE-opencode"
    end
  end
  test do
    assert_match "opencode-rs v2.6.7-rs.2", shell_output("#{bin}/opencode-rs --version")
  end
end
