import AustrianLawLean.EheG.AufteilungAnordnungen

/-!
# Aufteilungsgrundsätze und gerichtliche Aufteilung (§§ 26 bis 28 EPG)

Geteilt wird nach Billigkeit. Gezählt werden die Beiträge beider und Schulden aus dem gemeinsamen Lebensaufwand. Anders als bei
der Ehe nennt das EPG weder das Wohl der Kinder noch deren Pflege und Erziehung.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, EPG (Gesetzesnummer `20006586`): § 26 (`NOR40112727`), § 27
(`NOR40112728`), § 28 (`NOR40112729`), seit 1. Jänner 2010.

Daneben zum Vergleich: § 83 EheG (`NOR12024824`), § 85 EheG (`NOR12024826`).

Zitate:
* **§ 26 Abs 1 EPG:** „Die Aufteilung ist nach Billigkeit vorzunehmen. Dabei ist besonders auf Gewicht und Umfang des Beitrags jedes eingetragenen Partners zur Anschaffung des Gebrauchsvermögens und zur Ansammlung der Ersparnisse Bedacht zu nehmen; weiter auf Schulden, die mit dem gemeinsamen Lebensaufwand zusammenhängen, soweit sie nicht ohnedies nach § 24 in Anschlag zu bringen sind.“
* **§ 26 Abs 2 EPG:** „Als Beitrag sind auch die Leistung des Unterhalts, die Mitwirkung im Erwerb, soweit sie nicht anders abgegolten worden ist, die Führung des gemeinsamen Haushalts und jeder sonstige Beistand zu werten.“
* **§ 27 EPG:** „Die Aufteilung soll so vorgenommen werden, dass sich die Lebensbereiche beider Teile künftig möglichst wenig berühren.“
* **§ 28 EPG:** „Soweit sich die eingetragenen Partner über die Aufteilung des Gebrauchsvermögens und der Ersparnisse nicht einigen, hat hierüber auf Antrag das Gericht zu entscheiden.“
* **§ 83 Abs 1 Satz 2 EheG** (Vergleich): „Dabei ist besonders auf Gewicht und Umfang des Beitrags jedes Ehegatten zur Anschaffung des ehelichen Gebrauchsvermögens und zur Ansammlung der ehelichen Ersparnisse sowie auf das Wohl der Kinder Bedacht zu nehmen; weiter auf Schulden, die mit dem ehelichen Lebensaufwand zusammenhängen, soweit sie nicht ohnedies nach § 81 in Anschlag zu bringen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Materialien

ErläutRV 485 BlgNR XXIV. GP, gelesen am 24. Dezember 2026, nicht bindend. Zu § 26: ‚Die im Eherecht enthaltene Bezugnahme auf das
Wohl der Kinder (§ 83 Abs. 1 EheG) und auf die Pflege und Erziehung der gemeinsamen Kinder (§ 83 Abs. 2 EheG) soll aber nicht
übernommen werden. Sollten aber in der Partnerschaft Kinder betreut worden sein, so wird selbstverständlich auch auf das Wohl der
Kinder Bedacht zu nehmen sein.‘ Zu § 28: ein Vergleich schließe einen Antrag ‚insoweit‘ aus, soweit er reicht.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: „EPG §26“, „EPG §27“, „EPG §28“ (Justiz) je 0 Treffer, Volltextsuche ‚§ 26 EPG‘ (Justiz, VfGH)
0 Treffer. Die Rechtsprechung zu §§ 83 bis 85 EheG ist nicht auf das EPG übertragen.

## Spannungen

**Wortlautfrage Kinderbetreuung:** § 26 Abs 2 nennt die Pflege und Erziehung von Kindern nicht; sie kann unter den sonstigen
Beistand fallen, und die Erläuterungen wollen das Wohl der Kinder berücksichtigt wissen. Das Modell lässt es offen
(`epgBeitragKinderpflegeOffen`). Ob § 43 Abs 1 Z 27 EPG die Lücke schließt, ist ebenfalls offen (siehe `EPG.Aufteilung`).

## Befunde

* **Mitwirkung nur, soweit nicht abgegolten (`epgBeitragSoweit`):** Der schon abgegoltene Teil zählt nicht noch einmal.
* **Schulden nur, soweit nicht schon nach § 24 (`epgSchuldenSoweit`):** Schulden aus dem gemeinsamen Lebensaufwand werden neben
  der Masse berücksichtigt.
* **§ 28 (`epgGerichtNurAufAntrag`):** Das Gericht entscheidet nur auf Antrag und nur, soweit die Partner nicht einig sind.

