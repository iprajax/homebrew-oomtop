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
      url "https://github.com/iprajax/oomtop/releases/download/v0.2.2/oomtop-0.2.2-universal-apple-darwin.tar.gz"
      sha256 "ddd34b6bc9fbc324dd75c58b801245526bb0ec94e5abefb0a185a2c8874bdb54"
    end
    on_intel do
      url "https://github.com/iprajax/oomtop/releases/download/v0.2.2/oomtop-0.2.2-universal-apple-darwin.tar.gz"
      sha256 "ddd34b6bc9fbc324dd75c58b801245526bb0ec94e5abefb0a185a2c8874bdb54"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/iprajax/oomtop/releases/download/v0.2.2/oomtop-0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ef2972133cb92769a593b197e33e20ffff10eb2be85b5be92130bd431f2f4f2a"
    end
    on_arm do
      url "https://github.com/iprajax/oomtop/releases/download/v0.2.2/oomtop-0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ff651776b6523e2df5ffea7aff9017d86b7fa0aff088eb83340a2ae719c9c9dc"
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
