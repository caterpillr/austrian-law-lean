import AustrianLawLean.BAO.Gerichtsverfahren268

/-!
# Mündliche Verhandlung vor dem Verwaltungsgericht (§§ 274 und 275 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Bundesabgabenordnung (Gesetzesnummer `10003940`): § 274 (`NOR40274691`) – § 274 Abs 1 und 1a
in Kraft seit 1. Jänner 2026, § 323 Abs 87; ab 1. Jänner 2027 nennt Abs 3 „Antrag (Abs. 1)“ statt
„Antrag (Abs. 1 Z 1)“ –, § 275 (`NOR40145151`). Die bis 31. Dezember 2025 geltende Fassung des § 274 ist
gelesen: Sie kennt den Antrag im Vorlagebericht, die Frist nach Zurücknahme und das Absehen nach Abs 1a
nicht. Frühere Fassungen (vor März 2014) sind nicht gelesen.

Zitate:
* **§ 274 Abs 1 BAO:** „Über die Beschwerde hat eine mündliche Verhandlung stattzufinden,“ … „wenn es
  beantragt wird“ … „im Vorlagebericht (§ 265 Abs. 3), oder“ „wenn es der Einzelrichter bzw. der
  Berichterstatter für erforderlich hält.“
* **§ 274 Abs 1 Schlussteil BAO:** „Wird ein Antrag auf Durchführung einer mündlichen Verhandlung
  zurückgenommen, hat die Partei im Sinn des § 265 Abs. 5 das Recht, binnen zwei Wochen ab Kenntnis der
  Zurücknahme einen Antrag auf Durchführung einer mündlichen Verhandlung zu stellen, wenn sie auf die
  Antragstellung nicht bereits verzichtet hat.“
* **§ 274 Abs 1a BAO:** „Das Verwaltungsgericht kann ungeachtet eines Antrages (Abs. 1) von einer mündlichen
  Verhandlung absehen, wenn die Akten erkennen lassen, dass die mündliche Erörterung eine weitere Klärung der
  Rechtssache nicht erwarten lässt“ …
* **§ 274 Abs 3 BAO:** „Der Senat kann ungeachtet eines Antrages (Abs. 1 Z 1) von einer mündlichen
  Verhandlung absehen, wenn die Beschwerde“ … „als unzulässig oder nicht rechtzeitig eingebracht
  zurückzuweisen ist (§ 260),“
* **§ 275 Abs 3 BAO:** „Die mündliche Verhandlung ist öffentlich.“ … „soweit eine Partei (§ 78) es
  verlangt,“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 26. Dezember 2026 beim VwGH, Rechtssätze, Norm ohne Absatzangabe (`BAO §274`: 72 Treffer,
`BAO §275`: 175 Treffer); nicht alle Treffer sind gelesen.
* **VwGH 2003/15/0126** (`ECLI:AT:VWGH:2006:2003150126.X01`, 6. Juli 2006, altes Recht): »Die Unterlassung der
  Vorladung eines Bevollmächtigten einer Partei zur Berufungsverhandlung wäre etwa gleich dem Unterbleiben einer
  gesetzmäßig beantragten Berufungsverhandlung als Verfahrensmangel zu qualifizieren.« Gelesen, nicht als eigene
  Regel umgesetzt.
* **VwGH Ra 2025/13/0047** (`ECLI:AT:VWGH:2026:RA2025130047.L05`) und **VwGH Ra 2025/16/0010**
  (`ECLI:AT:VWGH:2025:RA2025160010.L02`): Das Recht auf die Verhandlung setzt den rechtzeitigen Antrag voraus.
* **VwGH Ra 2025/16/0010** (`ECLI:AT:VWGH:2025:RA2025160010.L03`): Aus § 274 Abs 1 Z 2 folgt kein Recht der
  Partei.

## Spannungen

Keine belegte Spannung. **Wortlautfragen:**
* Abs 3 spricht vom Antrag nach ‚Abs. 1 Z 1‘, Abs 1a von jedem Antrag nach Abs 1; ab 2027 ist Abs 3
  angeglichen.

## Befunde

