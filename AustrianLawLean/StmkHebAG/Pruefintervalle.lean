import AustrianLawLean.Grundlagen.Pruefabstand

/-!
# Steiermark: Prüfintervalle und Anzeige der Inspektionsstelle (Steiermärkisches Hebeanlagengesetz 2015 – StHebAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Steiermärkisches Landesrecht, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Steiermärkisches
Hebeanlagengesetz 2015 (Gesetzesnummer 20001290): § 2 Abs 2 (`LST40019635`, seit 1. Mai 2016), § 8 Abs 2 (`LST40019641`, seit 1. Mai 2016),
§ 9 (`LST40019642`, seit 1. Mai 2016, unverändert), § 26 Abs 1 (`LST40019659`, Inkrafttreten: 1. Mai 2016).

Zitate:
* **§ 9 Abs 1:** „Bei Aufzügen, Hebeeinrichtungen für Personen und Hubtischen für die Beförderung von Personen, betretbaren
  Güteraufzügen, Fahrtreppen und Fahrsteigen ist die regelmäßige Überprüfung zumindest einmal jährlich durchzuführen.“
* **§ 9 Abs 2:** „Bei überwachungsbedürftigen Hebeanlagen gemäß § 2 Abs. 2 Z. 1 und Z. 2, deren Lastträger nur an einem Tragmittel
  hängt, ist die regelmäßige Überprüfung zumindest alle 6 Monate durchzuführen.“
* **§ 9 Abs 3:** „Bei nicht betretbaren Güteraufzügen ist die regelmäßige Überprüfung zumindest einmal alle zwei Jahre, wenn es sich
  jedoch um einen Kleingüteraufzug handelt, zumindest einmal alle drei Jahre durchzuführen.“
* **§ 9 Abs 4:** „Die festgelegten Fristen in Abs. 1 und 2 dürfen um höchstens drei Monate überschritten werden, wobei jedoch der
  Stichtag für die regelmäßige Überprüfung, der sich nach der mängelfreien Abnahmeprüfung (§ 6) richtet, unberührt bleibt.“
* **§ 8 Abs 2 Satz 3:** „Wird binnen sechs Monaten nach der ersten positiven Abnahmeprüfung keine Inspektionsstelle angezeigt, hat
  die Behörde auf Kosten der Betreiberin/des Betreibers eine Inspektionsstelle mit der regelmäßigen Überprüfung zu betrauen.“
* **§ 23 Abs 1 Z 6** (`LST40019656`, Strafbestimmung): „als Betreiberin/Betreiber einer überwachungsbedürftigen Hebeanlage nicht die in § 9 festgelegten Prüfintervalle einhält“.
* **§ 26 Abs 1** (`LST40019659`): „Dieses Gesetz tritt mit dem dritten der Kundmachung folgenden Monatsersten, das ist der 1. Mai
  2016, in Kraft.“

## Geltungsbeginn

Das Gesetz gilt seit dem 1. Mai 2016 (§ 26 Abs 1). Vor diesem Tag ist jedes Ergebnis `offen`. Ob es schon vor seiner Kundmachung
gilt, ist nicht geprüft (das Kundmachungsdatum wurde nicht gelesen). Übergangsbestimmungen: § 25 Abs 1 lässt am 1. Mai 2016
anhängige Verfahren nach dem alten Recht zu Ende führen (nicht modelliert), Abs 2 und 3 betreffen die Aufzugsprüfer; die Fristen in
§§ 8 und 9 nennt § 25 nicht.
Frühjahr 2020: Die Überprüfungsfristen sind Pflichten des Betreibers, keine Verfahrens- oder Gerichtsfristen. Ob die COVID-19-Hemmungen
auf Stichtage im März und April 2020 wirken, ist nicht geprüft; das Modell rechnet ohne Hemmung, und das ist eine Lesart, die im
Paket offen benannt ist.
Anwendungsbereich: § 1 Abs 2 nimmt Anlagen aus, die dem Bundesrecht unterliegen. Das Modell nimmt an, dass die geprüfte Anlage
keine solche ist (Annahme, keine Eingabe).

## Lesarten

* **Stichtag (Lesart).** Der Stichtag ist der Tag, an dem die regelmäßige Überprüfung fällig wird; der Text sagt nur, dass er sich
  nach der mängelfreien Abnahmeprüfung richtet. Das Modell nimmt ihn als Eingabe und rechnet die Folgestichtage vom ersten an.
* **Zwei Sätze mit „zumindest“ (§ 9 Abs 1 und Abs 2).** Ein Aufzug mit dem Lastträger an nur einem Tragmittel muss nach beiden
  Sätzen überprüft werden. Sechs Monate erfüllen beide; das Modell gibt deshalb den kürzeren Abstand. Das folgt aus dem Wortlaut
  und ist keine Auslegung.
