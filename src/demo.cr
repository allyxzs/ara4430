# Command-line demo for ARA 4430 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4430"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4430.summary(lang)
puts Ara4430.privacy_note(lang)
puts
puts "== Ideas =="
Ara4430::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4430.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4430.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4430.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4430::Task.new("venue", true), Ara4430::Task.new("cake")]
guests = [Ara4430::Guest.new("Ana", 1, true), Ara4430::Guest.new("Bob", 1)]
moments = [Ara4430::Moment.new("19:00", "arrival"), Ara4430::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4430.tasks_done(tasks)}/#{tasks.size} (#{Ara4430.progress(Ara4430.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4430.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4430.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4430.budget_share(195.5, guests.size)}"
puts Ara4430.retrospective(moments, lang)
puts Ara4430.welcome("Allyson", lang)
