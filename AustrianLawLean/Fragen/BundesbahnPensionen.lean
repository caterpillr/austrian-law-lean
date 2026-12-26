import AustrianLawLean.BBPG.Ruhegenuss

/-!
# Fragen: Ruhegenuss der Bundesbahnbeamten

Beispielfragen an das Modul `AustrianLawLean.BBPG.Ruhegenuss` (Bundesbahn-Pensionsgesetz, § 3a, § 5, § 6, § 8). Die
Antworten gelten im Modell: nur Jahre, ohne Monatssatz des § 8 Abs 1 und mit kaufmännischer Rundung (siehe Dateikopf).
Versetzungen vor dem 31. Juli 2016 und Übergangsfälle (§§ 53a bis 72) sind nicht beantwortet. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BundesbahnPensionen

open AustrianLawLean.BBPG.Ruhegenuss

/-! ## Ruhegenuss der Bundesbahnbeamten -/

open AustrianLawLean.BBPG.Ruhegenuss in
/-- **Frage:** Ich bin Beamter der Österreichischen Bundesbahnen, habe am 1. September 2026 eine
    ruhegenussfähige Gesamtdienstzeit von 20 Jahren erreicht (Dienstbeginn 2006) und trete in den Ruhestand. Bekomme ich
    einen Ruhegenuss von 52,29 Prozent der Berechnungsgrundlage?
    **Antwort:** Ja, nach § 8 Abs 1 und 2 sind das 40 Prozent für die ersten zehn Jahre und 1,229 Prozent je weiteres
    Jahr, also 52,29 Prozent. Der Monatssatz des § 8 Abs 1 ist dabei nicht berücksichtigt (Lesart), und ein Übergangsfall
    oder ein Dienstunfall nach § 3a Abs 3 oder 4 liegt nicht vor (Annahme). -/
theorem frage_20_jahre : ruhegenuss ⟨2026, 9, 1⟩ .ohneUebergang 240 = .prozent 52290 := by decide

open AustrianLawLean.BBPG.Ruhegenuss in
/-- **Frage:** Ich habe 9 Jahre und 6 Monate ruhegenussfähige Dienstzeit. Habe ich Anspruch auf einen Ruhegenuss?
    **Antwort:** Ja, nach § 6 Abs 2 zählen sechs Monate als volles Jahr. Die Gesamtdienstzeit beträgt dann zehn Jahre,
    und § 3a Abs 1 verlangt genau zehn Jahre; der Ruhegenuss beträgt 40 Prozent. -/
theorem frage_neun_jahre_sechs_monate : ruhegenuss ⟨2026, 9, 1⟩ .ohneUebergang 114 = .prozent 40000 := by decide

open AustrianLawLean.BBPG.Ruhegenuss in
/-- **Frage:** Ich habe 9 Jahre und 5 Monate ruhegenussfähige Dienstzeit. Habe ich Anspruch auf einen Ruhegenuss?
    **Antwort:** Nein, nach § 6 Abs 2 bleiben fünf Monate unberücksichtigt, die Gesamtdienstzeit bleibt bei neun Jahren
    und unter der Grenze von zehn Jahren des § 3a Abs 1. Vorausgesetzt ist, dass kein Dienstunfall nach § 3a Abs 4 vorliegt
    (Annahme; sonst entfällt die Zehnjahresgrenze). -/
theorem frage_neun_jahre_fuenf_monate : ruhegenuss ⟨2026, 9, 1⟩ .ohneUebergang 113 = .keinAnspruch := by decide

open AustrianLawLean.BBPG.Ruhegenuss in
/-- **Frage:** Ich wurde am 31. Dezember 1954 geboren und trete mit 42 Monaten Abstand zum frühesten Zeitpunkt in den
    Ruhestand. Kürzt man meinen Ruhebezug nach § 5 Abs 2 um 0,35 Prozent je Monat?
    **Antwort:** Nein, § 5 Abs 5 wendet Abs 2 nur auf Beamte an, die nach dem 31. Dezember 1954 geboren sind; für Sie
    entfällt die Kürzung nach Abs 2. -/
theorem frage_geburt_1954 :
    kuerzung ⟨2026, 9, 1⟩ .ohneUebergang ⟨1954, 12, 31⟩ .allgemein 42 = .nichtAnwendbar := by decide

open AustrianLawLean.BBPG.Ruhegenuss in
/-- **Frage:** Ich bin 1960 geboren und trete 43 Monate vor dem frühesten Zeitpunkt in den Ruhestand. Wie stark wird
    mein Ruhebezug gekürzt?
    **Antwort:** Mit 15 Prozent, dem Höchstsatz nach § 5 Abs 2. Ab 43 Monaten ist der Deckel erreicht, 0,35 Prozent je
    Monat ergäben sonst mehr. -/
theorem frage_43_monate :
    kuerzung ⟨2026, 9, 1⟩ .ohneUebergang ⟨1960, 5, 5⟩ .allgemein 43 = .prozent 15000 := by decide

open AustrianLawLean.BBPG.Ruhegenuss in
/-- **Frage:** Ich gehe mit 63 Jahren nach § 2b auf Antrag vorzeitig in den Ruhestand, 29 Monate vor dem frühesten
    Zeitpunkt. Wird mein Ruhebezug um 15 Prozent gekürzt, oder darf man bei 0,525 Prozent je Monat mehr als den Deckel
    nehmen?
    **Antwort:** Offen. § 5 Abs 3 nennt für § 2b nur den Monatssatz von 0,525 Prozent. Ob der Deckel von 15 Prozent des
    § 5 Abs 2 auch hier gilt, sagt der Text nicht; das Modell gibt darum ‚offen‘ aus. -/
theorem frage_vorzeitig_29_monate :
    kuerzung ⟨2026, 9, 1⟩ .ohneUebergang ⟨1960, 5, 5⟩ .vorzeitig 29 = .offen := by decide

end AustrianLawLean.Fragen.BundesbahnPensionen
