/-!
# Scheidung: Verschulden, Zerrüttung, Einvernehmen (§§ 49, 55, 55a, 57, 60 EheG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. EheG § 49 (`NOR12041166`), § 55 (`NOR12024794`),
§ 55a (`NOR40146894`), § 57 (`NOR40013413`), § 60 (`NOR40013415`).

Zitate:
* **§ 49 Satz 1 EheG:** „Ein Ehegatte kann Scheidung begehren, wenn der andere durch eine schwere
  Eheverfehlung oder durch ehrloses oder unsittliches Verhalten die Ehe schuldhaft so tief zerrüttet
  hat, daß die Wiederherstellung einer ihrem Wesen entsprechenden Lebensgemeinschaft nicht erwartet
  werden kann.“
* **§ 49 Satz 3 EheG:** „Wer selbst eine Verfehlung begangen hat, kann die Scheidung nicht begehren,
  wenn nach der Art seiner Verfehlung, insbesondere wegen des Zusammenhangs der Verfehlung des anderen
  Ehegatten mit seinem eigenen Verschulden sein Scheidungsbegehren bei richtiger Würdigung des Wesens
  der Ehe sittlich nicht gerechtfertigt ist.“
* **§ 55 Abs 1 EheG:** „Ist die häusliche Gemeinschaft der Ehegatten seit drei Jahren aufgehoben, so
  kann jeder Ehegatte wegen tiefgreifender unheilbarer Zerrüttung der Ehe deren Scheidung begehren.
  Dem Scheidungsbegehren ist nicht stattzugeben, wenn das Gericht zur Überzeugung gelangt, daß die
  Wiederherstellung einer dem Wesen der Ehe entsprechenden Lebensgemeinschaft zu erwarten ist.“
* **§ 55 Abs 2 Satz 1 EheG:** „Dem Scheidungsbegehren ist auf Verlangen des beklagten Ehegatten auch
  dann nicht stattzugeben, wenn der Ehegatte, der die Scheidung begehrt, die Zerrüttung allein oder
  überwiegend verschuldet hat und den beklagten Ehegatten die Scheidung härter träfe als den klagenden
  Ehegatten die Abweisung des Scheidungsbegehrens.“
* **§ 55 Abs 3 EheG:** „Dem Scheidungsbegehren ist jedenfalls stattzugeben, wenn die häusliche
  Gemeinschaft der Ehegatten seit sechs Jahren aufgehoben ist.“
* **§ 55a Abs 1 EheG:** „Ist die eheliche Lebensgemeinschaft der Ehegatten seit mindestens einem
  halben Jahr aufgehoben, gestehen beide die unheilbare Zerrüttung des ehelichen Verhältnisses zu und
  besteht zwischen ihnen Einvernehmen über die Scheidung, so können sie die Scheidung gemeinsam
  begehren.“
* **§ 55a Abs 2 EheG:** „Die Ehe darf nur geschieden werden, wenn die Ehegatten eine schriftliche
  Vereinbarung über die Betreuung ihrer Kinder oder die Obsorge, die Ausübung des Rechtes auf
  persönliche Kontakte und die Unterhaltspflicht hinsichtlich ihrer gemeinsamen Kinder sowie ihre
  unterhaltsrechtlichen Beziehungen und die gesetzlichen vermögensrechtlichen Ansprüche im Verhältnis
  zueinander für den Fall der Scheidung vor Gericht schließen.“
* **§ 55a Abs 3 Satz 1 EheG:** „Einer Vereinbarung nach Abs. 2 bedarf es nicht, soweit über diese
  Gegenstände bereits eine rechtskräftige gerichtliche Entscheidung vorliegt.“
* **§ 57 Abs 1 EheG:** „Das Recht auf Scheidung wegen Verschuldens erlischt, wenn der Ehegatte nicht
  binnen sechs Monaten die Klage erhebt. Die Frist beginnt mit der Kenntnis des Scheidungsgrundes. Sie
  läuft nicht, solange die häusliche Gemeinschaft der Ehegatten aufgehoben ist.“
* **§ 57 Abs 2 EheG:** „Die Scheidung ist nicht mehr zulässig, wenn seit dem Eintritt des
  Scheidungsgrundes zehn Jahre verstrichen sind.“
