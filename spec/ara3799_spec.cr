require "./spec_helper"

describe Ara3799 do
  it "catalogs exactly 99 unique agents with live-link shape" do
    cat = Ara3799.catalog
    cat.size.should eq(99)
    cat.map { |a| a["n"].as_i }.uniq.size.should eq(99)
    cat.each do |a|
      a["url"].as_s.should eq("https://github.com/allyxzs/ara#{a["n"].as_i}")
      a["name_pt"].as_s.empty?.should be_false
      a["name_es"].as_s.empty?.should be_false
    end
  end

  it "covers 20 time themes" do
    Ara3799.catalog.map { |a| a["theme"].as_s }.uniq.size.should eq(20)
  end

  it "serves a trilingual searchable page" do
    Ara3799::PAGE.should contain("localStorage")
    Ara3799::PAGE.should contain(%(data-lang="pt"))
    Ara3799::PAGE.should contain(%(data-lang="es"))
    Ara3799::PAGE.should contain("CATALOG")
  end

  it "ships three linked READMEs" do
    File.read("README.md").should contain("README.pt-BR.md")
    File.read("README.md").should contain("README.es.md")
  end
end
