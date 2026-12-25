# Rendered by scripts/update-tap.sh from reef-vcs/reef's
# packaging/homebrew/reef.rb.tmpl (R1.28); edit the template, not the tap.
class Reef < Formula
  desc "Version control for fleets of coding agents"
  homepage "https://github.com/reef-vcs/reef"
  version "0.5.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/reef-vcs/reef/releases/download/v0.5.1/reef-0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "4bcf20790c2946e282ff2c770f5946682c9f2644d8ff8a432f5c59d01632cfcc"
    end
    on_intel do
      url "https://github.com/reef-vcs/reef/releases/download/v0.5.1/reef-0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "c8517129488c0f4cd52ee7ea2db7de0ed5d29049f1698a3def8e936a93301d46"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reef-vcs/reef/releases/download/v0.5.1/reef-0.5.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "61ec9573ad3f636054f8a56e9a7db554f6a3b37dd6f1d4faf2fd94a77b1f6a4c"
    end
    on_intel do
      url "https://github.com/reef-vcs/reef/releases/download/v0.5.1/reef-0.5.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "08439fd33467c3a0a2ee04c3dd2d745231f54f3ec486729934d49db05bf7c96e"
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
