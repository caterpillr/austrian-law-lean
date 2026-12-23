import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Abfallwirtschaftsgesetz: Abänderung eines Feststellungsbescheids innerhalb von acht Wochen (§ 3 Abs 3)

Fassung: RIS, Landesrecht Tirol, Fassung vom 23. Dezember 2026 (abgefragt über das RIS, Gesamtabfrage und Einzelparagraphen), CC BY 4.0.
Tiroler Abfallwirtschaftsgesetz (`LTI`, Gesetzesnummer `20000390`). Dokumentnummer von § 3: `LTI40049191`, ab 22. April 2023. Frühere Fassungen sind nicht abgefragt; das Modell sagt für Bescheide davor nichts (`none`).

Zitate:
* **§ 3 Abs 3 Satz 2 Tiroler AWG:** „Unbeschadet des § 68 des Allgemeinen Verwaltungsverfahrensgesetzes 1991 kann ein Feststellungsbescheid von der Landesregierung innerhalb von acht Wochen nach Einlangen abgeändert oder aufgehoben werden, wenn a) der dem Bescheid zugrunde liegende Sachverhalt unrichtig festgestellt oder aktenwidrig angenommen wurde oder b) der Inhalt des Bescheides rechtswidrig ist.“
* **§ 3 Abs 3 Satz 3 Tiroler AWG:** „Die Zeit des Parteiengehörs ist nicht in die Frist einzurechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine Entscheidung zu § 3 Abs 3 Tiroler AWG gefunden. Abgefragt am 23. Dezember 2026 im RIS mit dem Suchbegriff „Abfallwirtschaftsgesetz“: VwGH 0 Treffer (Rechtssätze und Entscheidungstexte); Landesverwaltungsgerichte 6 Treffer in den Rechtssätzen und 4 in den Entscheidungstexten, alle aus Burgenland oder zum Bundesgesetz (AWG 2002). Die Justiz ist für dieses Verwaltungsrecht nicht abgefragt. Die Modelle dieser Datei enthalten die ausgewiesenen Lesarten (siehe Annahmen).

## Geltungsbeginn

Gelesen: § 22 Abs 1 Inkrafttreten (1. Jänner 2009). Die RIS-Fassung von § 3 gilt ab 22. April 2023 (Dokument `LTI40049191`); die letzte Änderung nennt das RIS mit LGBl. Nr. 34/2023, ob genau diese die Fassung von § 3 Abs 3 ändert, ist nicht gesondert geprüft. Für Bescheide, die vor dem 22. April 2023 einlangten, liefert `abaenderungRechtzeitigAm` `none`. Die Hemmung nach Satz 3 ist in derselben Fassung enthalten.

## Befunde

* **Acht Wochen sind 56 Tage (`abaenderungsEnde`):** Die Frist läuft ab dem Einlangen des Feststellungsbescheids bei der Landesregierung (nach der Übermittlung durch die Bezirksverwaltungsbehörde, Abs 3 Satz 1); der Tag des Einlangens zählt nicht mit (Lesart). Am 56. Tag ist eine Abänderung noch rechtzeitig, am 57. nicht (`abaenderung_grenze`).
* **Die Zeit des Parteiengehörs hemmt die Frist (`abaenderungsEnde`, `hemmung`):** Der Text schiebt das Ende um die Zeit des Parteiengehörs hinaus. Das Modell rechnet diese Zeit in Kalendertagen als Eingabe. Wie lange das Parteiengehör dauert und ob es stattfand, ist eine Tatfrage.
* **Fällt das Ende auf einen freien Tag, ist es offen (`abaenderungRechtzeitig`):** Ob die Verschiebung nach § 33 Abs 2 AVG gilt, sagt der Text nicht; das Modell lässt beide Lesarten offen, zwischen dem rechnerischen Tag und dem verschobenen Werktag.
* **Ab dem 22. April 2023 (`abaenderungRechtzeitigAm`):** Für Bescheide, die früher einlangten, sagt das Modell nichts (`none`).

**Annahmen (Lesarten):** (1) Die acht Wochen sind Kalenderwochen zu sieben Tagen. (2) Die Frist beginnt am Tag nach dem Einlangen. (3) Die Frist ist eine Höchstfrist der Landesregierung; deshalb ist die Verschiebung mit der Lesart ohne Verschiebung gerechnet, dazwischen offen. (4) Der Grund der Abänderung (Buchstabe a oder b) ist eine Tatfrage; das Modell prüft ihn nicht. (5) Ob der Versand der Abänderung oder ihre Zustellung zählt, sagt § 3 Abs 3 nicht; das Modell lässt beide Lesarten offen (Eingaben `versand` und `zustellung`).

## Nicht modelliert

Die Abänderung nach Abs 3 betrifft nur den Bescheid nach § 3 Abs 2 (Verpflichtungen der Gemeinde bei Siedlungsabfällen); der Geltungsbereich (§ 1) wird nicht geprüft.

