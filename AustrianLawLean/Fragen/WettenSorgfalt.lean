import AustrianLawLean.WrWettG.Sorgfalt
import AustrianLawLean.WrWettG.Geldwaesche
import AustrianLawLean.WrWettG.Verbote
import AustrianLawLean.WrWettG.Aufsicht

/-!
# Fragen: Wettlokale in Wien, Ausweis, Geldwäsche, Beschlagnahme und Daten

Beispielfragen an die Module `WrWettG.Sorgfalt`, `WrWettG.Geldwaesche`, `WrWettG.Verbote` und `WrWettG.Aufsicht`. Gefragt ist das
Wiener Wettengesetz; die Antworten gelten im Modell (siehe Dateikopf der Module) für Vorgänge ab dem 7. August 2019.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WettenSorgfalt

/-! ## Wetten in Wien -/

open WrWettG.Sorgfalt in
/-- **Frage:** Ich setze in einem Wiener Wettlokal 1 200 Euro auf ein Spiel. Muss das Lokal mich genauer prüfen (Sorgfaltspflichten)?
    **Antwort:** Ja, ein Einsatz über 1 000 Euro löst die Sorgfaltspflichten aus, unter anderem die Feststellung Ihrer Identität
    (§ 21d Abs 1 lit b und Abs 2 lit a Wiener Wettengesetz). Bei genau 1 000 Euro gilt diese Schwelle noch nicht. -/
theorem frage_grosser_einsatz :
    pflicht ⟨2026, 3, 1⟩ { musterVorgang with einsaetze := [120000] } = some .ja ∧
    pflicht ⟨2026, 3, 1⟩ { musterVorgang with einsaetze := [100000] } = some .nein := by
  decide

open WrWettG.Sorgfalt in
/-- **Frage:** Mein Bruder war bis vor zwei Jahren Minister. Muss ein Wiener Wettanbieter bei ihm noch besondere Maßnahmen wegen dieses Amtes treffen?
    **Antwort:** Offen: Mindestens zwölf Monate nach dem Ausscheiden sind angemessene Maßnahmen sicher zu treffen, danach nur so lange, bis davon
    auszugehen ist, dass er kein solches Risiko mehr darstellt (§ 21f Abs 10). Ein Datum dafür nennt das Gesetz nicht. -/
theorem frage_ehemaliger_minister :
    pepMassnahmen ⟨2024, 3, 1⟩ ⟨2026, 3, 1⟩ .offen = some .offen ∧
    pepMassnahmen ⟨2025, 9, 1⟩ ⟨2026, 3, 1⟩ .offen = some .ja := by
  decide

open WrWettG.Sorgfalt in
/-- **Frage:** Der Wettanbieter in Wien verlangt von mir einen Nachweis, dass ich auf eigene Rechnung wette, und ich liefere ihn nicht.
    Kann er meinen offenen Gewinn noch auszahlen?
    **Antwort:** Nein, ohne genügenden Nachweis dürfen keine Gewinne ausgezahlt und keine weiteren Wetten angenommen werden, und die
    Behörde ist zu informieren (§ 21g Abs 2). Vorausgesetzt ist ein begründeter Verdacht, dass Sie nicht auf eigene Rechnung handeln. -/
theorem frage_strohmann :
    treuhand ⟨2026, 3, 1⟩ true false .nein = some (.folge ⟨false, false, false, true⟩) := by
  decide

open WrWettG.Geldwaesche in
/-- **Frage:** Ein Wiener Wettanbieter meldet mich wegen Geldwäscheverdachts. Muss er mir das sagen?
    **Antwort:** Nein, er darf weder Sie noch eine sonstige dritte Person über die Meldung in Kenntnis setzen (§ 21b Abs 7). Erst wenn die
    Geldwäschemeldestelle Sie selbst über eine Anordnung verständigt hat, darf er Sie auf Nachfrage an sie verweisen oder Sie mit
    deren Zustimmung über die Anordnung informieren (§ 20 Abs 2 FM-GwG). -/
theorem frage_meldung_erfahren : meldungOffenlegen ⟨2026, 3, 1⟩ = some false := by decide

open WrWettG.Geldwaesche in
/-- **Frage:** Der Wettanbieter in Wien hat Unterlagen über mich nur zur Geldwäscheprüfung angelegt, und ich wette seit dem 30. Juni 2021
    nicht mehr bei ihm. Darf er sie im Jahr 2030 noch aufheben?
    **Antwort:** Ja, sie sind zehn Jahre nach Ende der Geschäftsbeziehung aufzubewahren (§ 21c Wiener Wettengesetz mit § 21 Abs 1
    FM-GwG), also bis zum zehnten Jahrestag im Jahr 2031; danach sind sie zu löschen, wenn kein Bundesgesetz und kein bekanntes
    Strafverfahren entgegensteht. Für Daten, die auch anderen Zwecken dienen (etwa die Ausweisdaten nach § 19 Abs 3), ordnet § 21
    Abs 2 FM-GwG keine Löschung an. -/
