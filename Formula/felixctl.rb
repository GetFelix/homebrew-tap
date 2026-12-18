class Felixctl < Formula
  desc "Command-line tool for the Felix streaming and cache broker"
  homepage "https://docs.getfelix.dev/getting-started/felixctl/"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/GetFelix/felix/releases/download/v0.8.0-preview.4/felixctl-v0.8.0-preview.4-aarch64-apple-darwin.tar.gz"
      sha256 "08fb2fd38545c1526445fefc2a7eea5897024b46c863526a585286ed47817827"
    end
    on_intel do
      url "https://github.com/GetFelix/felix/releases/download/v0.8.0-preview.4/felixctl-v0.8.0-preview.4-x86_64-apple-darwin.tar.gz"
      sha256 "ea9f7360d92c3f7b18a7137b7ad284e89912073d442e9ec2e264c039b5138aa1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GetFelix/felix/releases/download/v0.8.0-preview.4/felixctl-v0.8.0-preview.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a2658a4bcfc4ce4c79eaef1acd46bbd620567b66cabf1b9c30a5f5f6fe902fae"
    end
    on_intel do
      url "https://github.com/GetFelix/felix/releases/download/v0.8.0-preview.4/felixctl-v0.8.0-preview.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "19f7d417d3e2a8194786a7b29963983aea593a4a32eeb3d1ac207794b593c268"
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
