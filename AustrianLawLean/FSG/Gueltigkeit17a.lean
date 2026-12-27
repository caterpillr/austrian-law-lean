import AustrianLawLean.FSG.Duplikat15

/-!
# Wie lange gelten Führerschein und Lenkberechtigung? (§ 17a FSG)

Der Führerschein für AM, A1, A2, A, B und BE gilt 15 Jahre; die Berechtigung dahinter läuft mit ihm nicht ab. Bei C und D läuft nach fünf Jahren die Berechtigung selbst ab.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0: § 17a (`NOR40277407`) FSG, Gesetzesnummer `10012723`. Die 15 Jahre werden ab dem 1. Oktober 2015 gerechnet (ältester gelesener Stand
`NOR40172246`), die Fristen für C und D ebenso; vor dem 1. September 2026 galt für C und D ab dem vollendeten 60. Lebensjahr eine zweijährige Befristung (Vorfassung `NOR40277344`, § 43 Abs 36 FSG).

§ 17a Abs 1 FSG (Satz 2 und 3): „Sofern diese Lenkberechtigungen keinen sonstigen auf Abs. 2 oder § 8 Abs. 3 beruhenden Fristen unterliegen, erlischt durch den Ablauf dieser Frist die Berechtigung zum Lenken von
Kraftfahrzeugen nicht. Das Lenken von Kraftfahrzeugen nach Ablauf der Gültigkeit des Führerscheines stellt keine Übertretung nach § 1 Abs. 3 dar.“

§ 17a Abs 2 FSG (Satz 1): „Die Lenkberechtigung für die Klassen C(C1), CE(C1E), D(D1) und DE(D1E) darf nur für fünf Jahre erteilt werden.“

§ 17a Abs 3 FSG (Satz 1 und 2): „Die in Abs. 1 und 2 genannten Fristen sind vom Zeitpunkt der behördlichen Entscheidung der Verlängerung des Führerscheines oder der Lenkberechtigung zu berechnen. Im Fall der Ausdehnung
der Klasse B auf eine der in Abs. 2 genannten Klassen sind stets auch die Fristen der in Abs. 1 genannten Lenkberechtigungsklassen ausgehend vom Erteilungsdatum der neu erteilten Klassen neu zu berechnen.“

§ 41a Abs 2 FSG (Satz 1): „Führerscheine, die vor dem 19. Jänner 2013 ausgestellt wurden, sind, sofern nicht eine Umschreibung aufgrund anderer Bestimmungen dieses Bundesgesetzes erforderlich ist, spätestens bis zum
19. Jänner 2033 in Führerscheine, die der Anlage 1 der Führerscheingesetz-Durchführungsverordnung BGBl. II Nr. 320/1997 in der geltenden Fassung entsprechen, umzuschreiben.“ (`NOR40185002`)

§ 41 Abs 16 FSG (Satz 1, `NOR40277419`): „Lenkberechtigungen für die Klassen C(C1), CE(C1E), D(D1) und DE(D1E), die gemäß § 17a Abs. 2 vor dem 1. September 2026 auf eine Dauer von weniger als fünf Jahre erteilt wurden,
enden zum vorgesehenen Zeitpunkt.“

## Rechtsprechung

Abgefragt am 27. 12. 2026: VwGH zur Norm „FSG 1997 §17a“ (1 Rechtssatz, gelesen); OGH „FSG §17a“ (0 Treffer).

* VwGH 9. 11. 2016, Ra 2016/11/0117 (ECLI:AT:VWGH:2016:RA2016110117.L02): Nach Ablauf einer Entziehung, die das Ausmaß des § 28 Abs 1 Z 1 nicht erreicht, lebt die Berechtigung wieder auf; ein befristeter Führerschein
  nach § 17a Abs 1 kommt bei der Ausfolgung nicht in Betracht.

## Befunde

**Befund:** Ein abgelaufener B-Führerschein nach 15 Jahren ändert an der Berechtigung nichts; das Lenken ist keine Übertretung nach § 1 Abs 3 (`fsg_abgelaufen_darf_b`).

