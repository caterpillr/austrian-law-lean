import AustrianLawLean.ZustG.Zustellung
import AustrianLawLean.VwGVG.Beschwerde

/-!
# Praxisfall 3: Hinterlegt am 27. Mai, Beschwerde am 25. Juni: verspätet, auch wenn die Verständigung nicht gefunden wurde

Der VwGH bestätigt, dass ein hinterlegtes Straferkenntnis mit dem ersten Tag der Abholfrist als zugestellt gilt, die
vierwöchige Beschwerdefrist daher am 24. Juni 2021 endete und die Beschwerde vom 25. Juni verspätet war; das Modell
rechnet ebenso.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VwGH Ra 2022/02/0199, 2. 7. 2024 (Beschluss, Zurückweisung der Revision)
* **ECLI:** ECLI:AT:VWGH:2024:RA2022020199.L00
* **RIS-Dokumentnummer:** JWT_2022020199_20240702L00
* **Angewandte Rechtssätze:** Stammrechtssatz Ra 2021/11/0188 (2. 11. 2022) RS 4, übernommen in Ra 2022/10/0167
  (22. 12. 2022) und Ra 2022/02/0199 (2. 7. 2024, ECLI:AT:VWGH:2024:RA2022020199.L03; RIS `JWR_2022020199_20240702L03`):
  „Für die Wirksamkeit der Zustellung ist es ohne Belang, ob der Partei die Verständigung von der Hinterlegung
  tatsächlich zugekommen ist oder nicht (vgl. VwGH 23.11.2016, 2013/05/0175).“ Dazu RS 3 derselben Reihe (Ra 2022/02/0199
  L02): „Die bloße Behauptung, von der Post keine Verständigung von der Hinterlegung erhalten zu haben, ist nicht
  geeignet, die gesetzliche Vermutung betreffend die vorschriftsgemäße Zustellung“.
* **Tragende Stellen (RIS-Volltext):** Randzahl 10: „Hinterlegte Dokumente gelten nach Abs. 3 dieses Paragraphen mit
  dem ersten Tag, an dem das Dokument erstmals zur Abholung bereitgehalten wird, als zugestellt.“ Randzahl 13: „Für die
  Wirksamkeit der Zustellung ist es auch ohne Belang, ob dem Revisionswerber die Verständigung von der Hinterlegung
  tatsächlich zugekommen ist oder nicht“. Randzahl 16: „Die Auslegung des Verwaltungsgerichtes, dass die Abholfrist am
  27. Mai 2021 begann, kann nach dem klaren Inhalt dieser Urkunde keinesfalls als krasse Fehlbeurteilung angesehen
  werden.“

## Sachverhalt

Gegen Person A wurde mit Straferkenntnis vom 19. Mai 2021 eine Verwaltungsstrafe verhängt (Randzahl 1). Das
Straferkenntnis wurde am 27. Mai 2021 beim Postamt hinterlegt; die Verständigung wurde in die Abgabeeinrichtung
eingelegt, das Dokument war von 27. Mai bis 14. Juni 2021 abholbar (Randzahl 15). Person A holte es am 14. Juni 2021
ab (Randzahl 3, 15). Die Beschwerde wurde am 25. Juni 2021 eingebracht (Randzahl 2).

## Wertungen des Gerichts

* Die Verständigung von der Hinterlegung wurde ordnungsgemäß in die Abgabeeinrichtung eingelegt: Das ergibt sich aus
  dem Zustellnachweis, die bloße Behauptung des Gegenteils reicht nicht (Randzahl 12 bis 15, 19). Im Modell
  `verstaendigungOk = true`.
* Person A war nicht von der Abgabestelle abwesend; es gibt keine Rückkehr im Sinn des § 17 Abs 3 Satz 4 ZustG
  (`rueckkehr = none`).
* Die Beschwerdefrist beträgt vier Wochen ab Zustellung (Randzahl 2: Frist endete am 24. Juni 2021; das Gericht
  bestätigt die Zurückweisung als verspätet, Randzahl 4, 21).

## Ergebnis

