# Rendered by scripts/update-tap.sh from reef-vcs/reef's
# packaging/homebrew/reef.rb.tmpl (R1.28); edit the template, not the tap.
class Reef < Formula
  desc "Version control for fleets of coding agents"
  homepage "https://github.com/reef-vcs/reef"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/reef-vcs/reef/releases/download/v0.5.0/reef-0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "10781cf8163ed6d1eb787c8266b631c4c0c6623d5f2550818dcdf5e83d8e6986"
    end
    on_intel do
      url "https://github.com/reef-vcs/reef/releases/download/v0.5.0/reef-0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "cea4323c9608f966fc9d98a34aa40d0f8cf178a1505744372bae22206f1fc04c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reef-vcs/reef/releases/download/v0.5.0/reef-0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a9163dbde98acef78b1e08be8980c860e75386b5a7da775f1743825974fc22cd"
    end
    on_intel do
      url "https://github.com/reef-vcs/reef/releases/download/v0.5.0/reef-0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "da257d061b7790e577c2a9227721100ab96d90a44e98af49bcfe573e8f2ea1ad"
    end
  end

  def install
    bin.install "reef", "reef-daemon"
    bash_completion.install "completions/reef.bash" => "reef"
    zsh_completion.install "completions/_reef"
    fish_completion.install "completions/reef.fish"
  end

  test do
    assert_match "reef #{version} (", shell_output("#{bin}/reef --version")
  end
end
