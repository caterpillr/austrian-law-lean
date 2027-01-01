import AustrianLawLean.BgldVertragsschablonenV.Schablonen
import AustrianLawLean.KrntStBesG.Vertraege

/-!
# Vertragsschablonen für Leitungsorgane: Burgenland, Kärnten, Oberösterreich, Steiermark (gemeinsame Regeln)

Quellen: RIS, Landesrecht, geltende Fassung am 1. Jänner 2027 (Abruf 1. Jänner 2027): Kärntner Vertragsschablonenverordnung
(K-VSV, Gesetzesnummer `20000325`), Oö. Landes-Vertragsschablonenverordnung (`20000137`), Steiermärkische
Vertragsschablonenverordnung (`20000537`); die burgenländische Verordnung steht in `BgldVertragsschablonenV.Schablonen`.

Fassung: K-VSV § 1 (`LKT40012313`), § 2 (`LKT40012314`), § 3 (`LKT40015511`, seit 10. 4. 2021), § 4 (`LKT40012316`), § 5
(`LKT40012317`); Oö. L-VV § 1 (`LOO40001970`), § 2 (`LOO40019270`, seit 17. 11. 2018), § 3 (`LOO40001972`), § 4 (`LOO40001973`);
Stmk § 1 (`LST40008753`), § 2 (`LST40008754`), § 3 (`LST40008755`), § 4 (`LST40008756`).

Die Verordnungen sagen, was in einem Anstellungsvertrag vereinbart werden darf oder muss. Ein `ja` heißt immer nur: Diese Grenze ist
eingehalten, nicht, dass der Vertrag im Ganzen zulässig ist. Wer unter die Verordnung fällt (§ 1), ist derselbe Kreis wie beim
jeweiligen Stellenbesetzungsgesetz. Beträge sind Eingaben in Cent.

## Geltungsbeginn

Kärnten: seit 1. 12. 2018 (§ 5); § 3 in der heutigen Fassung seit 10. 4. 2021. Nach der Vorfassung unterscheidet sich nur
die Kündigungsklausel der Z 1; die anderen hier gerechneten Regeln galten auch damals. Oberösterreich: § 2 in der heutigen Fassung seit
17. 11. 2018, die Vorfassung ist nicht gelesen. Steiermark: seit 31. 1. 2009 (§ 4). Vor diesen Tagen steht `offen`.

## Rechtsprechung

Zu den Stellenbesetzungsgesetzen ergab die RIS-Suche (Vwgh, Lvwg, Vfgh am 31. 12. 2026, Justiz-Entscheidungstexte am 1. 1. 2027) keine
Entscheidung; zu den Verordnungen selbst wurde nicht gesondert gesucht.

## Befunde

* In allen drei Verordnungen gilt: höchstens fünf Jahre Befristung (oder die gesetzliche Frist), höchstens 36 Werktage Urlaub, Fortzahlung
  bei Krankheit höchstens sechs Monate, Unfallversicherung höchstens ein (Tod) oder zwei (dauernde Invalidität) Jahresbezüge.
* Die Kärntner Verordnung kennt keine Grenze von 10 % für Pensionsbeiträge: Sie verweist auf das ASVG; eine zusätzliche Pension ist zu
  begründen und hat sich am Kärntner Bezügegesetz zu orientieren. Die 10 % stehen in Oberösterreich, der Steiermark und im Burgenland.
* Die steirische Verordnung sagt nichts über Abfertigungen unter dem BMSVG; Oberösterreich und Burgenland verbieten sie dann.

## Nicht modelliert

* § 1 (Geltungsbereich), § 2 Abs 1 und 2 (Pflichten der Organe, Schriftform): siehe das jeweilige Stellenbesetzungsgesetz.
* Vertragsinhalte ohne Zahl (Aufgaben, Arbeitszeit, Dienstwagen, Reisen, Dienstort, Konzernfunktionen, Nebenbeschäftigung, Diensterfindungen,
  Meldepflichten, Verschwiegenheit, Konkurrenzklausel) und Branchenüblichkeit: Wertungen.

## Stellen