Spruch: Revision zurückgewiesen; die Beschwerde war verspätet. Das Modell kommt zum selben Ergebnis (Zustellung am
27. Mai 2021, Fristende 24. Juni 2021, Einbringung am 25. Juni: `verspaetet`). **Übereinstimmend.**

## Verwendete Module

* `AustrianLawLean.ZustG.Zustellung`: `Hinterlegung`, `zustellungHinterlegung`
* `AustrianLawLean.VwGVG.Beschwerde`: `beschwerdefristEnde`, `zulaessigkeit`
* `AustrianLawLean.AVG.Fristen`: `Kalender`, `tagNr`

## Nicht nachgerechnet

* Beweiswürdigung zum Zustellnachweis (öffentliche Urkunde, § 292 ZPO), Zulässigkeit der Revision, Parteiengehör bei der
  Beschwerdevorentscheidung (Randzahl 21) und Wiedereinsetzung.
* Dass die Beschwerde im Verwaltungsstrafverfahren vor der Behörde einzubringen ist und dass die Beschwerdevorentscheidung
  vom 8. Juli 2021 ergangen ist.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.ZustGHinterlegung1

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.ZustG.Zustellung

/-- Die Hinterlegung: Abholfrist vom 27. Mai bis 14. Juni 2021 (19 Tage), Verständigung ordnungsgemäß. -/
def hinterlegung : Hinterlegung :=
  { beginn := tagNr 2021 5 27, abholfristTage := 19 }

/-- Kalender für Mai und Juni 2021 um die Fristenden: nur Samstag und Sonntag (der Feiertag Fronleichnam,
    3. Juni 2021, liegt vor dem Fristende). -/
def kalender : Kalender := {}

/-- **Frage:** Gilt das am 27. Mai 2021 hinterlegte Straferkenntnis am 27. Mai 2021 als zugestellt, endet die vierwöchige Beschwerdefrist am 24. Juni 2021, und ist die am 25. Juni 2021 eingebrachte Beschwerde verspätet? **Antwort:** Ja, die Zustellung gilt am ersten Tag der Abholfrist, das Fristende ist der 24. Juni 2021 und die Beschwerde ist im Modell verspätet, so wie der VwGH in Ra 2022/02/0199 die Zurückweisung bestätigt hat. -/
theorem verspaetet_wie_entschieden :
    zustellungHinterlegung kalender hinterlegung = .zugestellt (tagNr 2021 5 27) ∧
    VwGVG.Beschwerde.beschwerdefristEnde kalender .bescheid (tagNr 2021 5 27) = tagNr 2021 6 24 ∧
    VwGVG.Beschwerde.zulaessigkeit kalender .bescheid false (some (tagNr 2021 5 27)) (tagNr 2021 6 25)
      = .verspaetet := by
  decide

/-- **Frage:** Wäre die Beschwerde rechtzeitig gewesen, wenn sie schon am 24. Juni 2021 eingebracht worden wäre? **Antwort:** Ja, am Fristende ist sie noch rechtzeitig (Gegenstück zum entschiedenen Fall; das Gericht hat es nicht entschieden, es folgt aus dem Fristende der Beschwerdevorentscheidung). -/
theorem gegenstueck_am_fristende :
    VwGVG.Beschwerde.zulaessigkeit kalender .bescheid false (some (tagNr 2021 5 27)) (tagNr 2021 6 24)
      = .zulaessig := by
  decide

/-- **Frage:** Wäre das Straferkenntnis nicht zugestellt gewesen, wenn die Verständigung von der Hinterlegung nicht in die Abgabeeinrichtung eingelegt worden wäre? **Antwort:** Ja, dann gilt es im Modell als nicht zugestellt und die Beschwerdefrist läuft nicht; das ist die Voraussetzung, die der VwGH in Randzahl 20 für eine unwirksame Zustellung nennt, sie lag hier nicht vor. -/
theorem gegenstueck_ohne_verstaendigung :
    zustellungHinterlegung kalender { hinterlegung with verstaendigungOk := false } = .nichtZugestellt ∧
    VwGVG.Beschwerde.zulaessigkeit kalender .bescheid false none (tagNr 2021 6 25)
      = .nichtZugestellt := by
  decide

end AustrianLawLean.Praxisfaelle.ZustGHinterlegung1
