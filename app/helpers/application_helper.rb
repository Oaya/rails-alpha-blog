module ApplicationHelper
  def avatar_for(user, options = { size: "150x150" })
    return "" unless user&.email.present?

    email_address = user.email.downcase
    hash = Digest::MD5.hexdigest(email_address)
    size = options[:size]
    robot_url = "https://robohash.org/#{hash}.png/bgset_any?size=#{size}"

    image_tag(robot_url, alt: user.username || "User", class: "rounded-circle shadow mx-auto d-block")
  end
end