* **Ein Antrag im Vorlagebericht zählt erst seit 1. Jänner 2026 (`bao274_vorlagebericht_erst_seit_2026`).**
* **Nimmt die andere Seite ihren Antrag zurück, hat die Abgabenbehörde zwei Wochen, selbst einen zu stellen
  (`bao274_nachantrag_beispiele`).** Ob auch andere Parteien das dürfen, sagt das Gesetz nicht.
* **Auf Wunsch einer Partei ist die Öffentlichkeit auszuschließen (`bao_oeffentlichkeit_beispiele`).**

**Annahmen:** Ob ein Antrag rechtzeitig und richtig gestellt ist, ob die Akten keine weitere Klärung
erwarten lassen und ob Art 6 EMRK oder Art 47 GRC entgegenstehen, sind Eingaben. Die Fristen laufen nach
`BAO.Fristen` (§§ 108 ff BAO).

## Nicht modelliert

@nicht-modelliert 10003940/p275/abs1/satz1: Leitungsbefugnisse des Vorsitzenden, ohne eigene Rechtsfolge.
@nicht-modelliert 10003940/p275/abs1/satz2: Erörterungspflicht, Prozessleitung.
@nicht-modelliert 10003940/p275/abs1/satz3: Wortentzug bei Missbrauch, Prozessleitung.
@nicht-modelliert 10003940/p275/abs2/satz1: Vortrag des Berichterstatters.
@nicht-modelliert 10003940/p275/abs2/satz2: weitere Beweise und Anhörung, Ablauf.
@nicht-modelliert 10003940/p275/abs2/satz3: letztes Wort der Parteien, Ablaufregel.
@nicht-modelliert 10003940/p275/abs7/satz1: Niederschrift, Inhalt und Form.
@nicht-modelliert 10003940/p275/abs7/satz2: Inhalt der Niederschrift.
@nicht-modelliert 10003940/p275/abs7/satz3: Unterschriften.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 274 und 275 BAO | `bao274_vorlagebericht_erst_seit_2026`, `bao274_nachantrag_beispiele`, `bao_absehen_verhandlung_beispiele`, `bao_oeffentlichkeit_beispiele`

namespace AustrianLawLean.BAO.Verhandlung274

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wo die Verhandlung beantragt wurde (§ 274 Abs 1 Z 1). -/
inductive Antragsstelle where
  | beschwerde
  | vorlageantrag
  | beitrittserklaerung
  | nachErsatzbescheid (bekanntgabe : Datum) (antrag : Tag)
  | vorlagebericht
  /-- Etwa in einer späteren Stellungnahme. -/
  | spaeter

/-- § 274 Abs 1 Z 1 BAO: Liegt ein Antrag vor, der die Verhandlung erzwingt? `am` ist der Tag, an dem sich die
    Frage stellt; seit 1. Jänner 2026 zählt auch der Vorlagebericht, vor März 2014 ist nicht gelesen.
    * @key 10003940/p274/abs1/satz1
    * @key 10003940/p274/abs1/z1/satz1
    * @key 10003940/p274/abs1/z1/lita
    * @key 10003940/p274/abs1/z1/litb
    * @key 10003940/p274/abs1/z1/litc
    * @key 10003940/p274/abs1/z1/litd
    * @key 10003940/p274/abs1/z1/lite -/
def antragZaehlt (k : Kalender) (a : Antragsstelle) (am : Tag) : Wertung :=
  if am < tagNr 2014 3 1 then .offen
  else match a with
    | .beschwerde | .vorlageantrag | .beitrittserklaerung => .ja
    | .nachErsatzbescheid b t => if t ≤ fristEnde k (.monate 1) b then .ja else .nein
    | .vorlagebericht => if tagNr 2026 1 1 ≤ am then .ja else .nein
    | .spaeter => .nein

/-- § 274 Abs 1 Z 1 lit e: Stichtag 1. Jänner 2026; vor März 2014 offen.
    * @key 10003940/p274/abs1/z1/lite -/
theorem bao274_vorlagebericht_erst_seit_2026 :
    antragZaehlt kalender2026 .vorlagebericht (tagNr 2026 1 1) = .ja ∧
    antragZaehlt kalender2026 .vorlagebericht (tagNr 2025 12 31) = .nein ∧
    antragZaehlt kalender2026 .beschwerde (tagNr 2025 12 31) = .ja ∧
    antragZaehlt kalender2026 .beschwerde (tagNr 2014 2 28) = .offen ∧
    antragZaehlt kalender2026 .beschwerde (tagNr 2014 3 1) = .ja := by decide

