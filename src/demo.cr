# Command-line demo for ARA 5489 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5489"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5489.summary(lang)
puts Ara5489.privacy_note(lang)
puts
puts "== Ideas =="
Ara5489::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5489.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5489.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5489.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5489::Task.new("venue", true), Ara5489::Task.new("cake")]
guests = [Ara5489::Guest.new("Ana", 1, true), Ara5489::Guest.new("Bob", 1)]
moments = [Ara5489::Moment.new("19:00", "arrival"), Ara5489::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5489.tasks_done(tasks)}/#{tasks.size} (#{Ara5489.progress(Ara5489.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5489.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5489.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5489.budget_share(195.5, guests.size)}"
puts Ara5489.retrospective(moments, lang)
puts Ara5489.welcome("Allyson", lang)
