import AustrianLawLean.AngG.Arbeitsvertrag

/-!
# Normalarbeitszeit, Überstunden, Höchstgrenzen (§§ 3, 6, 9, 10 AZG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Arbeitszeitgesetz (AZG, Gesetzesnummer `10008238`) § 3 (`NOR12095918`), § 6
(`NOR40090336`), § 9 (`NOR40206201`), § 10 (`NOR40206202`), CC BY 4.0.

Zitate:
* **§ 3 Abs 1 AZG:** „Die tägliche Normalarbeitszeit darf acht Stunden, die wöchentliche
  Normalarbeitszeit vierzig Stunden nicht überschreiten, soweit im folgenden nicht anderes bestimmt
  wird.“
* **§ 6 Abs 1 AZG:** „Überstundenarbeit liegt vor, wenn entweder 1. die Grenzen der nach den §§ 3 bis 5a
  zulässigen wöchentlichen Normalarbeitszeit überschritten werden oder 2. die tägliche Normalarbeitszeit
  überschritten wird, die sich auf Grund der Verteilung dieser wöchentlichen Normalarbeitszeit gemäß den
  §§ 3 bis 5a und 18 Abs. 2 ergibt.“
* **§ 9 Abs 1 AZG:** „Die Tagesarbeitszeit darf zwölf Stunden und die Wochenarbeitszeit 60 Stunden nicht
  überschreiten, sofern die Abs. 2 bis 4 nicht anderes bestimmen.“
* **§ 9 Abs 4 AZG:** „Ist nach den Bestimmungen dieses Bundesgesetzes eine Wochenarbeitszeit von mehr als
  48 Stunden zulässig, darf die durchschnittliche Wochenarbeitszeit innerhalb eines
  Durchrechnungszeitraumes von 17 Wochen 48 Stunden nicht überschreiten. Der Kollektivvertrag kann eine
  Verlängerung des Durchrechnungszeitraumes bis auf 26 Wochen zulassen. Der Kollektivvertrag kann eine
  Verlängerung des Durchrechnungszeitraumes bis auf 52 Wochen bei Vorliegen von technischen oder
  arbeitsorganisatorischen Gründen zulassen.“
* **§ 10 Abs 1 AZG:** „Für Überstunden gebührt 1. ein Zuschlag von 50% oder 2. eine Abgeltung durch
  Zeitausgleich. Der Überstundenzuschlag ist bei der Bemessung des Zeitausgleiches zu berücksichtigen oder
  gesondert auszuzahlen.“
* **§ 10 Abs 2 AZG:** „Der Kollektivvertrag kann festlegen, ob mangels einer abweichenden Vereinbarung eine
  Abgeltung in Geld oder durch Zeitausgleich zu erfolgen hat. Trifft der Kollektivvertrag keine Regelung
  oder kommt kein Kollektivvertrag zur Anwendung, kann die Betriebsvereinbarung diese Regelung treffen.
  Besteht keine Regelung, gebührt mangels einer abweichenden Vereinbarung eine Abgeltung in Geld.“
* **§ 10 Abs 3 Satz 1 AZG:** „Der Berechnung des Zuschlages ist der auf die einzelne Arbeitsstunde
  entfallende Normallohn zugrunde zu legen.“
* **§ 10 Abs 4 AZG:** „Abweichend von Abs. 1 und 2 können Arbeitnehmerinnen und Arbeitnehmer für
  Überstunden, durch die die Tagesarbeitszeit von zehn Stunden oder die Wochenarbeitszeit von 50 Stunden
  überschritten wird, bestimmen, ob die Abgeltung in Geld nach Abs. 1 Z 1 oder durch Zeitausgleich nach
  Abs. 1 Z 2 erfolgt. Dieses Wahlrecht ist möglichst frühzeitig, spätestens jedoch am Ende des jeweiligen
  Abrechnungszeitraumes auszuüben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: OGH zu § 10 AZG (114 Treffer am 4. 12. 2026).
