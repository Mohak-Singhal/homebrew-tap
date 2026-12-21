class OpencodeRs < Formula
  desc "Independent Rust port of OpenCode"
  homepage "https://opencode-rs.github.io/"
  version "2.6.3-rs.3"
  license "MIT"
  on_macos do
    on_arm do
      url "https://github.com/Mohak-Singhal/opencode-rust/releases/download/v2.6.3-rs.3/opencode-rs-v2.6.3-rs.3-darwin-arm64.tar.gz"
      sha256 "2d06d8ee2b13f08bd8cbc4f3c2991411d4266f8365173cc544c5e8a731784230"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/Mohak-Singhal/opencode-rust/releases/download/v2.6.3-rs.3/opencode-rs-v2.6.3-rs.3-linux-x64.tar.gz"
      sha256 "37018a8caf698233544761f1dfe3fc995db7a79ada8ce6c9745f0433d963081a"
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
    assert_match "opencode-rs v2.6.3-rs.3", shell_output("#{bin}/opencode-rs --version")
  end
end
