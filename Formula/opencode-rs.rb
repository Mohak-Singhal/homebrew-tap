class OpencodeRs < Formula
  desc "Independent Rust port of OpenCode"
  homepage "https://opencode-rs.github.io/"
  version "2.6.7-rs.1"
  license "MIT"
  on_macos do
    on_arm do
      url "https://github.com/Mohak-Singhal/opencode-rust/releases/download/v2.6.7-rs.1/opencode-rs-v2.6.7-rs.1-darwin-arm64.tar.gz"
      sha256 "e60e4d3a7f6d16f45e89e276e7bef42624a26f2e8654e9dd1feebb2a89d4f7a8"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Mohak-Singhal/opencode-rust/releases/download/v2.6.7-rs.1/opencode-rs-v2.6.7-rs.1-linux-x64.tar.gz"
      sha256 "580537e1ab07bcb9c0e0b8ca6d4066208d5ffbd047186a9e9395783b66a51f74"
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
    assert_match "opencode-rs v2.6.7-rs.1", shell_output("#{bin}/opencode-rs --version")
  end
end
