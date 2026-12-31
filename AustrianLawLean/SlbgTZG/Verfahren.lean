import AustrianLawLean.Tierzucht.Verfahren

/-!
# Salzburger Tierzuchtgesetz 2021: Anerkennung, Zuchtprogramme, Daten (§§ 2, 3, 5, 6, 24)

Gesetzesnummer `20001330`. Fassung: RIS, geltende Fassung am 29. Dezember 2026: § 2 LSB40025152, § 3 LSB40025153, § 5 LSB40025155,
§ 6 LSB40025156, § 24 LSB40025174 (alle seit 1. August 2021).

§ 2 Abs 5 Sbg. TZG 2021 (Auszug): „bei Verlegung des Hauptsitzes an einen außerhalb des Landes Salzburg gelegenen Ort mit Ablauf des sechsten auf die Sitzverlegung folgenden Monats, wenn kein Antrag auf Anerkennung als Zuchtverband oder Zuchtunternehmen bei der für den neuen Hauptsitz zuständigen Behörde gestellt worden ist“

§ 2 Abs 7 Sbg. TZG 2021 (Auszug): „wenn innerhalb von sechs Monaten nach der Verweigerung der Genehmigung des Zuchtprogramms oder nach dem Widerruf des Zuchtprogramms ein Antrag auf Genehmigung einer geänderten Fassung des Zuchtprogramms oder ein anderes Zuchtprogramm eingereicht wird“

§ 5 Abs 3 Sbg. TZG 2021 (Auszug): „Die Durchführung des gemäß Abs 1 angezeigten Zuchtprogramms gilt als genehmigt, wenn die Behörde nicht innerhalb von vier Wochen mitteilt, dass die Untersagung gemäß Abs 2 geprüft wird.“

## Rechtsprechung

Abfragen am 31. Dezember 2026 beim RIS: Suchwort ‚Tierzuchtgesetz‘ in den Entscheidungstexten ergab beim LVwG 3 Treffer (zwei zu § 6
Abs 4 Tir. TZG 2019, einer zum Kärntner Bienenwirtschaftsrecht), beim VwGH 12 und beim VfGH 3; nach den Normangaben der Trefferlisten
betrifft keiner der VwGH- und VfGH-Treffer das hier modellierte Gesetz (frühere Landesgesetze und anderes Recht; Texte nicht gelesen).
Die Normsuchen ‚Sbg TierzuchtG 2021‘ und ‚Slbg TierzuchtG 2021‘ (VwGH-Rechtssätze und LVwG) ergaben 0 Treffer. Die Justiz wurde nicht abgefragt.

## Geltungsbeginn

Die Fassungen gelten laut RIS seit 1. August 2021 (§ 28 Abs 1). Für Ereignisse davor antworten die Funktionen mit Tageseingabe `none`. Zuchtprogramme der beim
Inkrafttreten nach dem Gesetz 2009 rechtmäßig tätigen Zuchtverbände mit Sitz außerhalb Salzburgs gelten als genehmigt (§ 27 Abs 1).

## Lesarten

* § 2 Abs 5 Z 1: „mit dem in der Verständigung angegebenen Stichtag“ heißt im Modell, dass die Anerkennung schon am Stichtag nicht mehr
  besteht, wie am folgenden Tag im zweiten Fall (Gegenlesart: erst mit Ablauf des Stichtags).
* § 2 Abs 5 Z 2: „mit Ablauf des sechsten auf die Sitzverlegung folgenden Monats“ sind die sechs Kalendermonate nach dem Monat der
  Verlegung; die Anerkennung besteht bis zum letzten Tag des sechsten. Ein beim neuen Sitz gestellter Antrag hält sie bis zur
  rechtskräftigen Entscheidung; am Tag der Rechtskraft ist das Ergebnis `offen`.
* § 2 Abs 7: Ob der Entzug vor Ablauf der sechs Monate ausgesprochen werden darf, lässt der Text offen. Ob die sechs Monate eine
  verfahrensrechtliche Frist sind, deren Ende an einem freien Tag rückt (§ 33 Abs 2 AVG), oder eine materiellrechtliche, sagt der Text
  nicht: zwischen beiden Enden `offen`.