theorem frage_daten_loeschen :
    unterlagen ⟨2021, 6, 30⟩ ⟨2030, 1, 1⟩ false false true = some .aufbewahren ∧
    unterlagen ⟨2021, 6, 30⟩ ⟨2031, 7, 1⟩ false false true = some .loeschen ∧
    unterlagen ⟨2021, 6, 30⟩ ⟨2031, 7, 1⟩ false false false = some .keinLoeschauftrag := by
  decide

open WrWettG.Verbote in
/-- **Frage:** Darf ein Wiener Wettlokal Wetten auf Hunderennen anbieten?
    **Antwort:** Nein, Wetten auf Hunderennen sind unzulässig (§ 25 Abs 2). -/
theorem frage_hunderennen :
    verboten ⟨2026, 3, 1⟩ { musterEreignis with hunderennen := true } = some .ja := by
  decide

open WrWettG.Verbote in
/-- **Frage:** Ist in Wien eine Wette auf einen Boxkampf verboten, weil sich die Kämpfer dabei verletzen können?
    **Antwort:** Offen: Verboten sind Wetten auf Ereignisse, die die Verletzung von Menschen „zum Inhalt haben“ (§ 25 Abs 1 Z 2); ob
    das bei einem sportlichen Kampf zutrifft, entscheidet der Wortlaut nicht; unter den gelesenen Rechtssätzen (10 von 32) ist keiner dazu. -/
theorem frage_boxen :
    verboten ⟨2026, 3, 1⟩ { musterEreignis with toetungOderVerletzungInhalt := .offen } = some .offen := by
  decide

open WrWettG.Verbote in
/-- **Frage:** Ich betreibe ein Café in Wien und lasse zu, dass ein Gast dort verbotene Wetten gewerbsmäßig annimmt. Ist das für mich strafbar?
    **Antwort:** Ja, als Inhaber eines allgemein zugänglichen Betriebsraums, der das duldet (§ 24 Abs 1 Z 17); die Strafe beträgt
    mindestens 2 200 und höchstens 22 000 Euro (§ 24 Abs 1 und 3), sofern die Tat nicht ohnehin gerichtlich strafbar ist. Eine außerordentliche Milderung (§ 20 VStG) ist nicht
    geprüft. -/
theorem frage_dulden :
    ziffer ⟨2026, 3, 1⟩ .duldetImLokal true false false = some 17 ∧ WrWettG.Spielerschutz.mindeststrafeCent 17 = 220000 := by
  decide

open WrWettG.Aufsicht in
/-- **Frage:** Die Behörde hat in Wien meine Wettterminals beschlagnahmt, ich bin Eigentümer. Kann ich mich beim Verwaltungsgericht
    wehren, und bleiben die Geräte bis zur Entscheidung weg?
    **Antwort:** Ja, als Eigentümer können Sie mit Nachweis Ihres Eigentums Beschwerde erheben (§ 23 Abs 4), und die Beschwerde hat
    keine aufschiebende Wirkung (§ 23 Abs 6). Ergeht über die Beschlagnahme aber nicht binnen eines Monats ein schriftlicher
    Bescheid, gilt sie als aufgehoben (§ 23 Abs 4). -/
theorem frage_wette_beschlagnahme :
    beschwerdeGegenBeschlagnahme ⟨2026, 3, 1⟩ .eigentuemer true = some true ∧ beschwerdeAufschiebend ⟨2026, 3, 1⟩ = some false := by
  decide

open WrWettG.Aufsicht in
/-- **Frage:** Ich habe in Wien zum ersten Mal gegen das Wettengesetz verstoßen. Bekomme ich statt einer Strafe zuerst eine Beratung?
    **Antwort:** Nein, § 33a VStG (Beratung statt Bestrafung) gilt für Übertretungen nach dem Wiener Wettengesetz nicht (§ 24 Abs 6). -/
theorem frage_beratung : beratungStattStrafe ⟨2026, 3, 1⟩ = some false := by decide

open WrWettG.Aufsicht in
/-- **Frage:** Ich habe mich in Wien für Wetten selbst sperren lassen. Gibt der Magistrat auch meine Telefonnummer und Adresse an die Wettanbieter weiter?
    **Antwort:** Nein, der Magistrat gibt an die Bewilligungsinhaberinnen Name, Geschlecht, Geburtsdatum und Staatsangehörigkeit
    weiter (§ 26 Abs 5), nicht die Kontaktdaten. Wenn Sie die Sperre selbst beim Anbieter erklären, teilen Sie ihm auch die
    Kontaktdaten mit (§ 19 Abs 5). -/
theorem frage_selbstsperre_daten :
    weitergegeben ⟨2026, 3, 1⟩ .kontaktdaten = some false ∧ weitergegeben ⟨2026, 3, 1⟩ .geburtsdatum = some true := by
  decide

end AustrianLawLean.Fragen.WettenSorgfalt