* **Dreimonatsfrist (§ 9 Abs 4).** Sie gilt nur für die Fristen in Abs 1 und 2. Für nichtbetretbare Güteraufzüge (Abs 3) gibt es keine
  Verlängerung; nach dem Stichtag (und dem verschobenen Ende, siehe unten) ist die Überprüfung verspätet (`nein`). Das folgt aus
  § 9 Abs 4 und der Strafnorm § 23 Abs 1 Z 6.
* **Verschiebung des rechnerischen Endes.** Die gemeinsame Regel der Aufzugsmodule (`Grundlagen/Pruefabstand`, `Grundlagen/Fristende`)
  verschiebt ein Ende, das auf einen Samstag, Sonntag oder Feiertag fällt, auf den nächsten Werktag, mit § 33 Abs 2 AVG als
  Maßstab. Der Text dieses Gesetzes sagt dazu nichts; zwischen rechnerischem und verschobenem Ende ist das Ergebnis `offen`.
* **Kleingüteraufzug (§ 9 Abs 3, Eingabe `kleingueter`).** § 2 Abs 2 Z 4 knüpft den Begriff an Maße und Ausführung des Lastträgers.
  Das Modell kennt diese nicht und übernimmt die Einstufung als Eingabe.
* **Güteraufzüge (§ 2 Abs 2 Z 3 und 4).** Ein Güteraufzug nach Z 3 hat seine Steuereinrichtungen nicht im Lastträger; über die
  Betretbarkeit sagt Z 3 nichts. Ist der Lastträger betretbar, gilt § 9 Abs 1 (jährlich, `betretbarerGueteraufzug`); die
  Halbjahresfrist des Abs 2 erfasst nur Z 1 und Z 2. Nicht betretbare fallen unter Abs 3, die Kleingüteraufzüge (Z 4) mit drei
  Jahren. Betretbarkeit und Einstufung sind Eingaben.
* **Anzeige (§ 8 Abs 2 Satz 3).** Der Satz verpflichtet den Betreiber zu keiner Frist. Er löst nur aus, dass die Behörde eine
  Inspektionsstelle betrauen muss, wenn bis zum Ende der sechs Monate nichts angezeigt ist (`behoerdeMussBetrauen`).

## Rechtsprechung

Abfrage am 29. 12. 2026 (`ris.py judikatur`, ‚StHebAG § 9‘, je Gericht Justiz, VwGH, LVwG, VfGH): je 0 Treffer; die Titelsuche im
Zwischenspeicher ergab ebenfalls nichts. Keine Rechtssätze zitiert. Für § 8 Abs 2 nicht eigens abgefragt (offen im Paketbericht).

## Befunde

* **Für nichtbetretbare Güteraufzüge gibt es keine Verlängerung:** Die Dreimonatsfrist des § 9 Abs 4 erfasst Abs 3
  nicht. Ihr Ende ist der Stichtag, nur ein freier Tag verschiebt es (Lesart); danach ist die Antwort „nein“.
* **Hubtisch nur für Güter ohne Frist:** § 9 nennt Hubtische nur für die Beförderung von Personen. Für Güter-Hubtische gibt es in diesem
  Gesetz keine regelmäßige Frist (`offen`).
* **Die kürzere Frist bei einem Tragmittel:** Ein Aufzug mit einem Tragmittel braucht eine Überprüfung im Abstand von sechs Monaten; die
  Dreimonatsfrist gilt dann von diesem Stichtag an.

## Nicht modelliert

* Treppenschrägaufzüge: § 9 Abs 1 nennt sie nicht. Sie können unter § 2 Abs 2 Z 1 (Aufzug, auch über den Schlussteil zu Z 1 für eine
  räumlich festgelegte Bahn) oder unter Z 2 (Hebeeinrichtung für Personen) fallen. Diese Einordnung ist offen und nicht eingegeben.
* § 2 Abs 2 Z 1 bis 13 (Begriffe, außer den genannten Gruppen), § 3 bis § 7 (Einbau, Abnahme, Bewilligung, Unterlagen,
  Aufzugsbuch), § 8 Abs 1 und Abs 3 bis 7 (Prüfbescheinigung, Mängel, außerordentliche Überprüfung; die Mängelfrist des Abs 4 setzt
  die Inspektionsstelle), § 10 bis § 16 und § 19, § 21 bis § 25a (Pflichten, Betriebskontrolle, Außerbetriebnahme, Wärter,
  Betreuungsunternehmen, Bestand, Verweise, EU-Recht).
