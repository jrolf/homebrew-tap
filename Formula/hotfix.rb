class Hotfix < Formula
  desc "Terminal coding agent, Slate and Warm Paper TUI, and Rich REPL"
  homepage "https://hotfixcoder.com"
  url "https://files.pythonhosted.org/packages/05/63/aaed256a50c1538cc62e4e8548191e6da19fa84d08203bb129cb0ea9c3ab/hotfix_coder-0.14.2.tar.gz"
  sha256 "4ab1c18993de1828b2663a4245baddef11ec8410e7f2a88661548f04f2056622"
  license "MIT"

  depends_on "python@3.12"
  depends_on "uv"

  def install
    python = Formula["python@3.12"].opt_bin/"python3.12"
    ENV["UV_TOOL_DIR"] = libexec.to_s
    ENV["UV_TOOL_BIN_DIR"] = bin.to_s
    ENV["UV_PYTHON_INSTALL_DIR"] = (libexec/"python").to_s
    system "uv", "tool", "install", "--python", python, buildpath
    tool_python = libexec/"hotfix-coder/bin/python"
    system "uv", "pip", "install", "--python", tool_python, "tzdata"
  end

  test do
    assert_match "0.14.2", shell_output("#{bin}/hotfix --version")
  end
end
