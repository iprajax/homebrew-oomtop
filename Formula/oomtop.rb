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
      url "https://github.com/iprajax/oomtop/releases/download/v0.2.0/oomtop-0.2.0-universal-apple-darwin.tar.gz"
      sha256 "120865f7280db20c3b1c3570768f8e41adafde72fd67d5518f73d2b5cb425d40"
    end
    on_intel do
      url "https://github.com/iprajax/oomtop/releases/download/v0.2.0/oomtop-0.2.0-universal-apple-darwin.tar.gz"
      sha256 "120865f7280db20c3b1c3570768f8e41adafde72fd67d5518f73d2b5cb425d40"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/iprajax/oomtop/releases/download/v0.2.0/oomtop-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "58bbec46c173c7f2585c38be3e51c5bc38f415e82d28a36633e281d742bc034f"
    end
    on_arm do
      url "https://github.com/iprajax/oomtop/releases/download/v0.2.0/oomtop-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a28ec596e23c053a49718caebac04e9322630f0387dda2971e5680304f83b3a0"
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
