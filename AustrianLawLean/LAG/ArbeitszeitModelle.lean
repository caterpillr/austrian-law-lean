import AustrianLawLean.LAG.Arbeitszeit
import AustrianLawLean.LAG.Betriebsuebergang

/-!
# Landarbeitsgesetz 2021: Durchrechnung, Gleitzeit, Nebenarbeiten, Schicht und Überstundenpflicht (§§ 154 bis 160 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 154 (`NOR40232773`), § 155 (`NOR40232774`), § 156 (`NOR40232775`), § 157 (`NOR40232776`), § 158 (`NOR40232777`), § 159 (`NOR40232778`), § 160 (`NOR40232779`).

Die Grundregeln der §§ 153, 155, 159 und 160 stehen in `LAG.Arbeitszeit`.

Zitate:
* **§ 157 Abs 1 Satz 2 LAG:** „Dafür gebührt ihnen ein Freizeitausgleich im Verhältnis 1:1 innerhalb eines Monates.“
* **§ 160 Abs 6 Satz 1 LAG** (gekürzt): Überstunden dürfen während der Arbeitsspitzen „ohne Angabe von Gründen“ abgelehnt werden, wenn sie elf Stunden täglich oder 52 Stunden wöchentlich überschreiten.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS (Justiz), Abfragen „LAG §N“ zu den Paragraphen dieses Moduls am 1. Jänner 2027: keine Treffer. Das heißt nur, dass unter dieser Norm nichts anderes verzeichnet ist; VwGH und VfGH wurden nicht abgefragt.

## Vergleich mit dem AZG

Die Vorschriften stehen im LAG selbst; gegenüber dem AZG wurde nur die Kernregel verglichen. Im AZG gibt es die Nebenarbeiten des § 157 (Vieh, Melken, Haushalt) nicht.

## Annahmen und Lesarten

1. Stunden sind ganze Zahlen.
2. § 154 Abs 1 Satz 2: Ein Durchrechnungszeitraum über einem Jahr ist nur mit dem Verbrauch in mehrwöchigen zusammenhängenden Zeiträumen zulässig. Die Zulassung kommt vom Kollektivvertrag, nach § 151 auch von einer Betriebsvereinbarung und nach § 154 Abs 2 von einer schriftlichen Vereinbarung. Ein übertragenes Zeitguthaben (Abs 1 letzter Satz) ist im Durchschnitt nicht abgezogen.
3. § 160 Abs 6 Satz 3: Die Anfechtungsfrist von zwei Wochen beginnt mit dem Zugang der Kündigung (das Gesetz nennt den Beginn nicht). Fällt der letzte Tag auf ein Wochenende oder einen Feiertag, endet die Frist am nächsten Werktag wie sonst im Zivilrecht (`Grundlagen.Fristende`); am Karfreitag ist das offen, ebenso eine Klage vor dem Zugang.
4. § 159 Abs 3 und § 160 Abs 6: Treffen ein Notfall und das Recht zur Ablehnung zusammen, sagt das Gesetz nicht, was vorgeht; das Ergebnis ist offen. Ebenso, wenn im Notfall Überstunden verlangt werden, die sonst nicht zugelassen sind: § 159 Abs 3 Satz 2 nennt die Höchstgrenzen des § 160 nicht.

## Nicht modelliert

* `@nicht-modelliert 20011524/p154/abs1/s1/satz3: Übertragung von Zeitguthaben; die Folge für Überstunden steht in `lag_ueberstundenNachUebertrag`.`
* `@nicht-modelliert 20011524/p155/abs2: Verteilung der Arbeitsspitzen durch Kollektivvertrag.`
* `@nicht-modelliert 20011524/p156/abs1: Begriffsbestimmung der Gleitzeit.`
* `@nicht-modelliert 20011524/p160/abs6/satz2: Das Benachteiligungsverbot hat keine eigene Rechtsfolge.`
* `@nicht-modelliert 20011524/p160/abs6/satz4: Verweis auf § 354 Abs 8 (der Anfechtungsgrund ist glaubhaft zu machen).`
* `@nicht-modelliert 20011524/p160/abs7: Bekräftigt die Höchstgrenzen ohne eigenen Tatbestand.`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 154 bis 160 LAG (Durchrechnung, Gleitzeit, Nebenarbeiten, Schichtarbeit, Überstundenpflicht) | `lag_durchrechnung_grenzen`, `lag_gleitzeit_grenzen`, `lag_ueberstunden_ablehnbar_grenzen`

