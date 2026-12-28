require "spec"
require "../src/ara5794"

describe Ara5794 do
  it "identifies itself in three languages" do
    Ara5794.summary("en").should contain("ARA 5794")
    Ara5794.summary("pt").should contain("ARA 5794")
    Ara5794.summary("es").should contain("ARA 5794")
  end

  it "has ideas in EN, PT and ES" do
    Ara5794::IDEAS.size.should eq(4)
    Ara5794::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5794.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5794::Task.new("a", true), Ara5794::Task.new("b")]
    Ara5794.tasks_done(tasks).should eq(1)
    guests = [Ara5794::Guest.new("Ana", 1, true), Ara5794::Guest.new("Bob", 2)]
    Ara5794.confirmed_count(guests).should eq(1)
    Ara5794.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5794.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5794::Moment.new("20:00", "toast"), Ara5794::Moment.new("19:00", "arrival")]
    Ara5794.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5794.search_ideas("", "en").size.should eq(4)
    Ara5794.privacy_note("en").should contain("device")
    Ara5794.privacy_note("pt").should contain("aparelho")
    Ara5794.privacy_note("es").should contain("dispositivo")
  end
end
