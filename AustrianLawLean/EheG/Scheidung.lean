import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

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
RS0105944, Norm EheG § 55a Abs 2), im Wortlaut: »Jeder Unterhaltsverpflichtung wohnt die
Umstandsklausel inne, soweit deren Beachtung von den Parteien nicht gültig ausgeschlossen wurde.«
Das betrifft die Auslegung der Unterhaltsvereinbarung nach der Scheidung, nicht die Voraussetzungen
der Scheidung; es wird hier nicht modelliert. Eine Rechtsprechung, die die Voraussetzungen der
§§ 49, 55, 55a über den Wortlaut hinaus verschärft, wurde nicht abgefragt (Breite vor Tiefe).

Zu den Fristen des § 57 (Abfrage 22. 12. 2026, Justiz, Rechtssätze und Entscheidungstexte):
* **OGH RS0057228**: »Die Fristen des § 57 EheG sind materiellrechtliche Ausschlussfristen, auf die § 1 des G vom 02.07.1947, BGBl 1947/193 Anwendung findet.«
  Der Rechtssatz ordnet die Anwendung jenes Gesetzes von 1947 an; zum Endtag sagt er nichts. Hier trägt nur
  die Einordnung als materiellrechtlich: Darum gelten für ihr Ende § 903 Satz 3 ABGB und Art 5 EuFrÜb, wie für alle materiellen Fristen des Privatrechts (1 Ob 55/13i,
  7 Ob 157/07z, `Grundlagen.Fristende`). Eine Entscheidung zu einem freien Endtag gerade bei § 57 fand sich nicht; die
  Verschiebung ist eine Folgerung.
* **OGH 7 Ob 21/19t** (24. 4. 2019, `JJT_20190424_OGH0002_0070OB00021_19T0000_000`): »Nach ständiger Rechtsprechung handelt es sich bei der Frist des § 57 EheG nicht um eine Verjährungsfrist, sondern um eine materiell-rechtliche Ausschlussfrist. Die Anwendung des § 1497 ABGB kommt daher aufgrund der Fassung der §§ 57, 59 EheG, die nur auf die Klagserhebung abstellen, nicht in Betracht (1 Ob 301/00x mwN).«
  Es ging um ein lange ruhendes Verfahren. Eine Hemmung führt das Modell darum nur nach § 57 Abs 4 (Eingabe `hemmungBehauptet`), nicht nach § 1497 ABGB.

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
* **Freier Endtag (`sechsmonatsfrist_beispiele`, `zehn_jahre_und_vor_2000_beispiele`):** Endet eine der beiden Fristen an einem
  Samstag, Sonntag oder Feiertag, genügt die Klage am nächsten Werktag; am Karfreitag ist das `offen`.

**Annahmen:** Zeiten sind ganze Monate; „seit drei (sechs) Jahren“ heißt im Modell mindestens 36
(72) Monate, „seit mindestens einem halben Jahr“ mindestens 6 Monate. Die Fristen des § 57 rechnet das Modell mit
Kalenderdaten: Sie enden am Tag gleicher Benennung (§ 902 Abs 2 ABGB, Klemmung am Monatsende), und dieser Tag gehört noch zur
Frist. Die Tage der aufgehobenen häuslichen Gemeinschaft nach der Kenntnis schieben das Ende der Sechsmonatsfrist um ebenso
viele Tage hinaus (Lesart); eine Aufforderung nach Abs 1 Satz 4 lässt die Frist vom Empfang an ohne Stillstand laufen (Lesart). Ob eine Eheverfehlung schwer, die
Zerrüttung verschuldet, die Wiederherstellung zu erwarten oder die Scheidung für den Beklagten härter
ist (Abwägung nach Abs 2 Satz 2), sind Wertungen und daher Parameter.

## Nicht modelliert

