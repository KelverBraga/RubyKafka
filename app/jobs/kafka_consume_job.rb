class KafkaConsumeJob < ApplicationJob
  queue_as :default

  def perform
    kafka_service = KafkaService.new
    kafka_service.consume_messages("meu-topico", "rails-group")
  end
end