* **§ 60 Abs 1 EheG:** „Wird die Ehe wegen Verschuldens des Beklagten geschieden, so ist dies im
  Urteil auszusprechen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EheG §55a" --gericht Justiz`. **OGH RS0105944** (ECLI:AT:OGH0002:1996:
RS0105944, Norm EheG § 55a Abs 2), im Wortlaut: „Jeder Unterhaltsverpflichtung wohnt die
Umstandsklausel inne, soweit deren Beachtung von den Parteien nicht gültig ausgeschlossen wurde.“
Das betrifft die Auslegung der Unterhaltsvereinbarung nach der Scheidung, nicht die Voraussetzungen
der Scheidung; es wird hier nicht modelliert. Eine Rechtsprechung, die die Voraussetzungen der
§§ 49, 55, 55a über den Wortlaut hinaus verschärft, wurde nicht abgefragt (Breite vor Tiefe).

## Befunde

* **Einvernehmen braucht Zeit und Papier (`einvernehmlich_braucht_beides`):** Die einvernehmliche
  Scheidung nach § 55a ist nur dann möglich, wenn die eheliche Lebensgemeinschaft seit mindestens sechs
  Monaten aufgehoben ist, beide die Zerrüttung zugestehen und das Einvernehmen besteht, **und** die
  Vereinbarung nach Abs 2 geschlossen ist (soweit nicht Abs 3 greift).
* **Gemeinsame Kinder (`ohne_kinder_keine_kindervereinbarung`):** Die Vereinbarung über Betreuung,
  Obsorge, Kontakte und Kindesunterhalt betrifft „ihre gemeinsamen Kinder“. Das Modell verlangt sie nur,
  wenn es gemeinsame Kinder gibt; die Regelung der Ehegattenunterhalt- und Vermögensfragen bleibt immer
  nötig. Die Beschränkung auf minderjährige Kinder steht nicht im Wortlaut und wird nicht unterstellt.
* **Drei und sechs Jahre (`zerruettung_sechs_jahre_immer`, `zerruettung_vor_drei_jahren_nie`):** Nach
  sechs Jahren aufgehobener häuslicher Gemeinschaft ist dem Begehren nach § 55 Abs 3 jedenfalls
  stattzugeben, egal was Gericht und Beklagter sonst geltend machen; vor drei Jahren ist die Klage
  nach § 55 nicht möglich. Dazwischen entscheidet das Gericht (Wiederherstellung zu erwarten, Härteklausel
  nach Abs 2 auf Verlangen).
* **Verschuldensklage mit Frist (`verschuldensklage_nach_zehn_jahren_nie`):** Die Sechsmonatsfrist des
  § 57 Abs 1 läuft nicht, solange die häusliche Gemeinschaft aufgehoben ist; die Zehnjahresgrenze des
  Abs 2 gilt aber immer.

**Annahmen:** Zeiten sind ganze Monate; „seit drei (sechs) Jahren“ heißt im Modell mindestens 36
(72) Monate, „seit mindestens einem halben Jahr“ mindestens 6 Monate. Bei den Fristen des § 57 zählen die
**verstrichenen Monate ohne den Tag gleicher Benennung** (Frist ab Kenntnis am 10. 1.: am 10. 7. sind es 5, am
11. 7. sind es 6; Fristende nach § 902 Abs 2 ABGB); „binnen sechs Monaten“ heißt `< 6`, „zehn Jahre verstrichen“
`< 120` (Review AP 162: mit `≤ 6` wären bei vollendeten Monaten bis zu 29 Tage zu viel zugelassen worden). Ob eine Eheverfehlung schwer, die
Zerrüttung verschuldet, die Wiederherstellung zu erwarten oder die Scheidung für den Beklagten härter
ist (Abwägung nach Abs 2 Satz 2), sind Wertungen und daher Parameter.

## Nicht modelliert

* Die einzelnen schweren Eheverfehlungen (Beispiele wie Ehebruch, Verweigerung der Fortsetzung der
  Gemeinschaft; sie stehen nicht mehr in eigenen Paragraphen, § 48 EheG ist im RIS nicht mehr vorhanden, und
  § 47 EheG regelt heute nur die Entscheidungsfähigkeit beim Scheidungsbegehren),
  Zerrüttung nach § 49 Satz 2 (Beispiele), Widerklage und die Folgen des Schuldausspruchs (§§ 61 ff).
