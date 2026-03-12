class Language 
  attr_accessor :language_origin, :text, :language
  def initialize(language_origin, text, language)
    @language_origin = language_origin
    @text = text
    @language = language
  end 
end 