* § 2 Abs 6: Die Verordnung (EU) 2016/1012 gilt unmittelbar. Ob sie neben Abs 6 weitere Entzugsfälle kennt, ist nicht gelesen; das
  Modell fragt sie als eigene Eingabe ab.
* § 5 Abs 3 nennt keinen Beginn der vier Wochen; sie laufen im Modell ab dem Einlangen der Anzeige.
* § 5 Abs 3 knüpft die Genehmigung nur an das Ausbleiben der Mitteilung; die Eingabe `verweigerungsgrund` wird für Salzburg nicht gelesen.
  Die weitere Durchführung kann später nach Abs 5 untersagt werden.
* § 3 Abs 6: Die Genehmigung ist ab dem auf das Einlangen folgenden Tag ausgesetzt bzw. erloschen.

## Nicht modelliert

* Die Anerkennungsvoraussetzungen nach Art. 4 der Verordnung (EU) 2016/1012, das Verfahren der beabsichtigten Verweigerung (§ 2 Abs 4)
  und die Stammdaten (§ 2 Abs 2).
* § 3 Abs 4 und 5 (Zuchtprogramme über die Landesgrenze), § 3 Abs 7 (Aussetzung oder Widerruf), § 4 (Änderungen).
* Die Übermittlungen nach § 24 Abs 1 bis 4 und die Sonderregel für Strafregisterauskünfte (§ 24 Abs 7).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 5, 6, 24 Sbg. TZG 2021 (Erlöschen und Entzug der Anerkennung, Überprüfung, Genehmigung durch Schweigen) | `antrag_haelt_die_anerkennung`

namespace AustrianLawLean.SlbgTZG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (endeMitOderOhne)
open AustrianLawLean.Tierzucht.Verfahren
open AustrianLawLean.Tierzucht.Besamung (fuenfJahreLaufen)

/-- Erster Tag der gelesenen Fassungen. -/
def inkraft : Datum := ⟨2021, 8, 1⟩

/-- § 2 Abs 1: Die Anerkennung ist zu erteilen, wenn der Hauptsitz im Land Salzburg ist und die Anforderungen des Art. 4 Abs. 3 lit. b
    bis d der Verordnung erfüllt sind. `tag` ist der Tag der Entscheidung; `none` vor dem Geltungsbeginn.
    @key p2/abs1
    @nicht-modelliert p2/abs2: Stammdaten des Antrags, Formerfordernis
    @nicht-modelliert p2/abs3: Gutachten des Tierzuchtrates, Verfahren
    @nicht-modelliert p2/abs4: Verfahren der beabsichtigten Verweigerung, verweist auf die Fristen der Verordnung (EU), nicht gelesen
    @nicht-modelliert p2/abs8: Datenübermittlung an den Bund
    @nicht-modelliert p2/abs9: Meldung von Änderungen ohne Frist in Zahlen
    @nicht-modelliert p2/abs10: Parteistellung -/
def anerkennungZuErteilen (hauptsitzInSalzburg : Bool) (verordnungsanforderungen : Wertung) (tag : Datum) : Option Wertung :=
  if Datum.lt tag inkraft then none else some (Wertung.und (Wertung.ofBool hauptsitzInSalzburg) verordnungsanforderungen)

example : anerkennungZuErteilen false .ja ⟨2026, 3, 1⟩ = some .nein ∧ anerkennungZuErteilen true .ja ⟨2026, 3, 1⟩ = some .ja
    ∧ anerkennungZuErteilen true .offen ⟨2021, 8, 1⟩ = some .offen ∧ anerkennungZuErteilen true .ja ⟨2021, 7, 31⟩ = none := by
  decide +kernel

