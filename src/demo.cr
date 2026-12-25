# Command-line demo for ARA 4104 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4104"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4104.summary(lang)
puts Ara4104.privacy_note(lang)
puts
puts "== Ideas =="
Ara4104::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4104.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4104.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4104.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4104::Task.new("venue", true), Ara4104::Task.new("cake")]
guests = [Ara4104::Guest.new("Ana", 1, true), Ara4104::Guest.new("Bob", 1)]
moments = [Ara4104::Moment.new("19:00", "arrival"), Ara4104::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4104.tasks_done(tasks)}/#{tasks.size} (#{Ara4104.progress(Ara4104.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4104.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4104.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4104.budget_share(195.5, guests.size)}"
puts Ara4104.retrospective(moments, lang)
puts Ara4104.welcome("Allyson", lang)
