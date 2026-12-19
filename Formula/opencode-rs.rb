# Signed v2.6.3-rs.1 release, verified checksums.
class OpencodeRs < Formula
  desc "Independent Rust port of OpenCode"
  homepage "https://opencode-rs.github.io/"
  version "2.6.3-rs.1"
  license "MIT"
  on_macos do
    on_arm do
      url "https://github.com/Mohak-Singhal/opencode-rust/releases/download/v2.6.3-rs.1/opencode-rs-v2.6.3-rs.1-darwin-arm64.tar.gz"
      sha256 "c366bcebd58a1720024faeea3aadd9831c44963603f53299f1ab5efc161c01c8"
    end
  end
  # A Homebrew tap formula; requires a published GitHub release.
  on_linux do
    on_intel do
      url "https://github.com/Mohak-Singhal/opencode-rust/releases/download/v2.6.3-rs.1/opencode-rs-v2.6.3-rs.1-linux-x64.tar.gz"
      sha256 "894c67081149b7ab94c2b445ea3d75ef57462d0e96331bb02ee41d2bb9e58ed5"
    end
  end
  def install
    root = Dir["opencode-rs-v*-*"].find { |path| File.directory?(path) }
    odie "Missing release archive directory" unless root
    cd root do
      bin.install "opencode-rs", "opencode-rs-codemode-bun-worker", "opencode-rs-bun-fetch-worker"
      pkgshare.install "LICENSE", "LICENSE-opencode"
    end
  end
  test do
    system bin/"opencode-rs", "--version"
  end
end