/-- § 2 Abs 5 Z 2: Der letzte Tag des sechsten auf die Sitzverlegung folgenden Kalendermonats. -/
def endeSechsterMonat (verlegung : Datum) : Datum :=
  let m := Datum.plusMonate ⟨verlegung.jahr, verlegung.monat, 1⟩ 6
  ⟨m.jahr, m.monat, Datum.tageImMonat m.jahr m.monat⟩

example : endeSechsterMonat ⟨2026, 3, 15⟩ = ⟨2026, 9, 30⟩ ∧ endeSechsterMonat ⟨2026, 8, 31⟩ = ⟨2027, 2, 28⟩
    ∧ endeSechsterMonat ⟨2027, 8, 1⟩ = ⟨2028, 2, 29⟩ := by
  decide +kernel

/-- Die Verlegung des Hauptsitzes aus Salzburg hinaus. -/
structure Sitzverlegung where
  verlegt : Datum
  /-- Tag des Antrags auf Anerkennung bei der für den neuen Hauptsitz zuständigen Behörde. -/
  antragAm : Option Datum
  /-- Tag der Rechtskraft der Entscheidung dieser Behörde. -/
  entschiedenAm : Option Datum
  deriving DecidableEq, Repr

/-- § 2 Abs 5 Z 2: Ist die Salzburger Anerkennung am Tag `tag` nicht durch die Verlegung erloschen? (Andere Gründe, etwa der Entzug,
    sind nicht geprüft.) Ohne Antrag bis zum Ende des sechsten Monats; mit Antrag
    (bis dahin gestellt) bis zur rechtskräftigen Entscheidung.
    @key p2/abs5/satz1
    @key p2/abs5/z2 -/
def nichtDurchVerlegungErloschen (s : Sitzverlegung) (tag : Datum) : Option Wertung :=
  if Datum.lt s.verlegt inkraft || Datum.lt tag s.verlegt then none
  else some <|
    match s.antragAm with
    | some a =>
      if Datum.le a (endeSechsterMonat s.verlegt) then
        match s.entschiedenAm with
        | some e => if Datum.lt tag e then .ja else if Datum.lt e tag then .nein else .offen
        | none => .ja
      else Wertung.ofBool (Datum.le tag (endeSechsterMonat s.verlegt))
    | none =>
      match s.entschiedenAm with
      | some _ => .offen
      | none => Wertung.ofBool (Datum.le tag (endeSechsterMonat s.verlegt))

/-- Ein rechtzeitig gestellter, noch nicht entschiedener Antrag beim neuen Sitz hält die Anerkennung an jedem Tag aufrecht. -/
theorem antrag_haelt_die_anerkennung (v a tag : Datum) (h0 : Datum.lt v inkraft = false) (h1 : Datum.lt tag v = false)
    (ha : Datum.le a (endeSechsterMonat v) = true) :
    nichtDurchVerlegungErloschen ⟨v, some a, none⟩ tag = some .ja := by
  simp [nichtDurchVerlegungErloschen, h0, h1, ha]

/-- Verlegung am 15. März 2026. -/
def beispielVerlegung : Sitzverlegung := ⟨⟨2026, 3, 15⟩, none, none⟩

example : nichtDurchVerlegungErloschen beispielVerlegung ⟨2026, 9, 30⟩ = some .ja
    ∧ nichtDurchVerlegungErloschen beispielVerlegung ⟨2026, 10, 1⟩ = some .nein
    ∧ nichtDurchVerlegungErloschen { beispielVerlegung with antragAm := some ⟨2026, 9, 30⟩ } ⟨2027, 5, 1⟩ = some .ja
    ∧ nichtDurchVerlegungErloschen { beispielVerlegung with antragAm := some ⟨2026, 10, 1⟩ } ⟨2027, 5, 1⟩ = some .nein
    ∧ nichtDurchVerlegungErloschen { beispielVerlegung with antragAm := some ⟨2026, 4, 1⟩, entschiedenAm := some ⟨2026, 6, 1⟩ } ⟨2026, 5, 31⟩ = some .ja
    ∧ nichtDurchVerlegungErloschen { beispielVerlegung with antragAm := some ⟨2026, 4, 1⟩, entschiedenAm := some ⟨2026, 6, 1⟩ } ⟨2026, 6, 2⟩ = some .nein
    ∧ nichtDurchVerlegungErloschen { beispielVerlegung with antragAm := some ⟨2026, 4, 1⟩, entschiedenAm := some ⟨2026, 6, 1⟩ } ⟨2026, 6, 1⟩ = some .offen
    ∧ nichtDurchVerlegungErloschen beispielVerlegung ⟨2026, 3, 14⟩ = none := by
  decide +kernel

