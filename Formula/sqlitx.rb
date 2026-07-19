class Sqlitx < Formula
  desc "fzf-powered connection picker for sqlit"
  homepage "https://github.com/sudosubin/sqlitx"
  version "0.1.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sudosubin/sqlitx/releases/download/v0.1.5/sqlitx-aarch64-apple-darwin.tar.xz"
      sha256 "7c100a8b3291106996ae34c2f22b4ae8c4f085de7ee46078e5c7200f371f45d1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sudosubin/sqlitx/releases/download/v0.1.5/sqlitx-x86_64-apple-darwin.tar.xz"
      sha256 "bec12310ea4ed4abd95f9d7132939855c53cc4f57361f70ebcabc4656547c831"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sudosubin/sqlitx/releases/download/v0.1.5/sqlitx-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4bd302eb05d07e0945cc74f16a359a03f8deabafe3ab1a0d924985d83d2c0782"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sudosubin/sqlitx/releases/download/v0.1.5/sqlitx-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2e291bc07d46387516b8dddfc2cf60e7c123b8052f0e85e2fd029c42c63db070"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-pc-windows-gnu":    {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    bin.install "sqlitx" if OS.mac? && Hardware::CPU.arm?
    bin.install "sqlitx" if OS.mac? && Hardware::CPU.intel?
    bin.install "sqlitx" if OS.linux? && Hardware::CPU.arm?
    bin.install "sqlitx" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