@nicht-modelliert 20000325/p1@LKT40012313: Geltungsbereich; entspricht § 1 K-StBesG, siehe `KrntStBesG.Vertraege.geltung`.
@nicht-modelliert 20000325/p2@LKT40012314: Begriffe (Anstellungsvertrag, Dienstnehmer); ohne Frist oder Zahl.
@nicht-modelliert 20000325/p5@LKT40012317: Inkrafttreten; als Tag in `seit`.
@nicht-modelliert 20000137/p1@LOO40001970: Geltungsbereich; siehe `OoeStBesG.Vertraege.ooeLandesunternehmung`.
@nicht-modelliert 20000137/p4@LOO40001973: Inkrafttreten nach der Kundmachung; die Grenzen werden erst ab der Fassung von § 2 (17. 11. 2018) gerechnet.
@nicht-modelliert 20000537/p1@LST40008753: Geltungsbereich; siehe `StBesG.Geltungsbereich.stmkGeltung`.
@nicht-modelliert 20000537/p4@LST40008756: Inkrafttreten am 31. 1. 2009; als Tag in `seit`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Vertragsschablonen Kärnten, Oberösterreich, Steiermark (Befristung, Kündigung, Unfallversicherung, Urlaub, Fortzahlung, Abfertigung, Pension) | `vertragsschablonen_befristung_le_60`, `vertragsschablonen_bgld_urlaub`

namespace AustrianLawLean.Vertragsschablonen.Schema

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BgldVertragsschablonenV.Schablonen (grenze Fall kuendigungsEnde urlaubVerjaehrtNach)

/-- Die vier Länder mit Vertragsschablonen in diesem Modell. -/
inductive Land where
  | burgenland
  | kaernten
  | oberoesterreich
  | steiermark
  deriving DecidableEq, Repr

/-- Tag, ab dem die Grenzen des Landes gerechnet werden (siehe „Geltungsbeginn“). -/
def seit : Land → Datum
  | .burgenland => ⟨2020, 2, 6⟩
  | .kaernten => ⟨2018, 12, 1⟩
  | .oberoesterreich => ⟨2018, 11, 17⟩
  | .steiermark => ⟨2009, 1, 31⟩

/-- Tag, ab dem die Unfallversicherungsgrenze gerechnet wird (Burgenland: erst seit 21. 10. 2020). -/
def unfallSeit : Land → Datum
  | .burgenland => ⟨2020, 10, 21⟩
  | l => seit l

/-- Tag, ab dem die Kündigungsklausel in dieser Form gilt (Kärnten: erst seit 10. 4. 2021). -/
def kuendigungSeit : Land → Datum
  | .kaernten => ⟨2021, 4, 10⟩
  | l => seit l

/-- Ob der Vertrag (Abschluss am Tag `abschluss`) in den gerechneten Zeitraum fällt. -/
def gilt (land : Land) (abschluss : Datum) : Bool := Datum.le (seit land) abschluss

/-- Laufzeit (§ 3 Abs 3 Z 1 K-VSV, § 2 Abs 3 Z 1 Oö und Stmk): „entweder die in Gesetzen … vorgesehene Frist oder eine Frist von
längstens fünf Jahren“. In Kärnten legt § 2 Abs 4 K-StBesG fest, dass die gesetzliche Frist zu vereinbaren ist
(`KrntStBesG.Vertraege.befristungZulaessig`). In Oberösterreich und der Steiermark lässt der Wortlaut beides zu: eine andere Frist als
die gesetzliche bis fünf Jahre ist `offen`. `gesetzlich` ist die gesetzliche Frist in Monaten, `none` wenn es keine gibt.
@key 20000325/p3@LKT40015511/abs3/z1
@key 20000137/p2@LOO40019270/abs3/z1
@key 20000537/p2@LST40008754/abs3/z1 -/
def befristungGewahrt (land : Land) (abschluss : Datum) (gesetzlich : Option Nat) (monate : Nat) : Wertung :=
  if !gilt land abschluss then offen
  else match land, gesetzlich with
    | .kaernten, g => AustrianLawLean.KrntStBesG.Vertraege.befristungZulaessig abschluss g monate
    | .burgenland, g => AustrianLawLean.BgldVertragsschablonenV.Schablonen.befristungGewahrt abschluss g monate
    | _, some f => if monate = f then ja else if monate ≤ 60 then offen else nein
    | _, none => if monate ≤ 60 then ja else nein