/-- § 2 Abs 5 Z 1: Der erste Tag, an dem die Anerkennung nach der Verständigung von der endgültigen Einstellung nicht mehr besteht: der
    angegebene Stichtag, sonst der auf das Einlangen folgende Tag.
    @key p2/abs5/z1 -/
def erloschenAb (einlangen : Datum) (stichtag : Option Datum) : Option Datum :=
  if Datum.lt einlangen inkraft then none else some (stichtag.getD (Datum.plusTage einlangen 1))

example : erloschenAb ⟨2026, 12, 31⟩ none = some ⟨2027, 1, 1⟩
    ∧ erloschenAb ⟨2026, 3, 1⟩ (some ⟨2026, 6, 30⟩) = some ⟨2026, 6, 30⟩ ∧ erloschenAb ⟨2021, 7, 31⟩ none = none := by
  decide +kernel

/-- Gründe des Entzugs der Anerkennung nach § 2 Abs 6. -/
structure Entzugsgruende where
  /-- Z 1: wiederholter, fortwährender oder allgemeiner Verstoß gegen Art. 4 Abs. 3 oder Wegfall der Voraussetzungen. -/
  voraussetzungen : Wertung
  /-- Z 2: Verstöße gegen die Meldepflicht nach § 2 Abs 9. -/
  meldeverstoesse : Nat
  /-- Z 2: Verstöße gegen § 21 Abs 4 oder 5. -/
  berichtsverstoesse : Nat
  /-- Z 3: Genehmigung verweigert oder widerrufen und kein anderes genehmigtes Zuchtprogramm. -/
  programmVerloren : Option Datum
  /-- Z 3, Abs 7: Tag, an dem eine geänderte Fassung oder ein anderes Programm eingereicht wurde. -/
  neuesProgrammAm : Option Datum
  /-- Abs 7: Ein Verfahren zur Genehmigung eines anderen Zuchtprogramms ist bereits anhängig. -/
  anderesVerfahrenAnhaengig : Bool
  /-- Z 4: Entzug vor dem Erlöschen nach Abs 5 Z 2 zur Vermeidung schwerwiegender Beeinträchtigungen erforderlich. -/
  sitzverlegungErforderlich : Wertung
  /-- Ein Fall, in dem die Verordnung (EU) 2016/1012 selbst den Entzug vorsieht (sie gilt unmittelbar; § 2 Abs 5 Wr. TZG 2021 nennt
      die Fälle der Art. 6 und 47 Abs. 1 lit. e der Verordnung). Die Verordnung ist nicht gelesen. -/
  verordnungsfall : Wertung
  deriving DecidableEq, Repr

/-- § 2 Abs 6 Z 3 mit Abs 7: Ist der Entzug wegen des verlorenen Programms geboten? Nein, wenn binnen sechs Monaten eingereicht wird
    oder ein anderes Verfahren anhängig ist; solange die sechs Monate laufen und nichts vorliegt, offen. Ob das Ende an einem freien
    Tag rückt, ist offen: zwischen dem rechnerischen Ende und dem nächsten Werktag `offen`.
    @key p2/abs7 -/