* Fristen, die im Paket fehlen (offen im Paketbericht): § 18 (Genehmigungsfiktion: drei Monate Entscheidungsfrist im Verfahren nach
  § 17 Abs 2, Landesregierung nach § 21); § 20 (Erstprüfung bestehender Anlagen mit eigener Tabelle: bis 1966 ein Jahr, 1967 bis 1976
  zwei Jahre, 1977 bis 1999 und Umbau drei Jahre ab Inkrafttreten, dazu Nachrüstung nach Risikostufe in fünf oder sieben Jahren).
  Die Zeilen unterscheiden sich von der Salzburger Verordnung (dort 1967 bis 1983) und sind deshalb nicht übernommen.
* § 23 (Geldstrafen bis 20.000 und 10.000 Euro), § 17 (Inspektionsstellen, Akkreditierung).
-/
-- Modultabelle: §§ 8, 9, 26 StHebAG (Prüfintervalle, Anzeige, Inkrafttreten) | `nicht_betretbar_ohne_verlaengerung`, `stmk_hubtisch_nur_gueter_offen`

namespace AustrianLawLean.StmkHebAG.Pruefintervalle

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Pruefabstand
open AustrianLawLean.Grundlagen.Fristende

/-- Die Gruppen nach § 9 und die Lücken des Gesetzes. Der Lastträger an einem Tragmittel betrifft nur Aufzüge und Hebeeinrichtungen
    für Personen (§ 9 Abs 2). -/
inductive Anlage where
  /-- Aufzug nach § 2 Abs 2 Z 1 (auch nur zur Güterbeförderung nach lit c): jährlich, mit einem Tragmittel alle sechs Monate. -/
  | aufzug (einTragmittel : Bool)
  /-- Betretbarer Güteraufzug nach § 2 Abs 2 Z 3 (§ 9 Abs 1): jährlich; § 9 Abs 2 erfasst ihn nicht. -/
  | betretbarerGueteraufzug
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
  | .betretbarerGueteraufzug | .hubtischPersonen | .fahrtreppeOderFahrsteig => some 12
  | .gueterNichtBetretbar k => some (if k then 36 else 24)
  | .hubtischNurGueter => none

/-- Ist die regelmäßige Überprüfung am Tag `tag` zum Stichtag `stichtag` rechtzeitig? Vor dem Inkrafttreten `offen`; Hubtische nur
    für Güter `offen`; nichtbetretbare Güteraufzüge: keine Verlängerung (§ 9 Abs 4 gilt für sie nicht), Ende ist der Stichtag, mit derselben Verschiebung;
    sonst bis drei Monate nach dem Stichtag „ja“, nach dem rechnerischen Ende „nein“ und dazwischen `offen` (Verschiebung). -/
def rechtzeitig (anlage : Anlage) (stichtag tag : Datum) : Wertung :=
  if stichtag.lt fassungAb || tag.lt fassungAb then .offen
  else match anlage with
    | .hubtischNurGueter => .offen
    | .gueterNichtBetretbar _ => rechtzeitigMitOderOhneVerschiebung stichtag tag
    | _ => rechtzeitigZumStichtag stichtag tag

/-- Der `k`-te Folgestichtag, vom ersten Stichtag an gerechnet (der Stichtag bleibt unberührt). -/
def folgeStichtag (anlage : Anlage) (erster : Datum) (k : Nat) : Option Datum :=
  (intervallMonate anlage).map fun m => naechsterStichtag erster m k

/-- Muss die Behörde nach § 8 Abs 2 Satz 3 eine Inspektionsstelle betrauen? `angezeigt`: die Anzeige ist innerhalb von sechs Monaten
    nach der ersten positiven Abnahmeprüfung erfolgt. Vor dem Inkrafttreten `offen`. Es ist eine Pflicht der Behörde, keine Frist des
    Betreibers. Bis zum Ende der sechs Monate „nein“ (noch nicht fällig), danach „ja“, dazwischen `offen` (Verschiebung). -/
def behoerdeMussBetrauen (abnahme tag : Datum) (angezeigt : Bool) : Wertung :=
  if abnahme.lt fassungAb || tag.lt fassungAb then .offen
  else if angezeigt then .nein
  else match rechtzeitigMitOderOhneVerschiebung (abnahme.plusMonate 6) tag with
    | .ja => .nein
    | .offen => .offen
    | .nein => .ja

/-! ## Sätze und Beispiele -/

/-- Keine Verlängerung für nichtbetretbare Güteraufzüge: Ihr Ende ist der Stichtag selbst, nur mit der Verschiebung eines freien Tages. -/
theorem nicht_betretbar_ohne_verlaengerung (k : Bool) (s t : Datum) (hs : s.lt fassungAb = false) (ht : t.lt fassungAb = false) :
    rechtzeitig (.gueterNichtBetretbar k) s t = rechtzeitigMitOderOhneVerschiebung s t := by
  unfold rechtzeitig
  simp [hs, ht]

/-- Ohne Frist im Text (Hubtisch nur für Güter) ist nie etwas „nein“. -/
theorem stmk_hubtisch_nur_gueter_offen (s t : Datum) : rechtzeitig .hubtischNurGueter s t = .offen := by
  unfold rechtzeitig
  split <;> simp

