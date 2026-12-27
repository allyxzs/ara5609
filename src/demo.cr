# Command-line demo for ARA 5609 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5609"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5609.summary(lang)
puts Ara5609.privacy_note(lang)
puts
puts "== Ideas =="
Ara5609::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5609.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5609.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5609.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5609::Task.new("venue", true), Ara5609::Task.new("cake")]
guests = [Ara5609::Guest.new("Ana", 1, true), Ara5609::Guest.new("Bob", 1)]
moments = [Ara5609::Moment.new("19:00", "arrival"), Ara5609::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5609.tasks_done(tasks)}/#{tasks.size} (#{Ara5609.progress(Ara5609.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5609.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5609.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5609.budget_share(195.5, guests.size)}"
puts Ara5609.retrospective(moments, lang)
puts Ara5609.welcome("Allyson", lang)
