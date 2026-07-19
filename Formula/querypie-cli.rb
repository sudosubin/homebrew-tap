class QuerypieCli < Formula
  desc "Query QueryPie databases from the terminal with webview authentication."
  homepage "https://github.com/sudosubin/querypie-cli"
  version "0.2.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sudosubin/querypie-cli/releases/download/v0.2.2/querypie-cli-aarch64-apple-darwin.tar.xz"
      sha256 "49653f2d800624b04154bb56349766767bb51a4fdce6ee2dd8a40a6ed337c47f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sudosubin/querypie-cli/releases/download/v0.2.2/querypie-cli-x86_64-apple-darwin.tar.xz"
      sha256 "9ff744f32511d90336841e81fe75d6b210082708d136a8a77bea13d96e5b56de"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sudosubin/querypie-cli/releases/download/v0.2.2/querypie-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5fdcc6918a4fd33600d90453a20829c80a227a719b0e24486d739adaacffbdb9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sudosubin/querypie-cli/releases/download/v0.2.2/querypie-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "729a2aaab241ad9f06fa3dd00c9932dd157fc8330baff1d9e33fb0e74cca50a5"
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
    bin.install "querypie" if OS.mac? && Hardware::CPU.arm?
    bin.install "querypie" if OS.mac? && Hardware::CPU.intel?
    bin.install "querypie" if OS.linux? && Hardware::CPU.arm?
    bin.install "querypie" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