* **OGH RS0051431** (`ECLI:AT:OGH0002:1973:RS0051431`): »Ein Anspruch auf Überstundenbezahlung ist gegeben
  1.) wenn diese ausdrücklich oder schlüssig angeordnet wurden oder 2.) wenn der Dienstgeber
  Arbeitsleistungen entgegennahm, die auch bei richtiger Einteilung der Arbeit nicht in der normalen
  Arbeitszeit erledigt werden konnten.« (Umgesetzt als `anspruchAufUeberstundenentgelt`.)
* **OGH RS0052428** (`ECLI:AT:OGH0002:1988:RS0052428`): »Zeitausgleich für Leistung von Überstunden oder
  Feiertagsarbeit bedarf einer Vereinbarung zwischen Arbeitgeber und Arbeitnehmer. Es ist bei Ausgleich
  mit Normalarbeitszeit nicht im Verhältnis 1 : 1 zu gewähren, sondern es sind die gesetzlichen oder
  kollektivvertraglichen Zuschläge entsprechend zu berücksichtigen.« (Umgesetzt als `zeitausgleichMinuten`.)
* **OGH RS0051642** (`ECLI:AT:OGH0002:1983:RS0051642`): Wurde das Wahlrecht zwischen Überstundenvergütung
  und Zeitausgleich ausgeübt, sind die Arbeitnehmer an die einmal getroffene Wahl gebunden (nicht modelliert).

## Befunde

* **Überstunden sind das Größere aus Tages- und Wochenüberschreitung
  (`ueberstunden_ist_maximum`):** Nach § 6 Abs 1 liegt Überstundenarbeit vor, wenn die Wochengrenze oder
  die tägliche Normalarbeitszeit überschritten wird; im Modell zählen so viele Stunden als Überstunden,
  wie der größere der beiden Werte angibt, nicht deren Summe (so zählt keine Stunde doppelt).
* **Das Wahlrecht erfasst nur die Stunden über der Schwelle (`wahlrecht_nur_oberhalb`,
  `wahlrecht_hoechstens_arbeitszeit`):** Bis zu zehn Stunden am Tag und 50 Stunden in der Woche gibt es kein
  Wahlrecht; darüber erfasst es genau die Stunden, die die Schwelle überschreiten (chronologisch gezählt).
  Für einen einzelnen Tag fällt das mit `AngG.Arbeitsvertrag.hatUeberstundenWahlrecht10Abs4` zusammen
  (`wahlrecht_wie_angg_ein_tag`).
* **Zeitausgleich ist länger als die Überstunde (`zeitausgleich_laenger_als_ueberstunde`):** Für `h`
  Überstunden sind 90 Minuten je Stunde auszugleichen (Normalarbeitszeit mit dem Zuschlag von 50 Prozent),
  nicht 60.
* **Reihenfolge der Regeln (`abgeltung_vereinbarung_vor_kv_vor_bv`):** Abweichende Vereinbarung geht vor
  Kollektivvertrag, dieser vor Betriebsvereinbarung, ohne Regelung gilt Geld; ab der Wahlschwelle bestimmt
  der Arbeitnehmer.
* **Durchrechnung versteckt nichts über 48 Stunden (`wochen_bis_48_genuegen`):** Wer in jeder Woche
  höchstens 48 Stunden arbeitet, hält den Durchschnitt in jedem Durchrechnungszeitraum ein; ein längerer
  Zeitraum (26 oder 52 Wochen) kann aber Spitzen von 60 Stunden ausgleichen
  (`durchrechnung_beispiele`).
* **Höchstgrenzen (`hoechstgrenzen_beispiele`):** 12 Stunden am Tag und 60 in der Woche sind die
  Obergrenzen, auch bei anderer Verteilung der Normalarbeitszeit.

**Annahmen:** Arbeitszeit in ganzen Stunden; die Woche hat die Tage Montag bis Sonntag in dieser
Reihenfolge. Die vereinbarte tägliche und wöchentliche Normalarbeitszeit (`tn`, `wn`) kommt aus dem
Vertrag; ob sie im Grundfall des § 3 Abs 1 zulässig ist, prüft `normalarbeitszeitImGrundfall`, die anderen Verteilungen der §§ 4 bis
5a prüft `Normalarbeitszeit4.hoechstNormal`. Zuschläge und Normallohn in ganzen Cent.
Ausnahmen von der Höchstgrenze (§ 9 Abs 2, 3, 5), Gleitzeit und Durchrechnung der Normalarbeitszeit sind
nicht eingearbeitet.

