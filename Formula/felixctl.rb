class Felixctl < Formula
  desc "Command-line tool for the Felix streaming and cache broker"
  homepage "https://docs.getfelix.dev/getting-started/felixctl/"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/GetFelix/felix/releases/download/v0.8.0-preview.2/felixctl-v0.8.0-preview.2-aarch64-apple-darwin.tar.gz"
      sha256 "0f8a4dee39748daec140bd6039f13cac4deef4081f5ffb019ec3c0444ee9f537"
    end
    on_intel do
      url "https://github.com/GetFelix/felix/releases/download/v0.8.0-preview.2/felixctl-v0.8.0-preview.2-x86_64-apple-darwin.tar.gz"
      sha256 "7c4c35e1dc3cbaaa5bb1971c02d4f1de0e628142f63f9fea5bb01865eef759ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GetFelix/felix/releases/download/v0.8.0-preview.2/felixctl-v0.8.0-preview.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a26d0ca1b24f69386d167bb38f3a8bf921e7c711c4a9c05a6a033935001970b5"
    end
    on_intel do
      url "https://github.com/GetFelix/felix/releases/download/v0.8.0-preview.2/felixctl-v0.8.0-preview.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e6e567a4d41f9fb0eeea54623f4e49bcfffa7375fabbb5757d9388c7548f4738"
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
