# frozen_string_literal: true

# == Schema Information
#
# Table name: representatives
#
#  id         :integer          not null, primary key
#  name       :string
#  ocdid      :string
#  title      :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
class Representative < ApplicationRecord
  class GeocodioNotConfigured < StandardError; end

  has_many :news_items, dependent: :delete_all

  # Review the Geocodio docs
  # https://www.geocod.io/docs/#congressional-districts
  def self.geocodio_search(query)
    geocodio_api_key = ENV.fetch('GEOCODIO_API_KEY', nil)
    raise GeocodioNotConfigured, 'Missing GEOCODIO_API_KEY' if geocodio_api_key.blank?

    connection = Faraday.new(url: 'https://api.geocod.io/v1.8/') do |http|
      http.options.timeout = 10
      http.response :raise_error
      http.response :json
    end
    connection.get('geocode', q: query, fields: 'cd', api_key: geocodio_api_key).body
  end

  # NOTE: This info only grabs data for the most likely representative district
  # given a search. It would be good to adapt this to show all possible
  # matching representatives for a search / county.
  # See https://www.geocod.io/docs/#data-appends-fields
  def self.civic_api_to_representative_params(rep_info)
    legislators = rep_info.dig('results', 0, 'fields', 'congressional_districts', 0, 'current_legislators') || []

    legislators.map do |official|
      official['name'] = "#{official.dig('bio', 'first_name')} #{official.dig('bio', 'last_name')}"
      title = official['type']
      # Inspect all the data that's there to make part 1 easier.
      # Rails.logger.debug official
      # official.dig('bio', 'party')
      ocdid = official.dig('references', 'govtrack_id')
      Representative.find_rep(official, ocdid: ocdid, title: title)
    end
  end

  def self.find_rep(official, title: '', ocdid: '')
    Representative.create!(name: official['name'], ocdid: ocdid, title: title)
  end
end
