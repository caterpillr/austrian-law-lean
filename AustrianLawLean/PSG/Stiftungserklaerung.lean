import AustrianLawLean.PSG.Privatstiftung
import AustrianLawLean.ZPO.Revisionszulaessigkeit502
import AustrianLawLean.ZPO.UebergangRegel

/-!
# Stiftungserklärung: Name, Mindestvermögen, Stiftungsurkunde und Zusatzurkunde (§§ 2, 3 Abs 2, 4, 6, 9 und 10 PSG)

Fassung: RIS, Privatstiftungsgesetz (Gesetzesnummer `10003154`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 2 (`NOR12037008`), § 3 (`NOR12037009`), § 4 (`NOR40022047`), § 6 (`NOR12037012`), § 9 (`NOR12037015`), § 10 (`NOR12037016`).

* **Der Name** muss das Wort Privatstiftung ausgeschrieben enthalten. Er darf nicht irreführen und muss sich von allen eingetragenen Privatstiftungen deutlich unterscheiden.
* **Zwei Urkunden:** Die Stiftungsurkunde kann jeder im Firmenbuch lesen. In einer Zusatzurkunde darf der Stifter manches regeln, das nicht öffentlich werden soll, etwa wer wie viel bekommt.
* **Was für andere wichtig ist, muss in die Stiftungsurkunde:** Vermögen, Zweck, Vorstand, Änderung, Widerruf.
* **Mehrere Stifter** üben ihre Rechte gemeinsam aus, wenn die Stiftungsurkunde nichts anderes sagt.

Zum Vergleich mit früher dient § 4 (`NOR12037010`).

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm und im Volltext zu §§ 2 bis 10 (Justiz). 6 Ob 122/16h ist in den hier wichtigen Teilen im Volltext gelesen, die übrigen als Rechtssätze.

* **OGH RS0127119:** Was nach § 10 Abs 2 in die Stiftungsurkunde gehört, aber in der Zusatzurkunde steht, ist »jedenfalls unwirksam und unbeachtlich«, wenn es der Stiftungsurkunde widerspricht. Umgesetzt in `beachtlich`.
* **OGH RS0116352:** Der Hinweis in der Stiftungsurkunde reicht; die Zusatzurkunde kann auch später errichtet werden.
* **OGH RS0131284** (6 Ob 122/16h): Gemeinsam heißt »einstimmig« und in einem »engen zeitlichen Zusammenhang (maximal einige Tage)«. Nachträglich genehmigen geht nicht. Umgesetzt in `gemeinsamAusgeuebt`.
* **OGH RS0134096:** Soll etwas anderes als Einstimmigkeit gelten, muss das in der Stiftungsurkunde »in deutlicher, zu keinem Zweifel Anlass gebender Weise« stehen.

**Materialien** (Auslegungshilfe): ErläutRV 1132 BlgNR XVIII. GP zu §§ 2 bis 10.

## Befunde

* **Ein falscher Verweis im Gesetz** (`psg_zusatzurkunde`): § 10 Abs 2 nennt für die Angabe zur Zusatzurkunde „§ 9 Abs. 2 Z 6“, die Angabe steht aber in Z 7. Das Modell nimmt Z 7. Siehe `site/fehler/psg-10-abs-2-verweis-9-abs-2-z-6.md`.
* **Eine Vergütung für den Vorstand darf in der Zusatzurkunde stehen, die Regeln über seine Abberufung nicht** (`psg_zusatzurkunde`).
* **Bis Ende 2001 waren es eine Million Schilling** (`psg_mindestvermoegen_frueher`), umgerechnet 72 672,83 Euro und damit etwas mehr als heute.

## Auslegung

* **§ 3 Abs 2:** Für „einige Tage“ nennt der OGH keine Zahl. Am selben Tag ist es sicher gemeinsam, bei mehr als 31 Tagen Abstand sicher nicht. Dazwischen ist das Ergebnis offen.
* **§ 3 Abs 2, Mehrheit genügt:** Ersetzt die Stiftungsurkunde nur die Einstimmigkeit, sagt sie nichts zur Zeit. Kommen die nötigen Erklärungen nicht am selben Tag zusammen, ist das Ergebnis offen.
* **§ 10 Abs 2:** Darf eine Regelung in der Zusatzurkunde stehen, widerspricht sie aber der Stiftungsurkunde, sagen weder das Gesetz noch RS0127119, welche gilt. Das Ergebnis ist offen.
* **§ 4:** Welcher Tag bei der Umstellung auf Euro zählt, die Errichtung oder die Eintragung, sagt § 4 nicht. Der Tag ist eine Eingabe.
* **§ 9 Abs 2:** Die Liste beginnt mit „insbesondere“. Was sie nicht nennt, darf nach den Erläuterungen auch in der Zusatzurkunde stehen; § 10 Abs 2 schließt nur Abs 1 und Abs 2 Z 1 bis 8 aus.

## Zeitlicher Bereich

Das Gesetz gilt seit 1. September 1993. §§ 2, 3, 6, 9 und 10 sind seither unverändert, § 4 gilt so seit 1. Jänner 2002.

## Nicht modelliert

* @nicht-modelliert p6/t1: Wer Letztbegünstigter ist; eine Begriffsbestimmung. Die Folgen stehen in § 36 PSG.
* Form der Stiftungserklärung (§ 39 PSG) und ihre Änderung (§ 33 PSG).
* Die Pflicht, dem Finanzamt auch die Zusatzurkunde vorzulegen (§ 13 Abs 6 KStG 1988).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3 Abs 2, 4, 6, 9 und 10 PSG, OGH RS0116352, RS0127119, RS0131284, RS0134096 (Name, Mindestvermögen, Stiftungsurkunde und Zusatzurkunde, gemeinsames Handeln der Stifter) | `psg_name`, `psg_mindestvermoegen_frueher`, `psg_zusatzurkunde`, `psg_zusatzurkunde_widerspruch`, `psg_stifter_gemeinsam`

namespace AustrianLawLean.PSG.Stiftungserklaerung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Name (§ 2) -/

/-- Der Name einer Privatstiftung. -/
structure Stiftungsname where
  /-- Enthält er das Wort „Privatstiftung“ ohne Abkürzung? -/
  wortAusgeschrieben : Bool
  /-- Unterscheidet er sich deutlich von allen eingetragenen Privatstiftungen? -/
  deutlichVerschieden : Wertung
  /-- Ist er irreführend? -/
  irrefuehrend : Wertung
  deriving DecidableEq, Repr

/-- **§ 2:** Ist der Name zulässig?
    * @key p2/t1 -/
def Stiftungsname.zulaessig (n : Stiftungsname) : Wertung :=
  und (ofBool n.wortAusgeschrieben) (und n.deutlichVerschieden (nicht n.irrefuehrend))

/-! ## Mindestvermögen (§ 4) -/

/-- Ein Betrag in der Währung seiner Zeit. -/
inductive Betrag where
  /-- Euro, in Cent. -/
  | euro (cent : Nat)
  /-- Schilling, in Groschen. -/
  | schilling (groschen : Nat)
  deriving DecidableEq, Repr

/-- **§ 4:** Wie viel Vermögen muss mindestens gewidmet werden? Bis Ende 2001 eine Million Schilling, seither 70 000 Euro. Vor dem 1. September 1993
    gab es das Gesetz noch nicht (`none`).
    * @key p4/t1 -/
def mindestvermoegenAm (tag : KalenderTag) : Option Betrag :=
  if Datum.lt tag.1 ⟨1993, 9, 1⟩ then none
  else if Datum.lt tag.1 ⟨2002, 1, 1⟩ then some (.schilling 100000000)
  else some (.euro Privatstiftung.mindestvermoegen)

/-! ## Stiftungsurkunde und Zusatzurkunde (§ 9 Abs 2, § 10) -/

/-- Was in einer Stiftungserklärung geregelt werden kann. -/
inductive Regelung where
  /-- § 9 Abs 1: Pflichtinhalt. -/
  | pflichtinhalt
  /-- § 9 Abs 2 Z 1: Bestellung, Abberufung, Funktionsdauer und Vertretungsbefugnis des Stiftungsvorstands. -/
  | stiftungsvorstand
  /-- Z 2: Bestellung, Abberufung und Funktionsdauer des Stiftungsprüfers. -/
  | stiftungspruefer
  /-- Z 3: Bestimmung des Gründungsprüfers. -/
  | gruendungspruefer
  /-- Z 4: Aufsichtsrat oder weitere Organe, Personen mit besonderen Aufgaben. -/
  | weitereOrgane
  /-- Z 5: Bestellung, Abberufung und Funktionsdauer des Aufsichtsrats. -/
  | aufsichtsrat
  /-- Z 6: Änderung der Stiftungserklärung. -/
  | aenderung
  /-- Z 7: Angabe, dass eine Zusatzurkunde errichtet ist oder werden kann. -/
  | hinweisAufZusatzurkunde
  /-- Z 8: Vorbehalt des Widerrufs. -/
  | widerrufsvorbehalt
  /-- Z 9: Vergütungen der Stiftungsorgane. -/
  | verguetungen
  /-- Z 10: nähere Bestimmung des Begünstigten oder weiterer Begünstigter. -/
  | naehereBegunstigte
  /-- Z 11: Mindestvermögensstand, den Zuwendungen nicht schmälern dürfen. -/
  | mindestvermoegensstand
  /-- Z 12: Letztbegünstigter. -/
  | letztbegunstigter
  /-- Z 13: innere Ordnung von kollegialen Organen. -/
  | innereOrdnung
  /-- Z 14: weiteres Vermögen über das Mindestvermögen hinaus. -/
  | weiteresVermoegen
  /-- Etwas, das Abs 2 nicht nennt („insbesondere“). -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 10 Abs 2:** Gehört die Regelung zwingend in die Stiftungsurkunde? Ja bei § 9 Abs 1 und Abs 2 Z 1 bis 8.
    * @key p9/abs2/z1
    * @key p9/abs2/z2
    * @key p9/abs2/z3
    * @key p9/abs2/z4
    * @key p9/abs2/z5
    * @key p9/abs2/z6
    * @key p9/abs2/z7
    * @key p9/abs2/z8
    * @key p9/abs2/z9
    * @key p9/abs2/z10
    * @key p9/abs2/z11
    * @key p9/abs2/z12
    * @key p9/abs2/z13
    * @key p9/abs2/z14 -/
def Regelung.nurInStiftungsurkunde : Regelung → Bool
  | .pflichtinhalt | .stiftungsvorstand | .stiftungspruefer | .gruendungspruefer | .weitereOrgane | .aufsichtsrat | .aenderung
  | .hinweisAufZusatzurkunde | .widerrufsvorbehalt => true
  | .verguetungen | .naehereBegunstigte | .mindestvermoegensstand | .letztbegunstigter | .innereOrdnung | .weiteresVermoegen
  | .andere => false

/-- Die zwei Urkunden des § 10. -/
inductive Urkunde where
  | stiftungsurkunde
  | zusatzurkunde
  deriving DecidableEq, Repr

/-- **§ 9 Abs 2, § 10 Abs 2 Satz 1:** Darf die Regelung in dieser Urkunde stehen? In der Stiftungsurkunde alles; in der Zusatzurkunde nur, wenn die
    Stiftungsurkunde auf sie hinweist (§ 9 Abs 2 Z 7) und die Regelung nicht in die Stiftungsurkunde gehört.
    * @key p9/abs2/satz1
    * @key p10/abs2/satz1 -/
def Regelung.zulaessigIn (r : Regelung) (hinweisInStiftungsurkunde : Bool) : Urkunde → Ausgang
  | .stiftungsurkunde => .besteht
  | .zusatzurkunde => if hinweisInStiftungsurkunde && !r.nurInStiftungsurkunde then .besteht else .ausgeschlossen

/-- **§ 10 Abs 2 mit OGH RS0127119:** Zählt eine Regelung, die in der Zusatzurkunde steht? Ohne Hinweis in der Stiftungsurkunde nie. Gehört sie in
    die Stiftungsurkunde und widerspricht sie ihr, zählt sie nicht; ohne Widerspruch hat der OGH es nicht entschieden. Darf sie in der
    Zusatzurkunde stehen, zählt sie, wenn sie der Stiftungsurkunde nicht widerspricht; sonst ist es offen.
    * @key p10/abs2/satz1 -/
def Regelung.beachtlich (r : Regelung) (hinweisInStiftungsurkunde : Bool) (widersprichtStiftungsurkunde : Wertung) : Wertung :=
  if !hinweisInStiftungsurkunde then .nein
  else if !r.nurInStiftungsurkunde then (if widersprichtStiftungsurkunde = .nein then .ja else .offen)
  else if widersprichtStiftungsurkunde = .ja then .nein else .offen

/-- **§ 10 Abs 2 Satz 2, § 12 Abs 2 Z 1:** Muss die Urkunde dem Firmenbuchgericht vorgelegt werden?
    * @key p10/abs2/satz2 -/
def Urkunde.demFirmenbuchgerichtVorzulegen : Urkunde → Bool
  | .stiftungsurkunde => true
  | .zusatzurkunde => false

/-! ## Mehrere Stifter (§ 3 Abs 2) -/

/-- Früheste und späteste Erklärung. -/
private def spanne : List KalenderTag → Nat
  | [] => 0
  | t :: ts =>
    let l := (t :: ts).map (·.1.toTag)
    l.foldl max t.1.toTag - l.foldl min t.1.toTag

/-- **§ 3 Abs 2 mit OGH RS0131284 und RS0134096:** Haben mehrere Stifter ein Recht wirksam ausgeübt? `erklaerungen`: die Tage, an denen Stifter
    zugestimmt haben, je Stifter einer. `genuegen`: wie viele nach der Stiftungsurkunde reichen, wenn sie das deutlich regelt; `none`: keine Regel,
    dann müssen alle gemeinsam handeln. Kommen so viele nicht am selben Tag zusammen, ist es offen. Mehr Erklärungen als Stifter sind unmöglich (`none`).
    * @key p3/abs2 -/
def gemeinsamAusgeuebt (stifter : Nat) (genuegen : Option Nat) (erklaerungen : List KalenderTag) : Option Wertung :=
  if stifter = 0 ∨ stifter < erklaerungen.length then none
  else match genuegen with
    | some n =>
      if erklaerungen.length < max 1 n then some .nein
      else if erklaerungen.any fun t => decide (n ≤ (erklaerungen.filter (·.1 = t.1)).length) then some .ja
      else some .offen
    | none =>
      if erklaerungen.length < stifter then some .nein
      else if spanne erklaerungen = 0 then some .ja
      else if 31 < spanne erklaerungen then some .nein
      else some .offen

/-! ## Sätze und Beispiele -/

/-- **§ 2:** Ein Name mit der Abkürzung PS genügt nie. Mit dem ganzen Wort kommt es auf Verwechslung und Irreführung an. -/
theorem psg_name :
    (∀ a b, (Stiftungsname.mk false a b).zulaessig = .nein) ∧ (Stiftungsname.mk true .ja .nein).zulaessig = .ja ∧
    (Stiftungsname.mk true .nein .nein).zulaessig = .nein ∧ (Stiftungsname.mk true .ja .ja).zulaessig = .nein ∧
    (Stiftungsname.mk true .offen .nein).zulaessig = .offen := by
  refine ⟨fun a b => ?_, by decide⟩
  cases a <;> cases b <;> rfl

/-- **§ 4:** Bis 31. Dezember 2001 eine Million Schilling, ab 1. Jänner 2002 70 000 Euro. -/
theorem psg_mindestvermoegen_frueher :
    mindestvermoegenAm (kt 1993 8 31) = none ∧ mindestvermoegenAm (kt 1993 9 1) = some (.schilling 100000000) ∧
    mindestvermoegenAm (kt 2001 12 31) = some (.schilling 100000000) ∧ mindestvermoegenAm (kt 2002 1 1) = some (.euro 7000000) := by
  decide

/-- **§ 10 Abs 2:** Vergütungen, weitere Begünstigte und Letztbegünstigte dürfen in die Zusatzurkunde, Regeln über den Vorstand, die Änderung und den
    Widerruf nicht. Ohne Hinweis in der Stiftungsurkunde darf nichts hinein. -/
theorem psg_zusatzurkunde :
    Regelung.verguetungen.zulaessigIn true .zusatzurkunde = .besteht ∧ Regelung.naehereBegunstigte.zulaessigIn true .zusatzurkunde = .besteht ∧
    Regelung.letztbegunstigter.zulaessigIn true .zusatzurkunde = .besteht ∧ Regelung.andere.zulaessigIn true .zusatzurkunde = .besteht ∧
    Regelung.stiftungsvorstand.zulaessigIn true .zusatzurkunde = .ausgeschlossen ∧ Regelung.aenderung.zulaessigIn true .zusatzurkunde = .ausgeschlossen ∧
    Regelung.widerrufsvorbehalt.zulaessigIn true .zusatzurkunde = .ausgeschlossen ∧ Regelung.pflichtinhalt.zulaessigIn true .zusatzurkunde = .ausgeschlossen ∧
    Regelung.widerrufsvorbehalt.zulaessigIn false .stiftungsurkunde = .besteht ∧ Regelung.verguetungen.zulaessigIn false .zusatzurkunde = .ausgeschlossen ∧
    Urkunde.stiftungsurkunde.demFirmenbuchgerichtVorzulegen = true ∧ Urkunde.zusatzurkunde.demFirmenbuchgerichtVorzulegen = false := by
  decide

/-- **§ 10 Abs 2, OGH RS0127119:** Ein Widerrufsvorbehalt in der Zusatzurkunde zählt nicht, wenn die Stiftungsurkunde etwas anderes sagt. Schweigt sie,
    ist es offen. Eine Regel über Vergütungen zählt, solange sie der Stiftungsurkunde nicht widerspricht. -/
theorem psg_zusatzurkunde_widerspruch :
    Regelung.widerrufsvorbehalt.beachtlich true .ja = .nein ∧ Regelung.widerrufsvorbehalt.beachtlich true .nein = .offen ∧
    Regelung.widerrufsvorbehalt.beachtlich true .offen = .offen ∧ Regelung.verguetungen.beachtlich true .nein = .ja ∧
    Regelung.verguetungen.beachtlich true .ja = .offen ∧ Regelung.verguetungen.beachtlich true .offen = .offen ∧ Regelung.verguetungen.beachtlich false .nein = .nein := by
  decide

/-- **§ 10 Abs 2:** Was in der Zusatzurkunde stehen darf und der Stiftungsurkunde nicht widerspricht, zählt dort auch. Was dort zählt, darf dort stehen. -/
theorem psg_zulaessig_ist_beachtlich (r : Regelung) (h : Bool) (w : Wertung) :
    (r.zulaessigIn h .zusatzurkunde = .besteht ↔ r.beachtlich h .nein = .ja) ∧
    (r.beachtlich h w = .ja → r.zulaessigIn h .zusatzurkunde = .besteht) := by
  cases r <;> cases h <;> cases w <;> decide

/-- **§ 3 Abs 2, OGH RS0131284:** Zwei Stifter: Einer allein reicht nicht. Am selben Tag reicht es, nach drei Tagen ist es offen, nach fünf Jahren zu spät.
    Lässt die Stiftungsurkunde einen genügen, reicht einer. Genügen zwei von drei, reichen zwei am selben Tag; liegt ein halbes Jahr dazwischen, ist es offen. -/
theorem psg_stifter_gemeinsam :
    gemeinsamAusgeuebt 2 none [kt 2026 3 2] = some .nein ∧ gemeinsamAusgeuebt 2 none [kt 2026 3 2, kt 2026 3 2] = some .ja ∧
    gemeinsamAusgeuebt 2 none [kt 2026 3 5, kt 2026 3 2] = some .offen ∧ gemeinsamAusgeuebt 2 none [kt 2026 3 1, kt 2026 4 1] = some .offen ∧
    gemeinsamAusgeuebt 2 none [kt 2026 3 1, kt 2026 4 2] = some .nein ∧ gemeinsamAusgeuebt 2 none [kt 2021 3 2, kt 2026 3 2] = some .nein ∧
    gemeinsamAusgeuebt 2 (some 1) [kt 2026 3 2] = some .ja ∧ gemeinsamAusgeuebt 3 (some 2) [kt 2026 3 2] = some .nein ∧
    gemeinsamAusgeuebt 3 (some 2) [kt 2026 3 2, kt 2026 9 2] = some .offen ∧ gemeinsamAusgeuebt 3 (some 2) [kt 2026 3 2, kt 2026 3 3] = some .offen ∧
    gemeinsamAusgeuebt 3 (some 2) [kt 2026 3 1, kt 2026 3 2, kt 2026 3 2] = some .ja ∧ gemeinsamAusgeuebt 2 (some 1) [kt 2026 3 2, kt 2026 9 2] = some .ja ∧ gemeinsamAusgeuebt 2 (some 0) [] = some .nein ∧
    gemeinsamAusgeuebt 1 none [kt 2026 3 2, kt 2026 3 2] = none ∧ gemeinsamAusgeuebt 0 none [] = none := by
  decide +kernel

end AustrianLawLean.PSG.Stiftungserklaerung