## Nicht modelliert

* Die andere Verteilung der Normalarbeitszeit (§§ 4 bis 5a), Gleitzeit (§ 4b), Arbeitsbereitschaft (§ 5),
  Dekadenarbeit (§ 4c), Überstundengrenzen nach § 7 (Höchstzahl im Jahr), die Zumutbarkeit nach § 6 Abs 2
  („berücksichtigungswürdige Interessen“) und Sonderbranchen (§§ 13b, 18, 19a).
* @nicht-modelliert p3/abs2/satz1: Lohnausgleich bei der Verkürzung der Normalarbeitszeit, Regelung von 1970.
* @nicht-modelliert p3/abs2/satz2: Erhöhung eines nach Stunden bemessenen Entgelts beim Lohnausgleich von 1970.
* @nicht-modelliert p3/abs2/satz3: Berichtigung von Akkord-, Stück-, Geding- und Leistungslöhnen beim Lohnausgleich von 1970.
* @nicht-modelliert p3/abs2/satz4: Abweichende Berechnung des Lohnausgleichs durch Kollektivvertrag.
* Der Lohnausgleich nach § 3 Abs 2, die Berechnung des Normallohns bei Akkord (§ 10 Abs 3 Satz 2), die
  Verfallsfristen für Überstundenentgelt (RS0034408) und die Ausübung des Wahlrechts nach Abs 4 Satz 2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 6, 9, 10 AZG, OGH RS0051431, RS0052428 | `ueberstunden_ist_maximum`, `wahlrecht_nur_oberhalb`, `wahlrecht_wie_angg_ein_tag`, `wochen_bis_48_genuegen`, `zeitausgleich_laenger_als_ueberstunde`

namespace AustrianLawLean.AZG.Arbeitszeit

open AngG.Arbeitsvertrag

/-- Eine Arbeitswoche: Arbeitsstunden je Tag, Montag bis Sonntag. -/
abbrev Woche := List Nat

/-- Summe einer Liste natürlicher Zahlen. -/
def summe : List Nat → Nat
  | [] => 0
  | x :: xs => x + summe xs

/-- § 3 Abs 1: Hält die vereinbarte Normalarbeitszeit den Grundfall ein? Wöchentlich höchstens 40 Stunden; täglich
    höchstens 8 Stunden, soweit nicht eine andere Verteilung zulässig ist (`andereVerteilung`, §§ 4 ff). `false` heißt nur: nicht
    nach dem Grundfall. Die §§ 4 bis 5a lassen mehr zu, etwa 44 oder 50 Stunden in einzelnen Wochen
    (`Normalarbeitszeit4.hoechstNormal`).
    @key p3/abs1 -/
def normalarbeitszeitImGrundfall (tn wn : Nat) (andereVerteilung : Bool) : Bool :=
  decide (wn ≤ 40) && (andereVerteilung || decide (tn ≤ 8))

/-- Stunden über der täglichen Normalarbeitszeit `tn`, über die Woche summiert (§ 6 Abs 1 Z 2). -/
def tagesUeberstunden (tn : Nat) : Woche → Nat
  | [] => 0
  | h :: t => (h - tn) + tagesUeberstunden tn t

/-- § 6 Abs 1: Überstunden einer Woche bei vereinbarter täglicher Normalarbeitszeit `tn` und wöchentlicher
    Normalarbeitszeit `wn`: das Größere aus den Stunden über der Tagesnormalarbeitszeit (Z 2) und den Stunden
    über der Wochengrenze (Z 1), damit keine Stunde doppelt zählt.
    @key p6/abs1/satz1
    @key p6/abs1/z1
    @key p6/abs1/z2 -/
def ueberstunden (tn wn : Nat) (w : Woche) : Nat :=
  max (tagesUeberstunden tn w) (summe w - wn)