/-- **Beispiel:** Fünf Jahre gehen, 61 Monate nicht; in Oberösterreich ist bei gesetzlich 36 Monaten eine Vereinbarung von 48 Monaten offen,
in Kärnten unzulässig. -/
theorem vertragsschablonen_befristung_beispiel :
    befristungGewahrt .oberoesterreich ⟨2026, 3, 2⟩ none 60 = ja ∧ befristungGewahrt .steiermark ⟨2026, 3, 2⟩ none 61 = nein ∧
      befristungGewahrt .oberoesterreich ⟨2026, 3, 2⟩ (some 36) 48 = offen ∧
      befristungGewahrt .oberoesterreich ⟨2026, 3, 2⟩ (some 36) 36 = ja ∧
      befristungGewahrt .oberoesterreich ⟨2026, 3, 2⟩ (some 36) 61 = nein ∧
      befristungGewahrt .kaernten ⟨2026, 3, 2⟩ (some 36) 48 = nein ∧
      befristungGewahrt .kaernten ⟨2018, 11, 30⟩ none 12 = offen ∧ befristungGewahrt .steiermark ⟨2009, 1, 30⟩ none 12 = offen ∧
      befristungGewahrt .steiermark ⟨2009, 1, 31⟩ none 12 = ja := by
  decide

/-- Ohne gesetzliche Frist ist in Oberösterreich und der Steiermark keine zulässige Befristung länger als 60 Monate. -/
theorem vertragsschablonen_befristung_le_60 (d : Datum) (n : Nat) (h : befristungGewahrt .oberoesterreich d none n = ja) : n ≤ 60 := by
  unfold befristungGewahrt at h
  cases hd : gilt .oberoesterreich d <;> simp [hd] at h
  exact h

/-- Kündigung aus anderem wichtigem Grund: frühestes Vertragsende bei halbjähriger Frist zum Quartalsende (Klausel wie in der
burgenländischen Verordnung). `none`, wenn der Vertrag vor dem Tag `kuendigungSeit` geschlossen wurde.
@key 20000325/p3@LKT40015511/abs3/z1
@key 20000137/p2@LOO40019270/abs3/z1
@key 20000537/p2@LST40008754/abs3/z1 -/
def kuendigungsEnde? (land : Land) (abschluss zugang : Datum) : Option Datum :=
  if Datum.le (kuendigungSeit land) abschluss then some (kuendigungsEnde zugang) else none

/-- **Beispiel:** Zugang am 1. Juli 2027 wirkt zum 31. März 2028; ein Kärntner Vertrag von vor dem 10. 4. 2021 ist nicht gerechnet. -/
theorem vertragsschablonen_kuendigung_beispiel :
    kuendigungsEnde? .oberoesterreich ⟨2026, 3, 2⟩ ⟨2027, 7, 1⟩ = some ⟨2028, 3, 31⟩ ∧
      kuendigungsEnde? .kaernten ⟨2021, 4, 9⟩ ⟨2027, 7, 1⟩ = none ∧
      kuendigungsEnde? .kaernten ⟨2021, 4, 10⟩ ⟨2027, 6, 30⟩ = some ⟨2027, 12, 31⟩ := by
  decide

/-- Unfallversicherung: höchstens ein Jahresbezug (Tod) oder zwei (dauernde Invalidität), ohne erfolgsabhängige Leistungen und
Sachzuwendungen.
@key 20000325/p3@LKT40015511/abs3/z6
@key 20000137/p2@LOO40019270/abs3/z6
@key 20000537/p2@LST40008754/abs3/z6 -/
def unfallsummeGewahrt (land : Land) (abschluss : Datum) (fall : Fall) (summeCent jahresbezugCent : Nat) : Wertung :=
  grenze (Datum.le (unfallSeit land) abschluss)
    (decide (summeCent ≤ (match fall with | .tod => 1 | .invaliditaet => 2) * jahresbezugCent))

