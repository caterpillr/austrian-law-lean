import AustrianLawLean.Grundlagen.Pruefabstand

/-!
# Steiermark: Prüfintervalle und Anzeige der Inspektionsstelle (Steiermärkisches Hebeanlagengesetz 2015 – StHebAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Steiermärkisches Landesrecht, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Steiermärkisches
Hebeanlagengesetz 2015 (Gesetzesnummer 20001290): § 2 Abs 2 (`LST40019635`, seit 1. Mai 2016), § 8 Abs 2 (`LST40019641`, seit 1. Mai 2016),
§ 9 (`LST40019642`, seit 1. Mai 2016, unverändert), § 26 Abs 1 (Inkrafttreten: 1. Mai 2016).

Zitate:
* **§ 9 Abs 1:** „Bei Aufzügen, Hebeeinrichtungen für Personen und Hubtischen für die Beförderung von Personen, betretbaren
  Güteraufzügen, Fahrtreppen und Fahrsteigen ist die regelmäßige Überprüfung zumindest einmal jährlich durchzuführen.“
* **§ 9 Abs 2:** „Bei überwachungsbedürftigen Hebeanlagen gemäß § 2 Abs. 2 Z. 1 und Z. 2, deren Lastträger nur an einem Tragmittel
  hängt, ist die regelmäßige Überprüfung zumindest alle 6 Monate durchzuführen.“
* **§ 9 Abs 3:** „Bei nicht betretbaren Güteraufzügen ist die regelmäßige Überprüfung zumindest einmal alle zwei Jahre, wenn es sich
  jedoch um einen Kleingüteraufzug handelt, zumindest einmal alle drei Jahre durchzuführen.“
* **§ 9 Abs 4:** „Die festgelegten Fristen in Abs. 1 und 2 dürfen um höchstens drei Monate überschritten werden, wobei jedoch der
  Stichtag für die regelmäßige Überprüfung, der sich nach der mängelfreien Abnahmeprüfung (§ 6) richtet, unberührt bleibt.“
* **§ 8 Abs 2 Satz 2:** „Wird binnen sechs Monaten nach der ersten positiven Abnahmeprüfung keine Inspektionsstelle angezeigt, hat
  die Behörde auf Kosten der Betreiberin/des Betreibers eine Inspektionsstelle mit der regelmäßigen Überprüfung zu betrauen.“
* **§ 26 Abs 1** (`LST40019659`): „Dieses Gesetz tritt mit dem dritten der Kundmachung folgenden Monatsersten, das ist der 1. Mai 2016, in Kraft.“

## Lesarten

* **Stichtag (Lesart).** Der Stichtag ist der Tag, an dem die regelmäßige Überprüfung fällig wird; der Text sagt nur, dass er sich
  nach der mängelfreien Abnahmeprüfung richtet. Das Modell nimmt ihn als Eingabe und rechnet die Folgestichtage vom ersten an.
* **Zwei Gruppen überschneiden sich (§ 9 Abs 1 und Abs 2).** Ein Aufzug mit dem Lastträger an nur einem Tragmittel fällt unter
  Abs 1 (jährlich) und unter Abs 2 (alle 6 Monate). Beide Sätze sagen „zumindest“; das Modell nimmt die kürzere Frist (sechs
  Monate). Das ist eine Lesart, der Text nennt den Vorrang nicht.
* **Dreimonatsfrist (§ 9 Abs 4).** Sie gilt nur für die Fristen in Abs 1 und 2. Für nichtbetretbare Güteraufzüge (Abs 3) nennt
  der Text keine Verlängerung. Nach dem Stichtag ist das Ergebnis deshalb `offen`, nicht „nein“: Ob eine verspätete Überprüfung
  dort eine Folge hat, sagt der Text nicht.
* **Verschiebung des Endes.** Die gemeinsame Regel der Aufzugsmodule (`Grundlagen/Pruefabstand`, `Grundlagen/Fristende`) verschiebt
  ein Ende auf den nächsten Werktag. Der Text dieses Gesetzes sagt dazu nichts; die Regel ist dort als Lesart begründet.