def entzugWegenProgramm (g : Entzugsgruende) (tag : Datum) : Wertung :=
  match g.programmVerloren with
  | none => .nein
  | some v =>
    if Datum.lt v inkraft then .offen
    else if g.anderesVerfahrenAnhaengig then .nein
    else
      let frist := Datum.plusMonate v 6
      let ein := match g.neuesProgrammAm with
        | none => Wertung.nein
        | some e => if Datum.le v e then (endeMitOderOhne frist).rechtzeitig e.toTag else .offen
      match ein with
      | .ja => .nein
      | .offen => .offen
      | .nein => if (endeMitOderOhne frist).rechtzeitig tag.toTag == .nein then .ja else .offen

/-- § 2 Abs 6 und die Fälle der Verordnung (EU) 2016/1012: Ist die Anerkennung zu entziehen? `nein` nur, wenn kein Grund des Abs 6 und
    kein Fall der Verordnung vorliegt.
    @key p2/abs6 -/
def entzugGeboten (g : Entzugsgruende) (tag : Datum) : Wertung :=
  if Datum.lt tag inkraft then .offen
  else Wertung.oder g.voraussetzungen
    (Wertung.oder (Wertung.ofBool (decide (1 ≤ g.meldeverstoesse) || decide (2 ≤ g.berichtsverstoesse)))
      (Wertung.oder (entzugWegenProgramm g tag) (Wertung.oder g.sitzverlegungErforderlich g.verordnungsfall)))

/-- Ein einziger Verstoß gegen die Meldepflicht genügt, was auch immer sonst vorliegt. -/
theorem meldeverstoss_genuegt (g : Entzugsgruende) (tag : Datum) (h0 : Datum.lt tag inkraft = false)
    (h : 1 ≤ g.meldeverstoesse) : entzugGeboten g tag = .ja := by
  have hb : (decide (1 ≤ g.meldeverstoesse) || decide (2 ≤ g.berichtsverstoesse)) = true := by simp [h]
  simp only [entzugGeboten, h0, hb, Wertung.ofBool, Bool.false_eq_true, ite_false]
  cases g.voraussetzungen <;> cases entzugWegenProgramm g tag <;> cases g.sitzverlegungErforderlich <;> cases g.verordnungsfall <;> rfl

/-- Keine Gründe. -/
def beispielGruende : Entzugsgruende := ⟨.nein, 0, 0, none, none, false, .nein, .nein⟩

example : entzugGeboten beispielGruende ⟨2026, 3, 1⟩ = .nein
    ∧ entzugGeboten { beispielGruende with berichtsverstoesse := 1 } ⟨2026, 3, 1⟩ = .nein
    ∧ entzugGeboten { beispielGruende with berichtsverstoesse := 2 } ⟨2026, 3, 1⟩ = .ja
    ∧ entzugGeboten { beispielGruende with meldeverstoesse := 1 } ⟨2026, 3, 1⟩ = .ja
    ∧ entzugGeboten { beispielGruende with programmVerloren := some ⟨2026, 3, 2⟩ } ⟨2026, 9, 2⟩ = .offen
    ∧ entzugGeboten { beispielGruende with programmVerloren := some ⟨2026, 3, 2⟩ } ⟨2026, 9, 3⟩ = .ja
    ∧ entzugGeboten { beispielGruende with programmVerloren := some ⟨2026, 3, 2⟩, neuesProgrammAm := some ⟨2026, 9, 2⟩ } ⟨2027, 1, 4⟩ = .nein
    ∧ entzugGeboten { beispielGruende with programmVerloren := some ⟨2026, 3, 2⟩, neuesProgrammAm := some ⟨2026, 9, 3⟩ } ⟨2027, 1, 4⟩ = .ja
    ∧ entzugGeboten { beispielGruende with programmVerloren := some ⟨2026, 3, 2⟩, anderesVerfahrenAnhaengig := true } ⟨2027, 1, 4⟩ = .nein
    ∧ entzugGeboten { beispielGruende with verordnungsfall := .ja } ⟨2026, 3, 1⟩ = .ja
    ∧ entzugGeboten { beispielGruende with verordnungsfall := .offen } ⟨2026, 3, 1⟩ = .offen := by
  decide +kernel

