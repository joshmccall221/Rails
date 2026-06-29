class PatternsController < ApplicationController
  def new
    @animal_name = params[:animal_name].presence || "Your Critter"
    @yarn_color = params[:yarn_color].presence || "your favorite color"
    @parts = Crochet::Catalog.parts
    @selections = build_selections

    @pattern = Crochet::PatternGenerator.new(
      animal_name: @animal_name,
      yarn_color: @yarn_color,
      selections: @selections
    ).generate
  end

  private

  def build_selections
    Crochet::Catalog.parts.each_with_object({}) do |part, hash|
      chosen = params.dig(:selections, part.key)
      hash[part.key] = part.option(chosen).key
    end
  end
end
