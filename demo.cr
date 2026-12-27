# Command-line demo for ARA 5432 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5432"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5432.summary(lang)
puts Ara5432.privacy_note(lang)
puts
puts "== Ideas =="
Ara5432::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5432.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5432.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5432.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5432::Task.new("venue", true), Ara5432::Task.new("cake")]
guests = [Ara5432::Guest.new("Ana", 1, true), Ara5432::Guest.new("Bob", 1)]
moments = [Ara5432::Moment.new("19:00", "arrival"), Ara5432::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5432.tasks_done(tasks)}/#{tasks.size} (#{Ara5432.progress(Ara5432.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5432.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5432.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5432.budget_share(195.5, guests.size)}"
puts Ara5432.retrospective(moments, lang)
puts Ara5432.welcome("Allyson", lang)
