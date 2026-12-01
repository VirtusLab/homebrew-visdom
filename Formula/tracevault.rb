class Tracevault < Formula
  desc "CLI tool for AI code tracing and attribution"
  homepage "https://github.com/VirtusLab/visdom-ai-tracing-cli"
  version "0.29.11"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.11/tracevault-v0.29.11-aarch64-apple-darwin.tar.gz"
      sha256 "7688d37ebcacef721bc79b28ccb0cbdc12a6974fac6a27b47b3e39338e7ab9fe"
    end
    on_intel do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.11/tracevault-v0.29.11-x86_64-apple-darwin.tar.gz"
      sha256 "e6caf91e654c031e27c03b401186a6e7a836560c3a2dec1e474088d5b642ccb0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.11/tracevault-v0.29.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c5655ccc337d501934dd9de44ec56789a115f60cb06bc4237f8fd59d9e86bdef"
    end
    on_intel do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.11/tracevault-v0.29.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "03b89a4efd67cac70f2b5b199de4a84e5657b5308b105952637e0d529f2ea701"
    end
  end

  def install
    bin.install "tracevault"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tracevault --version")
  end
end