/-- Sechs Monate, die rechnerisch am Samstag, 5. September 2026, enden: Ein Antrag am Samstag ist rechtzeitig, am Montag offen, am
    Dienstag verspätet. Ohne Antrag ist der Entzug ab Dienstag geboten. -/
example : entzugWegenProgramm { beispielGruende with programmVerloren := some ⟨2026, 3, 5⟩, neuesProgrammAm := some ⟨2026, 9, 5⟩ } ⟨2027, 1, 4⟩ = .nein
    ∧ entzugWegenProgramm { beispielGruende with programmVerloren := some ⟨2026, 3, 5⟩, neuesProgrammAm := some ⟨2026, 9, 7⟩ } ⟨2027, 1, 4⟩ = .offen
    ∧ entzugWegenProgramm { beispielGruende with programmVerloren := some ⟨2026, 3, 5⟩, neuesProgrammAm := some ⟨2026, 9, 8⟩ } ⟨2027, 1, 4⟩ = .ja
    ∧ entzugWegenProgramm { beispielGruende with programmVerloren := some ⟨2026, 3, 5⟩ } ⟨2026, 9, 7⟩ = .offen
    ∧ entzugWegenProgramm { beispielGruende with programmVerloren := some ⟨2026, 3, 5⟩ } ⟨2026, 9, 8⟩ = .ja := by
  decide +kernel

/-- Ränder: Vor dem Geltungsbeginn ist offen; ein Verlust am Tag des Geltungsbeginns wird gerechnet. Ein Antrag am Tag der Verweigerung
    wahrt die Frist, ein früherer ist offen. -/
example : entzugWegenProgramm { beispielGruende with programmVerloren := some ⟨2021, 7, 31⟩ } ⟨2026, 3, 1⟩ = .offen
    ∧ entzugWegenProgramm { beispielGruende with programmVerloren := some ⟨2021, 8, 1⟩ } ⟨2026, 3, 1⟩ = .ja
    ∧ entzugWegenProgramm { beispielGruende with programmVerloren := some ⟨2026, 3, 2⟩, neuesProgrammAm := some ⟨2026, 3, 2⟩ } ⟨2027, 1, 4⟩ = .nein
    ∧ entzugWegenProgramm { beispielGruende with programmVerloren := some ⟨2026, 3, 2⟩, neuesProgrammAm := some ⟨2026, 3, 1⟩ } ⟨2027, 1, 4⟩ = .offen
    ∧ entzugGeboten beispielGruende ⟨2021, 7, 31⟩ = .offen
    ∧ entzugGeboten beispielGruende ⟨2021, 8, 1⟩ = .nein := by
  decide +kernel

/-- Zustand der Genehmigung eines Zuchtprogramms nach § 3 Abs 6. -/
inductive Programmstand where
  /-- Die Mitteilung nach Abs 6 hat noch nicht gewirkt. -/
  | unberuehrt
  | ausgesetzt
  /-- Nach der vorübergehenden Einstellung wurde die Fortsetzung mitgeteilt; ob die Aussetzung damit endet, sagt der Text nicht. -/
  | fortsetzungMitgeteilt
  | erloschen
  deriving DecidableEq, Repr

/-- § 3 Abs 6: Der Stand am Tag `tag` nach dem Einlangen der Mitteilung über die vorübergehende oder endgültige Einstellung. Die
    Wirkung tritt mit dem folgenden Tag ein. Die Fortsetzung verlangt eine vorherige Verständigung.
    @key p3/abs6
    @nicht-modelliert p3/abs1: Genehmigungsvoraussetzungen nach der Verordnung (EU) und Landesgebiet, Wertung
    @nicht-modelliert p3/abs2: Ermessen nach der Verordnung (EU)
    @nicht-modelliert p3/abs3: Gutachten des Tierzuchtrates
    @nicht-modelliert p3/abs4: Programme über die Landesgrenze (anderes Bundesland), nicht modelliert
    @nicht-modelliert p3/abs5: Programme über die Staatsgrenze, verweist auf Art 12 der Verordnung (EU)
    @nicht-modelliert p3/abs7: Aussetzung oder Widerruf, Wertung
    @nicht-modelliert p3/abs8: Parteistellung -/
