class GrepAppCli < Formula
  desc "CLI for grep.app: search code across 1M+ public GitHub repos"
  homepage "https://github.com/sudosubin/grep-app-cli"
  version "0.1.6"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sudosubin/grep-app-cli/releases/download/v0.1.6/grep-app-cli-aarch64-apple-darwin.tar.xz"
      sha256 "3c0a2c4d28a221cfa1e1187ec34da555f7e3976cc5c7d69e0e8933809177898b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sudosubin/grep-app-cli/releases/download/v0.1.6/grep-app-cli-x86_64-apple-darwin.tar.xz"
      sha256 "3e17322339a6b02f3ce14a7f9e3d9d1e946436261dd5e5411a3aca725052168e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sudosubin/grep-app-cli/releases/download/v0.1.6/grep-app-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b765c57dc1948753e83edd6001b7e34264ed0a12d920c39ff97e91ce1eed68ba"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sudosubin/grep-app-cli/releases/download/v0.1.6/grep-app-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "177c1acdd02035c59748cd72e15501f2499f4e096ef3e9eec3e2c638681ff5b4"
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
      bin.install "grep-app-cli"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "grep-app-cli"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "grep-app-cli"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "grep-app-cli"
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
