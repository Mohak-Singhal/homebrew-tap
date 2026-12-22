class OpencodeRs < Formula
  desc "Independent Rust port of OpenCode"
  homepage "https://opencode-rs.github.io/"
  version "2.6.3-rs.4"
  license "MIT"
  on_macos do
    on_arm do
      url "https://github.com/Mohak-Singhal/opencode-rust/releases/download/v2.6.3-rs.4/opencode-rs-v2.6.3-rs.4-darwin-arm64.tar.gz"
      sha256 "f78c4e5ab3ca8deb37c9a91e2a83422370c2a4d435d337ba4512a5f7e1420fae"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Mohak-Singhal/opencode-rust/releases/download/v2.6.3-rs.4/opencode-rs-v2.6.3-rs.4-linux-x64.tar.gz"
      sha256 "c143ab83f8ef9eedcc60bf475cc1a18ee98c38b8acca17da5324778ca6f4c23d"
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
    assert_match "opencode-rs v2.6.3-rs.4", shell_output("#{bin}/opencode-rs --version")
  end
end