namespace AustrianLawLean.LAG.ArbeitszeitModelle

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.LAG.Betriebsuebergang (abBis)
open AustrianLawLean.LAG.Arbeitszeit (stundenSumme)

/-- § 154 Abs 1: Höchste wöchentliche Normalarbeitszeit in einer Woche des Durchrechnungszeitraums: 50 Stunden bei bis zu acht Wochen, sonst 48.
    @key 20011524/p154/abs1/z1, 20011524/p154/abs1/z2 -/
def lag_durchrechnungSpitze (zeitraumWochen : Nat) : Nat := if zeitraumWochen ≤ 8 then 50 else 48

/-- § 154 Abs 1: Ist die Durchrechnung zulässig? Kollektivvertrag, Betriebsvereinbarung nach § 151 oder schriftliche Vereinbarung nach Abs 2 müssen sie zulassen (`zugelassen`); der Zeitraum darf ein Jahr (52 Wochen) nur mit Zeitausgleich in mehrwöchigen Blöcken übersteigen; die Wochen dürfen die Spitze nicht und im Durchschnitt 40 Stunden nicht übersteigen.
    @key 20011524/p154/abs1/satz1, 20011524/p154/abs1/s1/satz1, 20011524/p154/abs1/s1/satz2 -/
def lag_durchrechnungZulaessig (zugelassen blockAusgleich : Bool) (wochen : List Nat) : Bool :=
  zugelassen && !wochen.isEmpty && (decide (wochen.length ≤ 52) || blockAusgleich) &&
    wochen.all (fun h => decide (h ≤ lag_durchrechnungSpitze wochen.length)) &&
    decide (stundenSumme wochen ≤ 40 * wochen.length)

/-- § 154 Abs 2: Im Betrieb mit dauernd weniger als fünf Arbeitnehmern kann der Kollektivvertrag die Einteilung auch durch schriftliche Vereinbarung zulassen.
    @key 20011524/p154/abs2 -/
def lag_durchrechnungSchriftlichZulaessig (beschaeftigte : Nat) (kvErlaubt schriftlich : Bool) : Bool :=
  decide (beschaeftigte < 5) && kvErlaubt && schriftlich

/-- § 155 Abs 3: Die Verlängerung in Arbeitsspitzen gilt nicht neben der Durchrechnung nach § 154.
    @key 20011524/p155/abs3 -/
def lag_arbeitsspitzenAnwendbar (durchrechnung : Bool) : Bool := !durchrechnung

/-- § 156 Abs 2: Genügt die Form der Gleitzeitvereinbarung? Mit Betriebsrat nur die Betriebsvereinbarung, ohne ihn die Schrift.
    @key 20011524/p156/abs2 -/
def lag_gleitzeitForm (betriebsrat betriebsvereinbarung schriftlich : Bool) : Bool :=
  if betriebsrat then betriebsvereinbarung else schriftlich

/-- § 156 Abs 3: Enthält die Vereinbarung alle vier Angaben?
    @key 20011524/p156/abs3/satz1, 20011524/p156/abs3/z1, 20011524/p156/abs3/z2, 20011524/p156/abs3/z3, 20011524/p156/abs3/z4 -/
def lag_gleitzeitInhaltVollstaendig (periode rahmen uebertragsHoechstmass fiktiveNormalzeit : Bool) : Bool :=
  periode && rahmen && uebertragsHoechstmass && fiktiveNormalzeit

/-- § 156 Abs 4 Satz 1 und 2: Höchste tägliche Normalarbeitszeit bei Gleitzeit: zehn Stunden, zwölf nur wenn Zeitguthaben ganztägig und auch in Verbindung mit der Wochenruhe verbraucht werden können.
    @key 20011524/p156/abs4/satz1, 20011524/p156/abs4/satz2 -/
def lag_gleitzeitTagesGrenze (ganztagVerbrauch mitWochenruheMoeglich : Bool) : Nat :=
  if ganztagVerbrauch && mitWochenruheMoeglich then 12 else 10

/-- § 156 Abs 4 Satz 3: Darf die Wochenarbeitszeit im Durchschnitt über 40 Stunden liegen? Nur im Umfang der Übertragungsmöglichkeit (`uebertragStunden`).
    @key 20011524/p156/abs4/satz3 -/
def lag_gleitzeitDurchschnittEingehalten (wochen : List Nat) (uebertragStunden : Nat) : Bool :=
  decide (stundenSumme wochen ≤ 40 * wochen.length + uebertragStunden)

/-- § 156 Abs 5: Überstunden durch Anordnung über die Normalarbeitszeit nach § 153 hinaus (je Tag oder Woche).
    @key 20011524/p156/abs5 -/