Das Verfahren der Feststellung nach § 3 Abs 1 und 2 (die Bezirksverwaltungsbehörde, der Antrag, die Übermittlung nach Abs 3 Satz 1), die Aufhebung nach § 68 AVG, die Verfahren zu Abfallkonzepten (§ 6), die Auflegung und Stellungnahmen (§ 6 Abs 2 und 3) und die Strafbestimmungen (siehe `TirAWG.Strafen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 Abs 3 Satz 2 und 3 Tiroler AWG | `abaenderungsEnde`, `abaenderungRechtzeitig`, `abaenderung_grenze`, `ende_am_freien_tag`

namespace AustrianLawLean.TirAWG.Feststellung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 3 Abs 3 Satz 2: acht Wochen (56 Tage) nach dem Einlangen des Bescheids; die Zeit des Parteiengehörs (`hemmung` in Kalendertagen, Eingabe) wird nicht eingerechnet (Satz 3). -/
def abaenderungsEnde (einlangen : Datum) (hemmung : Nat) : Datum :=
  einlangen.plusTage (56 + hemmung)

/-- Ob eine Abänderung noch rechtzeitig ist. Ob der Versand (`versand`) oder die Zustellung (`zustellung`) zählt, sagt § 3 Abs 3 nicht:
    Liegt die Zustellung in der Frist, ja; liegt nur der Versand darin, offen; sonst nein. Fällt das Ende auf einen freien Tag, ist der
    Zwischenraum ebenfalls offen. -/
def abaenderungRechtzeitig (einlangen versand zustellung : Datum) (hemmung : Nat) : Wertung :=
  match Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (abaenderungsEnde einlangen hemmung) zustellung with
  | .ja => .ja
  | .offen => .offen
  | .nein =>
    match Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (abaenderungsEnde einlangen hemmung) versand with
    | .nein => .nein
    | _ => .offen

/-- Die Fassung gilt für Bescheide, die ab dem 22. April 2023 einlangen. -/
def fassungGilt (stichtag : Datum) : Bool :=
  Datum.le ⟨2023, 4, 22⟩ stichtag

/-- Wie `abaenderungRechtzeitig`, aber nur, wenn das Einlangen am oder nach dem 22. April 2023 liegt (Stichtag der Fassung); davor `none`. -/
def abaenderungRechtzeitigAm (einlangen versand zustellung : Datum) (hemmung : Nat) : Option Wertung :=
  if fassungGilt einlangen then some (abaenderungRechtzeitig einlangen versand zustellung hemmung) else none

/-! ## Grenzen der acht Wochen -/

/-- Einlangen am Dienstag, 3. März 2026: das rechnerische Ende ist Dienstag, 28. April 2026. Wird am 28. April zugestellt, ist es noch
    rechtzeitig; wird erst am 29. April versandt, nicht. -/
theorem abaenderung_grenze :
    abaenderungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 28⟩ ⟨2026, 4, 28⟩ 0 = .ja ∧
      abaenderungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 29⟩ ⟨2026, 4, 30⟩ 0 = .nein := by
  decide

/-- Versand in der Frist, Zustellung danach: offen. -/
theorem versand_ohne_zustellung_offen :
    abaenderungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 28⟩ ⟨2026, 4, 30⟩ 0 = .offen := by
  decide

/-- Die Hemmung um zehn Tage verschiebt das Ende auf Freitag, 8. Mai 2026 (kein freier Tag). -/
theorem hemmung_verschiebt_ende :
    abaenderungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 5, 8⟩ ⟨2026, 5, 8⟩ 10 = .ja ∧
      abaenderungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 5, 9⟩ ⟨2026, 5, 9⟩ 10 = .nein ∧
      abaenderungRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 4, 28⟩ ⟨2026, 4, 28⟩ 10 = .ja := by
  decide

/-- Ende am Karfreitag, 3. April 2026 (Einlangen 6. Februar): bis dahin ja, am 7. April offen, am 8. April nein. -/
theorem ende_am_freien_tag :
    abaenderungRechtzeitig ⟨2026, 2, 6⟩ ⟨2026, 4, 3⟩ ⟨2026, 4, 3⟩ 0 = .ja ∧
      abaenderungRechtzeitig ⟨2026, 2, 6⟩ ⟨2026, 4, 7⟩ ⟨2026, 4, 7⟩ 0 = .offen ∧
      abaenderungRechtzeitig ⟨2026, 2, 6⟩ ⟨2026, 4, 8⟩ ⟨2026, 4, 8⟩ 0 = .nein := by
  decide +kernel

/-- Vor dem 22. April 2023 ist das Ergebnis unbekannt (`none`). -/
theorem vor_fassung :
    abaenderungRechtzeitigAm ⟨2023, 4, 21⟩ ⟨2023, 4, 22⟩ ⟨2023, 4, 22⟩ 0 = none ∧
      abaenderungRechtzeitigAm ⟨2023, 4, 22⟩ ⟨2023, 4, 22⟩ ⟨2023, 4, 22⟩ 0 = some .ja := by
  decide

end AustrianLawLean.TirAWG.Feststellung
