require 'net/http'
require 'json'
require 'uri'
require './language.rb' 

class Config < Language

   def translate_language
    text_encoded = URI.encode_www_form_component(@text)
    url = URI("https://api.mymemory.translated.net/get?q=#{text_encoded}&langpair=#{@language_origin}|#{@language}") 
    response = Net::HTTP.get(url) 
    data = JSON.parse(response) 
    translation = data["responseData"]["translatedText"] 
   end 
end 

