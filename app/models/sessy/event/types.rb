module Sessy
module Event::Types
  extend ActiveSupport::Concern

  TYPES = {
    send: "Send",
    delivery: "Delivery",
    bounce: "Bounce",
    complaint: "Complaint",
    reject: "Reject",
    delivery_delay: "DeliveryDelay",
    rendering_failure: "RenderingFailure",
    subscription: "Subscription",
    open: "Open",
    click: "Click"
  }.freeze

  SUPPRESSION_LIST_SUB_TYPE = "OnAccountSuppressionList"

  included do
    enum :event_type, TYPES, prefix: true

    validates :event_type, presence: true

    scope :reputation_bounces, -> {
      event_type_bounce.where(bounce_type: "Permanent")
        .where("bounce_sub_type IS NULL OR bounce_sub_type <> ?", SUPPRESSION_LIST_SUB_TYPE)
    }
  end

  def permanent_bounce?
    event_type_bounce? && bounce_type == "Permanent"
  end
end
end
