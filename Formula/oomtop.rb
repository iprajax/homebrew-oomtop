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
      url "https://github.com/iprajax/oomtop/releases/download/v0.2.3/oomtop-0.2.3-universal-apple-darwin.tar.gz"
      sha256 "010e5c5b33898c0e29fa0d5b35e7a4256e739987ca3cf2f48606c6ffaa4f1a6e"
    end
    on_intel do
      url "https://github.com/iprajax/oomtop/releases/download/v0.2.3/oomtop-0.2.3-universal-apple-darwin.tar.gz"
      sha256 "010e5c5b33898c0e29fa0d5b35e7a4256e739987ca3cf2f48606c6ffaa4f1a6e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/iprajax/oomtop/releases/download/v0.2.3/oomtop-0.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bc1c14e3849a0c26b80c86aa5d36318ff85ee6a66782835c9b72c095246bb1f4"
    end
    on_arm do
      url "https://github.com/iprajax/oomtop/releases/download/v0.2.3/oomtop-0.2.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "49b4ef97a271d40b31009ba7078326759941b28773452d7b6eeef923a8063f72"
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
