module Crochet
  # The fully assembled crochet pattern produced by PatternGenerator.
  Pattern = Struct.new(:title, :materials, :abbreviations, :sections, :assembly, keyword_init: true) do
    def to_text
      lines = []
      lines << title
      lines << ("=" * title.length)
      lines << ""
      lines << "MATERIALS"
      materials.each { |m| lines << "- #{m}" }
      lines << ""
      lines << "ABBREVIATIONS"
      abbreviations.each { |a| lines << "- #{a}" }
      lines << ""
      sections.each do |section|
        lines << "#{section.label.upcase}: #{section.option_name}"
        section.rounds.each { |r| lines << r }
        lines << "Note: #{section.note}" if section.note
        lines << ""
      end
      lines << "ASSEMBLY"
      assembly.each_with_index { |step, i| lines << "#{i + 1}. #{step}" }
      lines.join("\n")
    end
  end
end