* **Kleingüteraufzug (§ 9 Abs 3).** Die Einstufung ist eine Eingabe: § 2 Abs 2 Z 4 knüpft den Begriff an Maße und Ausführung des
  Lastträgers, und das Modell kennt diese nicht.

## Geltungsbeginn

Das Gesetz gilt seit dem 1. Mai 2016 (§ 26 Abs 1). Vor diesem Tag ist jedes Ergebnis `offen`. Ob es schon vor seiner Kundmachung
gilt, ist nicht geprüft (das Kundmachungsdatum wurde nicht gelesen). Übergangsbestimmungen: § 25 betrifft nur die Aufzugsprüfer
und berührt die Fristen in §§ 8 und 9 nicht.
Frühjahr 2020: Die Überprüfungsfristen sind Pflichten des Betreibers, keine Verfahrens- oder Gerichtsfristen. Ob die COVID-19-Hemmungen
auf Stichtage im März und April 2020 wirken, ist nicht geprüft; das Modell rechnet ohne Hemmung, und das ist eine Lesart, die im
Paket offen benannt ist.

## Rechtsprechung

Abfrage am 30. 12. 2026 (`ris.py judikatur`, „StHebAG § 9“, je Gericht Justiz, VwGH, LVwG, VfGH): je 0 Treffer; die Titelsuche im
Zwischenspeicher ergab ebenfalls nichts. Keine Rechtssätze zitiert. Für § 8 Abs 2 nicht eigens abgefragt (offen im Paketbericht).

## Befunde

* **Nach dem Stichtag für nichtbetretbare Güteraufzüge keine Verlängerung im Text (`stmk_drei_monate_nicht_fuer_abs3`):** Die
  Dreimonatsfrist des § 9 Abs 4 erfasst Abs 3 nicht. Die Funktion sagt deshalb für jeden Tag nach dem Stichtag `offen`, nicht „nein“.
* **Hubtisch nur für Güter ohne Frist (`stmk_hubtisch_nur_gueter_ungeregelt`):** § 9 nennt Hubtische nur für die Beförderung von
  Personen. Für Güter-Hubtische gibt es in diesem Gesetz keine regelmäßige Frist (`offen`).
* **Die kürzere Frist bei einem Tragmittel (`stmk_ein_tragmittel_sechs_monate`):** Ein Aufzug mit einem Tragmittel braucht eine
  Überprüfung im Abstand von sechs Monaten; die Dreimonatsfrist gilt dann von diesem Stichtag an.

## Nicht modelliert

* Treppenschrägaufzüge: § 9 Abs 1 nennt sie nicht. Sie fallen unter „Aufzüge“ nach § 2 Abs 2 Z 1, wenn ihre Führung mehr als 15°
  geneigt ist; diese Tatfrage ist nicht eingegeben.
* **Fristen, die im Paket fehlen (offen im Paketbericht):** § 18 (Genehmigungsfiktion: drei Monate Entscheidungsfrist im Verfahren nach
  § 17 Abs 2); § 20 (Erstprüfung bestehender Anlagen mit eigener Tabelle: bis 1966 ein Jahr, 1967 bis 1976 zwei Jahre, 1977 bis 1999
  und Umbau drei Jahre ab Inkrafttreten, dazu Nachrüstung nach Risikostufe in fünf oder sieben Jahren). Die Zeilen unterscheiden sich
  von der Salzburger Verordnung (dort 1967 bis 1983) und sind deshalb nicht übernommen.