/-- Überstundenzuschlag nach § 10 Abs 1 Z 1 und Abs 3 in Cent: 50 Prozent des Normallohns
    (`stundenlohnCent`) für `stunden` Überstunden.
    @key p10/abs1/satz1
    @key p10/abs1/z1
    @key p10/abs3/satz1 -/
def zuschlagCent (stundenlohnCent stunden : Nat) : Nat := stundenlohnCent * stunden * 50 / 100

/-- § 10 Abs 1 Z 2 mit RS0052428: Der Zeitausgleich für `stunden` Überstunden beträgt Normalarbeitszeit
    mit dem Zuschlag von 50 Prozent, also 90 Minuten je Überstunde.
    @key p10/abs1/z2/satz1 -/
def zeitausgleichMinuten (stunden : Nat) : Nat := stunden * 90

/-- § 10 Abs 1 Z 2 Satz 2: Der Zuschlag ist beim Zeitausgleich zu berücksichtigen oder gesondert auszuzahlen. Ergebnis: Minuten
    Zeitausgleich und gesondert zu zahlender Zuschlag in Cent. `gesondert`: Der Zuschlag wird ausbezahlt, dann eine Stunde je
    Überstunde.
    @key p10/abs1/z2/satz2 -/
def zeitausgleich (gesondert : Bool) (stundenlohnCent stunden : Nat) : Nat × Nat :=
  if gesondert then (stunden * 60, zuschlagCent stundenlohnCent stunden) else (zeitausgleichMinuten stunden, 0)

/-- Wie Überstunden abgegolten werden (§ 10 Abs 1). -/
inductive Abgeltung where
  /-- In Geld samt Zuschlag (Z 1). -/
  | geld
  /-- Durch Zeitausgleich (Z 2). -/
  | zeitausgleich
  deriving DecidableEq, Repr

/-- § 10 Abs 2: Abgeltung ohne Wahlrecht des Arbeitnehmers: eine abweichende Vereinbarung geht vor, dann
    der Kollektivvertrag, dann die Betriebsvereinbarung; ohne Regelung gilt Geld.
    @key p10/abs2/satz1
    @key p10/abs2/satz2
    @key p10/abs2/satz3 -/
def abgeltungOhneWahl (vereinbarung kv bv : Option Abgeltung) : Abgeltung :=
  match vereinbarung with
  | some a => a
  | none => match kv with
    | some a => a
    | none => match bv with
      | some a => a
      | none => .geld

/-- § 10 Abs 4: Für Überstunden, die die Schwelle von zehn Stunden am Tag oder 50 Stunden in der Woche
    überschreiten, bestimmt der Arbeitnehmer (`wahl`); sonst gilt § 10 Abs 2. Welche Stunden das sind, rechnet `wahlrechtsStunden`.
    Günstigere Regelungen in Kollektivverträgen und Betriebsvereinbarungen bleiben unberührt (§ 32c Abs 10). -/
def abgeltung (ueberWahlschwelle : Bool) (wahl ohneWahl : Abgeltung) : Abgeltung :=
  if ueberWahlschwelle then wahl else ohneWahl

/-- Stunden einer Woche, für die das Wahlrecht nach § 10 Abs 4 besteht, gezählt in zeitlicher Folge:
    `c` sind die vorher in der Woche gearbeiteten Stunden. An einem Tag mit `h` Stunden sind es die Stunden
    über 10 und die Stunden, die die 50-Stunden-Grenze der Woche überschreiten; beide liegen am Ende des
    Tages, es zählt also das Größere. -/
def wahlrechtsStundenAb (c : Nat) : Woche → Nat
  | [] => 0
  | h :: t => max (h - 10) (min h ((c + h) - 50)) + wahlrechtsStundenAb (c + h) t

/-- Stunden einer Woche mit Wahlrecht nach § 10 Abs 4 (`wahlrechtsStundenAb` ab Wochenbeginn).
    @key p10/abs4/satz1 -/
def wahlrechtsStunden (w : Woche) : Nat := wahlrechtsStundenAb 0 w