def lag_angeordneteUeberstunden (angeordnet normal : Nat) : Nat := angeordnet - normal

/-- § 157 Abs 1: Bis zu welchem Ausmaß muss eine neben anderem mit Viehpflege, Melken oder Haushalt beschäftigte Person über die Normalzeit hinaus arbeiten? Sechs Stunden.
    @key 20011524/p157/abs1/satz1 -/
def lag_nebenarbeitPflichtStunden (geleistet : Nat) : Nat := min geleistet 6

/-- § 157 Abs 1 Satz 3: Der darüber hinausgehende Teil ist Überstunde nach § 159.
    @key 20011524/p157/abs1/satz3 -/
def lag_nebenarbeitUeberstunden (geleistet : Nat) : Nat := geleistet - 6

/-- § 157 Abs 1 Satz 2, Abs 2: Wird Freizeit im selben Monat gewährt, ist abgegolten; sonst gebührt die Vergütung (Höhe durch Kollektivvertrag).
    @key 20011524/p157/abs1/satz2, 20011524/p157/abs2 -/
def lag_nebenarbeitVerguetungGebuehrt (stunden : Nat) (freizeitGewaehrt : Bool) : Bool :=
  decide (0 < lag_nebenarbeitPflichtStunden stunden) && !freizeitGewaehrt

/-- § 158 Abs 1: Schichtarbeit: Schichtplan und im Durchschnitt des Turnus oder Durchrechnungszeitraums höchstens 40 Stunden.
    @key 20011524/p158/abs1/satz1, 20011524/p158/abs1/satz2, 20011524/p158/abs1/z1, 20011524/p158/abs1/z2, 20011524/p158/abs1/s1 -/
def lag_schichtZulaessig (schichtplan : Bool) (turnus : List Nat) : Bool :=
  schichtplan && decide (stundenSumme turnus ≤ 40 * turnus.length)

/-- § 158 Abs 2: Tägliche Normalarbeitszeit bei Schichtarbeit: bis zu zwölf Stunden im Betrieb nach § 4 Abs 4 (etwa Ein- und Verkaufsgenossenschaften), wenn der Kollektivvertrag es zulässt. Sonst sagt der Absatz nichts (`none`); es gelten die allgemeinen Grenzen (`LAG.Arbeitszeit.tagesGrenze`).
    @key 20011524/p158/abs2 -/
def lag_schichtTagesGrenze (betriebNachParagraf4Abs4 kvErlaubt : Bool) : Option Nat :=
  if betriebNachParagraf4Abs4 && kvErlaubt then some 12 else none

/-- § 159 Abs 2: Wie viele Stunden eines Zeitguthabens am Ende der Gleitzeitperiode oder des Durchrechnungszeitraums zählen als Überstunden? Der übertragbare Teil nicht.
    @key 20011524/p159/abs2 -/
def lag_ueberstundenNachUebertrag (guthaben uebertragbar : Nat) : Nat := guthaben - uebertragbar

/-- § 159 Abs 3, § 160 Abs 6: Muss Überstundenarbeit geleistet werden? In außergewöhnlichen Fällen (Wetter, Vieh, Verderben, Wald; `notfall`) ja, wenn sie zugelassen ist (etwa innerhalb der Höchstgrenzen des § 160) und nicht abgelehnt werden darf; sonst ist das im Notfall offen (Annahme 4). Ohne Notfall nein, wenn sie nicht zugelassen ist, berücksichtigungswürdige Interessen entgegenstehen oder sie nach § 160 Abs 6 abgelehnt werden darf (`ablehnbar`). In den übrigen Fällen ist sie nur erlaubt; ob sie geschuldet ist, sagt der Arbeitsvertrag (`offen`).
    @key 20011524/p159/abs3/satz1, 20011524/p159/abs3/satz2 -/
def lag_ueberstundenPflicht (zugelassen interessenEntgegen notfall ablehnbar : Bool) : Wertung :=
  if notfall then (if ablehnbar || !zugelassen then .offen else .ja)
  else if !zugelassen || interessenEntgegen || ablehnbar then .nein
  else .offen

/-- § 160 Abs 4: Höchstgrenzen bei Arbeitsbereitschaft (12 und 60 Stunden) und bei Schicht nach § 158 Abs 2 (12 Stunden täglich; die Woche nennt der Absatz nicht).
    @key 20011524/p160/abs4 -/
def lag_besondereHoechst (arbeitsbereitschaft schichtNach1582 : Bool) : Option (Nat × Option Nat) :=
  if arbeitsbereitschaft then some (12, some 60) else if schichtNach1582 then some (12, none) else none

