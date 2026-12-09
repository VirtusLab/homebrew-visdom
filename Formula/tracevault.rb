class Tracevault < Formula
  desc "CLI tool for AI code tracing and attribution"
  homepage "https://github.com/VirtusLab/visdom-ai-tracing-cli"
  version "0.29.14"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.14/tracevault-v0.29.14-aarch64-apple-darwin.tar.gz"
      sha256 "5fb6b8c8999f909340ecac21a91c4bf7dc443c2b14230c8489ad15f5fd798635"
    end
    on_intel do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.14/tracevault-v0.29.14-x86_64-apple-darwin.tar.gz"
      sha256 "91477525379b619f1c63107d5ac4f25d6ca1b6029cfc88ab8b42b3a63569d309"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.14/tracevault-v0.29.14-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "78cdb791945dfc26d6902a7d62b6bf45bc15be6807b8456a263e9b3fea9b6218"
    end
    on_intel do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.14/tracevault-v0.29.14-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4137f7b27cbed9e48ff67fb64538ce0757b1b641cbf1041b05db58a9ce7be04d"
    end
  end

  def install
    bin.install "tracevault"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tracevault --version")
  end
end
