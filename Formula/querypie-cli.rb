class QuerypieCli < Formula
  desc "Query QueryPie databases from the terminal with webview authentication."
  homepage "https://github.com/sudosubin/querypie-cli"
  version "0.2.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sudosubin/querypie-cli/releases/download/v0.2.3/querypie-cli-aarch64-apple-darwin.tar.xz"
      sha256 "fd0f4a6783d578c60852b95116dff40623597d15d2cb14429831cf1fcaf5cd83"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sudosubin/querypie-cli/releases/download/v0.2.3/querypie-cli-x86_64-apple-darwin.tar.xz"
      sha256 "642e92fe3d3a4574d59c00626fe5ba04532d23bbd2bf3423a6434ac85fdfdf7c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sudosubin/querypie-cli/releases/download/v0.2.3/querypie-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "208d9d4f8dbe33d9a0e4a733be4056f6130e5ee1560c6c71d5ba752924af7cc1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sudosubin/querypie-cli/releases/download/v0.2.3/querypie-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c1ab98515ab72d914429335436a92692382a5243de20ec5b7972f4145557573c"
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
