import AustrianLawLean.RPflG.Vorstellung
import AustrianLawLean.RPflG.Verlassenschaft
import AustrianLawLean.RPflG.Wirkungskreis
import AustrianLawLean.StAGDV.Aufbewahrung

/-!
# Fragen: Rechtspfleger, Verlassenschaft und Aufbewahrung bei der Staatsanwaltschaft

Beispielfragen an die Module `RPflG.Vorstellung`, `RPflG.Verlassenschaft`, `RPflG.Wirkungskreis` und `StAGDV.Aufbewahrung`. Die Antworten gelten für die Fassungen
vom 30. Dezember 2026 (Stichtage im Kopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JustizOrganisation

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (kalender2026)
open AustrianLawLean.RPflG.Vorstellung (vorstellungRechtzeitig)
open AustrianLawLean.RPflG.Verlassenschaft (Verlassenschaft Zustaendigkeit zustaendigkeit musterOhneVorbehalt)
open AustrianLawLean.RPflG.Wirkungskreis (zustaendigPflegschaft zustaendigFirmenbuch zustaendigVerwahrnis)
open AustrianLawLean.StAGDV.Aufbewahrung (Art Ausscheiden ausscheiden beginnAktenlager)

/-- **Frage:** Ein Rechtspfleger hat Ihnen in Österreich am Montag, 2. März 2026, eine wegen des Streitwerts nicht anfechtbare Entscheidung zugestellt.
Können Sie am Montag, 16. März 2026, noch Vorstellung an den Richter erheben?
    **Antwort:** Ja, die Vorstellung ist binnen vierzehn Tagen ab Zustellung zu erheben (§ 12 Abs 2 RPflG), am 17. März wäre sie verspätet. Das gilt nur, wenn die
Entscheidung wegen des Streitwerts nicht oder nur beschränkt anfechtbar ist. Bringen Sie sie bei dem Gericht ein, das entschieden hat.
-/
theorem frage_vorstellung_frist :
    vorstellungRechtzeitig kalender2026 (tagNr 2026 3 2) (tagNr 2026 3 16) = .ja ∧
    vorstellungRechtzeitig kalender2026 (tagNr 2026 3 2) (tagNr 2026 3 17) = .nein := by
  decide

/-- **Frage:** In Österreich hat die Verlassenschaft Ihres Vaters (Nachlass) Aktiven von voraussichtlich 250 000 Euro. Entscheidet dann der Rechtspfleger?
    **Antwort:** Nein, der Rechtspfleger entscheidet nicht; der Richter entscheidet, weil die Aktiven über 200 000 Euro liegen (§ 18 Abs 2 Z 1
    lit a RPflG). Liegen sie bei genau 200 000 Euro, bleibt es beim Rechtspfleger, wenn kein anderer Vorbehalt greift.
-/
theorem frage_verlassenschaft_wert :
    zustaendigkeit (tagNr 2026 6 1) ⟨some 25000000, false, musterOhneVorbehalt, .nein⟩ = .richter ∧
    zustaendigkeit (tagNr 2026 6 1) ⟨some 20000000, false, musterOhneVorbehalt, .nein⟩ = .rechtspfleger := by
  decide

/-- **Frage:** In Österreich gehört die Verlassenschaft einem protokollierten Einzelunternehmer, die Aktiven sind klein. Entscheidet dann der Rechtspfleger?
    **Antwort:** Nein, der Richter entscheidet, unabhängig vom Wert (§ 18 Abs 2 Z 1 lit b RPflG). Für jemanden ohne protokolliertes Unternehmen bleibt bei kleinem
    Nachlass offen, wer entscheidet, solange nicht geklärt ist, ob eine bäuerliche Liegenschaft mit besonderen Erbteilungsvorschriften dazugehört.
-/
theorem frage_verlassenschaft_unternehmer :
    zustaendigkeit (tagNr 2026 6 1) ⟨some 1000000, true, musterOhneVorbehalt, .offen⟩ = .richter ∧
    zustaendigkeit (tagNr 2026 6 1) ⟨some 1000000, false, musterOhneVorbehalt, .offen⟩ = .offen := by
  decide

/-- **Frage:** Hebt eine Staatsanwaltschaft in Österreich ihre Akten dreißig Jahre lang auf?
    **Antwort:** Ja, grundsätzlich (Art. 1 § 27 Abs 1 StAG-DV). Unterlagen über eine Strafsache, bei der kein Ermittlungsverfahren
    eingeleitet oder das Verfahren ohne Ermittlung eingestellt wurde, dürfen schon nach zehn Jahren ausgeschieden werden (Abs 3 Z 1). Unterlagen von
    geschichtlichem, wissenschaftlichem oder politischem Interesse bleiben dauernd (§ 28 Abs 1 Z 1 StAG-DV). Was auch
    elektronisch aufbewahrt wird, ist auf Papier nicht weiter aufzubewahren (§ 27 Abs 4 StAG-DV).
-/
theorem frage_aufbewahrung_dauer :
    ausscheiden (tagNr 2026 12 29) .allgemein (beginnAktenlager ⟨2016, 5, 10⟩) .nein false = .pflichtAb ⟨2047, 1, 1⟩ ∧
    ausscheiden (tagNr 2026 12 29) .zehnJahre (beginnAktenlager ⟨2016, 5, 10⟩) .nein false = .erlaubtAb ⟨2027, 1, 1⟩ := by
  decide

/-- **Frage:** Darf eine Staatsanwaltschaft in Österreich periodische Berichte schon nach sechs Jahren ausscheiden?
    **Antwort:** Ja, sie dürfen (§ 27 Abs 3 Z 2 lit c StAG-DV); die Ausnahmen des § 28 Abs 1 bleiben vorbehalten. Die Frist ist nur eine Erlaubnis, keine Pflicht; die Abs 1-Frist von dreißig Jahren
    bleibt für Akten, die nicht unter Abs 3 fallen. Für einen Stichtag vor dem 28. November 2015 gibt es hier kein Ergebnis.
-/
theorem frage_aufbewahrung_berichte :
    ausscheiden (tagNr 2026 12 29) .sechsJahre ⟨2017, 1, 1⟩ .nein false = .erlaubtAb ⟨2023, 1, 1⟩ ∧
    ausscheiden (tagNr 2015 11 27) .sechsJahre ⟨2010, 1, 1⟩ .nein false = .fassungNichtModelliert := by
  decide

/-- **Frage:** Sie streiten in Österreich um die Obsorge für Ihr Kind. Entscheidet darüber eine Rechtspflegerin oder ein Rechtspfleger?
    **Antwort:** Nein, über Obsorge und persönliche Kontakte entscheidet die Richterin oder der Richter (§ 19 Abs 2 Z 2 RPflG).
-/
theorem frage_rpfl_obsorge :
    zustaendigPflegschaft (tagNr 2026 6 1) ⟨.obsorgeOderKontakte, false, .offen, musterOhneVorbehalt⟩ = .richter := by
  decide

/-- **Frage:** Sie sind in Österreich volljährig und wollen Unterhalt von Ihrem Vater. Ist dafür der Rechtspfleger zuständig?
    **Antwort:** Ja, grundsätzlich (§ 19 Abs 1 Z 4 RPflG). Die Richterin oder der Richter entscheidet etwa dann, wenn ausländisches Recht anzuwenden ist
    (§ 16 Abs 2 Z 6 RPflG), und kann eine Sache an sich ziehen (§ 9 RPflG).
-/
theorem frage_rpfl_unterhalt :
    zustaendigPflegschaft (tagNr 2026 6 1) ⟨.unterhaltVolljaehriger, false, .offen, musterOhneVorbehalt⟩ = .rechtspfleger ∧
    zustaendigPflegschaft (tagNr 2026 6 1) ⟨.unterhaltVolljaehriger, false, .offen, ⟨false, false, false, false, true⟩⟩ = .richter := by
  decide

/-- **Frage:** Ihr minderjähriges Kind hat in Österreich 180 000 Euro Vermögen. Überwacht ein Rechtspfleger die Verwaltung dieses Geldes?
    **Antwort:** Nein, über 150 000 Euro ist das der Richterin oder dem Richter vorbehalten (§ 19 Abs 2 Z 4 RPflG).
-/
theorem frage_rpfl_kindesvermoegen :
    zustaendigPflegschaft (tagNr 2026 6 1) ⟨.vermoegensueberwachung (some 18000000), false, .offen, musterOhneVorbehalt⟩ = .richter := by
  decide

/-- **Frage:** Sie gründen in Österreich eine GmbH mit 35 000 Euro Stammkapital. Trägt sie ein Rechtspfleger in das Firmenbuch ein?
    **Antwort:** Ja, bei einer gewöhnlichen Gründung. Die Richterin oder der Richter ist zuständig ab 100 000 Euro Stammkapital, aber auch etwa dann,
    wenn die GmbH durch eine Umwandlung oder Spaltung entsteht (§ 22 Abs 2 Z 1 lit b und Z 4 RPflG).
-/
theorem frage_rpfl_gmbh :
    zustaendigFirmenbuch (tagNr 2026 6 1) (.ersteEintragungGmbH (some 3500000)) musterOhneVorbehalt = .rechtspfleger ∧
    zustaendigFirmenbuch (tagNr 2026 6 1) (.ersteEintragungGmbH (some 10000000)) musterOhneVorbehalt = .richter := by
  decide

/-- **Frage:** Ein österreichisches Gericht will eine hinterlegte Sache im Wert von 25 000 Euro einziehen. Macht das ein Rechtspfleger?
    **Antwort:** Nein, der Rechtspfleger zieht nur Verwahrnisse bis 10 000 Euro Wert ein (§ 20 Abs 2 RPflG).
-/
theorem frage_rpfl_verwahrnis :
    zustaendigVerwahrnis (tagNr 2026 6 1) (some 2500000) musterOhneVorbehalt = .richter := by
  decide

end AustrianLawLean.Fragen.JustizOrganisation