def programmstand (einlangen : Datum) (endgueltig : Bool) (fortsetzung : Option Datum) (tag : Datum) : Option Programmstand :=
  if Datum.lt einlangen inkraft then none
  else some <|
    if !Datum.lt einlangen tag then .unberuehrt
    else if endgueltig then .erloschen
    else match fortsetzung with
      | some f => if Datum.lt f tag then .fortsetzungMitgeteilt else .ausgesetzt
      | none => .ausgesetzt

example : programmstand ⟨2026, 3, 1⟩ true none ⟨2026, 3, 1⟩ = some .unberuehrt
    ∧ programmstand ⟨2026, 3, 1⟩ true none ⟨2026, 3, 2⟩ = some .erloschen
    ∧ programmstand ⟨2026, 3, 1⟩ false none ⟨2026, 3, 2⟩ = some .ausgesetzt
    ∧ programmstand ⟨2026, 3, 1⟩ false (some ⟨2026, 4, 1⟩) ⟨2026, 4, 1⟩ = some .ausgesetzt
    ∧ programmstand ⟨2026, 3, 1⟩ false (some ⟨2026, 4, 1⟩) ⟨2026, 4, 2⟩ = some .fortsetzungMitgeteilt 
    ∧ programmstand ⟨2021, 7, 31⟩ true none ⟨2026, 1, 1⟩ = none := by
  decide +kernel

/-- § 5 Abs 6 und § 6 Abs 5: Mit Aussetzung, Widerruf oder endgültiger Einstellung im Herkunftsland geht das Recht verloren, das
    Programm in Salzburg durchzuführen. `false` heißt nur, dass diese Bestimmungen es nicht nehmen. Die Funktion gibt nur die
    Aufzählung wieder. `tag` ist der Tag des Ereignisses im Herkunftsland; `none` vor dem Geltungsbeginn.
    @key p5/abs6
    @key p6/abs5 -/