**Annahmen:** (1) Geld in Cent. (2) Die Aufteilungsquote ist in `EPG.Aufteilung` ein Parameter.

## Nicht modelliert

* Die Billigkeit selbst (§ 26 Abs 1 Satz 1) und das Gewicht der Beiträge (Satz 2 erster Halbsatz): Wertungen des Gerichts.
* § 27: Leitlinie ohne eigene Rechtsfolge, wie bei § 84 EheG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26 bis 28 EPG (Beiträge, Schulden, Entscheidung auf Antrag) | `epgBeitragKinderpflegeOffen`, `epgBeitragSoweit`, `epgSchuldenSoweit`, `epgGerichtNurAufAntrag`

namespace AustrianLawLean.EPG.Aufteilungsgrundsaetze

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Arten eines Beitrags nach § 26 Abs 2. -/
inductive Beitragsart where
  | unterhalt
  | mitwirkungImErwerb
  | haushaltsfuehrung
  /-- Ein sonstiger Beistand. -/
  | sonstigerBeistand
  /-- Pflege und Erziehung von Kindern: im Text nicht genannt. -/
  | pflegeKinder
  deriving DecidableEq, Repr

/-- § 26 Abs 2 EPG: Ist die Leistung als Beitrag zu werten? Die vier genannten Arten ja; die Kinderbetreuung nennt der Text nicht
    (Wertung des Gerichts).
    * @key 20006586/p26/abs2 -/
def alsBeitragZuWerten : Beitragsart → Wertung
  | .pflegeKinder => .offen
  | _ => .ja

/-- § 26 Abs 2 EPG: Wert der Mitwirkung im Erwerb, soweit sie nicht anders abgegolten worden ist, in Cent.
    * @nicht-modelliert 20006586/p26/abs1/satz1: Billigkeit, Wertung des Gerichts
    * @nicht-modelliert 20006586/p27/t1: Leitlinie ohne eigene Rechtsfolge -/
def mitwirkungZuWerten (wert abgegolten : Nat) : Nat := wert - abgegolten

/-- § 26 Abs 1 Satz 2 EPG, zweiter Halbsatz: Welcher Betrag einer Schuld ist neben der Aufteilungsmasse zu bedenken? `none`: die
    Schuld hängt nicht mit dem gemeinsamen Lebensaufwand zusammen (diese Stelle sagt nichts). `inAnschlag`: was schon nach § 24 in
    Anschlag zu bringen ist.
    * @key 20006586/p26/abs1/satz2 -/
def schuldZuBedenken (mitLebensaufwand : Bool) (betrag inAnschlag : Nat) : Option Nat :=
  if mitLebensaufwand then some (betrag - inAnschlag) else none

/-- § 28 EPG: Entscheidet das Gericht? Wie § 85 EheG: auf Antrag und soweit keine Einigung besteht.
    * @key 20006586/p28/t1 -/
def gerichtEntscheidet (einig antrag : Bool) : Bool := AustrianLawLean.EheG.AufteilungAnordnungen.gerichtEntscheidet einig antrag

/-- Kinderbetreuung bleibt offen, die genannten Beiträge zählen. -/
theorem epgBeitragKinderpflegeOffen :
    alsBeitragZuWerten .pflegeKinder = .offen ∧ alsBeitragZuWerten .unterhalt = .ja ∧
    alsBeitragZuWerten .mitwirkungImErwerb = .ja ∧ alsBeitragZuWerten .haushaltsfuehrung = .ja ∧
    alsBeitragZuWerten .sonstigerBeistand = .ja := by decide

/-- Nur der nicht abgegoltene Teil zählt. -/
theorem epgBeitragSoweit :
    mitwirkungZuWerten 100000 0 = 100000 ∧ mitwirkungZuWerten 100000 40000 = 60000 ∧ mitwirkungZuWerten 100000 100000 = 0 ∧
    mitwirkungZuWerten 100000 150000 = 0 := by decide

/-- Lebensaufwandschulden nur, soweit sie nicht schon angerechnet sind. -/
theorem epgSchuldenSoweit :
    schuldZuBedenken true 5000 0 = some 5000 ∧ schuldZuBedenken true 5000 2000 = some 3000 ∧
    schuldZuBedenken true 5000 5000 = some 0 ∧ schuldZuBedenken false 5000 0 = none := by decide

/-- Ohne Antrag oder bei Einigung entscheidet das Gericht nicht. -/
theorem epgGerichtNurAufAntrag :
    gerichtEntscheidet false true = true ∧ gerichtEntscheidet true true = false ∧ gerichtEntscheidet false false = false := by
  decide

end AustrianLawLean.EPG.Aufteilungsgrundsaetze
