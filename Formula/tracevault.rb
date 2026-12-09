class Tracevault < Formula
  desc "CLI tool for AI code tracing and attribution"
  homepage "https://github.com/VirtusLab/visdom-ai-tracing-cli"
  version "0.29.15"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.15/tracevault-v0.29.15-aarch64-apple-darwin.tar.gz"
      sha256 "c435f60b1578b8e81489534c1d29f63d45f154e40f0910308b2ab06cb981f7af"
    end
    on_intel do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.15/tracevault-v0.29.15-x86_64-apple-darwin.tar.gz"
      sha256 "b5017ab46c02d7a118aeae94834c9be6fbe60d90d567feb9707682105b0fffa0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.15/tracevault-v0.29.15-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "af88412279290ce5d398b70362d1bde8e177c444f886cb7be1340714c3f8541a"
    end
    on_intel do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.15/tracevault-v0.29.15-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6bf17c9b39b7e30d8e3021122d0690b39d5fb9eac9d1efa4ef26dd079292f6d9"
    end
  end

  def install
    bin.install "tracevault"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tracevault --version")
  end
end
