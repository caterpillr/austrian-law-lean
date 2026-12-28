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
/-- **Frage:** Sie setzen in einem Wiener Wettlokal 1 200 Euro auf ein Spiel. Muss das Lokal Sie genauer prüfen?
    **Antwort:** Ja. Ein Einsatz über 1 000 Euro löst die Sorgfaltspflichten aus, darunter die Feststellung Ihrer
    Identität. Bei genau 1 000 Euro gilt diese Schwelle noch nicht (§ 21d Wiener Wettengesetz). -/
theorem frage_grosser_einsatz :
    pflicht ⟨2026, 3, 1⟩ { musterVorgang with einsaetze := [120000] } = some .ja ∧
    pflicht ⟨2026, 3, 1⟩ { musterVorgang with einsaetze := [100000] } = some .nein := by
  decide

open WrWettG.Sorgfalt in
/-- **Frage:** Ihr Bruder war bis vor zwei Jahren Minister. Muss ein Wiener Wettanbieter bei ihm noch besondere
    Maßnahmen wegen dieses Amtes treffen?
    **Antwort:** Offen. Mindestens zwölf Monate nach dem Ausscheiden sind angemessene Maßnahmen zu treffen. Danach gilt
    das nur, bis davon auszugehen ist, dass er kein solches Risiko mehr darstellt. Ein Datum dafür nennt das Gesetz nicht.
    -/
theorem frage_ehemaliger_minister :
    pepMassnahmen ⟨2024, 3, 1⟩ ⟨2026, 3, 1⟩ .offen = some .offen ∧
    pepMassnahmen ⟨2025, 9, 1⟩ ⟨2026, 3, 1⟩ .offen = some .ja := by
  decide

open WrWettG.Sorgfalt in
/-- **Frage:** Ein Wiener Wettanbieter verlangt von Ihnen einen Nachweis, dass Sie auf eigene Rechnung wetten, und Sie
    liefern ihn nicht. Darf er Ihren offenen Gewinn noch auszahlen?
    **Antwort:** Nein. Ohne genügenden Nachweis darf er keine Gewinne auszahlen und keine weiteren Wetten annehmen, und er
    muss die Behörde informieren. Das gilt, wenn ein begründeter Verdacht besteht, dass Sie nicht auf eigene Rechnung
    handeln. -/
theorem frage_strohmann :
    treuhand ⟨2026, 3, 1⟩ true false .nein = some (.folge ⟨false, false, false, true⟩) := by
  decide

open WrWettG.Geldwaesche in
/-- **Frage:** Ein Wiener Wettanbieter meldet Sie wegen Geldwäscheverdachts. Muss er Ihnen das sagen?
    **Antwort:** Nein. Er darf Ihnen nichts über die Meldung sagen. Erst wenn die Geldwäschemeldestelle Sie selbst über
    eine Anordnung verständigt hat, darf er Sie auf Nachfrage an sie verweisen oder mit deren Zustimmung darüber
    informieren. -/
theorem frage_meldung_erfahren : meldungOffenlegen ⟨2026, 3, 1⟩ = some false := by decide

open WrWettG.Geldwaesche in
/-- **Frage:** Sie wetten seit dem 30. Juni 2021 nicht mehr in einem Wiener Wettlokal. Darf es Unterlagen über Sie,
    die es nur für die Geldwäscheprüfung angelegt hat, 2030 noch aufheben?
    **Antwort:** Ja. Sie sind zehn Jahre nach dem Ende der Geschäftsbeziehung aufzubewahren, also bis 2031. Danach sind
    sie zu löschen, wenn kein Bundesgesetz und kein bekanntes Strafverfahren entgegensteht. Für Daten, die auch anderen
    Zwecken dienen, etwa Ausweisdaten, ordnet diese Regel keine Löschung an, das Datenschutzrecht kann sie aber trotzdem
    verlangen. -/
theorem frage_daten_loeschen :
    unterlagen ⟨2021, 6, 30⟩ ⟨2030, 1, 1⟩ false false true = some .aufbewahren ∧
    unterlagen ⟨2021, 6, 30⟩ ⟨2031, 7, 1⟩ false false true = some .loeschen ∧
    unterlagen ⟨2021, 6, 30⟩ ⟨2031, 7, 1⟩ false false false = some .keinLoeschauftrag := by
  decide

