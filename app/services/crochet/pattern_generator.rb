module Crochet
  class PatternGenerator
    PART_ORDER = %w[body head ears eyes nose tail limbs].freeze

    ABBREVIATIONS = [
      "ch - chain",
      "sc - single crochet",
      "inc - increase (2 sc in next stitch)",
      "dec - invisible decrease (sc 2 sts together)",
      "st(s) - stitch(es)",
      "Rnd - round",
      "MR - magic ring",
      "FO - fasten off",
      "( ) - total stitch count at end of round/row",
    ].freeze

    def initialize(animal_name:, yarn_color:, selections:)
      @animal_name = animal_name.presence || "Your Critter"
      @yarn_color = yarn_color.presence || "a color of your choice"
      @selections = selections || {}
    end

    def generate
      sections = PART_ORDER.map { |part_key| build_section(part_key) }

      Pattern.new(
        title: "#{@animal_name}'s Crochet Pattern",
        materials: materials(sections),
        abbreviations: ABBREVIATIONS,
        sections: sections,
        assembly: assembly_steps(sections)
      )
    end

    private

    def build_section(part_key)
      part = Catalog.find_part(part_key)
      option = part.option(@selections[part_key] || @selections[part_key.to_sym])

      PatternSection.new(
        label: part.label,
        option_name: option.name,
        rounds: option.rounds,
        note: option.note
      )
    end

    def materials(sections)
      base = [
        "Worsted weight (#4) yarn in #{@yarn_color} (main color)",
        "Crochet hook sized for your yarn (commonly 3.5mm / E)",
        "Polyester fiberfill stuffing",
        "Yarn needle, for sewing pieces together",
        "Stitch marker",
        "Scissors",
        "Scrap black yarn or embroidery floss, for the mouth",
      ]

      option_extras = sections.flat_map do |section|
        option = Catalog.parts.flat_map(&:options).find { |o| o.name == section.option_name }
        option ? option.extra_materials : []
      end

      (base + option_extras).uniq
    end

    def assembly_steps(sections)
      labels = sections.index_by(&:label)

      [
        "Weave in all loose ends, except the long tails left for sewing.",
        "Stuff the body and head firmly with fiberfill, leaving the last 2-3 rounds unstuffed for easier closing.",
        "Sew the head onto the top of the body using the long tail, adjusting position until it sits evenly.",
        "Position and sew the #{labels["Ears"].option_name.downcase} symmetrically onto the top of the head.",
        "Attach the #{labels["Eyes"].option_name.downcase} centered on the face, about one third of the way down the head.",
        "Attach the #{labels["Nose"].option_name.downcase} centered below and between the eyes.",
        "With black yarn or embroidery floss, embroider a small smile or simple straight mouth beneath the nose.",
        "Sew the #{labels["Tail"].option_name.downcase} to the center back of the body.",
        "Sew the four #{labels["Arms & Legs"].option_name.downcase} to the body — two near the top as arms, two near the base as legs — adjusting placement so #{@animal_name} can sit upright.",
        "Weave in any remaining ends, give a final fluff and trim, and your custom crochet critter is complete!",
      ]
    end
  end
end