* Die einzelnen schweren Eheverfehlungen (Beispiele wie Ehebruch, Verweigerung der Fortsetzung der
  Gemeinschaft; sie stehen nicht mehr in eigenen Paragraphen, § 48 EheG ist im RIS nicht mehr vorhanden, und
  § 47 EheG regelt heute nur die Entscheidungsfähigkeit beim Scheidungsbegehren),
  Zerrüttung nach § 49 Satz 2 (Beispiele), Widerklage und die Folgen des Schuldausspruchs (§§ 61 ff).
* Bei den Fristen des § 57: die Dauer einer Hemmung nach Abs 4 mit § 40 Abs 3 und 4 (nur als Behauptung geführt), das
  fortgesetzte ehewidrige Verhalten, das den Beginn hinausschiebt (RS0057240; der Beginn ist eine Eingabe).
* Das Verfahren (Eheverfahren, Genehmigung der Vereinbarung durch das Gericht, § 55a Abs 3 Satz 2),
  Scheidung wegen Geisteskrankheit und andere Gründe (§§ 50 bis 54), Aufhebung und Nichtigerklärung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49, 55, 55a, 57, 60 EheG, OGH RS0105944 | `einvernehmlich_braucht_beides`, `zerruettung_sechs_jahre_immer`, `verschuldensklage_nach_zehn_jahren_nie`

namespace AustrianLawLean.EheG.Scheidung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist inFristMitHemmung nach_verschiebung_abgelaufen)

/-! ## Einvernehmliche Scheidung (§ 55a) -/

/-- § 55a Abs 2: Die Vereinbarung über die Scheidungsfolgen ist dem Gericht schriftlich vorzulegen oder vor Gericht zu
    schließen. -/
def vereinbarungFormgerecht (schriftlichVorgelegt vorGerichtGeschlossen : Bool) : Bool :=
  schriftlichVorgelegt || vorGerichtGeschlossen

/-- **Befund:** Ein bloß mündliches Einvernehmen außerhalb des Gerichts genügt für die einvernehmliche Scheidung nicht. -/
theorem scheidungsvereinbarung_form :
    vereinbarungFormgerecht false false = false ∧ vereinbarungFormgerecht true false = true ∧
    vereinbarungFormgerecht false true = true := by decide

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

/-- `n` Kalendertage nach `d`, Tag für Tag gezählt (darum auch vor 2000 richtig). -/
def tageSpaeter (d : Datum) : Nat → Datum
  | 0 => d
  | n + 1 => (tageSpaeter d n).folgetag

/-- § 57 Abs 1 EheG mit § 902 Abs 2 ABGB (Lesart, siehe Annahmen): Das rechnerische Ende der Sechsmonatsfrist. `kenntnis`: Tag
    der Kenntnis des Scheidungsgrundes; `stillstandTage`: Tage seit der Kenntnis, in denen die häusliche Gemeinschaft
    aufgehoben war (Satz 3: die Frist läuft in dieser Zeit nicht); `aufforderung`: Tag, an dem der Ehegatte die Aufforderung des
    schuldigen Teils empfing, die Gemeinschaft herzustellen oder zu klagen (Satz 4: dann läuft die Frist von diesem Tag an). Dass
    das Recht beim Empfang noch nicht erloschen war, setzt die Eingabe voraus. -/
def sechsMonateEnde57 (kenntnis : Datum) (stillstandTage : Nat) (aufforderung : Option Datum) : Datum :=
  match aufforderung with
  | some d => d.plusMonate 6
  | none => tageSpaeter (kenntnis.plusMonate 6) stillstandTage

/-- § 57 Abs 2 EheG mit § 902 Abs 2 ABGB: Das rechnerische Ende der zehn Jahre seit dem Eintritt des Scheidungsgrundes. -/
def zehnJahreEnde57 (eintritt : Datum) : Datum := eintritt.plusJahre 10

/-- **§ 57 Abs 1 EheG mit § 2 1. COVID-19-JuBG:** die beiden rechnerischen letzten Tage der sechs Monate (ab Kenntnis oder ab der Aufforderung) mit den nicht
    eingerechneten Tagen. Sind Stillstandstage angegeben, können sie sich mit diesen Tagen überschneiden; dann bleibt das untere Ende ohne die Verlängerung. -/