/-- **Beispiel:** 100 000 für den Tod bei 100 000 Jahresbezug gehen, ein Cent mehr nicht; für Invalidität das Doppelte. -/
theorem vertragsschablonen_unfall_beispiel :
    unfallsummeGewahrt .kaernten ⟨2026, 3, 2⟩ .tod 10000000 10000000 = ja ∧
      unfallsummeGewahrt .kaernten ⟨2026, 3, 2⟩ .tod 10000001 10000000 = nein ∧
      unfallsummeGewahrt .steiermark ⟨2026, 3, 2⟩ .invaliditaet 20000000 10000000 = ja ∧
      unfallsummeGewahrt .steiermark ⟨2026, 3, 2⟩ .invaliditaet 20000001 10000000 = nein ∧
      unfallsummeGewahrt .burgenland ⟨2020, 10, 20⟩ .tod 1 2 = offen := by
  decide

/-- Urlaub: höchstens 36 Werktage im Jahr.
@key 20000325/p3@LKT40015511/abs3/z12
@key 20000137/p2@LOO40019270/abs3/z12
@key 20000537/p2@LST40008754/abs3/z12 -/
def urlaubGewahrt (land : Land) (abschluss : Datum) (werktage : Nat) : Wertung :=
  grenze (gilt land abschluss) (decide (werktage ≤ 36))

/-- **Beispiel:** 36 Werktage gehen, 37 nicht. -/
theorem vertragsschablonen_urlaub_beispiel :
    urlaubGewahrt .kaernten ⟨2026, 3, 2⟩ 36 = ja ∧ urlaubGewahrt .kaernten ⟨2026, 3, 2⟩ 37 = nein ∧
      urlaubGewahrt .oberoesterreich ⟨2018, 11, 16⟩ 1 = offen := by
  decide

/-- Letzter Tag, an dem Urlaub aus dem Jahr `jahr` nach der zu vereinbarenden Klausel noch besteht (zwei Jahre ab Jahresende).
@key 20000325/p3@LKT40015511/abs3/z12
@key 20000137/p2@LOO40019270/abs3/z12
@key 20000537/p2@LST40008754/abs3/z12 -/
def urlaubBis (jahr : Nat) : Datum := urlaubVerjaehrtNach jahr

/-- Fortzahlung bei Krankheit, Arbeitsunfall oder Berufskrankheit: höchstens sechs Monate.
@key 20000325/p3@LKT40015511/abs3/z13
@key 20000137/p2@LOO40019270/abs3/z13
@key 20000537/p2@LST40008754/abs3/z13 -/
def fortzahlungGewahrt (land : Land) (abschluss : Datum) (monate : Nat) : Wertung :=
  grenze (gilt land abschluss) (decide (monate ≤ 6))

/-- **Beispiel:** Sechs Monate gehen, sieben nicht. -/
theorem vertragsschablonen_fortzahlung_beispiel :
    fortzahlungGewahrt .steiermark ⟨2026, 3, 2⟩ 6 = ja ∧ fortzahlungGewahrt .steiermark ⟨2026, 3, 2⟩ 7 = nein := by
  decide

/-- Abfertigung in Oberösterreich (wie Burgenland): unter dem BMSVG ist jede Vereinbarung unzulässig (lit c); sonst höchstens wie nach dem
Angestelltengesetz (`hoechstCent`, Eingabe) oder die Übernahme einer alten Regelung bei Weiterbestellung (`uebernahmeAlt`).
@key 20000137/p2@LOO40019270/abs3/z14 -/
def ooeAbfertigungGewahrt (abschluss : Datum) (bmsvg uebernahmeAlt : Bool) (vereinbartCent hoechstCent : Nat) : Wertung :=
  grenze (gilt .oberoesterreich abschluss) (if bmsvg then vereinbartCent == 0 else uebernahmeAlt || decide (vereinbartCent ≤ hoechstCent))

/-- Abfertigung in der Steiermark (lit a und b): höchstens wie nach dem Angestelltengesetz oder die Übernahme einer alten Regelung bei
Weiterbestellung. Zum BMSVG sagt die Verordnung nichts.
@key 20000537/p2@LST40008754/abs3/z14 -/
def stmkAbfertigungGewahrt (abschluss : Datum) (uebernahmeAlt : Bool) (vereinbartCent hoechstCent : Nat) : Wertung :=
  grenze (gilt .steiermark abschluss) (uebernahmeAlt || decide (vereinbartCent ≤ hoechstCent))

