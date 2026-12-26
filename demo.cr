# Command-line demo for ARA 4492 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4492"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4492.summary(lang)
puts Ara4492.privacy_note(lang)
puts
puts "== Ideas =="
Ara4492::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4492.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4492.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4492.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4492::Task.new("venue", true), Ara4492::Task.new("cake")]
guests = [Ara4492::Guest.new("Ana", 1, true), Ara4492::Guest.new("Bob", 1)]
moments = [Ara4492::Moment.new("19:00", "arrival"), Ara4492::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4492.tasks_done(tasks)}/#{tasks.size} (#{Ara4492.progress(Ara4492.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4492.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4492.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4492.budget_share(195.5, guests.size)}"
puts Ara4492.retrospective(moments, lang)
puts Ara4492.welcome("Allyson", lang)
