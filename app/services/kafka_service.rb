class KafkaService
  def initialize
    @kafka = Kafka.new(["localhost:9092"], client_id: "rails-app")
  end

  def produce_message(topic, message)
    producer = @kafka.producer
    producer.produce(message, topic: topic)
    producer.deliver_messages
  end

  def consume_messages(topic, group_id)
    consumer = @kafka.consumer(group_id: group_id)
    consumer.subscribe(topic)

    consumer.each_message do |message|
      # Processar a mensagem aqui
      Rails.logger.info "[#{message.topic}] #{message.value}"
    end
  end
end