/-- Abfertigungsklausel in Kärnten (Z 14): Ist das Dienstverhältnis nicht vor dem 1. 1. 2003 begründet worden, muss das BMSVG vereinbart
werden. Wurde es vorher begründet, verlangt Z 14 nichts; ob dann BMSVG vereinbart werden darf, sagt der Text nicht: `offen`. Beträge nennt
die Kärntner Verordnung nicht.
@key 20000325/p3@LKT40015511/abs3/z14 -/
def krntBmsvgGewahrt (abschluss : Datum) (begruendetVor2003 bmsvgVereinbart : Bool) : Wertung :=
  if !gilt .kaernten abschluss then offen
  else if begruendetVor2003 then offen else if bmsvgVereinbart then ja else nein

/-- **Beispiel:** Neues Dienstverhältnis: ohne BMSVG unzulässig; altes: offen. Oberösterreich verbietet die Abfertigung unter dem BMSVG, die
Steiermark begrenzt sie nur mit dem Höchstmaß. -/
theorem vertragsschablonen_abfertigung_beispiel :
    krntBmsvgGewahrt ⟨2026, 3, 2⟩ false true = ja ∧ krntBmsvgGewahrt ⟨2026, 3, 2⟩ false false = nein ∧
      krntBmsvgGewahrt ⟨2026, 3, 2⟩ true false = offen ∧
      ooeAbfertigungGewahrt ⟨2026, 3, 2⟩ true false 1 100 = nein ∧ ooeAbfertigungGewahrt ⟨2026, 3, 2⟩ false true 101 100 = ja ∧
      ooeAbfertigungGewahrt ⟨2026, 3, 2⟩ false false 101 100 = nein ∧ ooeAbfertigungGewahrt ⟨2026, 3, 2⟩ false false 100 100 = ja ∧
      stmkAbfertigungGewahrt ⟨2026, 3, 2⟩ false 101 100 = nein ∧ stmkAbfertigungGewahrt ⟨2026, 3, 2⟩ false 100 100 = ja ∧
      stmkAbfertigungGewahrt ⟨2026, 3, 2⟩ true 101 100 = ja := by
  decide

/-- Pensionsbeitrag und Versicherungsprämie zusammen höchstens 10 % des Jahresbruttogehalts (Oberösterreich § 3 Abs 1 Z 4, Steiermark § 3
Abs 1 Z 4; Burgenland § 4 Abs 1 Z 4). In Kärnten gibt es diese Grenze nicht: `offen` (der Text verweist auf das ASVG).
@key 20000137/p3@LOO40001972/abs1/z4
@key 20000537/p3@LST40008755/abs1/z4 -/
def pensionsbeitragGewahrt (land : Land) (abschluss : Datum) (pensionskasseCent praemieCent jahresbruttoCent : Nat) : Wertung :=
  if land = .kaernten then offen
  else grenze (gilt land abschluss) (decide (10 * (pensionskasseCent + praemieCent) ≤ jahresbruttoCent))

/-- **Beispiel:** Genau 10 % gehen, ein Cent mehr nicht; für Kärnten sagt die Verordnung das nicht. -/
theorem vertragsschablonen_pension_beispiel :
    pensionsbeitragGewahrt .oberoesterreich ⟨2026, 3, 2⟩ 500000 500000 10000000 = ja ∧
      pensionsbeitragGewahrt .steiermark ⟨2026, 3, 2⟩ 500000 500001 10000000 = nein ∧
      pensionsbeitragGewahrt .kaernten ⟨2026, 3, 2⟩ 1 1 10000000 = offen := by
  decide

/-- Risiken der freiwilligen Pension: nur Alters-, Invaliditäts- und Hinterbliebenenversorgung, Leistung erst mit der gesetzlichen Pension
(Oberösterreich und Steiermark, § 3 Abs 1 Z 1).
@key 20000137/p3@LOO40001972/abs1/z1
@key 20000537/p3@LST40008755/abs1/z1 -/
def risikenGewahrt (land : Land) (abschluss : Datum) (nurAlterInvaliditaetHinterbliebene anGesetzlichePensionGeknuepft : Bool) : Wertung :=
  if land = .kaernten then offen
  else grenze (gilt land abschluss) (nurAlterInvaliditaetHinterbliebene && anGesetzlichePensionGeknuepft)

