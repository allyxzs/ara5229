# Command-line demo for ARA 5229 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5229"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5229.summary(lang)
puts Ara5229.privacy_note(lang)
puts
puts "== Ideas =="
Ara5229::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5229.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5229.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5229.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5229::Task.new("venue", true), Ara5229::Task.new("cake")]
guests = [Ara5229::Guest.new("Ana", 1, true), Ara5229::Guest.new("Bob", 1)]
moments = [Ara5229::Moment.new("19:00", "arrival"), Ara5229::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5229.tasks_done(tasks)}/#{tasks.size} (#{Ara5229.progress(Ara5229.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5229.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5229.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5229.budget_share(195.5, guests.size)}"
puts Ara5229.retrospective(moments, lang)
puts Ara5229.welcome("Allyson", lang)
