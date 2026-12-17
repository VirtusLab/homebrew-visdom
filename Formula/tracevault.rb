class Tracevault < Formula
  desc "CLI tool for AI code tracing and attribution"
  homepage "https://github.com/VirtusLab/visdom-ai-tracing-cli"
  version "0.29.17"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.17/tracevault-v0.29.17-aarch64-apple-darwin.tar.gz"
      sha256 "243332115ea86dc39ee20b6def351c790f3c4115b4457b6145a950f8575d2fd9"
    end
    on_intel do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.17/tracevault-v0.29.17-x86_64-apple-darwin.tar.gz"
      sha256 "d8d6d305a73c871da1da6cf6f29bc8b02ac80dd187dfc9f781b3b15bdfe6d279"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.17/tracevault-v0.29.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d208acea8db077a4400f246a97d777e97719e06b849686fac235bdec4dcd79d7"
    end
    on_intel do
      url "https://github.com/VirtusLab/visdom-ai-tracing-cli/releases/download/v0.29.17/tracevault-v0.29.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "82d64d2df2ac5e4992e0185549daaf53fb9d04c654357cfd20a5a51a7f0b2628"
    end
  end

  def install
    bin.install "tracevault"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tracevault --version")
  end
end
