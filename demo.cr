# Command-line demo for ARA 4335 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4335"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4335.summary(lang)
puts Ara4335.privacy_note(lang)
puts
puts "== Ideas =="
Ara4335::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4335.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4335.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4335.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4335::Task.new("venue", true), Ara4335::Task.new("cake")]
guests = [Ara4335::Guest.new("Ana", 1, true), Ara4335::Guest.new("Bob", 1)]
moments = [Ara4335::Moment.new("19:00", "arrival"), Ara4335::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4335.tasks_done(tasks)}/#{tasks.size} (#{Ara4335.progress(Ara4335.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4335.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4335.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4335.budget_share(195.5, guests.size)}"
puts Ara4335.retrospective(moments, lang)
puts Ara4335.welcome("Allyson", lang)