/-- RS0051431: Anspruch auf Überstundenbezahlung, wenn die Überstunden angeordnet wurden (ausdrücklich oder
    schlüssig) oder der Arbeitgeber Arbeitsleistungen entgegennahm, die auch bei richtiger Einteilung nicht
    in der normalen Arbeitszeit erledigt werden konnten. -/
def anspruchAufUeberstundenentgelt (angeordnet entgegengenommenUndNichtInNormalzeitErledigbar : Bool) : Bool :=
  angeordnet || entgegengenommenUndNichtInNormalzeitErledigbar

/-- Verstöße gegen die Höchstgrenzen des § 9. -/
inductive Verstoss where
  /-- § 9 Abs 1: mehr als 12 Stunden an einem Tag. -/
  | tagesarbeitszeit
  /-- § 9 Abs 1: mehr als 60 Stunden in einer Woche. -/
  | wochenarbeitszeit
  deriving DecidableEq, Repr

/-- § 9 Abs 1: Verstöße einer Woche gegen die Höchstgrenzen von 12 Stunden täglich und 60 Stunden
    wöchentlich (ohne die Ausnahmen der Abs 2, 3 und 5). Leere Liste: eingehalten.
    @key p9/abs1/satz1
    @key p9/abs1/satz2 -/
def hoechstgrenzenVerstoesse (w : Woche) : List Verstoss :=
  (if w.any (fun h => decide (12 < h)) then [Verstoss.tagesarbeitszeit] else []) ++
  (if 60 < summe w then [Verstoss.wochenarbeitszeit] else [])

/-- § 9 Abs 4: Längster zulässiger Durchrechnungszeitraum in Wochen: 17, mit Kollektivvertrag 26, mit
    Kollektivvertrag und technischen oder arbeitsorganisatorischen Gründen 52. -/
def maxDurchrechnungWochen (kv26 kv52MitGruenden : Bool) : Nat :=
  if kv52MitGruenden then 52 else if kv26 then 26 else 17

/-- § 9 Abs 4: Die durchschnittliche Wochenarbeitszeit der `wochen` (Wochenstunden je Woche des
    Durchrechnungszeitraums) beträgt höchstens 48 Stunden, und der Zeitraum ist nicht länger als zulässig.
    @key p9/abs4/satz1
    @key p9/abs4/satz2
    @key p9/abs4/satz3 -/
def durchschnittEingehalten (wochen : List Nat) (kv26 kv52MitGruenden : Bool) : Bool :=
  decide (wochen.length ≤ maxDurchrechnungWochen kv26 kv52MitGruenden) &&
  decide (summe wochen ≤ 48 * wochen.length)

/-! ### Beispiele -/

/-- Beispiel: 8 Stunden und 40 Stunden sind zulässig; 9 Stunden täglich nur bei anderer Verteilung; 41
    Stunden nie. -/
example :
    normalarbeitszeitImGrundfall 8 40 false = true ∧ normalarbeitszeitImGrundfall 9 40 false = false ∧
    normalarbeitszeitImGrundfall 9 40 true = true ∧ normalarbeitszeitImGrundfall 8 41 true = false := by
  decide

/-- Beispiel (zugleich Beleg für beide Fälle des Maximums): Woche 10, 11, 9, 8, 12, 4, 0 Stunden (54
    Stunden) bei 8 und 40 Stunden: über der Tagesnormalarbeitszeit liegen 10 Stunden, über der Wochengrenze
    14; Überstunden: 14. Arbeitet jemand fünf Mal 9 Stunden (45 Stunden), sind es 5 (Wochengrenze), bei
    sechs Mal 8 Stunden (48) sind es 8, bei vier Mal 10 Stunden (40, Wochengrenze eingehalten, Tage
    überschritten) 8. -/
example :
    ueberstunden 8 40 [10, 11, 9, 8, 12, 4, 0] = 14 ∧
    tagesUeberstunden 8 [10, 11, 9, 8, 12, 4, 0] = 10 ∧
    ueberstunden 8 40 [9, 9, 9, 9, 9, 0, 0] = 5 ∧
    ueberstunden 8 40 [8, 8, 8, 8, 8, 8, 0] = 8 ∧
    ueberstunden 8 40 [10, 10, 10, 10, 0, 0, 0] = 8 := by
  decide

