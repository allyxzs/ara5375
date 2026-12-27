# Command-line demo for ARA 5375 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5375"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5375.summary(lang)
puts Ara5375.privacy_note(lang)
puts
puts "== Ideas =="
Ara5375::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5375.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5375.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5375.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5375::Task.new("venue", true), Ara5375::Task.new("cake")]
guests = [Ara5375::Guest.new("Ana", 1, true), Ara5375::Guest.new("Bob", 1)]
moments = [Ara5375::Moment.new("19:00", "arrival"), Ara5375::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5375.tasks_done(tasks)}/#{tasks.size} (#{Ara5375.progress(Ara5375.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5375.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5375.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5375.budget_share(195.5, guests.size)}"
puts Ara5375.retrospective(moments, lang)
puts Ara5375.welcome("Allyson", lang)
