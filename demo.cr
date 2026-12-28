# Command-line demo for ARA 5796 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5796"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5796.summary(lang)
puts Ara5796.privacy_note(lang)
puts
puts "== Ideas =="
Ara5796::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5796.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5796.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5796.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5796::Task.new("venue", true), Ara5796::Task.new("cake")]
guests = [Ara5796::Guest.new("Ana", 1, true), Ara5796::Guest.new("Bob", 1)]
moments = [Ara5796::Moment.new("19:00", "arrival"), Ara5796::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5796.tasks_done(tasks)}/#{tasks.size} (#{Ara5796.progress(Ara5796.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5796.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5796.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5796.budget_share(195.5, guests.size)}"
puts Ara5796.retrospective(moments, lang)
puts Ara5796.welcome("Allyson", lang)
