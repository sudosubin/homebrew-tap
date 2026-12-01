class AgentFirefox < Formula
  desc "Let an AI agent operate selected tabs in your own Firefox profile"
  homepage "https://github.com/sudosubin/agent-firefox"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sudosubin/agent-firefox/releases/download/v0.1.0/agent-firefox-aarch64-apple-darwin.tar.xz"
      sha256 "626ee6d470bf16e75d50cc8e45e3f916faeee31916be5b6b9fce9b603018d8eb"
    end
    on_intel do
      url "https://github.com/sudosubin/agent-firefox/releases/download/v0.1.0/agent-firefox-x86_64-apple-darwin.tar.xz"
      sha256 "b66e775cee785dcfd01ba313c43dd56564cd0e630a76dd04128a0aaa7a4f6f90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sudosubin/agent-firefox/releases/download/v0.1.0/agent-firefox-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "20c43d824855d96f749c8d0539b2bc76400abe88cf3a88fd3cdc5210ef38e048"
    end
    on_intel do
      url "https://github.com/sudosubin/agent-firefox/releases/download/v0.1.0/agent-firefox-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fb212ebdc62fc8e4cf9152a57f95390d5a072933b7dc5e84a4686b659d33c053"
    end
  end

  def install
    bin.install "agent-firefox"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agent-firefox --version").strip
  end
end
