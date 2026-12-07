class AgentFirefox < Formula
  desc "Let an AI agent operate selected tabs in your own Firefox profile"
  homepage "https://github.com/sudosubin/agent-firefox"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sudosubin/agent-firefox/releases/download/v0.1.3/agent-firefox-aarch64-apple-darwin.tar.xz"
      sha256 "d863b4d69fe525ccf543eb5ac852814b4c86887d8e33bdb285400db0d7ab782a"
    end
    on_intel do
      url "https://github.com/sudosubin/agent-firefox/releases/download/v0.1.3/agent-firefox-x86_64-apple-darwin.tar.xz"
      sha256 "354dbd8fdfa13fea77d904826d77fd401c916b7fc759a0f0ce0cee6831e5c2dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sudosubin/agent-firefox/releases/download/v0.1.3/agent-firefox-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "214304ad7e814c9ffe823ba59f665729349d66ce7439df02e51b1d02a39e0872"
    end
    on_intel do
      url "https://github.com/sudosubin/agent-firefox/releases/download/v0.1.3/agent-firefox-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f813425c23437f7cb450c2dc6484cbbca497a774f63d0b6a65f0f1ba85a38e17"
    end
  end

  def install
    bin.install "agent-firefox"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agent-firefox --version").strip
  end
end
