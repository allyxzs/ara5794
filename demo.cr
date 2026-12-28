# Command-line demo for ARA 5794 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5794"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5794.summary(lang)
puts Ara5794.privacy_note(lang)
puts
puts "== Ideas =="
Ara5794::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5794.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5794.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5794.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5794::Task.new("venue", true), Ara5794::Task.new("cake")]
guests = [Ara5794::Guest.new("Ana", 1, true), Ara5794::Guest.new("Bob", 1)]
moments = [Ara5794::Moment.new("19:00", "arrival"), Ara5794::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5794.tasks_done(tasks)}/#{tasks.size} (#{Ara5794.progress(Ara5794.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5794.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5794.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5794.budget_share(195.5, guests.size)}"
puts Ara5794.retrospective(moments, lang)
puts Ara5794.welcome("Allyson", lang)
