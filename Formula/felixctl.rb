class Felixctl < Formula
  desc "Command-line tool for the Felix streaming and cache broker"
  homepage "https://docs.getfelix.dev/getting-started/felixctl/"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/GetFelix/felix/releases/download/v0.8.0/felixctl-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "63c971d832c9d0b243996841f64959cb022b99737ac9e201cb855854e227a601"
    end
    on_intel do
      url "https://github.com/GetFelix/felix/releases/download/v0.8.0/felixctl-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "1b0f115db95ca9640bd691fe61d87df4453c08c8410871a37dbff786b7f7b4e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GetFelix/felix/releases/download/v0.8.0/felixctl-v0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a385f2116e2f23677e57d2a98a0189e29fe32d92e8fd7bfef300b46d293016c7"
    end
    on_intel do
      url "https://github.com/GetFelix/felix/releases/download/v0.8.0/felixctl-v0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "72dc79e661d00ff60447caa4a2e988940635e3f55da44e36266458e915007b2d"
    end
  end

  def install
    bin.install "felixctl"
    man1.install Dir["man/*.1"]
    bash_completion.install "completions/felixctl.bash" => "felixctl"
    zsh_completion.install "completions/_felixctl"
    fish_completion.install "completions/felixctl.fish"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/felixctl --version")
  end
end
