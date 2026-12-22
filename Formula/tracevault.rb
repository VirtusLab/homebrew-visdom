class Tracevault < Formula
  desc "CLI tool for AI code tracing and attribution"
  homepage "https://github.com/VirtusLab/visdom-ai-tracing-cli"
  version "0.29.18"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.18/tracevault-v0.29.18-aarch64-apple-darwin.tar.gz"
      sha256 "9e775abc4063cc81bbae04d71d9d259bc54f20601cb5f9c5a9136aef80c84eea"
    end
    on_intel do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.18/tracevault-v0.29.18-x86_64-apple-darwin.tar.gz"
      sha256 "fc2604cd83100ed381fe8ed5b02bf61b14df2dd2b23af9b1b9916584434f115b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.18/tracevault-v0.29.18-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a154d7b7dd2dff8cb13c98d76a0ee0457dfe14c28961fe23a61657cb316072d0"
    end
    on_intel do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.18/tracevault-v0.29.18-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a2f693b51fb4aeebf5b71ac14137daf2b99f980b82a84978ff3b47fe81ae0b14"
    end
  end

  def install
    bin.install "tracevault"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tracevault --version")
  end
end
