import AustrianLawLean.RPflG.Vorstellung
import AustrianLawLean.RPflG.Verlassenschaft
import AustrianLawLean.StAGDV.Aufbewahrung

/-!
# Fragen: Rechtspfleger, Verlassenschaft und Aufbewahrung bei der Staatsanwaltschaft

Beispielfragen an die Module `RPflG.Vorstellung`, `RPflG.Verlassenschaft` und `StAGDV.Aufbewahrung`. Die Antworten gelten für die Fassungen
vom 30. Dezember 2026 (Stichtage im Kopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JustizOrganisation

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (kalender2026)
open AustrianLawLean.RPflG.Vorstellung (vorstellungRechtzeitig)
open AustrianLawLean.RPflG.Verlassenschaft (Verlassenschaft Zustaendigkeit zustaendigkeit)
open AustrianLawLean.StAGDV.Aufbewahrung (Art Ausscheiden ausscheiden beginnAktenlager)

/-- **Frage:** Der Rechtspfleger hat in Österreich am Montag, 2. März 2026, eine Entscheidung zugestellt. Kann ich dagegen am Montag, 16. März 2026,
noch Vorstellung an den Richter erheben, wenn die Entscheidung wegen des Streitwerts nicht anfechtbar ist?
    **Antwort:** Ja, sofern die Entscheidung nach dem Streitwert nicht anfechtbar ist. Die Vorstellung ist binnen vierzehn Tagen ab Zustellung zu erheben (§ 12 Abs 2 RPflG). Am 17. März ist sie verspätet: Nein.
-/
theorem frage_vorstellung_frist :
    vorstellungRechtzeitig kalender2026 (tagNr 2026 3 2) (tagNr 2026 3 16) = .ja ∧
    vorstellungRechtzeitig kalender2026 (tagNr 2026 3 2) (tagNr 2026 3 17) = .nein := by
  decide

/-- **Frage:** In Österreich hat die Verlassenschaft meines Vaters (Nachlass) Aktiven von voraussichtlich 250 000 Euro. Entscheidet dann der Rechtspfleger
oder der Richter?
    **Antwort:** Nein, der Rechtspfleger entscheidet nicht; der Richter entscheidet, weil die Aktiven über 200 000 Euro liegen (§ 18 Abs 2 Z 1
    lit a RPflG). Liegen sie bei genau 200 000 Euro, bleibt es beim Rechtspfleger, wenn kein anderer Vorbehalt greift.
-/
theorem frage_verlassenschaft_wert :
    zustaendigkeit (tagNr 2026 6 1) ⟨some 25000000, false, false, .nein⟩ = .richter ∧
    zustaendigkeit (tagNr 2026 6 1) ⟨some 20000000, false, false, .nein⟩ = .rechtspfleger := by
  decide

/-- **Frage:** In Österreich gehört die Verlassenschaft einem protokollierten Einzelunternehmer, die Aktiven sind klein. Entscheidet dann der Rechtspfleger?
    **Antwort:** Nein, der Richter entscheidet, unabhängig vom Wert (§ 18 Abs 2 Z 1 lit b RPflG). Ob bäuerliche Liegenschaften mit besonderen
    Erbteilungsvorschriften dazukommen, ist eine Rechtsfrage: Das ist offen, solange sie nicht geklärt ist.
-/
theorem frage_verlassenschaft_unternehmer :
    zustaendigkeit (tagNr 2026 6 1) ⟨some 1000000, true, false, .offen⟩ = .richter ∧
    zustaendigkeit (tagNr 2026 6 1) ⟨some 1000000, false, false, .offen⟩ = .offen := by
  decide

/-- **Frage:** Wie lange hebt eine Staatsanwaltschaft in Österreich ihre Akten auf?
    **Antwort:** Das ist grundsätzlich dreißig Jahre (Art. 1 § 27 Abs 1 StAG-DV). Unterlagen über eine Strafsache, bei der kein Ermittlungsverfahren
    eingeleitet oder das Verfahren ohne Ermittlung eingestellt wurde, dürfen schon nach zehn Jahren ausgeschieden werden (Abs 3 Z 1); die Ermittlungsakten selbst nennt das nicht. Unterlagen von geschichtlichem, wissenschaftlichem oder politischem Interesse bleiben dauernd (§ 28 Abs 1 Z 1).
-/
theorem frage_aufbewahrung_dauer :
    ausscheiden (tagNr 2026 12 29) .allgemein (beginnAktenlager ⟨2016, 5, 10⟩) .nein false = .pflichtAb ⟨2047, 1, 1⟩ ∧
    ausscheiden (tagNr 2026 12 29) .zehnJahre (beginnAktenlager ⟨2016, 5, 10⟩) .nein false = .erlaubtAb ⟨2027, 1, 1⟩ := by
  decide

/-- **Frage:** Darf eine Staatsanwaltschaft in Österreich periodische Berichte schon nach sechs Jahren ausscheiden?
    **Antwort:** Ja, sie dürfen (Abs 3 Z 2 lit c); die Ausnahmen des § 28 Abs 1 bleiben vorbehalten. Die Frist ist nur eine Erlaubnis, keine Pflicht; die Abs 1-Frist von dreißig Jahren
    bleibt für Akten, die nicht unter Abs 3 fallen. Für einen Stichtag vor dem 28. November 2015 gibt es hier kein Ergebnis.
-/
theorem frage_aufbewahrung_berichte :
    ausscheiden (tagNr 2026 12 29) .sechsJahre ⟨2017, 1, 1⟩ .nein false = .erlaubtAb ⟨2023, 1, 1⟩ ∧
    ausscheiden (tagNr 2015 11 27) .sechsJahre ⟨2010, 1, 1⟩ .nein false = .fassungNichtModelliert := by
  decide

end AustrianLawLean.Fragen.JustizOrganisation