**Befund:** Bei C und D endet die Berechtigung selbst nach fünf Jahren ab der Entscheidung; ob dann noch nach § 8 Abs 5 weitergefahren werden darf, ist offen (`FSG/Gesundheit8`).

## Annahmen

* Die Frist ist die 15-Jahres-Rechnung aus `FSG/Duplikat15`, fünf Jahre gleich gerechnet.
* **Lesart:** Die Altersgrenze 60 der Vorfassung wird am Tag der Entscheidung geprüft.

## Nicht modelliert

* @nicht-modelliert 10012723/p17a/abs2/satz2: Jede Verlängerung von C und D braucht ein ärztliches Gutachten; die Gutachtensregeln stehen in `FSG/Gesundheit8`.
* @nicht-modelliert 10012723/p17a/abs2/satz3: unbedingte Gebührenbefreiung.
* @nicht-modelliert 10012723/p17a/abs2/satz4: Kostenersatz für die Ausstellung.
* @nicht-modelliert 10012723/p17a/abs2/satz5: Kostenersatz bei Eintragung der Weiterbildung nach GütbefG, GelverkG und KflG.
* @nicht-modelliert 10012723/p17a/abs2/satz6: Verordnungsermächtigung zur Höhe.
* Ob der Führerschein nach den 15 Jahren im Ausland anerkannt wird und was § 14 (Mitführen) verlangt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 17a FSG (15 Jahre Führerschein, fünf Jahre C und D, Ausdehnung, Umtausch bis 2033) | `fsg_abgelaufen_darf_b`, `fsg_cd_fuenf_jahre`, `fsg_umtausch_2033`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Gueltigkeit17a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 17a Abs 1 Satz 1 und Abs 3 Satz 1: Bis wann gilt der Führerschein für AM, A1, A2, A, B oder BE, ab der behördlichen Entscheidung gerechnet? Vor dem 1. Oktober 2015 keine Antwort.

* @key 10012723/p17a/abs1/satz1
* @key 10012723/p17a/abs3/satz1 -/
def fuehrerscheinEnde (entscheidung : Datum) : Option Datum :=
  if Datum.lt entscheidung ⟨2015, 10, 1⟩ then none else some (Duplikat15.endeNach15Jahren entscheidung)

/-- § 17a Abs 3 Satz 2 und 3: Wird B auf C oder D ausgedehnt, oder C oder D verlängert oder wiedererteilt, zählen die 15 Jahre ab dem neuen Erteilungsdatum.

* @key 10012723/p17a/abs3/satz2
* @key 10012723/p17a/abs3/satz3 -/
def endeNachNeuerKlasse (bisher : Datum) (neueKlasseCD : Option Datum) : Option Datum :=
  fuehrerscheinEnde (neueKlasseCD.getD bisher)

/-- § 17a Abs 2 Satz 1: Bis wann läuft die Berechtigung für C oder D, ab der Entscheidung? Ab dem 1. September 2026 fünf Jahre; davor ab dem vollendeten 60. Lebensjahr zwei.

* @key 10012723/p17a/abs2/satz1 -/
def berechtigungEndeCD (geburt entscheidung : Datum) : Option Datum :=
  if Datum.lt entscheidung ⟨2015, 10, 1⟩ then none
  else if Datum.lt entscheidung ⟨2026, 9, 1⟩ && Datum.vollendetAmAnfang geburt entscheidung 60 then some (entscheidung.plusJahre 2)
  else some (entscheidung.plusJahre 5)

/-- Was beim Lenken nach dem Ablauf gilt. -/
inductive Lage where
  /-- Die Berechtigung besteht, keine Übertretung nach § 1 Abs 3. -/
  | berechtigt
  /-- § 8 Abs 5 und die übrigen Regeln sind zu prüfen. -/
  | nichtGeklaert
  deriving DecidableEq, Repr

