import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Inländer nach dem Devisengesetz 2004 (§ 1 Abs 1 Z 11)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 31. Dezember 2026. Devisengesetz 2004 (DevG), Gesetzesnummer 20003062,
§ 1 (`NOR40118632`, seit 1. Juli 2010). Die Fassung von 2004 bis 30. Juni 2010 (BGBl. I Nr. 123/2003) hat in Z 11 und Z 12
für natürliche Personen denselben Wortlaut.

Zitat (Wortlaut, RIS):
* § 1 Abs 1 Z 11: „Inländer: Natürliche Personen, die ihren Wohnsitz im Inland haben oder sich länger als drei Monate im Inland aufhalten;“
* § 1 Abs 1 Z 12: „Ausländer: Natürliche Personen, die nicht Inländer sind;“

## Lesarten

* **„länger als drei Monate“ (Lesart):** Ein Aufenthalt, der mit dem Tag `beginn` anfängt, ist am Stichtag `stichtag` länger
  als drei Monate, wenn der Stichtag nach dem Tag liegt, an dem drei Monate ab `beginn` vollendet sind
  (`Datum.plusMonate beginn 3`, Klemmregel: am Monatsende endet ein Monat am letzten Tag des Zielmonats). Gegenlesart:
  Tage statt Monate. Setzt man etwa drei Monate mit 90 Anwesenheitstagen gleich und zählt den ersten Tag mit, ist beim
  Aufenthalt ab 11. Jänner 2027 schon der 11. April 2027 der 91. Tag, die Antwort wäre dort `ja`
  (Satz `tageslesart_unterschied`).
* **Stichtag und Prognose (offen):** „sich länger als drei Monate … aufhalten“ kann den bisherigen Aufenthalt meinen oder
  auch eine Prognose. Hat der Aufenthalt am Stichtag schon länger als drei Monate gedauert, ist die Antwort ja. Davor
  ist sie offen, außer es steht fest, dass er nicht länger dauern wird (dann nein nach beiden Lesarten). Beispiel:
  Aufenthalt ab 11. Jänner 2027 (Satz `inlaender_drei_monate_grenze`).
* **Zählweise (Lesart):** drei Monate als Monatsfrist im Sinne des § 902 Abs 2 ABGB, nicht als Zahl von Tagen.
* **Aufenthalt als Beginn (Eingabe):** Der Beginn ist der Tag des ununterbrochenen, am Stichtag noch andauernden
  Aufenthalts im Inland (`none`, wenn kein solcher Aufenthalt besteht). Unterbrechungen sind nicht modelliert.

## Nicht modelliert

* Die übrigen Begriffe des § 1 (zum Beispiel Drittstaat in Z 14): nicht hier. Ausländer (Z 12) ist hier nicht
  eigens definiert; es ist die Verneinung von Inländer.
* Wohnsitz (Begriff des § 1 Abs 1 Z 11, Eingabe als Tatsache) wird nicht geprüft.

## Nicht modellierte Stellen

@nicht-modelliert 20003062/p1/abs1/satz1: Einleitungssatz der Begriffsbestimmungen.
@nicht-modelliert 20003062/p1/abs1/z1: Begriff ausländische Währungen.
@nicht-modelliert 20003062/p1/abs1/z2: Begriff Zahlungsmittel.
@nicht-modelliert 20003062/p1/abs1/z3: Begriff ausländische Zahlungsmittel.
@nicht-modelliert 20003062/p1/abs1/z4: Begriff Forderungen in inländischer Währung.
@nicht-modelliert 20003062/p1/abs1/z5: Begriff Gold.
@nicht-modelliert 20003062/p1/abs1/z6: Begriff inländische Wertpapiere.
@nicht-modelliert 20003062/p1/abs1/z7: Begriff ausländische Wertpapiere.
@nicht-modelliert 20003062/p1/abs1/z8: Begriff inländischer Vermögensstatus.
@nicht-modelliert 20003062/p1/abs1/z9: Begriff Inland.
@nicht-modelliert 20003062/p1/abs1/z10: Begriff Ausland.
@key 20003062/p1/abs1/z11
@key 20003062/p1/abs1/z12
@nicht-modelliert 20003062/p1/abs1/z13: Begriff Verfügung.
@nicht-modelliert 20003062/p1/abs1/z14: Begriff Drittstaat.
@nicht-modelliert 20003062/p1/abs2: Grundverkehrskompetenz der Länder bleibt unberührt.

