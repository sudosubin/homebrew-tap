class GrepAppCli < Formula
  desc "CLI for grep.app: search code across 1M+ public GitHub repos"
  homepage "https://github.com/sudosubin/grep-app-cli"
  version "0.1.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sudosubin/grep-app-cli/releases/download/v0.1.5/grep-app-cli-aarch64-apple-darwin.tar.xz"
      sha256 "97748819a385baf749149ab703b71a7458f2c3b2680220bf77a340297ba5f7c9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sudosubin/grep-app-cli/releases/download/v0.1.5/grep-app-cli-x86_64-apple-darwin.tar.xz"
      sha256 "c9a9cc6cd7b271f2c980088f5dac9295639fdd1b289101688ce0706fa9f2a7c9"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sudosubin/grep-app-cli/releases/download/v0.1.5/grep-app-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "30d549eb9b8e1d51606aa5409091c3326963693076375353188847d7ba38c99b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sudosubin/grep-app-cli/releases/download/v0.1.5/grep-app-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "cd710d9d11e0f36028871770a2f15c3a6d2642d980bd2dddae0e5f5bc705ba94"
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
    bin.install "grep-app-cli" if OS.mac? && Hardware::CPU.arm?
    bin.install "grep-app-cli" if OS.mac? && Hardware::CPU.intel?
    bin.install "grep-app-cli" if OS.linux? && Hardware::CPU.arm?
    bin.install "grep-app-cli" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