* § 23 (Geldstrafen bis 20.000 und 10.000 Euro), § 17 (Inspektionsstellen, Akkreditierung).
* § 2 Abs 2 Z 1 bis 13 (Begriffe), § 3 bis § 7 (Einbau, Abnahme, Bewilligung, Unterlagen, Aufzugsbuch), § 8 Abs 1 und Abs 3 bis 7
  (Prüfbescheinigung, Mängel, außerordentliche Überprüfung), § 10 bis § 16 und § 19, § 21 bis § 25a (Pflichten, Betriebskontrolle,
  Außerbetriebnahme, Wärter, Betreuungsunternehmen, Bestand, Verweise, EU-Recht). Die Fristen für Mängelbehebung (§ 8 Abs 4) hängen an
  einem Bescheid oder einer Nachfrist im Prüfergebnis und sind hier nicht formalisiert.
-/

namespace AustrianLawLean.StmkHebAG.Pruefintervalle

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Pruefabstand
open AustrianLawLean.Grundlagen.Fristende

/-- Die Gruppen nach § 9 und die Lücken des Gesetzes. Der Lastträger an einem Tragmittel betrifft nur Aufzüge und Hebeeinrichtungen
    für Personen (§ 9 Abs 2). -/
inductive Anlage where
  /-- Aufzug nach § 2 Abs 2 Z 1 (auch betretbarer Güteraufzug): jährlich, mit einem Tragmittel alle sechs Monate (Lesart: kürzere Frist). -/
  | aufzug (einTragmittel : Bool)
  /-- Hebeeinrichtung für Personen nach § 2 Abs 2 Z 2: wie Aufzug. -/
  | hebeeinrichtungPersonen (einTragmittel : Bool)
  /-- Hubtisch für die Beförderung von Personen (§ 9 Abs 1): jährlich. -/
  | hubtischPersonen
  /-- Fahrtreppe nach § 2 Abs 2 Z 5 oder Fahrsteig nach Z 7 (§ 9 Abs 1): jährlich. -/
  | fahrtreppeOderFahrsteig
  /-- Nichtbetretbarer Güteraufzug (§ 9 Abs 3): alle zwei Jahre, Kleingüteraufzug alle drei Jahre. Die Einstufung ist eine Eingabe. -/
  | gueterNichtBetretbar (kleingueter : Bool)
  /-- Hubtisch nur für Güter: keine Gruppe des § 9. -/
  | hubtischNurGueter
  deriving DecidableEq, Repr

/-- Fassung ab dem Inkrafttreten (§ 26 Abs 1). -/
def fassungAb : Datum := ⟨2016, 5, 1⟩

/-- Abstand der regelmäßigen Überprüfung in Monaten nach § 9; `none`: keine Gruppe des Paragraphen. -/
def intervallMonate : Anlage → Option Nat
  | .aufzug e | .hebeeinrichtungPersonen e => some (if e then 6 else 12)
  | .hubtischPersonen | .fahrtreppeOderFahrsteig => some 12
  | .gueterNichtBetretbar k => some (if k then 36 else 24)
  | .hubtischNurGueter => none

/-- Ist die regelmäßige Überprüfung am Tag `tag` zum Stichtag `stichtag` rechtzeitig? Vor dem Inkrafttreten `offen`; Hubtische nur
    für Güter `offen`; nichtbetretbare Güteraufzüge: am Stichtag oder davor „ja“, danach `offen` (§ 9 Abs 4 gilt für sie nicht);
    sonst bis drei Monate nach dem Stichtag „ja“, nach dem verschobenen Ende „nein“, dazwischen `offen`. -/
def rechtzeitig (anlage : Anlage) (stichtag tag : Datum) : Wertung :=
  if stichtag.lt fassungAb then .offen
  else match anlage with
    | .hubtischNurGueter => .offen
    | .gueterNichtBetretbar _ => if tag.le stichtag then .ja else .offen
    | _ => rechtzeitigZumStichtag stichtag tag

/-- Der `k`-te Folgestichtag, vom ersten Stichtag an gerechnet (der Stichtag bleibt unberührt). -/
def folgeStichtag (anlage : Anlage) (erster : Datum) (k : Nat) : Option Datum :=
  (intervallMonate anlage).map fun m => naechsterStichtag erster m k