/-- Beispiel zu § 10 Abs 1 und 3: Bei 18 Euro Normallohn (1 800 Cent) sind 14 Überstunden mit 126 Euro
    (12 600 Cent) Zuschlag zu bezahlen oder mit 21 Stunden Zeitausgleich (1 260 Minuten) abzugelten. -/
example : zuschlagCent 1800 14 = 12600 ∧ zeitausgleichMinuten 14 = 1260 := by decide

/-- Beispiel zu § 10 Abs 1 Z 2: Entweder 21 Stunden Zeitausgleich ohne Geld oder 14 Stunden und gesondert 126 Euro. -/
theorem zeitausgleich_zwei_wege :
    zeitausgleich false 1800 14 = (1260, 0) ∧ zeitausgleich true 1800 14 = (840, 12600) := by decide

/-- Beispiel zu § 10 Abs 4: Dieselbe Woche (10, 11, 9, 8, 12, 4, 0) hat 7 Stunden mit Wahlrecht (1 Stunde
    am zweiten Tag, 2 am fünften, 4 am sechsten); eine Woche mit zehn Stunden an fünf Tagen (50 Stunden)
    hat keine, mit einer weiteren Stunde am Samstag eine. -/
example :
    wahlrechtsStunden [10, 11, 9, 8, 12, 4, 0] = 7 ∧
    wahlrechtsStunden [10, 10, 10, 10, 10, 0, 0] = 0 ∧
    wahlrechtsStunden [10, 10, 10, 10, 10, 1, 0] = 1 := by
  decide

/-- Beispiele zu § 10 Abs 2 und 4: Ohne jede Regelung Geld; der Kollektivvertrag geht der
    Betriebsvereinbarung vor; eine Vereinbarung geht allem vor; über der Schwelle wählt der Arbeitnehmer. -/
example :
    abgeltungOhneWahl none none none = .geld ∧
    abgeltungOhneWahl none (some .zeitausgleich) (some .geld) = .zeitausgleich ∧
    abgeltungOhneWahl (some .geld) (some .zeitausgleich) none = .geld ∧
    abgeltung true .zeitausgleich .geld = .zeitausgleich ∧
    abgeltung false .zeitausgleich .geld = .geld := by
  decide

/-- Beispiele zu RS0051431: Angeordnete Überstunden und entgegengenommene, nicht anders erledigbare
    Arbeit sind zu bezahlen; geduldete Arbeit, die in der Normalarbeitszeit hätte erledigt werden können,
    nicht ohne weiteres. -/
example :
    anspruchAufUeberstundenentgelt true false = true ∧
    anspruchAufUeberstundenentgelt false true = true ∧
    anspruchAufUeberstundenentgelt false false = false := by
  decide

/-- Beispiele zu § 9 Abs 1: Eine Woche mit 13 Stunden an einem Tag verletzt die Tagesgrenze, 61 Stunden
    die Wochengrenze; 12 Stunden an fünf Tagen (60) sind zulässig. -/
theorem hoechstgrenzen_beispiele :
    hoechstgrenzenVerstoesse [13, 8, 8, 8, 8, 0, 0] = [Verstoss.tagesarbeitszeit] ∧
    hoechstgrenzenVerstoesse [12, 12, 12, 12, 12, 1, 0] = [Verstoss.wochenarbeitszeit] ∧
    hoechstgrenzenVerstoesse [12, 12, 12, 12, 12, 0, 0] = [] ∧
    hoechstgrenzenVerstoesse [13, 12, 12, 12, 12, 0, 0] =
      [Verstoss.tagesarbeitszeit, Verstoss.wochenarbeitszeit] := by
  decide

/-- Beispiele zu § 9 Abs 4: Sechs Wochen mit 60 und elf Wochen mit 40 Stunden (800 in 17 Wochen, höchstens
    816) halten den Durchschnitt ein; acht Wochen mit 60 und neun mit 40 (840) nicht. Der
    26-Wochen-Zeitraum ist ohne Kollektivvertrag unzulässig; mit ihm gleicht er acht Wochen mit 60 Stunden
    und 18 Wochen mit 40 Stunden (1 200 ≤ 1 248) aus. -/