/-- § 160 Abs 5: Für Personen nach § 168 Abs 5 Z 3, Abs 6 und 7 gelten 12 und 60 Stunden; der Vier-Monats-Durchschnitt nach Abs 3 gilt nicht.
    @key 20011524/p160/abs5 -/
def lag_leitendeHoechstgrenzeVerletzt (tag woche : Nat) : Bool := decide (12 < tag) || decide (60 < woche)

/-- § 160 Abs 6: Dürfen die Überstunden ohne Gründe abgelehnt werden? Während der Arbeitsspitzen, wenn sie mehr als elf Stunden täglich oder mehr als 52 wöchentlich ergäben.
    @key 20011524/p160/abs6/satz1 -/
def lag_ueberstundenAblehnbar (arbeitsspitze : Bool) (tag woche : Nat) : Bool :=
  arbeitsspitze && (decide (11 < tag) || decide (52 < woche))

/-- § 160 Abs 6 Satz 3: Letzter Tag für die Anfechtung einer Kündigung wegen Ablehnung (zwei Wochen ab Zugang).
    @key 20011524/p160/abs6/satz3 -/
def lag_ablehnungAnfechtungBis (zugang : Datum) : Datum := zugang.plusTage 14

/-- § 160 Abs 6 Satz 3: Ist die Anfechtungsklage rechtzeitig? Vor dem Zugang offen; ein freier letzter Tag verschiebt das Ende (Annahme 3). -/
def lag_ablehnungAnfechtungRechtzeitig (zugang klage : Datum) : Wertung :=
  abBis zugang (lag_ablehnungAnfechtungBis zugang) klage

/-- **Grenzfälle Durchrechnung:** 50 Stunden nur bis acht Wochen; 49 Stunden in neun Wochen sind zu viel; der Durchschnitt darf 40 nicht übersteigen; ohne Zulassung nie. -/
theorem lag_durchrechnung_grenzen :
    lag_durchrechnungZulaessig true false [50, 30, 50, 30, 50, 30, 50, 30] = true ∧
      lag_durchrechnungZulaessig true false [50, 30, 50, 30, 50, 30, 50, 30, 40] = false ∧
      lag_durchrechnungZulaessig true false [48, 32, 48, 32, 48, 32, 48, 32, 40] = true ∧
      lag_durchrechnungZulaessig true false [41, 40] = false ∧ lag_durchrechnungZulaessig false true [40] = false ∧ lag_durchrechnungZulaessig true false [] = false ∧
      lag_durchrechnungZulaessig true false (List.replicate 53 40) = false ∧
      lag_durchrechnungZulaessig true true (List.replicate 53 40) = true ∧
      lag_durchrechnungSpitze 8 = 50 ∧ lag_durchrechnungSpitze 9 = 48 := by decide +kernel

/-- **Gleitzeit:** zwölf Stunden nur mit beiden Voraussetzungen; der Durchschnitt darf nur um den Übertrag abweichen. -/
theorem lag_gleitzeit_grenzen :
    lag_gleitzeitTagesGrenze true true = 12 ∧ lag_gleitzeitTagesGrenze true false = 10 ∧
      lag_gleitzeitTagesGrenze false true = 10 ∧ lag_gleitzeitDurchschnittEingehalten [44, 44] 8 = true ∧
      lag_gleitzeitDurchschnittEingehalten [44, 45] 8 = false ∧ lag_gleitzeitForm true false true = false ∧
      lag_gleitzeitForm false false true = true ∧ lag_gleitzeitForm true true false = true ∧
      lag_gleitzeitInhaltVollstaendig true true true false = false ∧
      lag_gleitzeitInhaltVollstaendig true true true true = true ∧ lag_angeordneteUeberstunden 11 9 = 2 := by decide

/-- **Ablehnungsrecht und Nebenarbeit:** Erst mehr als 11 oder 52 Stunden geben das Recht, und nur in der Spitze. Sechs Stunden Nebenarbeit sind Pflicht, die siebte ist Überstunde. -/
theorem lag_ueberstunden_ablehnbar_grenzen :
    lag_ueberstundenAblehnbar true 11 52 = false ∧ lag_ueberstundenAblehnbar true 12 40 = true ∧
      lag_ueberstundenAblehnbar true 10 53 = true ∧ lag_ueberstundenAblehnbar false 12 60 = false ∧
      lag_nebenarbeitPflichtStunden 7 = 6 ∧ lag_nebenarbeitUeberstunden 7 = 1 ∧ lag_nebenarbeitUeberstunden 6 = 0 ∧
      lag_nebenarbeitVerguetungGebuehrt 2 false = true ∧ lag_nebenarbeitVerguetungGebuehrt 2 true = false ∧
      lag_nebenarbeitVerguetungGebuehrt 0 false = false ∧
      lag_ablehnungAnfechtungBis ⟨2027, 1, 20⟩ = ⟨2027, 2, 3⟩ := by decide +kernel