## Rechtsprechung

Zu § 1 Abs 1 Z 11 des Gesetzes von 2004 ist keine Entscheidung bekannt. Suche (31. 12. 2026) nach ‚Devisengesetz‘ beim
VwGH (8 Treffer, bis 1992) und bei der Justiz (95 Treffer). Gelesen ist der neueste Entscheidungstext der Justizliste
(1 Ob 129/09s aus 2010, zum früheren Devisengesetz idF BGBl. 1990/494, zu einer anderen Frage); ein Rechtssatz mit Datum
2026 (RS0016327) betrifft § 877 ABGB. Die übrigen Treffer sind nicht gelesen.

## Befunde

* Der Wortlaut lässt offen, ob vor Ablauf von drei Monaten die geplante Dauer schon zählt; das Modell gibt dort bei
  erwarteter längerer Dauer `offen` aus (Beispiel `inlaender_drei_monate_grenze`).

## Geltungsbeginn

§ 1 gilt mit diesem Wortlaut der Z 11 seit 1. Jänner 2004 (BGBl. I Nr. 123/2003; die Fassung ab 1. Juli 2010 ist `NOR40118632`). Für
einen Stichtag davor gibt `inlaender` `offen` aus: das Devisengesetz 1946 ist nicht gelesen.

Ausgewiesen (Definitionen): `inlaender_wohnsitz`.
-/

namespace AustrianLawLean.DevG.Inlaender

open AustrianLawLean.Grundlagen

abbrev Wertung := AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn des Devisengesetzes 2004. -/
def geltungsbeginn : Datum := ⟨2004, 1, 1⟩

