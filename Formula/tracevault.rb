class Tracevault < Formula
  desc "CLI tool for AI code tracing and attribution"
  homepage "https://github.com/VirtusLab/visdom-ai-tracing-cli"
  version "0.29.13"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.13/tracevault-v0.29.13-aarch64-apple-darwin.tar.gz"
      sha256 "b4e04a69cc5c03fb353ff5b602e6239a235ecd3d4a65f1a57dda61d046d43ac3"
    end
    on_intel do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.13/tracevault-v0.29.13-x86_64-apple-darwin.tar.gz"
      sha256 "70a53797c4bcecf97e19d18e3515b27c3ca97c0217327e8aadc6d0c6e7fb3198"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.13/tracevault-v0.29.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f1ac60d3a45f203e1528c81c1f58f666b87fb2f1ef706afafc5d8dba2616bc9c"
    end
    on_intel do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.13/tracevault-v0.29.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cd6d62012567307e70fee0e8cd28b7d894baa549da626122e720bcc274b35338"
    end
  end

  def install
    bin.install "tracevault"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tracevault --version")
  end
end
