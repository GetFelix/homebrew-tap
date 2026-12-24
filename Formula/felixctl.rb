class Felixctl < Formula
  desc "Command-line tool for the Felix streaming and cache broker"
  homepage "https://docs.getfelix.dev/getting-started/felixctl/"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/GetFelix/felix/releases/download/v0.8.1/felixctl-v0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "e9ccda08be86996f56f69d5a561a668c39f8fa8efde87a5e1cafeac3081f0b32"
    end
    on_intel do
      url "https://github.com/GetFelix/felix/releases/download/v0.8.1/felixctl-v0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "d41ad6361d050c6559621700e4d4fb6d7f49659c65d7107bbc2d0e292dbf7658"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GetFelix/felix/releases/download/v0.8.1/felixctl-v0.8.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "75ec024b4fb10fb9a75e741afde33facf7b417e6411f9fd237a14a63e56e0944"
    end
    on_intel do
      url "https://github.com/GetFelix/felix/releases/download/v0.8.1/felixctl-v0.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "da307ea9515cebd22e084348809a2dfc5988177db14f0d60f754be0a911c7193"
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