theorem durchrechnung_beispiele :
    durchschnittEingehalten (List.replicate 6 60 ++ List.replicate 11 40) false false = true ∧
    durchschnittEingehalten (List.replicate 8 60 ++ List.replicate 9 40) false false = false ∧
    durchschnittEingehalten (List.replicate 8 60 ++ List.replicate 18 40) false false = false ∧
    durchschnittEingehalten (List.replicate 8 60 ++ List.replicate 18 40) true false = true := by
  decide

/-! ### Sätze -/

/-- Befund (§ 6 Abs 1): Überstunden sind das Größere aus Tages- und Wochenüberschreitung. -/
theorem ueberstunden_ist_maximum (tn wn : Nat) (w : Woche) :
    ueberstunden tn wn w = max (tagesUeberstunden tn w) (summe w - wn) := rfl

/-- Hilfssatz: Tagesüberstunden sind höchstens die gearbeiteten Stunden. -/
theorem tagesUeberstunden_le_summe (tn : Nat) (w : Woche) : tagesUeberstunden tn w ≤ summe w := by
  induction w with
  | nil => simp [tagesUeberstunden, summe]
  | cons h t ih => simp only [tagesUeberstunden, summe]; omega

/-- Befund (§ 6 Abs 1): Es gibt nie mehr Überstunden als gearbeitete Stunden. -/
theorem ueberstunden_hoechstens_arbeitszeit (tn wn : Nat) (w : Woche) :
    ueberstunden tn wn w ≤ summe w := by
  unfold ueberstunden
  have := tagesUeberstunden_le_summe tn w
  omega

/-- Befund (§ 6 Abs 1): Wer jeden Tag höchstens `tn` und in der Woche höchstens `wn` Stunden arbeitet,
    leistet keine Überstunden. -/
theorem keine_ueberstunden_in_den_grenzen (tn wn : Nat) (w : Woche) (hw : summe w ≤ wn)
    (ht : ∀ h ∈ w, h ≤ tn) : ueberstunden tn wn w = 0 := by
  have h0 : tagesUeberstunden tn w = 0 := by
    induction w with
    | nil => simp [tagesUeberstunden]
    | cons h t ih =>
      have h1 : h - tn = 0 := by have := ht h (List.mem_cons_self ..); omega
      have h2 := ih (by simp only [summe] at hw; omega) (fun x hx => ht x (List.mem_cons_of_mem _ hx))
      simp only [tagesUeberstunden, h1, h2]
  unfold ueberstunden
  rw [h0]
  omega

/-- Befund (§ 10 Abs 1 Z 2, RS0052428): Zeitausgleich für Überstunden ist länger als die Überstunden selbst
    (90 statt 60 Minuten je Stunde). -/
theorem zeitausgleich_laenger_als_ueberstunde (h : Nat) (hpos : 0 < h) :
    h * 60 < zeitausgleichMinuten h := by
  unfold zeitausgleichMinuten
  omega

/-- Befund (§ 10 Abs 2): Abweichende Vereinbarung geht vor Kollektivvertrag, dieser vor Betriebsvereinbarung. -/
theorem abgeltung_vereinbarung_vor_kv_vor_bv (a b : Abgeltung) (kv bv : Option Abgeltung) :
    abgeltungOhneWahl (some a) kv bv = a ∧ abgeltungOhneWahl none (some b) bv = b := by
  simp [abgeltungOhneWahl]

/-- Hilfssatz zum Wahlrecht: Die Stunden mit Wahlrecht sind höchstens die gearbeiteten Stunden. -/
theorem wahlrechtsStundenAb_le (c : Nat) (w : Woche) : wahlrechtsStundenAb c w ≤ summe w := by
  induction w generalizing c with
  | nil => simp [wahlrechtsStundenAb, summe]
  | cons h t ih =>
    have := ih (c + h)
    simp only [wahlrechtsStundenAb, summe]
    omega

