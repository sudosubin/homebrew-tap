class AgentFirefox < Formula
  desc "Let an AI agent operate selected tabs in your own Firefox profile"
  homepage "https://github.com/sudosubin/agent-firefox"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sudosubin/agent-firefox/releases/download/v0.1.1/agent-firefox-aarch64-apple-darwin.tar.xz"
      sha256 "4483c4976a409e19d5eb0cc876838b4ebcb0dd0265a641bf99b5eefdc0353c16"
    end
    on_intel do
      url "https://github.com/sudosubin/agent-firefox/releases/download/v0.1.1/agent-firefox-x86_64-apple-darwin.tar.xz"
      sha256 "8705e67f7e2208934501fc964e9be2d176c87727f7d826b5dd11c32a8bac2846"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sudosubin/agent-firefox/releases/download/v0.1.1/agent-firefox-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9d980a21d7a750d6341105e2108bbb44eae006474e947a698a5ee36901c2469f"
    end
    on_intel do
      url "https://github.com/sudosubin/agent-firefox/releases/download/v0.1.1/agent-firefox-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "75527da17e0b3f1880f3ff0de8ab243a37599bbed860d371f739d6e80a2f300e"
    end
  end

  def install
    bin.install "agent-firefox"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/agent-firefox --version").strip
  end
end
