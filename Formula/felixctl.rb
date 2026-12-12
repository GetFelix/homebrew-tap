class Felixctl < Formula
  desc "Command-line tool for the Felix streaming and cache broker"
  homepage "https://docs.getfelix.dev/getting-started/felixctl/"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/GetFelix/felix/releases/download/v0.8.0-preview.3/felixctl-v0.8.0-preview.3-aarch64-apple-darwin.tar.gz"
      sha256 "c77d41908ea33e4d158eddb43895e1db406db3e7ac34f61b22a3a7c8838391e5"
    end
    on_intel do
      url "https://github.com/GetFelix/felix/releases/download/v0.8.0-preview.3/felixctl-v0.8.0-preview.3-x86_64-apple-darwin.tar.gz"
      sha256 "ac1c981069575dbd5accf2d19d60f86bd7e567c01e04222a67b12b570b3b1f39"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GetFelix/felix/releases/download/v0.8.0-preview.3/felixctl-v0.8.0-preview.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a07046d531faa716226b7bfb5182b5cbcb1b4021b651f5d219edab7bb8e373d6"
    end
    on_intel do
      url "https://github.com/GetFelix/felix/releases/download/v0.8.0-preview.3/felixctl-v0.8.0-preview.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "58db5a725a1da83f5a18594f50318cea4b80d73228b5f97339f4a26356f35a92"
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