/-- § 17a Abs 1 Satz 2 und 3: Darf man nach den 15 Jahren des Führerscheins noch lenken? Für AM, A1, A2, A, B und BE ja, solange keine andere Befristung nach Abs 2 oder § 8 Abs 3 abgelaufen ist. Entziehung, Lenkverbot und
    vorläufige Abnahme des Führerscheins sind nicht geprüft; `berechtigt` sagt nur, dass der Ablauf des Führerscheins nicht schadet.

* @key 10012723/p17a/abs1/satz2
* @key 10012723/p17a/abs1/satz3 -/
def lenkenNachFuehrerscheinAblauf (andereBefristungAbgelaufen : Bool) : Lage :=
  if andereBefristungAbgelaufen then .nichtGeklaert else .berechtigt

/-- § 41a Abs 2: Bis wann ist ein vor dem 19. Jänner 2013 ausgestellter Führerschein umzuschreiben? `none`: Er wurde ab dem 19. Jänner 2013 ausgestellt, der Absatz gilt nicht. -/
def umtauschBis (ausgestellt : Datum) : Option Datum := if Datum.lt ausgestellt ⟨2013, 1, 19⟩ then some ⟨2033, 1, 19⟩ else none

/-- Auch nach 15 Jahren darf der B-Besitzer fahren; eine andere abgelaufene Befristung bleibt zu prüfen. Ende: 15 Jahre ab Entscheidung, vor dem 1. Oktober 2015 keine Antwort. -/
theorem fsg_abgelaufen_darf_b :
    lenkenNachFuehrerscheinAblauf false = .berechtigt ∧ lenkenNachFuehrerscheinAblauf true = .nichtGeklaert ∧
    fuehrerscheinEnde ⟨2026, 3, 1⟩ = some ⟨2041, 3, 1⟩ ∧ fuehrerscheinEnde ⟨2028, 2, 29⟩ = some ⟨2043, 2, 28⟩ ∧ fuehrerscheinEnde ⟨2015, 9, 30⟩ = none ∧ fuehrerscheinEnde ⟨2015, 10, 1⟩ = some ⟨2030, 10, 1⟩ ∧
    endeNachNeuerKlasse ⟨2026, 3, 1⟩ (some ⟨2030, 6, 1⟩) = some ⟨2045, 6, 1⟩ ∧ endeNachNeuerKlasse ⟨2026, 3, 1⟩ none = some ⟨2041, 3, 1⟩ := by
  decide +kernel

/-- C und D: fünf Jahre; vor dem 1. September 2026 ab 60 nur zwei. -/
theorem fsg_cd_fuenf_jahre :
    berechtigungEndeCD ⟨1980, 1, 1⟩ ⟨2026, 9, 1⟩ = some ⟨2031, 9, 1⟩ ∧
    berechtigungEndeCD ⟨1960, 1, 1⟩ ⟨2026, 9, 1⟩ = some ⟨2031, 9, 1⟩ ∧
    berechtigungEndeCD ⟨1966, 8, 31⟩ ⟨2026, 8, 31⟩ = some ⟨2028, 8, 31⟩ ∧
    berechtigungEndeCD ⟨1966, 9, 1⟩ ⟨2026, 8, 31⟩ = some ⟨2031, 8, 31⟩ ∧
    berechtigungEndeCD ⟨1980, 1, 1⟩ ⟨2015, 9, 30⟩ = none ∧ berechtigungEndeCD ⟨1980, 1, 1⟩ ⟨2015, 10, 1⟩ = some ⟨2020, 10, 1⟩ := by
  decide +kernel

/-- Umtausch bis 19. Jänner 2033 nur für Führerscheine vor dem 19. Jänner 2013. -/
theorem fsg_umtausch_2033 : umtauschBis ⟨2013, 1, 18⟩ = some ⟨2033, 1, 19⟩ ∧ umtauschBis ⟨2013, 1, 19⟩ = none := by decide

end AustrianLawLean.FSG.Gueltigkeit17a
