require "minitest/autorun"
require "nokogiri"

class PdmIfTest < Minitest::Test
  def test_release_4_3_figure_1_is_well_formed_xml
    path = File.expand_path("../sources/pdm-if/release-4.3/images/figure-1.svg", __dir__)
    document = Nokogiri::XML(File.read(path)) { |config| config.strict.nonet }

    assert_equal "svg", document.root.name
  end
end