def sechsMonatsEnden57 (k : Fristkalender) (kenntnis : Datum) (stillstandTage : Nat) (aufforderung : Option Datum) : Datum × Datum :=
  let s := sechsMonateEnde57 kenntnis stillstandTage aufforderung
  let p := AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endenMonate k (aufforderung.getD kenntnis)
    (fun d => sechsMonateEnde57 d stillstandTage (aufforderung.map (fun _ => d)))
  if stillstandTage > 0 && aufforderung.isNone then (s, p.2) else p

/-- **§ 57 Abs 2 EheG mit § 2 1. COVID-19-JuBG:** die beiden rechnerischen letzten Tage der zehn Jahre. Ob § 2 eine Zehnjahresfrist hemmt, ließ OGH 4 Ob 199/22a
    Rz 22 offen, darum ohne und mit den nicht eingerechneten Tagen. -/
def zehnJahresEnden57 (k : Fristkalender) (eintritt : Datum) : Datum × Datum :=
  (zehnJahreEnde57 eintritt, (AustrianLawLean.Grundlagen.HemmungFruehjahr2020.enden k eintritt (zehnJahreEnde57 eintritt)).2)

/-- **§ 57 EheG mit §§ 902, 903 ABGB:** Ist die Verschuldensklage, am Tag `klage` bei Gericht eingelangt, noch zulässig? Sie muss
    in der Sechsmonatsfrist (Abs 1) und in den zehn Jahren (Abs 2) liegen. Fällt ein Ende auf einen Samstag, Sonntag oder
    Feiertag, genügt der nächste Werktag; am Karfreitag ist das `offen` (`Grundlagen.MaterielleFrist.inFrist`, dort auch zu
    einem Ende vor 2000). `hemmungBehauptet`: Wird behauptet, dass die Sechsmonatsfrist durch einen unabwendbaren Zufall gehemmt war
    oder mangels gesetzlichen Vertreters später endet (Abs 4 mit § 40 Abs 3 und 4)? Dann ist nach ihrem Ende `offen`, was sonst
    `nein` wäre. Für die zehn Jahre gilt Abs 4 nicht. Im Frühjahr 2020 zählen die Tage nach § 2 1. COVID-19-JuBG nicht mit (`sechsMonatsEnden57`, `zehnJahresEnden57`). -/
def verschuldensklageZulaessig (k : Fristkalender) (kenntnis : Datum) (stillstandTage : Nat) (aufforderung : Option Datum)
    (eintritt klage : Datum) (hemmungBehauptet : Bool) : Wertung :=
  Wertung.und
    (AustrianLawLean.Grundlagen.HemmungFruehjahr2020.beideEnden (sechsMonatsEnden57 k kenntnis stillstandTage aufforderung)
      (fun e => inFristMitHemmung k e klage hemmungBehauptet))
    (AustrianLawLean.Grundlagen.HemmungFruehjahr2020.beideEnden (zehnJahresEnden57 k eintritt) (fun e => inFrist k e klage))

/-- Befund (§ 57 Abs 2): Nach zehn Jahren (und einer Verschiebung an einem freien Tag) ist die Verschuldensklage nie zulässig, wie
    lange die häusliche Gemeinschaft auch aufgehoben war, ob aufgefordert wurde und ob eine Hemmung behauptet ist. `hc`: Die zehn Jahre reichen nicht in das Frühjahr 2020. -/
theorem verschuldensklage_nach_zehn_jahren_nie (k : Fristkalender) (n : Datum) (s : Nat) (a : Option Datum) (e t : Datum) (b : Bool)
    (h2000 : 2000 ≤ (zehnJahreEnde57 e).jahr) (hr : Datum.lt (zehnJahreEnde57 e) t = true)
    (hs : (Regel.zivilrecht.ende k (zehnJahreEnde57 e).toTag).spaet < t.toTag)
    (hc : zehnJahresEnden57 k e = (zehnJahreEnde57 e, zehnJahreEnde57 e)) :
    verschuldensklageZulaessig k n s a e t b = .nein := by
  have h : AustrianLawLean.Grundlagen.HemmungFruehjahr2020.beideEnden (zehnJahresEnden57 k e) (fun x => inFrist k x t) = .nein := by
    rw [hc]
    simp [AustrianLawLean.Grundlagen.HemmungFruehjahr2020.beideEnden, nach_verschiebung_abgelaufen k _ t h2000 hr hs]
  rw [verschuldensklageZulaessig, h]
  cases AustrianLawLean.Grundlagen.HemmungFruehjahr2020.beideEnden (sechsMonatsEnden57 k n s a) (fun x => inFristMitHemmung k x t b) <;> rfl