/-- § 274 Abs 1 Z 1 lit d und `spaeter`: Ersatzbescheid bekanntgegeben am 3. Februar 2027, Antrag bis 3. März.
    * @key 10003940/p274/abs1/z1/litd -/
theorem bao274_ersatzbescheid_antrag_beispiele :
    antragZaehlt kalender2026 (.nachErsatzbescheid ⟨2027, 2, 3⟩ (tagNr 2027 3 3)) (tagNr 2027 3 3) = .ja ∧
    antragZaehlt kalender2026 (.nachErsatzbescheid ⟨2027, 2, 3⟩ (tagNr 2027 3 4)) (tagNr 2027 3 4) = .nein ∧
    antragZaehlt kalender2026 .spaeter (tagNr 2027 3 4) = .nein := by decide

/-- § 274 Abs 1 und 2 BAO: Muss verhandelt werden (vorbehaltlich Abs 1a und Abs 3)? Antrag, der
    Einzelrichter oder Berichterstatter hält es für erforderlich, oder im Senatsverfahren der Vorsitzende
    bzw. der Senat.
    * @key 10003940/p274/abs1/z2
    * @key 10003940/p274/abs2/satz1
    * @key 10003940/p274/abs2/z1
    * @key 10003940/p274/abs2/z2 -/
def pflicht (antrag : Wertung) (richterHaeltErforderlich senat vorsitzenderHaeltErforderlich senatBeschliesst : Bool) :
    Wertung :=
  if richterHaeltErforderlich || (senat && (vorsitzenderHaeltErforderlich || senatBeschliesst)) then .ja
  else antrag

/-- § 274 Abs 1 und 2: die Auslöser; ohne Senat zählt der Vorsitzende nicht.
    * @key 10003940/p274/abs2/z1 -/
theorem bao274_pflicht_beispiele :
    pflicht .nein true false false false = .ja ∧ pflicht .nein false true true false = .ja ∧
    pflicht .nein false true false true = .ja ∧ pflicht .nein false false true true = .nein ∧
    pflicht .ja false false false false = .ja ∧ pflicht .offen false false false false = .offen := by decide

/-- Lage nach der Zurücknahme eines Verhandlungsantrags. -/
structure Nachantrag where
  /-- Die Partei im Sinn des § 265 Abs 5, also die Abgabenbehörde; ob andere Parteien das Recht auch haben, sagt
      der Text nicht. -/
  istAbgabenbehoerde : Bool
  kenntnis : Datum
  antrag : Tag
  verzichtet : Bool

/-- § 274 Abs 1 Schlussteil BAO: Ist der Antrag nach Zurücknahme des fremden Antrags wirksam? Erst seit
    2026. Die Regel nennt die Partei im Sinn des § 265 Abs 5 (die Abgabenbehörde); für andere Parteien bleibt es
    innerhalb der zwei Wochen offen.
    * @key 10003940/p274/abs1/s1 -/
def nachantragWirksam (k : Kalender) (n : Nachantrag) : Wertung :=
  if n.antrag < tagNr 2026 1 1 then .nein
  else if n.verzichtet || decide (fristEnde k (.wochen 2) n.kenntnis < n.antrag) then .nein
  else if n.istAbgabenbehoerde then .ja
  else .offen

/-- § 274 Abs 1 Schlussteil: zwei Wochen ab Kenntnis am 2. Februar 2027: bis 16. Februar.
    * @key 10003940/p274/abs1/s1 -/