* Die Fristberechnung im Einzelnen (§ 57 Abs 1 Satz 4, Abs 4 mit § 40 Abs 3 und 4); der Beginn des
  Fristlaufs mit Kenntnis wird als Parameter `monateMitGemeinschaftSeitKenntnis` gegeben.
* Das Verfahren (Eheverfahren, Genehmigung der Vereinbarung durch das Gericht, § 55a Abs 3 Satz 2),
  Scheidung wegen Geisteskrankheit und andere Gründe (§§ 50 bis 54), Aufhebung und Nichtigerklärung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EheG.Scheidung

/-! ## Einvernehmliche Scheidung (§ 55a) -/

/-- Welche Gegenstände die schriftliche Vereinbarung nach § 55a Abs 2 EheG schon regelt. Ein Feld ist
    `true`, wenn die Vereinbarung den Gegenstand regelt **oder** darüber schon eine rechtskräftige
    gerichtliche Entscheidung vorliegt (Abs 3 Satz 1). -/
structure Regelung where
  /-- Betreuung der Kinder oder Obsorge, persönliche Kontakte und Kindesunterhalt der gemeinsamen
      Kinder (Abs 2, erster Teil). -/
  kinder : Bool := false
  /-- Unterhaltsrechtliche Beziehungen der Ehegatten zueinander (Abs 2, zweiter Teil). -/
  ehegattenUnterhalt : Bool := false
  /-- Gesetzliche vermögensrechtliche Ansprüche im Verhältnis zueinander, etwa Aufteilung
      (Abs 2, dritter Teil). -/
  vermoegen : Bool := false
  deriving DecidableEq, Repr

/-- Ausgang des gemeinsamen Scheidungsbegehrens nach § 55a EheG. -/
inductive Einvernehmen where
  /-- Die Ehe darf geschieden werden. -/
  | scheidung
  /-- Die Lebensgemeinschaft ist noch keine sechs Monate aufgehoben (Abs 1). -/
  | zuFrueh
  /-- Zerrüttung wird nicht von beiden zugestanden oder kein Einvernehmen über die Scheidung
      (Abs 1). -/
  | keinEinvernehmen
  /-- Die Vereinbarung nach Abs 2 ist unvollständig: die Ehe darf nicht geschieden werden. -/
  | vereinbarungFehlt
  deriving DecidableEq, Repr

/-- § 55a Abs 2 mit Abs 3 Satz 1: Ist die Regelung vollständig? Die Kindervereinbarung verlangt das
    Gesetz nur „hinsichtlich ihrer gemeinsamen Kinder“. -/
def regelungVollstaendig (gemeinsameKinder : Bool) (r : Regelung) : Bool :=
  (!gemeinsameKinder || r.kinder) && r.ehegattenUnterhalt && r.vermoegen

/-- § 55a Abs 1 und 2 EheG: Monate der aufgehobenen ehelichen Lebensgemeinschaft, ob beide die
    Zerrüttung zugestehen, ob Einvernehmen über die Scheidung besteht, ob gemeinsame Kinder da sind,
    und die Regelung. Reihenfolge der Prüfung: Frist, Einvernehmen, Vereinbarung. -/
def einvernehmlicheScheidung (monateAufgehoben : Nat) (beideGestehenZerruettung beideEinig : Bool)
    (gemeinsameKinder : Bool) (r : Regelung) : Einvernehmen :=
  if monateAufgehoben < 6 then .zuFrueh
  else if !(beideGestehenZerruettung && beideEinig) then .keinEinvernehmen
  else if regelungVollstaendig gemeinsameKinder r then .scheidung
  else .vereinbarungFehlt

/-- Beispiele: jeder Ausgang kommt vor. -/
example :
    einvernehmlicheScheidung 6 true true true ⟨true, true, true⟩ = .scheidung ∧
    einvernehmlicheScheidung 5 true true true ⟨true, true, true⟩ = .zuFrueh ∧
    einvernehmlicheScheidung 12 true false true ⟨true, true, true⟩ = .keinEinvernehmen ∧
    einvernehmlicheScheidung 12 true true true ⟨false, true, true⟩ = .vereinbarungFehlt := by
  decide

/-- Befund: Geschieden wird nur, wenn alle drei Voraussetzungen zusammenkommen (Frist von sechs
    Monaten, Zugeständnis und Einvernehmen, vollständige Vereinbarung); gilt in beide Richtungen. -/
