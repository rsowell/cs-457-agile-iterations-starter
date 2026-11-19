# frozen_string_literal: true

class SearchController < ApplicationController
  def search
    return redirect_to representatives_path, alert: 'Enter a location to search.' if params[:address].blank?

    @search_term = params[:address]
    data = Representative.geocodio_search(params[:address])
    @representatives = Representative.civic_api_to_representative_params(data)
    render 'representatives/search'
  rescue Representative::GeocodioNotConfigured
    redirect_to representatives_path, alert: 'Representative search requires a Geocodio API key.'
  rescue Faraday::Error
    redirect_to representatives_path, alert: 'Representative lookup is unavailable. Check your Geocodio configuration.'
  end
end
