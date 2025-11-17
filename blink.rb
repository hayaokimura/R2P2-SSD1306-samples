class Led
  def initialize(pin_number)
    @pin_number = pin_number
    setup_pin
  end

  def setup_pin
    @pin = GPIO.new(@pin_number, GPIO::OUT)
  end

  def turn_on
    @pin.write(1)
  end

  def turn_off
    @pin.write(0)
  end

  def blink!(sleep_duration = 1)
    loop do
      turn_on
      sleep(sleep_duration)
      turn_off
      sleep(sleep_duration)
    end
  end
end

led = Led.new(25)
led.blink!(sleep_duration = 0.5)
