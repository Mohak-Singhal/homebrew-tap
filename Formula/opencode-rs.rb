class OpencodeRs < Formula
  desc "Independent Rust port of OpenCode"
  homepage "https://opencode-rs.github.io/"
  version "2.6.3-rs.2"
  license "MIT"
  on_macos do
    on_arm do
      url "https://github.com/Mohak-Singhal/opencode-rust/releases/download/v2.6.3-rs.2/opencode-rs-v2.6.3-rs.2-darwin-arm64.tar.gz"
      sha256 "54629ed04ebeb4e43bd384fe0e753828fc173d9edc155d2a0693777b65f69277"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Mohak-Singhal/opencode-rust/releases/download/v2.6.3-rs.2/opencode-rs-v2.6.3-rs.2-linux-x64.tar.gz"
      sha256 "0e50c8a770da286f28bd1d914b9fec41cd4b8e8b079441730b7de443c745f6b7"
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
    assert_match "opencode-rs v2.6.3-rs.2", shell_output("#{bin}/opencode-rs --version")
  end
end
