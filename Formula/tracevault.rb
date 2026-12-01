class Tracevault < Formula
  desc "CLI tool for AI code tracing and attribution"
  homepage "https://github.com/VirtusLab/visdom-ai-tracing-cli"
  version "0.29.12"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.12/tracevault-v0.29.12-aarch64-apple-darwin.tar.gz"
      sha256 "290a2d215741f7f625f014b60bcd86c3e066ceb70854b128c9554b336bad1203"
    end
    on_intel do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.12/tracevault-v0.29.12-x86_64-apple-darwin.tar.gz"
      sha256 "31a6d6da11ec26e444ae4f20f86021c23123ada32bb24e4b9f0cf99783242086"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.12/tracevault-v0.29.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b075b6a796b72af6a73d557b0bbcb7ea5d36d8b3788dbd81b9727f5a2535d682"
    end
    on_intel do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.12/tracevault-v0.29.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6385f0060789be1df022e2305fb6bff00fcb9cf76e08e01b5b809ee2a744164e"
    end
  end

  def install
    bin.install "tracevault"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tracevault --version")
  end
end