/-- Beispiele zum rechnerischen Ende: Kenntnis am 10. Jänner 2027, Ende am 10. Juli; 40 Tage aufgehobene Gemeinschaft schieben es
    auf den 19. August; nach einer Aufforderung am 1. Februar 2028 ist es der 1. August 2028. -/
theorem sechsMonateEnde57_beispiele :
    sechsMonateEnde57 ⟨2027, 1, 10⟩ 0 none = ⟨2027, 7, 10⟩ ∧
    sechsMonateEnde57 ⟨2027, 1, 10⟩ 40 none = ⟨2027, 8, 19⟩ ∧
    sechsMonateEnde57 ⟨2027, 1, 10⟩ 400 (some ⟨2028, 2, 1⟩) = ⟨2028, 8, 1⟩ := by
  decide +kernel

/-- Beispiele zur Sechsmonatsfrist. Kenntnis am 12. Jänner 2027, Ende am Montag, 12. Juli: an diesem Tag `ja`, am 13. `nein`.
    Kenntnis am 10. Jänner, Ende am Samstag, 10. Juli: am Montag, 12. Juli, `ja`, am 13. `nein`, mit behaupteter Hemmung `offen`.
    Kenntnis am 26. September 2026, Ende am Karfreitag, 26. März 2027: am Dienstag nach Ostern `offen`, am Mittwoch `nein`. -/
theorem sechsmonatsfrist_beispiele :
    verschuldensklageZulaessig (argKalender .offen) ⟨2027, 1, 12⟩ 0 none ⟨2027, 1, 1⟩ ⟨2027, 7, 12⟩ false = .ja ∧
    verschuldensklageZulaessig (argKalender .offen) ⟨2027, 1, 12⟩ 0 none ⟨2027, 1, 1⟩ ⟨2027, 7, 13⟩ false = .nein ∧
    verschuldensklageZulaessig (argKalender .offen) ⟨2027, 1, 10⟩ 0 none ⟨2027, 1, 1⟩ ⟨2027, 7, 12⟩ false = .ja ∧
    verschuldensklageZulaessig (argKalender .offen) ⟨2027, 1, 10⟩ 0 none ⟨2027, 1, 1⟩ ⟨2027, 7, 13⟩ false = .nein ∧
    verschuldensklageZulaessig (argKalender .offen) ⟨2027, 1, 10⟩ 0 none ⟨2027, 1, 1⟩ ⟨2027, 7, 13⟩ true = .offen ∧
    verschuldensklageZulaessig (argKalender .offen) ⟨2026, 9, 26⟩ 0 none ⟨2026, 9, 1⟩ ⟨2027, 3, 30⟩ false = .offen ∧
    verschuldensklageZulaessig (argKalender .offen) ⟨2026, 9, 26⟩ 0 none ⟨2026, 9, 1⟩ ⟨2027, 3, 31⟩ false = .nein := by
  decide +kernel

/-- Beispiele zu den zehn Jahren (die Sechsmonatsfrist ruht 400 Tage). Eintritt am 5. Mai 2017, Ende am Mittwoch, 5. Mai 2027: an
    diesem Tag `ja`; die zehn Jahre reichen über das Frühjahr 2020, darum ist der 7. Mai `offen` und erst nach den 40 Tagen (15. Juni) `nein`. Eintritt am
    9. Mai 2017, Ende am Sonntag, 9. Mai 2027: am Montag `ja`, am Dienstag `offen`, am 19. Juni `nein`. Vor 2000: Kenntnis am 1. Juli 1998, Ende am 1. Jänner 1999, am 5. Jänner `offen`, am 6. `nein`. -/
