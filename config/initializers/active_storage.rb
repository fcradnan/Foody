
Rails.application.config.after_initialize do
  if defined?(ActiveStorage)
    # Permit inline rendering for SVGs
    ActiveStorage.content_types_allowed_inline << "image/svg+xml" unless ActiveStorage.content_types_allowed_inline.include?("image/svg+xml")

    # Ensure Rails recognizes SVG as a web image content type
    if ActiveStorage.respond_to?(:web_image_content_types)
      ActiveStorage.web_image_content_types << "image/svg+xml" unless ActiveStorage.web_image_content_types.include?("image/svg+xml")
    end

    # Make sure SVG is not forced to download as binary
    if ActiveStorage.respond_to?(:content_types_to_serve_as_binary)
      ActiveStorage.content_types_to_serve_as_binary.delete("image/svg+xml")
    end
  end
end

# Force inline disposition for SVGs in views
Rails.application.config.to_prepare do
  ActiveStorage::Blob.class_eval do
    def content_type_for_serving
      if content_type == "image/svg+xml"
        "image/svg+xml"
      else
        super
      end
    end
  end
end