theorem bao274_nachantrag_beispiele :
    nachantragWirksam kalender2026 ⟨true, ⟨2027, 2, 2⟩, tagNr 2027 2 16, false⟩ = .ja ∧
    nachantragWirksam kalender2026 ⟨true, ⟨2027, 2, 2⟩, tagNr 2027 2 17, false⟩ = .nein ∧
    nachantragWirksam kalender2026 ⟨true, ⟨2027, 2, 2⟩, tagNr 2027 2 16, true⟩ = .nein ∧
    nachantragWirksam kalender2026 ⟨false, ⟨2027, 2, 2⟩, tagNr 2027 2 16, false⟩ = .offen ∧
    nachantragWirksam kalender2026 ⟨false, ⟨2027, 2, 2⟩, tagNr 2027 2 17, false⟩ = .nein ∧
    nachantragWirksam kalender2026 ⟨true, ⟨2025, 12, 2⟩, tagNr 2025 12 9, false⟩ = .nein ∧
    nachantragWirksam kalender2026 ⟨true, ⟨2025, 12, 22⟩, tagNr 2026 1 1, false⟩ = .ja ∧
    nachantragWirksam kalender2026 ⟨true, ⟨2025, 12, 22⟩, tagNr 2025 12 31, false⟩ = .nein := by decide

/-- § 274 Abs 1a BAO: Darf das Gericht trotz Antrags absehen („kann“)? Seit 2026; die Akten lassen keine
    weitere Klärung erwarten und weder Art 6 EMRK noch Art 47 GRC stehen entgegen.
    * @key 10003940/p274/abs1a/satz1 -/
def absehen1a (am : Tag) (keineKlaerungZuErwarten menschenrechteStehenEntgegen : Wertung) : Wertung :=
  if am < tagNr 2026 1 1 then .nein
  else match keineKlaerungZuErwarten, menschenrechteStehenEntgegen with
    | .nein, _ => .nein
    | _, .ja => .nein
    | .ja, .nein => .ja
    | _, _ => .offen

/-- § 274 Abs 1a Satz 2 und 3 BAO: Gesonderter Beschluss; Ergänzung des Vorbringens binnen zwei Wochen
    (verlängerbar) ab Kenntnis des Beschlusses.
    * @key 10003940/p274/abs1a/satz2
    * @key 10003940/p274/abs1a/satz3 -/
def ergaenzungBis (k : Kalender) (kenntnis : Datum) : Tag := fristEnde k (.wochen 2) kenntnis

/-- § 274 Abs 1a: Stichtag und Grenzen.
    * @key 10003940/p274/abs1a/satz1
    * @key 10003940/p274/abs1a/satz3 -/
theorem bao_absehen_verhandlung_beispiele :
    absehen1a (tagNr 2026 1 1) .ja .nein = .ja ∧ absehen1a (tagNr 2025 12 31) .ja .nein = .nein ∧
    absehen1a (tagNr 2026 1 1) .ja .ja = .nein ∧ absehen1a (tagNr 2026 1 1) .nein .nein = .nein ∧
    absehen1a (tagNr 2026 1 1) .offen .nein = .offen ∧
    ergaenzungBis kalender2026 ⟨2027, 2, 2⟩ = tagNr 2027 2 16 := by decide

/-- Gründe, aus denen der Senat oder Einzelrichter trotz Antrags absehen kann (§ 274 Abs 3). -/
inductive Erledigungsgrund where
  | zurueckweisung260
  | zurueckgenommenOderGegenstandslos
  | aufhebung278
  | sonstiges
  deriving DecidableEq, Repr

/-- § 274 Abs 3 und 5 BAO: Kann abgesehen werden (Ermessen)? Abs 5 erstreckt das auf den Einzelrichter.
    * @key 10003940/p274/abs3/satz1
    * @key 10003940/p274/abs3/z1
    * @key 10003940/p274/abs3/z2
    * @key 10003940/p274/abs3/z3
    * @key 10003940/p274/abs5 -/
def darfAbsehen3 (g : Erledigungsgrund) : Bool := g != .sonstiges

/-- § 274 Abs 3.
    * @key 10003940/p274/abs3/satz1 -/
theorem bao274_absehen3_beispiele :
    darfAbsehen3 .zurueckweisung260 = true ∧ darfAbsehen3 .zurueckgenommenOderGegenstandslos = true ∧
    darfAbsehen3 .aufhebung278 = true ∧ darfAbsehen3 .sonstiges = false := by decide

/-- § 274 Abs 4 BAO: Ort und Zeit bestimmt der Vorsitzende; die Ladung sagt, dass das Fernbleiben die
    Verhandlung nicht hindert.
    * @key 10003940/p274/abs4/satz1
    * @key 10003940/p274/abs4/satz2 -/
def ladungInOrdnung (ortUndZeit hinweisFernbleiben : Bool) : Bool := ortUndZeit && hinweisFernbleiben

