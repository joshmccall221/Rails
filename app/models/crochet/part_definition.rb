module Crochet
  # A customizable category of the animal (e.g. "Ears") and its available options.
  PartDefinition = Struct.new(:key, :label, :options, keyword_init: true) do
    def option(option_key)
      options.find { |o| o.key == option_key.to_s } || options.first
    end

    def default_key
      options.first.key
    end
  end
end
