import AustrianLawLean.StrassentunnelSG.Video
import AustrianLawLean.StrassentunnelSG.Manager
import AustrianLawLean.StrassentunnelSG.Aenderungen
import AustrianLawLean.OePNRV.Bundesmittel

/-!
# Fragen: Pflichten im Straßentunnel und Bundesmittel im Nahverkehr

Beispielfragen zu den §§ 3, 4, 6, 7a und 10 des Straßentunnel-Sicherheitsgesetzes und zu §§ 26 und 30b des ÖPNRV-G
1999. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrassentunnelPflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.StrassentunnelSG.Video
open AustrianLawLean.StrassentunnelSG.Manager
open AustrianLawLean.StrassentunnelSG.Aenderungen
open AustrianLawLean.OePNRV.Bundesmittel

/-- **Frage:** Sie fahren durch einen mehr als 500 m langen österreichischen Autobahntunnel, den eine Zentrale per Video überwacht. Dürfen die Bilder von Ihnen
nach vier Tagen noch gespeichert sein, wenn nichts passiert ist?
**Antwort:** Nein. Die Bilder sind spätestens nach 72 Stunden zu löschen (§ 4 Abs 5 Z 6 Straßentunnel-Sicherheitsgesetz). -/
theorem frage_video_vier_tage :
    loeschstand .gewoehnlich ⟨96, ⟨2026, 3, 10⟩, ⟨2026, 3, 14⟩⟩ .offen = .zuLoeschen := by decide

/-- **Frage:** Dürfen Aufnahmen eines Unfalls in einem österreichischen Autobahntunnel vier Jahre lang aufbewahrt
werden?
**Antwort:** Nein. Auch wenn sie noch gebraucht würden, ist nach drei Jahren ab der ersten Aufzeichnung Schluss (§ 4
Abs 5 Z 7 Straßentunnel-Sicherheitsgesetz). -/
theorem frage_video_vier_jahre :
    loeschstand .stoerungOderUnfall ⟨35040, ⟨2026, 3, 10⟩, ⟨2030, 3, 10⟩⟩ .ja = .zuLoeschen := by decide

/-- **Frage:** Darf in Österreich ein Fernsehsender Videobilder aus einem Autobahntunnel bekommen, auf denen Ihr
Kennzeichen lesbar ist?
**Antwort:** Nein. An Medien dürfen nur Bildfolgen gehen, auf denen Personen und Fahrzeuge nicht identifiziert werden
können (§ 4 Abs 5 Z 8 Straßentunnel-Sicherheitsgesetz). -/
theorem frage_medien :
    medienuebermittlung ⟨2026, 12, 30⟩ true true true .ja = some .nein := by decide

/-- **Frage:** In einem österreichischen Autobahntunnel hat es am 10. April 2026 gebrannt. Reicht es, wenn der
Tunnelbetreiber den Meldebericht darüber erst am 1. Juli 2026 an die Behörde schickt?
**Antwort:** Nein. Der Meldebericht ist innerhalb eines Monats nach dem Ereignis zuzuleiten (§ 4 Abs 7
Straßentunnel-Sicherheitsgesetz). -/
theorem frage_meldebericht :
    meldeberichtRechtzeitig .ja ⟨2026, 4, 10⟩ ⟨2026, 7, 1⟩ = some .nein := by decide

/-- **Frage:** Genügt in Österreich für einen mehr als 500 m langen Autobahntunnel, in dessen Nähe kein vergleichbarer
liegt, eine Großübung alle fünf Jahre?
**Antwort:** Nein. Großübungen müssen mindestens alle vier Jahre stattfinden (§ 6 Abs 1
Straßentunnel-Sicherheitsgesetz). -/
theorem frage_grossuebung :
    grossuebungsabstand ⟨2023, 6, 1⟩ ⟨2028, 6, 1⟩ = some .nein := by decide

/-- **Frage:** Ein Betreiber will einen offenen österreichischen Autobahntunnel umbauen. Die Änderung ist wesentlich
und könnte die Sicherheitsdokumentation erheblich beeinflussen. Genügt eine bloße Anzeige?
**Antwort:** Nein. Bei solchen Änderungen braucht es die
Genehmigungsverfahren wie beim Neubau (§ 10 Abs 1 Straßentunnel-Sicherheitsgesetz). -/
theorem frage_strassentunnelpflichten_umbau :
    weg ⟨2026, 12, 30⟩ .inBetrieb ⟨.ja, .ja, .ja, .ja, false, .nein, false⟩ = .genehmigung := by decide

/-- **Frage:** Ein Betreiber hat am 4. März 2026 eine Änderung an einem österreichischen Autobahntunnel angezeigt und
keine Antwort bekommen. Die Änderung ist bloß anzeigepflichtig. Darf er am 30. April 2026 damit beginnen?
**Antwort:** Ja, wenn die Behörde die Änderung weder untersagt noch ein Genehmigungsverfahren eingeleitet hat: Die acht
Wochen sind dann verstrichen (§ 10 Abs 4 Straßentunnel-Sicherheitsgesetz). -/
theorem frage_strassentunnelpflichten_acht_wochen :
    vornahmeErlaubt ⟨⟨2026, 3, 4⟩, .nein, none, none, none⟩ ⟨2026, 4, 30⟩ = some .ja := by decide

/-- **Frage:** Bekommt in Österreich ein Bundesland den Bundesbeitrag zu den Zuweisungen für den Nahverkehr, wenn weder es
selbst noch die betroffene Gemeinde etwas beisteuert?
**Antwort:** Nein. Dieser Beitrag setzt einen gleich hohen Betrag aus eigenen Mitteln voraus. Ob das auch für den bundesweiten
Mindestbetrag im zweiten Satz gilt, ist offen (§ 26 Abs 3 ÖPNRV-G 1999). -/
theorem frage_ohne_eigenmittel :
    bundesbeitragHoechstensCent ⟨2026, 12, 30⟩ 100000000 0 .ja = some 0 := by decide

/-- **Frage:** Ist in Österreich für den Länderbericht über die Ausgleichszahlungen des Jahres 2026 der 30. Juni 2027 der
letzte Tag?
**Antwort:** Ja. Der jährliche Bericht ist spätestens bis 30. Juni des Folgejahres zu übermitteln (§ 30b Abs 2 ÖPNRV-G
1999). -/
theorem frage_laenderbericht : berichtstermin 2026 = some ⟨2027, 6, 30⟩ := by decide

end AustrianLawLean.Fragen.StrassentunnelPflichten
