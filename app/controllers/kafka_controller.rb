
class KafkaController < ApplicationController
  def produce
    kafka_service = KafkaService.new
    kafka_service.produce_message("meu-topico", "Mensagem do Rails: #{Time.now}")
    render plain: "Mensagem enviada para Kafka"
  end

  def consume
    # Para consumo, melhor usar um job em background
    KafkaConsumeJob.perform_later
    render plain: "Consumo iniciado em background"
  end

  def workflow
    render :workflow
  end
end