/-- Inländer nach § 1 Abs 1 Z 11 am Stichtag (natürliche Person). `aufenthaltBeginn` ist der erste Tag des am Stichtag
andauernden Aufenthalts im Inland; `laengerErwartet` ist die Prognose, ob dieser Aufenthalt länger als drei Monate
dauern wird. -/
def inlaender (wohnsitzInland : Bool) (aufenthaltBeginn : Option Datum) (laengerErwartet : Wertung)
    (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag geltungsbeginn then .offen
  else if wohnsitzInland then .ja
  else match aufenthaltBeginn with
    | none => .nein
    | some b =>
      if Datum.lt stichtag b then .offen
      else if Datum.lt (Datum.plusMonate b 3) stichtag then .ja
      else match laengerErwartet with
        | .nein => .nein
        | _ => .offen

/-- § 1 Abs 1 Z 11 Satz 2 und 3: Juristische Personen, Personengesellschaften des Handelsrechts und Erwerbsgesellschaften sind
Inländer, wenn Sitz oder Ort der Leitung im Inland liegt; Niederlassungen und Betriebe eines ausländischen Unternehmens im Inland
gelten immer als Inländer. Ausländische Niederlassungen inländischer Unternehmen mit Leitung im Ausland sind nach Z 12 Ausländer
(`auslaendischeNiederlassungMitLeitungImAusland`). Vor 2004 offen.
@key 20003062/p1/abs1/z11
@key 20003062/p1/abs1/z12 -/
def inlaenderUnternehmen (sitzOderLeitungInland inlaendischeNiederlassungEinesAuslaenders
    auslaendischeNiederlassungMitLeitungImAusland : Bool) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag geltungsbeginn then .offen
  else if inlaendischeNiederlassungEinesAuslaenders then .ja
  else if auslaendischeNiederlassungMitLeitungImAusland then .nein
  else AustrianLawLean.Grundlagen.Wertung.Wertung.ofBool sitzOderLeitungInland

example : inlaenderUnternehmen true false false ⟨2027, 1, 1⟩ = .ja ∧ inlaenderUnternehmen false false false ⟨2027, 1, 1⟩ = .nein ∧
    inlaenderUnternehmen false true false ⟨2027, 1, 1⟩ = .ja ∧ inlaenderUnternehmen true false true ⟨2027, 1, 1⟩ = .nein ∧
    inlaenderUnternehmen true false false ⟨2003, 1, 1⟩ = .offen := by decide

/-- Vor 2004 ist die Antwort für Unternehmen offen, am 1. Jänner 2004 nicht mehr. -/
theorem inlaenderUnternehmen_geltungsbeginn :
    inlaenderUnternehmen true false false ⟨2003, 12, 31⟩ = .offen ∧
      inlaenderUnternehmen true false false ⟨2004, 1, 1⟩ = .ja := by
  decide

/-- Ausgewiesen: mit Wohnsitz im Inland ist man ab 2004 Inländer, unabhängig vom Aufenthalt. -/
theorem inlaender_wohnsitz (aufenthalt : Option Datum) (erwartet : Wertung) {stichtag : Datum}
    (h : Datum.lt stichtag geltungsbeginn = false) : inlaender true aufenthalt erwartet stichtag = .ja := by
  simp [inlaender, h]

example : inlaender true none .offen ⟨2027, 1, 1⟩ = .ja := inlaender_wohnsitz none .offen (by decide)

/-- Vor 2004 ist die Antwort offen, am 1. Jänner 2004 nicht mehr. -/
theorem inlaender_geltungsbeginn :
    inlaender true none .offen ⟨2003, 12, 31⟩ = .offen ∧ inlaender true none .offen ⟨2004, 1, 1⟩ = .ja := by
  decide

/-- Grenze: Aufenthalt ab 11. Jänner 2027. Am 11. April 2027 ist er noch nicht länger als drei Monate (mit der Erwartung,
länger zu bleiben, ist die Antwort offen), am 12. April 2027 ist sie ja. -/
theorem inlaender_drei_monate_grenze :
    inlaender false (some ⟨2027, 1, 11⟩) .ja ⟨2027, 4, 11⟩ = .offen ∧
    inlaender false (some ⟨2027, 1, 11⟩) .ja ⟨2027, 4, 12⟩ = .ja := by
  decide

/-- Ohne Wohnsitz, ab 2004, vom ersten Tag des Aufenthalts bis zum Ablauf der drei Monate: Steht fest, dass er nicht länger
als drei Monate dauern wird, ist die Antwort nein (nach bisheriger Dauer und nach der Prognose). -/
theorem kurzer_aufenthalt_nein {b stichtag : Datum} (hg : Datum.lt stichtag geltungsbeginn = false)
    (hb : Datum.lt stichtag b = false) (h3 : Datum.lt (Datum.plusMonate b 3) stichtag = false) :
    inlaender false (some b) .nein stichtag = .nein := by
  simp [inlaender, hg, hb, h3]

example : inlaender false (some ⟨2027, 1, 11⟩) .nein ⟨2027, 2, 1⟩ = .nein :=
  kurzer_aufenthalt_nein (by decide) (by decide) (by decide)

/-- Unterschied zur Zählung in Tagen: Der 90. Anwesenheitstag (erster Tag mitgezählt) liegt vor dem 11. April 2027, die
Monatslesart gibt an diesem Tag noch `offen`. -/
theorem tageslesart_unterschied :
    Datum.lt (Datum.plusTage ⟨2027, 1, 11⟩ 89) ⟨2027, 4, 11⟩ = true ∧
    inlaender false (some ⟨2027, 1, 11⟩) .ja ⟨2027, 4, 11⟩ = .offen := by
  decide +kernel

/-- Ohne Wohnsitz und ohne Aufenthalt: nein. Ein Aufenthaltsbeginn nach dem Stichtag widerspricht der Eingabe (offen). -/
theorem ohne_aufenthalt_nein :
    inlaender false none .ja ⟨2027, 1, 10⟩ = .nein ∧
    inlaender false (some ⟨2027, 1, 11⟩) .ja ⟨2027, 1, 10⟩ = .offen := by
  decide

/-- Monatsende: Aufenthalt ab 31. Jänner 2027, der dritte Monat endet rechnerisch am 30. April 2027. -/
theorem monatsende_grenze :
    inlaender false (some ⟨2027, 1, 31⟩) .ja ⟨2027, 4, 30⟩ = .offen ∧
    inlaender false (some ⟨2027, 1, 31⟩) .ja ⟨2027, 5, 1⟩ = .ja := by
  decide

end AustrianLawLean.DevG.Inlaender
