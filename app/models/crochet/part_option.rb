module Crochet
  # A single selectable variant for a body part (e.g. "Pointed Ears").
  PartOption = Struct.new(:key, :name, :summary, :rounds, :note, :extra_materials, keyword_init: true) do
    def extra_materials
      self[:extra_materials] || []
    end
  end
end
