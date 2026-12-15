class Tracevault < Formula
  desc "CLI tool for AI code tracing and attribution"
  homepage "https://github.com/VirtusLab/visdom-ai-tracing-cli"
  version "0.29.16"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.16/tracevault-v0.29.16-aarch64-apple-darwin.tar.gz"
      sha256 "9f9b293e3fdd0662e5b3fce7efaf7cbacf1bda22301bd2520d2b5b9d206ca09f"
    end
    on_intel do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.16/tracevault-v0.29.16-x86_64-apple-darwin.tar.gz"
      sha256 "a1079f0213c09dedbd01d6790fd55cda2292a88fe46236c7fe67c18085a84993"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.16/tracevault-v0.29.16-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "01325443bd677534628c0ec99ca96e2793e3fe786fcd96dc33ac90e9a4db1f62"
    end
    on_intel do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.16/tracevault-v0.29.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d3bbaa31749278fbe289f8caa1391006821375c29f51494a285b3793cf7f6802"
    end
  end

  def install
    bin.install "tracevault"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tracevault --version")
  end
end
