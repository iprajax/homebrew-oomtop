# Homebrew formula for oomtop. Rendered from packaging/homebrew/oomtop.rb.tmpl by packaging/homebrew/render.py
# (release workflow + tools/release/update-tap.sh) and committed to the tap iprajax/homebrew-oomtop as
# Formula/oomtop.rb. Install: brew install iprajax/oomtop/oomtop   (homebrew-core submission after 1.0, SPEC §16)
class Oomtop < Formula
  desc "Memory accounting, attribution and headroom for local AI work"
  homepage "https://github.com/iprajax/oomtop"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # One universal (arm64 + x86_64) archive serves both Mac architectures; brew style only allows url/sha256
  # inside the innermost on_arm/on_intel blocks.
  on_macos do
    on_arm do
      url "https://github.com/iprajax/oomtop/releases/download/v0.2.1/oomtop-0.2.1-universal-apple-darwin.tar.gz"
      sha256 "fbd50b0aabcb0f8049cd3c8ad90f01fce86f7f30426595e7a2015b15996c78c8"
    end
    on_intel do
      url "https://github.com/iprajax/oomtop/releases/download/v0.2.1/oomtop-0.2.1-universal-apple-darwin.tar.gz"
      sha256 "fbd50b0aabcb0f8049cd3c8ad90f01fce86f7f30426595e7a2015b15996c78c8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/iprajax/oomtop/releases/download/v0.2.1/oomtop-0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "96dc5688c70ec000c1058fb10f37d1e17f3b0dd3bb00b1460cf87abe61c074f1"
    end
    on_arm do
      url "https://github.com/iprajax/oomtop/releases/download/v0.2.1/oomtop-0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bf3f9f8f3d8f7a716285259999be0e278c7cb40fe223cccb246092aefb133182"
    end
  end

  def install
    bin.install "oomtop"
    doc.install "README.md", Dir["docs/*.md"]
  end

  def caveats
    <<~EOS
      Use it from Claude Code (MCP, read-only by default):
        claude mcp add oomtop -- #{opt_bin}/oomtop mcp
      Configuration: oomtop config init   (writes ~/.config/oomtop/config.toml)
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/oomtop --version")
    # Sandbox-safe: prints the commented default config to stdout, touches no files and no other process.
    assert_match "theme", shell_output("#{bin}/oomtop config init --print")
    system bin/"oomtop", "keys", "list", "--conflicts"
  end
end