open WrWettG.Verbote in
/-- **Frage:** Darf ein Wettlokal in Wien Wetten auf Hunderennen anbieten?
    **Antwort:** Nein. Wetten auf Hunderennen sind unzulässig (§ 25 Abs 2 Wiener Wettengesetz). -/
theorem frage_hunderennen :
    verboten ⟨2026, 3, 1⟩ { musterEreignis with hunderennen := true } = some .ja := by
  decide

open WrWettG.Verbote in
/-- **Frage:** Ist in Wien eine Wette auf einen Boxkampf verboten, weil sich die Kämpfer dabei verletzen können?
    **Antwort:** Offen. Verboten sind Wetten auf Ereignisse, die die Verletzung von Menschen „zum Inhalt haben“. Ob ein
    sportlicher Kampf dazu zählt, sagt das Gesetz nicht. -/
theorem frage_boxen :
    verboten ⟨2026, 3, 1⟩ { musterEreignis with toetungOderVerletzungInhalt := .offen } = some .offen := by
  decide

open WrWettG.Verbote in
/-- **Frage:** Sie betreiben ein Café in Wien und lassen zu, dass ein Gast dort verbotene Wetten gewerbsmäßig annimmt.
    Ist das für Sie strafbar?
    **Antwort:** Ja. Wer als Inhaber eines allgemein zugänglichen Betriebsraums so etwas duldet, muss mit 2 200 bis 22 000
    Euro Strafe rechnen. Das gilt, soweit die Tat nicht ohnehin gerichtlich strafbar ist. -/
theorem frage_dulden :
    ziffer ⟨2026, 3, 1⟩ .duldetImLokal true false false = some 17 ∧ WrWettG.Spielerschutz.mindeststrafeCent 17 = 220000 := by
  decide

open WrWettG.Aufsicht in
/-- **Frage:** Die Behörde hat in Wien Ihre Wettterminals beschlagnahmt, und Sie sind Eigentümer. Können Sie sich beim
    Verwaltungsgericht wehren?
    **Antwort:** Ja. Mit dem Nachweis Ihres Eigentums können Sie binnen vier Wochen ab Zustellung des Bescheides
    Beschwerde erheben. Die Geräte bleiben aber weg, denn die Beschwerde hat keine aufschiebende Wirkung. Kommt über die
    Beschlagnahme nicht binnen eines Monats ein schriftlicher Bescheid, gilt sie als aufgehoben. -/
theorem frage_wette_beschlagnahme :
    beschwerdeGegenBeschlagnahme ⟨2026, 3, 1⟩ .eigentuemer true = some true ∧ beschwerdeAufschiebend ⟨2026, 3, 1⟩ = some false := by
  decide

open WrWettG.Aufsicht in
/-- **Frage:** Sie haben in Wien zum ersten Mal gegen das Wettengesetz verstoßen. Bekommen Sie zuerst eine Beratung
    statt einer Strafe?
    **Antwort:** Nein. Die Regel Beratung statt Bestrafung (§ 33a VStG) gilt für Übertretungen nach dem Wiener
    Wettengesetz nicht. -/
theorem frage_beratung : beratungStattStrafe ⟨2026, 3, 1⟩ = some false := by decide

open WrWettG.Aufsicht in
/-- **Frage:** Sie haben sich in Wien für Wetten selbst sperren lassen. Gibt der Magistrat auch Ihre Telefonnummer und
    Adresse an die Wettanbieter weiter?
    **Antwort:** Nein. Der Magistrat gibt Name, Geschlecht, Geburtsdatum und Staatsangehörigkeit weiter, nicht die
    Kontaktdaten. Erklären Sie die Sperre selbst beim Anbieter, teilen Sie ihm auch die Kontaktdaten mit. -/
theorem frage_selbstsperre_daten :
    weitergegeben ⟨2026, 3, 1⟩ .kontaktdaten = some false ∧ weitergegeben ⟨2026, 3, 1⟩ .geburtsdatum = some true := by
  decide

end AustrianLawLean.Fragen.WettenSorgfalt
