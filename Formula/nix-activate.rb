class NixActivate < Formula
  desc "Enable nix flake direnv from the current directory or an external flake repository"
  homepage "https://github.com/sudosubin/nix-activate"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sudosubin/nix-activate/releases/download/v0.1.1/nix-activate-aarch64-apple-darwin.tar.xz"
      sha256 "677ff4ad98ac3c960c9c46a4a1d2bdf4aaaf9e8fba8db34f53ec0a019e30190b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sudosubin/nix-activate/releases/download/v0.1.1/nix-activate-x86_64-apple-darwin.tar.xz"
      sha256 "49b72bc5072e3f854cbd60bd84da35a7d6e343d0f7f47faa44fcb591ef8ce5e2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sudosubin/nix-activate/releases/download/v0.1.1/nix-activate-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0861f513098f3b750853117747f17ec9ca69bb6368d5eda6f1fca1e0578fabe8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sudosubin/nix-activate/releases/download/v0.1.1/nix-activate-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "568ad9ea1f545f9979590a9e6d4be18fde597fbf3b29b440275ab8141652bf2b"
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
    bin.install "nix-activate" if OS.mac? && Hardware::CPU.arm?
    bin.install "nix-activate" if OS.mac? && Hardware::CPU.intel?
    bin.install "nix-activate" if OS.linux? && Hardware::CPU.arm?
    bin.install "nix-activate" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
