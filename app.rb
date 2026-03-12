require './config.rb' 

options = {"0": "Sair", "1": "Traduzir ", "2": "Limpar tela"}
puts "Serviço de tradução" 

loop do 
  puts "Menu"
  puts "Opções" 
  options.each do |key, value|
    puts "#{key} => #{value}"  
  end 
  print "Escolha uma opção: "
  option_user = gets.chomp 

  case option_user 
  when "0" 
    break
  when "1" 
    puts "Tradutor"
    puts "Toda tradução feita é armazenada em um arquivo" 
    puts 
    puts "\n(ex: pt, en, es)"
    print "Idioma de origem:  " 
    language_origin = gets.chomp.strip.downcase

    print "\nDigite o texto que deseja traduzir: "
    text = gets.chomp 

    puts "\n(ex: pt, en, es)" 
    print "Qual o idioma para a tradução: "
    language = gets.chomp.strip.downcase

    lang = Config.new(language_origin,text,language) 
    translation = lang.translate_language

    puts "\n================"
    puts "Texto traduzido"
    puts translation
    puts "================" 

    File.open("traducoes.txt", "a") do |line|
      line.puts("Idioma de origem => #{language_origin}")
      line.puts("Frase ou palavra para tradução => #{text}")
      line.puts("Idioma para tradução => #{language}")
      line.puts("Frase traduzida => #{translation}")
      line.puts("-------------------------------------------")
    end
  when "3"
    2.times do |i|
      puts "Limpando tela em #{i + 1}"
      sleep 1
    end
    system 'cls'
  end 
end 

  