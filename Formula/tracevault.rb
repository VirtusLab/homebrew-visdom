class Tracevault < Formula
  desc "CLI tool for AI code tracing and attribution"
  homepage "https://github.com/VirtusLab/visdom-ai-tracing-cli"
  version "0.29.10"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.10/tracevault-v0.29.10-aarch64-apple-darwin.tar.gz"
      sha256 "610b84295ff39640dd712efeaebfd572659c05e0d72fda2aadba001b0d8ecfda"
    end
    on_intel do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.10/tracevault-v0.29.10-x86_64-apple-darwin.tar.gz"
      sha256 "c104e063e0342fc489f739b03a6faf288ab2180f60aca89895108e9538f62ab3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.10/tracevault-v0.29.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "97462154a08f784d9b175c9319e92d2ce7183d22fb78e42abe62b23c7291e57b"
    end
    on_intel do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.10/tracevault-v0.29.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac275b54ed45284b2bfa03350f63f6a31e437d99b375a942b5e9dab30deb2922"
    end
  end

  def install
    bin.install "tracevault"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tracevault --version")
  end
end