/-- Anzeige der Inspektionsstelle innerhalb von sechs Monaten nach der ersten positiven Abnahmeprüfung (§ 8 Abs 2 Satz 2).
    Bleibt sie aus, betraut die Behörde eine Inspektionsstelle. Die Verschiebung ist die gemeinsame Lesart (`Grundlagen/Fristende`). -/
def anzeigeRechtzeitig (abnahme tag : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (abnahme.plusMonate 6) tag

/-! ## Sätze und Beispiele -/

/-- Für nichtbetretbare Güteraufzüge ist nach dem Stichtag nie „ja“ und nie „nein“ im Text gedeckt. -/
theorem nicht_betretbar_nach_stichtag_offen (k : Bool) (s t : Datum) (hs : s.lt fassungAb = false) (ht : t.le s = false) :
    rechtzeitig (.gueterNichtBetretbar k) s t = .offen := by
  unfold rechtzeitig
  simp [hs, ht]

/-- Ohne Frist im Text (Hubtisch nur für Güter) ist nie etwas „nein“. -/
theorem stmk_hubtisch_nur_gueter_offen (s t : Datum) : rechtzeitig .hubtischNurGueter s t = .offen := by
  unfold rechtzeitig
  split <;> simp

/-- Beispiele Aufzug mit einem Tragmittel: Stichtag 10. August 2026 (Montag), Dreimonatsfrist bis 10. November 2026 (Dienstag). -/
example : rechtzeitig (.aufzug true) ⟨2026, 8, 10⟩ ⟨2026, 11, 10⟩ = .ja := by decide +kernel
example : rechtzeitig (.aufzug true) ⟨2026, 8, 10⟩ ⟨2026, 11, 11⟩ = .nein := by decide +kernel

/-- Beispiel jährlich, dieselbe Dreimonatsfrist. -/
example : rechtzeitig (.aufzug false) ⟨2026, 8, 10⟩ ⟨2026, 11, 11⟩ = .nein := by decide +kernel

/-- Beispiel Verschiebung: Stichtag 20. November 2026 (Freitag), Ende am Samstag 20. Februar 2027, verschoben auf Montag 22. Februar. -/
example : rechtzeitig .hubtischPersonen ⟨2026, 11, 20⟩ ⟨2027, 2, 20⟩ = .ja := by decide +kernel
example : rechtzeitig .hubtischPersonen ⟨2026, 11, 20⟩ ⟨2027, 2, 22⟩ = .offen := by decide +kernel
example : rechtzeitig .hubtischPersonen ⟨2026, 11, 20⟩ ⟨2027, 2, 23⟩ = .nein := by decide +kernel

/-- Nichtbetretbarer Güteraufzug: am Stichtag „ja“, am folgenden Tag `offen` (keine Verlängerung im Text). -/
example : rechtzeitig (.gueterNichtBetretbar false) ⟨2026, 8, 10⟩ ⟨2026, 8, 10⟩ = .ja := by decide +kernel
example : rechtzeitig (.gueterNichtBetretbar false) ⟨2026, 8, 10⟩ ⟨2026, 8, 11⟩ = .offen := by decide +kernel

/-- Vor dem Inkrafttreten ist nichts entschieden. -/
example : rechtzeitig (.aufzug false) ⟨2016, 4, 30⟩ ⟨2016, 4, 30⟩ = .offen := by decide +kernel

/-- Anzeige: Abnahme 10. August 2026, Frist bis 10. Februar 2027 (Mittwoch) „ja“, am folgenden Tag „nein“. -/
example : anzeigeRechtzeitig ⟨2026, 8, 10⟩ ⟨2027, 2, 10⟩ = .ja := by decide +kernel
example : anzeigeRechtzeitig ⟨2026, 8, 10⟩ ⟨2027, 2, 11⟩ = .nein := by decide +kernel

end AustrianLawLean.StmkHebAG.Pruefintervalle
