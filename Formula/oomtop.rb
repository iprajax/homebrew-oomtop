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
      url "https://github.com/iprajax/oomtop/releases/download/v0.2.4/oomtop-0.2.4-universal-apple-darwin.tar.gz"
      sha256 "fb3aa83a68ad6ae0561480f45ac57abd9a6fba2a525baecbd97e327cbf38797b"
    end
    on_intel do
      url "https://github.com/iprajax/oomtop/releases/download/v0.2.4/oomtop-0.2.4-universal-apple-darwin.tar.gz"
      sha256 "fb3aa83a68ad6ae0561480f45ac57abd9a6fba2a525baecbd97e327cbf38797b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/iprajax/oomtop/releases/download/v0.2.4/oomtop-0.2.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "89339d2d0a0f23fb55a71f46c3c5fa69610c4d967b2c3af7078485a1cc96a0e8"
    end
    on_arm do
      url "https://github.com/iprajax/oomtop/releases/download/v0.2.4/oomtop-0.2.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b173d0fcccaad4e3a19da89cadd50aa25846bbc28cef1642fcbfc01fa30df8d"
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
