require "spec"
require "../src/ara5229"

describe Ara5229 do
  it "identifies itself in three languages" do
    Ara5229.summary("en").should contain("ARA 5229")
    Ara5229.summary("pt").should contain("ARA 5229")
    Ara5229.summary("es").should contain("ARA 5229")
  end

  it "has ideas in EN, PT and ES" do
    Ara5229::IDEAS.size.should eq(4)
    Ara5229::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5229.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5229::Task.new("a", true), Ara5229::Task.new("b")]
    Ara5229.tasks_done(tasks).should eq(1)
    guests = [Ara5229::Guest.new("Ana", 1, true), Ara5229::Guest.new("Bob", 2)]
    Ara5229.confirmed_count(guests).should eq(1)
    Ara5229.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5229.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5229::Moment.new("20:00", "toast"), Ara5229::Moment.new("19:00", "arrival")]
    Ara5229.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5229.search_ideas("", "en").size.should eq(4)
    Ara5229.privacy_note("en").should contain("device")
    Ara5229.privacy_note("pt").should contain("aparelho")
    Ara5229.privacy_note("es").should contain("dispositivo")
  end
end
