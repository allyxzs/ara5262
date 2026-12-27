# Command-line demo for ARA 5262 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5262"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5262.summary(lang)
puts Ara5262.privacy_note(lang)
puts
puts "== Ideas =="
Ara5262::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5262.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5262.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5262.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5262::Task.new("venue", true), Ara5262::Task.new("cake")]
guests = [Ara5262::Guest.new("Ana", 1, true), Ara5262::Guest.new("Bob", 1)]
moments = [Ara5262::Moment.new("19:00", "arrival"), Ara5262::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5262.tasks_done(tasks)}/#{tasks.size} (#{Ara5262.progress(Ara5262.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5262.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5262.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5262.budget_share(195.5, guests.size)}"
puts Ara5262.retrospective(moments, lang)
puts Ara5262.welcome("Allyson", lang)