theorem einvernehmlich_braucht_beides (m : Nat) (z e k : Bool) (r : Regelung) :
    einvernehmlicheScheidung m z e k r = .scheidung ↔
      (6 ≤ m ∧ z = true ∧ e = true ∧ regelungVollstaendig k r = true) := by
  unfold einvernehmlicheScheidung
  by_cases h1 : m < 6
  · have : ¬ 6 ≤ m := by omega
    simp [h1, this]
  · have h1' : 6 ≤ m := by omega
    cases z <;> cases e <;> cases hr : regelungVollstaendig k r <;> simp [h1, h1']

/-- Befund: Ohne gemeinsame Kinder verlangt § 55a Abs 2 keine Kindervereinbarung; die Regelung des
    Ehegattenunterhalts und der Vermögensansprüche bleibt nötig. -/
theorem ohne_kinder_keine_kindervereinbarung (r : Regelung) :
    regelungVollstaendig false r = (r.ehegattenUnterhalt && r.vermoegen) := by
  simp [regelungVollstaendig]

/-- Beispiel zur Nicht-Leerheit: Ohne Kinder genügt die Regelung von Unterhalt und Vermögen. -/
example : einvernehmlicheScheidung 8 true true false ⟨false, true, true⟩ = .scheidung := by decide

/-! ## Scheidung wegen Zerrüttung (§ 55) -/

/-- Ausgang einer Scheidungsklage nach § 55 EheG. -/
inductive Zerruettung where
  /-- Dem Begehren ist stattzugeben. -/
  | stattgeben
  /-- Dem Begehren ist nicht stattzugeben (Wiederherstellung zu erwarten oder Härteklausel). -/
  | abweisen
  /-- Die häusliche Gemeinschaft ist noch keine drei Jahre aufgehoben: kein Klagerecht nach § 55. -/
  | zuFrueh
  deriving DecidableEq, Repr

/-- § 55 Abs 1 bis 3 EheG. `monate`: Dauer der aufgehobenen häuslichen Gemeinschaft;
    `wiederherstellungZuErwarten`: Überzeugung des Gerichts nach Abs 1 Satz 2;
    `haerteVerlangt`: der Beklagte verlangt die Anwendung des Abs 2; `klaegerSchuld`: der Kläger hat
    die Zerrüttung allein oder überwiegend verschuldet; `haerterFuerBeklagten`: die Scheidung träfe
    den Beklagten härter als den Kläger die Abweisung (Abwägung nach Abs 2 Satz 2). -/
def zerruettung (monate : Nat) (wiederherstellungZuErwarten haerteVerlangt klaegerSchuld
    haerterFuerBeklagten : Bool) : Zerruettung :=
  if monate < 36 then .zuFrueh
  else if 72 ≤ monate then .stattgeben
  else if wiederherstellungZuErwarten then .abweisen
  else if haerteVerlangt && klaegerSchuld && haerterFuerBeklagten then .abweisen
  else .stattgeben

/-- Befund (§ 55 Abs 3): Nach sechs Jahren ist dem Begehren jedenfalls stattzugeben, ganz gleich, was
    das Gericht erwartet oder der Beklagte verlangt. -/
theorem zerruettung_sechs_jahre_immer (m : Nat) (h : 72 ≤ m) (a b c d : Bool) :
    zerruettung m a b c d = .stattgeben := by
  unfold zerruettung
  have : ¬ m < 36 := by omega
  simp [this, h]

/-- Befund (§ 55 Abs 1): Vor Ablauf von drei Jahren ist die Klage nach § 55 nie erfolgreich. -/
theorem zerruettung_vor_drei_jahren_nie (m : Nat) (h : m < 36) (a b c d : Bool) :
    zerruettung m a b c d = .zuFrueh := by
  unfold zerruettung
  simp [h]

/-- Beispiele: jeder Ausgang kommt vor; zwischen drei und sechs Jahren entscheidet die Härteklausel. -/
example :
    zerruettung 40 false false false false = .stattgeben ∧
    zerruettung 40 true false false false = .abweisen ∧
    zerruettung 40 false true true true = .abweisen ∧
    zerruettung 40 false true false true = .stattgeben ∧
    zerruettung 20 false false false false = .zuFrueh ∧
    zerruettung 72 true true true true = .stattgeben := by
  decide

/-! ## Scheidung wegen Verschuldens (§§ 49, 57, 60) -/

/-- § 49 EheG: Die Voraussetzungen sind Wertungen. `schuldhafteZerruettung`: schwere Eheverfehlung
    oder ehrloses oder unsittliches Verhalten hat die Ehe schuldhaft so tief zerrüttet, dass die
    Wiederherstellung nicht erwartet werden kann (Satz 1); `klaegerSittlichGerechtfertigt`: das
    Scheidungsbegehren eines Klägers, der selbst eine Verfehlung begangen hat, ist bei richtiger
    Würdigung des Wesens der Ehe sittlich gerechtfertigt (Satz 3; ohne eigene Verfehlung `true`). -/
def verschuldensgrund (schuldhafteZerruettung klaegerSittlichGerechtfertigt : Bool) : Bool :=
  schuldhafteZerruettung && klaegerSittlichGerechtfertigt

/-- § 57 EheG: Ist die Verschuldensklage noch zulässig? `monateMitGemeinschaftSeitKenntnis`: verstrichene
    Monate seit Kenntnis des Scheidungsgrundes, in denen die häusliche Gemeinschaft bestand (die Frist läuft
    nach Abs 1 Satz 3 nicht, solange sie aufgehoben ist), **ohne den Tag gleicher Benennung** (Kenntnis am
    10. 1.: am 10. 7. sind es 5, am 11. 7. sind es 6; die Grenze ist `< 6`); `monateSeitEintritt`: ebenso die seit
    Eintritt des Scheidungsgrundes verstrichenen Monate (Abs 2: nach zehn Jahren nicht mehr zulässig, `< 120`). -/
def verschuldensklageZulaessig (monateMitGemeinschaftSeitKenntnis monateSeitEintritt : Nat) : Bool :=
  decide (monateMitGemeinschaftSeitKenntnis < 6) && decide (monateSeitEintritt < 120)

/-- Befund (§ 57 Abs 2): Nach zehn Jahren ist die Verschuldensklage nie zulässig. -/
theorem verschuldensklage_nach_zehn_jahren_nie (m n : Nat) (h : 120 ≤ n) :
    verschuldensklageZulaessig m n = false := by
  simp [verschuldensklageZulaessig]
  omega

/-- Beispiel: Bei aufgehobener häuslicher Gemeinschaft zählen die Monate nicht; die Frist ist
    erloschen, sobald sechs Monate mit Gemeinschaft verstrichen sind (fünf noch nicht), oder nach zehn Jahren. -/
example :
    verschuldensklageZulaessig 0 60 = true ∧
    verschuldensklageZulaessig 5 60 = true ∧
    verschuldensklageZulaessig 6 60 = false ∧
    verschuldensklageZulaessig 7 60 = false ∧
    verschuldensklageZulaessig 3 120 = false ∧
    verschuldensgrund true true = true ∧ verschuldensgrund true false = false := by
  decide

/-- Schuldausspruch nach § 60 EheG (Auszug). -/
inductive Schuldausspruch where
  /-- Beklagter allein schuldig (Abs 1). -/
  | beklagterSchuldig
  /-- Beide schuldig (Abs 2 Satz 1). -/
  | beideSchuldig
  /-- Beide schuldig, die Schuld des Beklagten überwiegt (Abs 2 Satz 2). -/
  | beklagterUeberwiegt
  /-- Beide schuldig, die Schuld des Klägers überwiegt (Abs 2 Satz 2). -/
  | klaegerUeberwiegt
  deriving DecidableEq, Repr

/-- § 60 Abs 1 und 2: ohne Mitschuld des Klägers ist der Beklagte schuldig; sonst beide, und wenn die
    Schuld des einen erheblich schwerer ist (Parameter), wird das ausgesprochen. -/
def schuldausspruch (klaegerMitschuld : Bool) (erheblichSchwerer : Option Bool) : Schuldausspruch :=
  if !klaegerMitschuld then .beklagterSchuldig
  else match erheblichSchwerer with
    | none => .beideSchuldig
    | some true => .beklagterUeberwiegt
    | some false => .klaegerUeberwiegt

example :
    schuldausspruch false none = .beklagterSchuldig ∧
    schuldausspruch true none = .beideSchuldig ∧
    schuldausspruch true (some true) = .beklagterUeberwiegt ∧
    schuldausspruch true (some false) = .klaegerUeberwiegt := by
  decide

end AustrianLawLean.EheG.Scheidung
