class FigmaAgent < Formula
  desc "Local font helper for Figma, Linux and macOS"
  homepage "https://github.com/sudosubin/figma-agent"
  version "0.2.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sudosubin/figma-agent/releases/download/v0.2.5/figma-agent-aarch64-apple-darwin.tar.xz"
      sha256 "d3781b0d3cfb1d6e4c2fd4c9bd83b92431a03fd3ddc752d7298b627fd8280811"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sudosubin/figma-agent/releases/download/v0.2.5/figma-agent-x86_64-apple-darwin.tar.xz"
      sha256 "4053c9b7f53976abb7849b0372aa729eeef90324fe9a19c3c204f579c23b3d58"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sudosubin/figma-agent/releases/download/v0.2.5/figma-agent-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "aec4845d90a774872e3c8d4e03a326cc42a8a0fc76df5a652a5802ff526e2692"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sudosubin/figma-agent/releases/download/v0.2.5/figma-agent-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7a3d49b04c2a31c4ec95a3603db400b1a28612284c054f94cae52c99b35a02c4"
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
    if OS.mac? && Hardware::CPU.arm?
      bin.install "figma-agent"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "figma-agent"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "figma-agent"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "figma-agent"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
