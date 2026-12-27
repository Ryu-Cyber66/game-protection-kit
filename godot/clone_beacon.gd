extends Node
## Clone-beacon voor Godot 4.
##
## Controleert of de game onder de OFFICIELE Steam App ID draait en of de speler
## hem bezit; zo niet, meldt aan je report-server (../server/) en geeft een
## signal af. Het meest zinvol op Steam via de GodotSteam-addon
## (https://godotsteam.com/).
##
## VERPLICHT invullen: official_app_id en report_url. Niet ingevuld = fail-safe
## (foutmelding in een debug-build, uitgeschakeld in een release).
##
## Eerlijke grens: een puur client-side build-check is te patchen en op niet-Steam
## targets zwak. Houd beslissende logica serverside.

signal foreign_build_detected(owns: bool)

@export var official_app_id: int = 0   # VERPLICHT: jouw Steam App ID (0 = niet ingevuld)
@export var report_url: String = ""     # VERPLICHT om te melden: jouw endpoint
@export var use_steam: bool = true      # vereist de GodotSteam-addon

var is_official: bool = true
var _http: HTTPRequest

func _ready() -> void:
	_http = HTTPRequest.new()
	add_child(_http)

	if official_app_id == 0:
		if OS.is_debug_build():
			push_error("[clone-beacon] official_app_id is niet ingevuld. Vul je Steam App ID (en report_url) in.")
		else:
			push_warning("[clone-beacon] niet geconfigureerd - uitgeschakeld (fail-safe).")
		return

	if not use_steam or not Engine.has_singleton("Steam"):
		push_warning("[clone-beacon] GodotSteam niet beschikbaar; check overgeslagen.")
		return

	var steam := Engine.get_singleton("Steam")
	var official: bool = steam.getAppID() == official_app_id
	var owns: bool = steam.isSubscribedApp(official_app_id)

	if not official or not owns:
		is_official = false
		_report_clone(owns)
		# Beslis zelf wat er gebeurt: verbind met dit signal en stop je eigen
		# game-bootstrap. We stoppen de game hier bewust NIET automatisch.
		foreign_build_detected.emit(owns)

func _report_clone(owns: bool) -> void:
	if report_url == "":
		return
	var payload := {
		"source": "godot-steam",
		"officialAppId": official_app_id,
		"owns": owns,
	}
	# Fouten negeren: een mislukte melding mag de game nooit breken.
	_http.request(report_url, ["Content-Type: application/json"], HTTPClient.METHOD_POST, JSON.stringify(payload))
