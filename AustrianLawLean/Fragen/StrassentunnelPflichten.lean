import AustrianLawLean.StrassentunnelSG.Video

/-!
# Fragen: Videoüberwachung im Straßentunnel

Beispielfragen zu § 4 Abs 5 des Straßentunnel-Sicherheitsgesetzes. Die Antworten gelten im Modell (siehe Dateikopf des
Moduls). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrassentunnelPflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.StrassentunnelSG.Video

/-- **Frage:** Sie fahren durch einen mehr als 500 m langen Tunnel auf einer österreichischen Autobahn oder Schnellstraße, den
eine Zentrale per Video überwacht. Dürfen die Bilder von Ihnen nach vier Tagen noch gespeichert sein, wenn nichts passiert ist?
**Antwort:** Nein. Gewöhnliche Bilder sind spätestens 72 Stunden nach der Aufzeichnung zu löschen. Aufnahmen einer erheblichen
Störung oder eines Unfalls dürfen länger bleiben, solange das unbedingt erforderlich ist, höchstens drei Jahre. Fragen Sie im Zweifel beim
Tunnelbetreiber nach (§ 4 Abs 5 Z 6 und 7 Straßentunnel-Sicherheitsgesetz). -/
theorem frage_video_vier_tage :
    loeschstand .gewoehnlich ⟨96, ⟨2026, 3, 10⟩, ⟨2026, 3, 14⟩⟩ .offen = some .zuLoeschen ∧
    loeschstand .stoerungOderUnfall ⟨96, ⟨2026, 3, 10⟩, ⟨2026, 3, 14⟩⟩ .ja = some .darfBleiben ∧
    loeschstand .stoerungOderUnfall ⟨35064, ⟨2026, 3, 10⟩, ⟨2030, 3, 10⟩⟩ .ja = some .zuLoeschen := by decide

/-- **Frage:** Darf ein Fernsehsender Videobilder aus einem mehr als 500 m langen Tunnel auf einer österreichischen Autobahn oder
Schnellstraße bekommen, auf denen Ihr Kennzeichen lesbar ist?
**Antwort:** Nein. An Medien dürfen nur kurze Bildfolgen gehen, auf denen Personen und Fahrzeuge nicht erkannt werden können, und
nur auf Anfrage, manuell und bei Bedarf. Sehen Sie sich selbst erkennbar, fragen Sie beim Sender und beim
Tunnelbetreiber nach (§ 4 Abs 5 Z 8 Straßentunnel-Sicherheitsgesetz). -/
theorem frage_medien :
    medienuebermittlung ⟨2026, 12, 30⟩ true true true .ja = some .nein := by decide

end AustrianLawLean.Fragen.StrassentunnelPflichten