/-- **Beispiel:** Beides ist nötig. -/
theorem vertragsschablonen_risiken_beispiel :
    risikenGewahrt .oberoesterreich ⟨2026, 3, 2⟩ true true = ja ∧ risikenGewahrt .oberoesterreich ⟨2026, 3, 2⟩ true false = nein ∧
      risikenGewahrt .steiermark ⟨2026, 3, 2⟩ false true = nein ∧ risikenGewahrt .kaernten ⟨2026, 3, 2⟩ true true = offen := by
  decide

/-- Wartefrist bei erstmaliger Bestellung: Unverfallbarkeit erst nach fünf Jahren (Oberösterreich und Steiermark, § 3 Abs 1 Z 3). Für
Wiederbestellungen sagt die Z 3 nichts: `offen`.
@key 20000137/p3@LOO40001972/abs1/z3
@key 20000537/p3@LST40008755/abs1/z3 -/
def wartefristGewahrt (land : Land) (abschluss : Datum) (erstmalig : Bool) (monate : Nat) : Wertung :=
  if land = .kaernten || !erstmalig then offen else grenze (gilt land abschluss) (decide (60 ≤ monate))

/-- **Beispiel:** 60 Monate genügen, 59 nicht. -/
theorem vertragsschablonen_wartefrist_beispiel :
    wartefristGewahrt .oberoesterreich ⟨2026, 3, 2⟩ true 60 = ja ∧ wartefristGewahrt .steiermark ⟨2026, 3, 2⟩ true 59 = nein ∧
      wartefristGewahrt .oberoesterreich ⟨2026, 3, 2⟩ false 12 = offen ∧ wartefristGewahrt .kaernten ⟨2026, 3, 2⟩ true 12 = offen := by
  decide

/-- Das Burgenland folgt beim Urlaub derselben Regel wie die anderen Länder. -/
theorem vertragsschablonen_bgld_urlaub (d : Datum) (n : Nat) :
    AustrianLawLean.BgldVertragsschablonenV.Schablonen.urlaubGewahrt d n = urlaubGewahrt .burgenland d n := rfl

/-- Das Burgenland folgt bei der Fortzahlung derselben Regel. -/
theorem vertragsschablonen_bgld_fortzahlung (d : Datum) (n : Nat) :
    AustrianLawLean.BgldVertragsschablonenV.Schablonen.fortzahlungGewahrt d n = fortzahlungGewahrt .burgenland d n := rfl

/-- Das Burgenland folgt bei der Unfallversicherung derselben Regel. -/
theorem vertragsschablonen_bgld_unfall (d : Datum) (f : Fall) (s j : Nat) :
    AustrianLawLean.BgldVertragsschablonenV.Schablonen.unfallsummeGewahrt d f s j = unfallsummeGewahrt .burgenland d f s j := rfl

/-- **Beispiel:** Die ersten und die letzten Tage der Geltungsbeginne je Land. -/
theorem vertragsschablonen_beginn_grenzen :
    urlaubGewahrt .kaernten ⟨2018, 12, 1⟩ 36 = ja ∧ urlaubGewahrt .oberoesterreich ⟨2018, 11, 17⟩ 36 = ja ∧
      kuendigungsEnde? .burgenland ⟨2020, 2, 6⟩ ⟨2027, 6, 30⟩ = some ⟨2027, 12, 31⟩ ∧
      befristungGewahrt .oberoesterreich ⟨2026, 3, 2⟩ (some 36) 60 = offen ∧
      ooeAbfertigungGewahrt ⟨2010, 1, 1⟩ false false 1 100 = offen ∧ stmkAbfertigungGewahrt ⟨2010, 1, 1⟩ false 1 100 = ja ∧
      krntBmsvgGewahrt ⟨2018, 11, 30⟩ false true = offen := by
  decide +kernel

end AustrianLawLean.Vertragsschablonen.Schema
