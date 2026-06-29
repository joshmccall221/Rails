module Crochet
  # One assembled part of the pattern (e.g. the chosen "Ears" option and its rounds).
  PatternSection = Struct.new(:label, :option_name, :rounds, :note, keyword_init: true)
end
