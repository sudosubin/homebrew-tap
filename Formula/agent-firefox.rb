class AgentFirefox < Formula
  desc "Let an AI agent operate selected tabs in your own Firefox profile"
  homepage "https://github.com/sudosubin/agent-firefox"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sudosubin/agent-firefox/releases/download/v0.1.2/agent-firefox-aarch64-apple-darwin.tar.xz"
      sha256 "f949ab64724e5486a8f8e8da7e0adbe839c592d5d304165be3947d9938deb345"
    end
    on_intel do
      url "https://github.com/sudosubin/agent-firefox/releases/download/v0.1.2/agent-firefox-x86_64-apple-darwin.tar.xz"
      sha256 "056f6c9bdf59a8b317c9c50319c47e714187810ced432971940e80fbdfcb5c3c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sudosubin/agent-firefox/releases/download/v0.1.2/agent-firefox-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "79b3012aa6c68efe746e45bcf224019f8cc1a85fed1d76355e50d1876554a3f5"
    end
    on_intel do
      url "https://github.com/sudosubin/agent-firefox/releases/download/v0.1.2/agent-firefox-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0b682460d5b86a584f566a63852a301b4e2939a6014c300d0cab89925ef569b2"
    end
  end

  def install
    bin.install "agent-firefox"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agent-firefox --version").strip
  end
end
