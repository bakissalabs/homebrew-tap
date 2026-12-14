# Written by the release workflow of https://github.com/bakissalabs/i18n-gates: do not edit.
class I18nGates < Formula
  include Language::Python::Virtualenv

  desc "Catch broken translations before your users do"
  homepage "https://github.com/bakissalabs/i18n-gates"
  url "https://files.pythonhosted.org/packages/6a/b3/603937826a442c4b66fe662750d603f274952812d0428152bf044c6fc2c6/i18n_gates-1.0.1.tar.gz"
  sha256 "890b70865d359176b1162a69e18f63421ff0148ff87ee6b16f42c6eeeb09d8fa"
  license "MIT"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/i18n-gates --version")
    assert_match "few", shell_output("#{bin}/i18n-gates plurals pl")
  end
end
