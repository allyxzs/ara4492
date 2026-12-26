require "spec"
require "../src/ara4492"

describe Ara4492 do
  it "identifies itself in three languages" do
    Ara4492.summary("en").should contain("ARA 4492")
    Ara4492.summary("pt").should contain("ARA 4492")
    Ara4492.summary("es").should contain("ARA 4492")
  end

  it "has ideas in EN, PT and ES" do
    Ara4492::IDEAS.size.should eq(4)
    Ara4492::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara4492.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara4492::Task.new("a", true), Ara4492::Task.new("b")]
    Ara4492.tasks_done(tasks).should eq(1)
    guests = [Ara4492::Guest.new("Ana", 1, true), Ara4492::Guest.new("Bob", 2)]
    Ara4492.confirmed_count(guests).should eq(1)
    Ara4492.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara4492.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara4492::Moment.new("20:00", "toast"), Ara4492::Moment.new("19:00", "arrival")]
    Ara4492.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara4492.search_ideas("", "en").size.should eq(4)
    Ara4492.privacy_note("en").should contain("device")
    Ara4492.privacy_note("pt").should contain("aparelho")
    Ara4492.privacy_note("es").should contain("dispositivo")
  end
end