/-- Aufzug mit einem Tragmittel: Stichtag 10. August 2026 (Montag), Dreimonatsfrist bis 10. November 2026 (Dienstag). -/
example : rechtzeitig (.aufzug true) ⟨2026, 8, 10⟩ ⟨2026, 11, 10⟩ = .ja := by decide +kernel
example : rechtzeitig (.aufzug true) ⟨2026, 8, 10⟩ ⟨2026, 11, 11⟩ = .nein := by decide +kernel
example : intervallMonate (.aufzug true) = some 6 := by decide

/-- Beispiel jährlich, dieselbe Dreimonatsfrist. -/
example : rechtzeitig (.aufzug false) ⟨2026, 8, 10⟩ ⟨2026, 11, 11⟩ = .nein := by decide +kernel

/-- Beispiel Verschiebung: Stichtag 20. November 2026 (Freitag), rechnerisches Ende Samstag 20. Februar 2027, verschoben auf Montag
    22. Februar. -/
example : rechtzeitig .hubtischPersonen ⟨2026, 11, 20⟩ ⟨2027, 2, 20⟩ = .ja := by decide +kernel
example : rechtzeitig .hubtischPersonen ⟨2026, 11, 20⟩ ⟨2027, 2, 22⟩ = .offen := by decide +kernel
example : rechtzeitig .hubtischPersonen ⟨2026, 11, 20⟩ ⟨2027, 2, 23⟩ = .nein := by decide +kernel

/-- Nichtbetretbarer Güteraufzug: am Stichtag „ja“, am folgenden Tag „nein“ (keine Verlängerung im Text). -/
example : rechtzeitig (.gueterNichtBetretbar false) ⟨2026, 8, 10⟩ ⟨2026, 8, 10⟩ = .ja := by decide +kernel
example : rechtzeitig (.gueterNichtBetretbar false) ⟨2026, 8, 10⟩ ⟨2026, 8, 11⟩ = .nein := by decide +kernel

/-- Kleingüteraufzug (drei Jahre): Stichtag 10. August 2026, Ende am 11. August 2026 ist verspätet. -/
example : intervallMonate (.gueterNichtBetretbar true) = some 36 := by decide
example : rechtzeitig (.gueterNichtBetretbar true) ⟨2026, 8, 10⟩ ⟨2026, 8, 11⟩ = .nein := by decide +kernel

/-- Stichtag Samstag, 15. August 2026 (Feiertag): am Stichtag „ja“, am Montag, 17. August, `offen`, am Dienstag „nein“. -/
example : rechtzeitig (.gueterNichtBetretbar false) ⟨2026, 8, 15⟩ ⟨2026, 8, 15⟩ = .ja ∧
    rechtzeitig (.gueterNichtBetretbar false) ⟨2026, 8, 15⟩ ⟨2026, 8, 17⟩ = .offen ∧
    rechtzeitig (.gueterNichtBetretbar false) ⟨2026, 8, 15⟩ ⟨2026, 8, 18⟩ = .nein := by decide +kernel

/-- Betretbarer Güteraufzug nach Z 3: jährlich. -/
example : intervallMonate .betretbarerGueteraufzug = some 12 := by decide

/-- Der erste Folgestichtag bei einem Tragmittel liegt sechs Monate nach dem ersten. -/
example : folgeStichtag (.aufzug true) ⟨2026, 8, 10⟩ 1 = some ⟨2027, 2, 10⟩ := by decide +kernel

/-- Ein Prüftag vor dem Inkrafttreten ist nicht entschieden, auch bei späterem Stichtag. -/
example : rechtzeitig (.aufzug false) ⟨2016, 6, 1⟩ ⟨2016, 4, 1⟩ = .offen := by decide +kernel

/-- Vor dem Inkrafttreten ist nichts entschieden. -/
example : rechtzeitig (.aufzug false) ⟨2016, 4, 30⟩ ⟨2016, 4, 30⟩ = .offen := by decide +kernel

/-- Behörde: Abnahme 10. August 2026, sechs Monate bis Mittwoch 10. Februar 2027. Ist nichts angezeigt, ist die Betrauung ab dem
    11. Februar 2027 fällig; vorher nicht. -/
example : behoerdeMussBetrauen ⟨2026, 8, 10⟩ ⟨2027, 2, 10⟩ false = .nein := by decide +kernel
example : behoerdeMussBetrauen ⟨2026, 8, 10⟩ ⟨2027, 2, 11⟩ false = .ja := by decide +kernel
example : behoerdeMussBetrauen ⟨2026, 8, 10⟩ ⟨2027, 2, 11⟩ true = .nein := by decide +kernel

end AustrianLawLean.StmkHebAG.Pruefintervalle