def rechtVerlorenNachHerkunft (ausgesetztOderWiderrufen endgueltigEingestellt : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft then none else some (ausgesetztOderWiderrufen || endgueltigEingestellt)

example : rechtVerlorenNachHerkunft false false ⟨2026, 3, 1⟩ = some false ∧ rechtVerlorenNachHerkunft true false ⟨2021, 8, 1⟩ = some true
    ∧ rechtVerlorenNachHerkunft false true ⟨2026, 3, 1⟩ = some true ∧ rechtVerlorenNachHerkunft true true ⟨2021, 7, 31⟩ = none := by
  decide +kernel

/-- § 5 Abs 2 und 3: Anzeige eines in einem anderen Bundesland anerkannten Zuchtverbands. `einwandTraegt` ist hier die Mitteilung, dass
    die Untersagung geprüft wird (sie braucht keine Begründung).
    @key p5/abs1
    @key p5/abs3
    @nicht-modelliert p5/abs2: Untersagungsgründe, für die Genehmigung durch Schweigen nach Abs 3 nicht maßgeblich; Entscheidung nach Mitteilung ist Wertung
    @nicht-modelliert p5/abs4: Anzeige genehmigter Änderungen
    @nicht-modelliert p5/abs5: spätere Untersagung, Ermessen
    @nicht-modelliert p5/abs7: Parteistellung -/
def anzeige (a : Anzeige) (tag : Datum) : Option Anzeigestand :=
  if Datum.lt a.einlangen inkraft then none else anzeigestand { a with einwandTraegt := .ja, verweigerungsgrund := .nein } tag

example : anzeige beispielAnzeige ⟨2026, 3, 31⟩ = some .giltAlsGenehmigt
    ∧ anzeige { beispielAnzeige with einwandAm := some ⟨2026, 3, 30⟩, einwandTraegt := .nein } ⟨2026, 4, 1⟩ = some .einwandErhoben
    ∧ anzeige { beispielAnzeige with einlangen := ⟨2021, 7, 31⟩ } ⟨2026, 3, 31⟩ = none := by
  decide +kernel

/-- § 6 Abs 2 und 3: Der rechtzeitige und vollständige Antrag lässt den Verweigerungsbescheid außer Kraft treten. Er kann bei der
    Behörde oder bei der zuständigen Behörde des anderen Mitgliedstaates gestellt werden.
    @key p6/abs2
    @key p6/abs3
    @nicht-modelliert p6/abs1: Form und Zustellung der Verweigerung
    @nicht-modelliert p6/abs4: Parteistellung -/
def bescheidAusserKraft (a : Ueberpruefungsantrag) : Option Wertung :=
  if Datum.lt a.unterrichtet inkraft then none else some (wirksam a)

example : bescheidAusserKraft beispielAntrag = some .ja
    ∧ bescheidAusserKraft { beispielAntrag with unterrichtet := ⟨2021, 7, 31⟩ } = none := by
  decide +kernel

/-- § 24 Abs 5: Das Zuchtbuch ist nach Einstellung der Führung am Tag `tag` noch aufzubewahren.
    @key p24/abs5
    @nicht-modelliert p24/abs1: Ermächtigung zur Datenverarbeitung
    @nicht-modelliert p24/abs2: Zulässigkeit der Übermittlung ins Ausland, Wertung
    @nicht-modelliert p24/abs3: Ermächtigung der Zuchtverbände
    @nicht-modelliert p24/abs4: Übermittlung zu Förderungszwecken
    @nicht-modelliert p24/abs7: Sonderregel für Strafregisterauskünfte, frühere Löschung nicht modelliert -/
def zuchtbuchAufzubewahren (einstellung tag : Datum) : Option Bool :=
  if Datum.lt einstellung inkraft || Datum.lt tag einstellung then none else some (fuenfJahreLaufen einstellung tag)

example : zuchtbuchAufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = some true ∧ zuchtbuchAufzubewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = some false
    ∧ zuchtbuchAufzubewahren ⟨2018, 3, 10⟩ ⟨2020, 1, 1⟩ = none := by
  decide +kernel

/-- § 24 Abs 6: Muss eine nach § 24 Abs 1 ermächtigte Stelle am Tag `tag` die personenbezogenen Daten löschen (längstens sieben Jahre nach der letzten
    inhaltlichen Verarbeitung)? `gebunden`: Die Stelle gehört zu denen, die der Absatz nennt. `false` heißt nicht „darf behalten“.
    `none` vor dem Geltungsbeginn.
    @key p24/abs6 -/
def datenZuLoeschen (gebunden : Bool) (letzteVerarbeitung tag : Datum) (verfahrenAnhaengig laengerePflicht : Bool) : Option Bool :=
  if Datum.lt tag inkraft then none
  else some (loeschpflicht gebunden letzteVerarbeitung tag verfahrenAnhaengig laengerePflicht)

example : datenZuLoeschen true ⟨2026, 3, 10⟩ ⟨2033, 3, 10⟩ false false = some false
    ∧ datenZuLoeschen true ⟨2026, 3, 10⟩ ⟨2033, 3, 11⟩ false false = some true
    ∧ datenZuLoeschen false ⟨2026, 3, 10⟩ ⟨2033, 3, 11⟩ false false = some false
    ∧ datenZuLoeschen true ⟨2026, 3, 10⟩ ⟨2033, 3, 11⟩ true false = some false
    ∧ datenZuLoeschen true ⟨2026, 3, 10⟩ ⟨2033, 3, 11⟩ false true = some false
    ∧ datenZuLoeschen true ⟨2010, 1, 1⟩ ⟨2021, 7, 31⟩ false false = none
    ∧ datenZuLoeschen true ⟨2010, 1, 1⟩ ⟨2021, 8, 1⟩ false false = some true := by
  decide +kernel

end AustrianLawLean.SlbgTZG.Verfahren