theorem zehn_jahre_und_vor_2000_beispiele :
    verschuldensklageZulaessig (argKalender .offen) ⟨2027, 1, 10⟩ 400 none ⟨2017, 5, 5⟩ ⟨2027, 5, 5⟩ false = .ja ∧
    verschuldensklageZulaessig (argKalender .offen) ⟨2027, 1, 10⟩ 400 none ⟨2017, 5, 5⟩ ⟨2027, 5, 7⟩ false = .offen ∧
    verschuldensklageZulaessig (argKalender .offen) ⟨2027, 1, 10⟩ 400 none ⟨2017, 5, 5⟩ ⟨2027, 6, 15⟩ false = .nein ∧
    verschuldensklageZulaessig (argKalender .offen) ⟨2027, 1, 10⟩ 400 none ⟨2017, 5, 9⟩ ⟨2027, 5, 10⟩ false = .ja ∧
    verschuldensklageZulaessig (argKalender .offen) ⟨2027, 1, 10⟩ 400 none ⟨2017, 5, 9⟩ ⟨2027, 5, 11⟩ true = .offen ∧
    verschuldensklageZulaessig (argKalender .offen) ⟨2027, 1, 10⟩ 400 none ⟨2017, 5, 9⟩ ⟨2027, 6, 19⟩ true = .nein ∧
    verschuldensklageZulaessig (argKalender .offen) ⟨1998, 7, 1⟩ 0 none ⟨1998, 6, 1⟩ ⟨1999, 1, 5⟩ false = .offen ∧
    verschuldensklageZulaessig (argKalender .offen) ⟨1998, 7, 1⟩ 0 none ⟨1998, 6, 1⟩ ⟨1999, 1, 6⟩ false = .nein := by
  decide +kernel

/-- Beispiel: Der Verschuldensgrund braucht beides, die schuldhafte Zerrüttung und die sittliche Rechtfertigung des Begehrens. -/
example : verschuldensgrund true true = true ∧ verschuldensgrund true false = false := by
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

/-- Frühjahr 2020: Kenntnis am 1. Oktober 2019: die sechs Monate enden rechnerisch am 1. April 2020, mit den 40 Tagen am 11. Mai. Zehnjahresgrenze ab dem
    1. April 2010: rechnerisch 1. April 2020, ob sie gehemmt wird, ist offen. -/
theorem verschuldensklage_fruehjahr2020 :
    verschuldensklageZulaessig (argKalender .offen) ⟨2019, 10, 1⟩ 0 none ⟨2019, 9, 1⟩ ⟨2020, 5, 11⟩ false = .ja ∧
    verschuldensklageZulaessig (argKalender .offen) ⟨2019, 10, 1⟩ 0 none ⟨2019, 9, 1⟩ ⟨2020, 5, 12⟩ false = .nein ∧
    verschuldensklageZulaessig (argKalender .offen) ⟨2019, 12, 1⟩ 0 none ⟨2010, 4, 1⟩ ⟨2020, 4, 1⟩ false = .ja ∧
    verschuldensklageZulaessig (argKalender .offen) ⟨2019, 12, 1⟩ 0 none ⟨2010, 4, 1⟩ ⟨2020, 4, 2⟩ false = .offen ∧
    verschuldensklageZulaessig (argKalender .offen) ⟨2019, 12, 1⟩ 0 none ⟨2010, 4, 1⟩ ⟨2020, 5, 12⟩ false = .nein := by decide +kernel

/-- Schon ein Stillstandstag genügt, dass er sich mit dem Frühjahr 2020 überschneiden kann: dann `offen`. -/
example :
    verschuldensklageZulaessig (argKalender .offen) ⟨2019, 10, 1⟩ 1 none ⟨2019, 9, 1⟩ ⟨2020, 5, 1⟩ false = .offen := by decide +kernel

end AustrianLawLean.EheG.Scheidung
