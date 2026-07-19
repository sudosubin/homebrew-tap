class FigmaAgent < Formula
  desc "Local font helper for Figma, Linux and macOS"
  homepage "https://github.com/sudosubin/figma-agent"
  version "0.2.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sudosubin/figma-agent/releases/download/v0.2.4/figma-agent-aarch64-apple-darwin.tar.xz"
      sha256 "288fcb85918b2fb182a057e2fb3b20c4ce40909f38511ffae9c9e850ed01cb02"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sudosubin/figma-agent/releases/download/v0.2.4/figma-agent-x86_64-apple-darwin.tar.xz"
      sha256 "1202a7f7057e68270f7364459a7779457dd13ca00636c8081d4ddbb0b3d7c6b1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sudosubin/figma-agent/releases/download/v0.2.4/figma-agent-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "298c50dd920bc158e98d90f231d26802bcb318f0afdfd71a89b329d0e98900ef"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sudosubin/figma-agent/releases/download/v0.2.4/figma-agent-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e41baa501e326b50bcb246cbede9166b71fdf94f3349f1b0128a50301848c8a0"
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
    bin.install "figma-agent" if OS.mac? && Hardware::CPU.arm?
    bin.install "figma-agent" if OS.mac? && Hardware::CPU.intel?
    bin.install "figma-agent" if OS.linux? && Hardware::CPU.arm?
    bin.install "figma-agent" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
