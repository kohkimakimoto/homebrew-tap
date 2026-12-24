class GitVault < Formula
  desc "Store age-encrypted files in a Git branch, separate from your application code"
  homepage "https://github.com/kohkimakimoto/git-vault"
  url "https://github.com/kohkimakimoto/git-vault/archive/refs/tags/v0.15.0.tar.gz"
  sha256 "a81f50cd123b9ab477a4e9d0c65766dd5bc95971a5710504e74bf5dc6cb1e1f1"
  license "MIT"

  depends_on "age"

  def install
    bin.install "bin/git-vault"
  end

  def caveats
    <<~EOS
      git-vault requires Python 3.11 or later on your PATH.
    EOS
  end

  test do
    assert_match "0.15.0", shell_output("#{bin}/git-vault version")
  end
end