/-- § 274 Abs 4.
    * @key 10003940/p274/abs4/satz2 -/
theorem bao_ladung_beispiele :
    ladungInOrdnung true true = true ∧ ladungInOrdnung true false = false ∧
    ladungInOrdnung false true = false := by decide

/-- § 275 Abs 3 BAO: Ist die Öffentlichkeit (insoweit) auszuschließen? Eine Partei verlangt es, oder von Amts
    wegen bzw. auf Antrag werden geheimhaltungspflichtige Umstände erörtert oder leiden die Interessen der
    Abgabenerhebung.
    * @key 10003940/p275/abs3/satz1
    * @key 10003940/p275/abs3/satz2
    * @key 10003940/p275/abs3/z1
    * @key 10003940/p275/abs3/z2 -/
def oeffentlichkeitAusschliessen (parteiVerlangt : Bool) (geheimhaltung abgabenerhebungLeidet : Wertung) : Wertung :=
  if parteiVerlangt then .ja
  else match geheimhaltung, abgabenerhebungLeidet with
    | .ja, _ => .ja
    | _, .ja => .ja
    | .nein, .nein => .nein
    | _, _ => .offen

/-- § 275 Abs 3.
    * @key 10003940/p275/abs3/z1
    * @key 10003940/p275/abs3/z2 -/
theorem bao_oeffentlichkeit_beispiele :
    oeffentlichkeitAusschliessen true .nein .nein = .ja ∧ oeffentlichkeitAusschliessen false .ja .nein = .ja ∧
    oeffentlichkeitAusschliessen false .nein .ja = .ja ∧ oeffentlichkeitAusschliessen false .nein .nein = .nein ∧
    oeffentlichkeitAusschliessen false .offen .nein = .offen := by decide

/-- § 275 Abs 4 BAO: Nur Unbewaffnete, außer wer dienstlich eine Waffe tragen muss oder die Amtshandlung
    sichert.
    * @key 10003940/p275/abs4/satz1
    * @key 10003940/p275/abs4/satz2 -/
def anwesenheitErlaubt (bewaffnet dienstlicheWaffenpflicht sicherungsauftrag : Bool) : Bool :=
  !bewaffnet || dienstlicheWaffenpflicht || sicherungsauftrag

/-- Aufnahme in der Verhandlung. -/
inductive Aufnahme where
  | bild
  | film
  | fernsehenOderFunk
  | ton
  deriving DecidableEq, Repr

/-- § 275 Abs 5 BAO: Zulässig sind nur Tonaufnahmen, die für die Niederschrift gestattet sind.
    * @key 10003940/p275/abs5/satz1
    * @key 10003940/p275/abs5/satz2 -/
def aufnahmeZulaessig (a : Aufnahme) (fuerNiederschriftGestattet : Bool) : Bool :=
  a == .ton && fuerNiederschriftGestattet

/-- § 275 Abs 6 BAO: Auch die Parteien dürfen Fragen stellen; der Vorsitzende kann Fragen ohne Bezug zum
    Sachverhalt zurückweisen.
    * @key 10003940/p275/abs6/satz1
    * @key 10003940/p275/abs6/satz2 -/
def fragenDuerfen (istPartei istSenatsmitglied : Bool) : Bool := istPartei || istSenatsmitglied

/-- § 275 Abs 4, 5 und 6: Beispiele.
    * @key 10003940/p275/abs4/satz2
    * @key 10003940/p275/abs5/satz2
    * @key 10003940/p275/abs6/satz1 -/
theorem bao_ordnung_beispiele :
    anwesenheitErlaubt true false false = false ∧ anwesenheitErlaubt true true false = true ∧
    anwesenheitErlaubt true false true = true ∧ anwesenheitErlaubt false false false = true ∧
    aufnahmeZulaessig .ton true = true ∧ aufnahmeZulaessig .ton false = false ∧
    aufnahmeZulaessig .bild true = false ∧ aufnahmeZulaessig .film true = false ∧
    aufnahmeZulaessig .fernsehenOderFunk true = false ∧ fragenDuerfen true false = true ∧
    fragenDuerfen false true = true ∧ fragenDuerfen false false = false := by decide

end AustrianLawLean.BAO.Verhandlung274
