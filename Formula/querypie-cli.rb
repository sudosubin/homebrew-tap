class QuerypieCli < Formula
  desc "Query QueryPie databases from the terminal with webview authentication."
  homepage "https://github.com/sudosubin/querypie-cli"
  version "0.2.4"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sudosubin/querypie-cli/releases/download/v0.2.4/querypie-cli-aarch64-apple-darwin.tar.xz"
      sha256 "c62e1a5aff6e2d157c0cdc9e9a089b5d55b4e1390f7006dc424e996bf60687a3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sudosubin/querypie-cli/releases/download/v0.2.4/querypie-cli-x86_64-apple-darwin.tar.xz"
      sha256 "28129466980caaac849620b4fbce7d596bed97b11bc31ebd3aa4e1ce47858784"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sudosubin/querypie-cli/releases/download/v0.2.4/querypie-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "235c81166035684b4c176f83fd0f745f50a3c457add403e81a6bc7542be51408"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sudosubin/querypie-cli/releases/download/v0.2.4/querypie-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8621aad6c7a12a708b37c91a15aebf36a1e755230b3f6a1949bf28d0b6a7d28a"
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
      bin.install "querypie"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "querypie"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "querypie"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "querypie"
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
