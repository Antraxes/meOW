extends Node
# https://docs.godotengine.org/en/stable/classes/class_packetpeerudp.html#class-packetpeerudp-method-bind
# randomly chose this port, set it to 50000 on esp32 as well

var udp_port: int = 50000
var udp_socket: PacketPeerUDP = PacketPeerUDP.new()

func _ready() -> void:
	if udp_socket.bind(udp_port) == OK:
		print("UDP server bound to port: ", udp_port)
	else:
		print("Failed to connect UDP server to port: ", udp_port)
		return

func _process(delta: float) -> void:
	listen_for_packets()

func listen_for_packets() -> void:
	if udp_socket.get_available_packet_count() > 0:
		var packet: PackedByteArray = udp_socket.get_packet()
		if packet.size() > 0:
			var message: String = packet.get_string_from_utf8()
			print("Packet recieved. Message is: ", message)
			simulate_actions(message)

func simulate_actions(message: String) -> void:
	match message:
		"1": 
			Input.action_press("move_left")
			await get_tree().create_timer(0.1).timeout # wait a tenth of a second
			Input.action_release("move_left")
			#see if adding delay works (IT DOESSSSS)
		"2": 
			Input.action_press("move_up")
			await get_tree().create_timer(0.1).timeout
			Input.action_release("move_up")
		"3": 
			Input.action_press("move_right")
			await get_tree().create_timer(0.1).timeout
			Input.action_release("move_right")
		"4": 
			Input.action_press("move_down")
			await get_tree().create_timer(0.1).timeout
			Input.action_release("move_down")
		"No Button": 
			print("No Button input was sent. Check switch-case in esp32 code.")