/-- Befund (§ 10 Abs 4): Es gibt nie mehr Stunden mit Wahlrecht als gearbeitete Stunden. -/
theorem wahlrecht_hoechstens_arbeitszeit (w : Woche) : wahlrechtsStunden w ≤ summe w :=
  wahlrechtsStundenAb_le 0 w

/-- Hilfssatz: Bei höchstens zehn Stunden je Tag und höchstens 50 Stunden in der Woche (einschließlich der
    schon gearbeiteten) gibt es kein Wahlrecht. -/
theorem wahlrechtsStundenAb_null (w : Woche) : ∀ c : Nat, (∀ h ∈ w, h ≤ 10) → c + summe w ≤ 50 →
    wahlrechtsStundenAb c w = 0 := by
  induction w with
  | nil => intro c _ _; simp [wahlrechtsStundenAb]
  | cons h t ih =>
    intro c ht hs
    have h1 : h ≤ 10 := ht h (List.mem_cons_self ..)
    simp only [summe] at hs
    have h2 := ih (c + h) (fun x hx => ht x (List.mem_cons_of_mem _ hx)) (by omega)
    simp only [wahlrechtsStundenAb, h2]
    omega

/-- Befund (§ 10 Abs 4): Bis zu zehn Stunden am Tag und 50 Stunden in der Woche gibt es kein Wahlrecht. -/
theorem wahlrecht_nur_oberhalb (w : Woche) (ht : ∀ h ∈ w, h ≤ 10) (hs : summe w ≤ 50) :
    wahlrechtsStunden w = 0 :=
  wahlrechtsStundenAb_null w 0 ht (by omega)

/-- Befund (§ 10 Abs 4): Für einen einzelnen Arbeitstag fällt das Wahlrecht mit der Regel des Moduls
    `AngG.Arbeitsvertrag` zusammen: Es gibt Stunden mit Wahlrecht genau dann, wenn mehr als zehn Stunden
    gearbeitet werden. -/
theorem wahlrecht_wie_angg_ein_tag (t : Nat) :
    (0 < wahlrechtsStunden [t]) ↔ hatUeberstundenWahlrecht10Abs4 t t = true := by
  simp only [wahlrechtsStunden, wahlrechtsStundenAb, hatUeberstundenWahlrecht10Abs4,
    Bool.or_eq_true, decide_eq_true_eq]
  omega

/-- Hilfssatz: Wer in jeder Woche höchstens 48 Stunden arbeitet, hält den Durchschnitt ein. -/
theorem summe_le_48_mal (ws : List Nat) (h : ∀ x ∈ ws, x ≤ 48) : summe ws ≤ 48 * ws.length := by
  induction ws with
  | nil => simp [summe]
  | cons x t ih =>
    have := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    have hx := h x (List.mem_cons_self ..)
    simp only [summe, List.length_cons]
    omega

/-- Befund (§ 9 Abs 4): Wer in jeder Woche höchstens 48 Stunden arbeitet, hält den Durchschnitt in jedem
    zulässigen Durchrechnungszeitraum ein. -/
theorem wochen_bis_48_genuegen (ws : List Nat) (kv26 kv52 : Bool) (h : ∀ x ∈ ws, x ≤ 48)
    (hl : ws.length ≤ maxDurchrechnungWochen kv26 kv52) :
    durchschnittEingehalten ws kv26 kv52 = true := by
  simp only [durchschnittEingehalten, Bool.and_eq_true, decide_eq_true_eq]
  exact ⟨hl, summe_le_48_mal ws h⟩

/-- Befund (§ 9 Abs 4): Je mehr der Kollektivvertrag zulässt, desto länger darf der Durchrechnungszeitraum
    sein (17 ≤ 26 ≤ 52). -/
theorem durchrechnungszeitraum_waechst (kv26 kv52 : Bool) :
    17 ≤ maxDurchrechnungWochen kv26 kv52 ∧
    maxDurchrechnungWochen false false ≤ maxDurchrechnungWochen true false ∧
    maxDurchrechnungWochen true false ≤ maxDurchrechnungWochen true true := by
  unfold maxDurchrechnungWochen
  cases kv26 <;> cases kv52 <;> simp

end AustrianLawLean.AZG.Arbeitszeit