/-- **Überstundenpflicht:** nur der Notfall verpflichtet von Gesetzes wegen; die Zulässigkeit allein tut es nicht. -/
theorem lag_ueberstundenpflicht_faelle :
    lag_ueberstundenPflicht true true false false = .nein ∧ lag_ueberstundenPflicht true true true false = .ja ∧ lag_ueberstundenPflicht false false true false = .offen ∧
      lag_ueberstundenPflicht true false false false = .offen ∧ lag_ueberstundenPflicht false false false false = .nein ∧
      lag_ueberstundenPflicht true false false true = .nein ∧ lag_ueberstundenPflicht true true true true = .offen := by decide

/-- **Anfechtung nach Ablehnung:** Zugang am Mittwoch, 20. Jänner 2027: am Tag davor offen, am 3. Februar rechtzeitig, am 4. verspätet. Zugang am Samstag, 6. Februar: Der letzte Tag ist ein Samstag, also genügt der Montag danach. Ist der letzte Tag der Karfreitag (Zugang am 12. März 2027), ist der nächste Werktag offen. -/
theorem lag_ablehnung_anfechtung_grenzen :
    lag_ablehnungAnfechtungRechtzeitig ⟨2027, 1, 20⟩ ⟨2027, 1, 19⟩ = .offen ∧
      lag_ablehnungAnfechtungRechtzeitig ⟨2027, 1, 20⟩ ⟨2027, 1, 20⟩ = .ja ∧
      lag_ablehnungAnfechtungRechtzeitig ⟨2027, 1, 20⟩ ⟨2027, 2, 3⟩ = .ja ∧
      lag_ablehnungAnfechtungRechtzeitig ⟨2027, 1, 20⟩ ⟨2027, 2, 4⟩ = .nein ∧
      lag_ablehnungAnfechtungRechtzeitig ⟨2027, 2, 6⟩ ⟨2027, 2, 20⟩ = .ja ∧
      lag_ablehnungAnfechtungRechtzeitig ⟨2027, 2, 6⟩ ⟨2027, 2, 22⟩ = .ja ∧
      lag_ablehnungAnfechtungRechtzeitig ⟨2027, 3, 12⟩ ⟨2027, 3, 30⟩ = .offen ∧
      lag_ablehnungAnfechtungRechtzeitig ⟨2027, 2, 6⟩ ⟨2027, 2, 23⟩ = .nein := by decide +kernel

/-- **Schicht und Sondergrenzen:** zwölf Stunden nur mit Kollektivvertrag und nur im Betrieb nach § 4 Abs 4. -/
theorem lag_schicht_grenzen :
    lag_schichtZulaessig true [48, 32] = true ∧ lag_schichtZulaessig true [48, 33] = false ∧
      lag_schichtZulaessig false [40] = false ∧ lag_schichtTagesGrenze true true = some 12 ∧
      lag_schichtTagesGrenze true false = none ∧ lag_besondereHoechst true false = some (12, some 60) ∧
      lag_besondereHoechst false true = some (12, none) ∧ lag_besondereHoechst false false = none ∧
      lag_leitendeHoechstgrenzeVerletzt 12 60 = false ∧ lag_leitendeHoechstgrenzeVerletzt 13 40 = true ∧
      lag_leitendeHoechstgrenzeVerletzt 10 61 = true ∧ lag_ueberstundenNachUebertrag 10 10 = 0 ∧
      lag_arbeitsspitzenAnwendbar true = false ∧ lag_durchrechnungSchriftlichZulaessig 4 true true = true ∧
      lag_durchrechnungSchriftlichZulaessig 5 true true = false := by decide

/-- Ohne Blockausgleich höchstens 52 Wochen; eine Stunde Nebenarbeit zählt. -/
theorem lag_modelle_grenzen :
    lag_durchrechnungZulaessig true false (List.replicate 52 40) = true ∧
      lag_durchrechnungZulaessig true false (List.replicate 53 40) = false ∧
      lag_nebenarbeitVerguetungGebuehrt 1 false = true ∧ lag_nebenarbeitVerguetungGebuehrt 0 false = false := by
  decide +kernel

end AustrianLawLean.LAG.ArbeitszeitModelle
