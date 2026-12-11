import AustrianLawLean.Grundlagen.Wertung

/-!
# Anerkannte und nicht anerkannte Religionsgesellschaften (Art 15 und Art 16 StGG)

Art 15 StGG gibt der gesetzlich anerkannten Kirche und Religionsgesellschaft drei Rechte (gemeinsame öffentliche Religionsübung,
selbständige Ordnung der inneren Angelegenheiten, Besitz und Genuss der Anstalten, Stiftungen und Fonde) und unterwirft sie den
allgemeinen Staatsgesetzen. Art 16 StGG gestattet den Anhängern eines „gesetzlich nicht anerkannten Religionsbekenntnisses“ die häusliche
Religionsübung, soweit sie weder rechtswidrig noch sittenverletzend ist. Ob eine Gemeinschaft „gesetzlich anerkannt“ ist, nimmt das Modul
als **Parameter** (Wertung mit der Voreinstellung `offen`), nicht als Voreinstellung `true`: Es sagt nichts darüber, welche Gemeinschaften es
sind. Die Rechte der Religionsfreiheit selbst (Art 9 EMRK, Art 14 StGG) stehen in `EMRK/Religionsfreiheit.lean` und `StGG/Glaube.lean`.

Fassung: RIS, 11. Dezember 2026, CC BY 4.0. Staatsgrundgesetz über die allgemeinen Rechte der Staatsbürger, RGBl. Nr. 142/1867, Art 15
(`NOR12000055`) und Art 16 (`NOR12000860`); Staatsvertrag von St. Germain, StGBl. Nr. 303/1920 (Gesetzesnummer 10000044), Art 63
(`NOR12000956`), nur zitiert.

Zitate:
* **Art 15 StGG:** „Jede gesetzlich anerkannte Kirche und Religionsgesellschaft hat das Recht der gemeinsamen öffentlichen Religionsübung,
  ordnet und verwaltet ihre inneren Angelegenheiten selbständig, bleibt im Besitze und Genusse ihrer für Cultus-, Unterrichts- und
  Wohlthätigkeitszwecke bestimmten Anstalten, Stiftungen und Fonde, ist aber, wie jede Gesellschaft, den allgemeinen Staatsgesetzen
  unterworfen.“
* **Art 16 StGG:** „Den Anhängern eines gesetzlich nicht anerkannten Religionsbekenntnisses ist die häusliche Religionsübung gestattet, in
  soferne dieselbe weder rechtswidrig, noch sittenverletzend ist.“
* **Art 63 Abs 2 StV St Germain** (nur zitiert; nicht modelliert; der RIS-Text von Art 63 ist nicht in Absätze gegliedert, „Abs 2“ ist die
  Zählung des VfGH für den zweiten Satz): „Alle Einwohner Österreichs haben das Recht, öffentlich oder privat jede
  Art Glauben, Religion oder Bekenntnis frei zu üben, sofern deren Übung nicht mit der öffentlichen Ordnung oder mit den guten Sitten
  unvereinbar ist.“

Quelle der Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Alle Zitate sind aus dem RIS gelesen (Abfragen `ris.py judikatur "StGG Art15"`, `"StGG Art16"`, `"StGG Art14"`, `"EMRK Art9"`, VfGH).

* **Unterscheidung vorgegeben.** VfGH B905/2013 (7. 10. 2014, ECLI:AT:VFGH:2014:B905.2013): „Gegen die Differenzierung zwischen anerkannten und
  nicht anerkannten Religionsgesellschaften bestehen grundsätzlich keine verfassungsrechtlichen Bedenken, diese ist vielmehr durch
  Art15 StGG verfassungsgesetzlich vorgegeben“. Ebenso VfGH B1408/02 (3. 10. 2003, ECLI:AT:VFGH:2003:B1408.2002): „Die Unterscheidung zwischen
  anerkannten und nicht anerkannten Kirchen oder Religionsgesellschaften ist durch Art15 StGG verfassungsrechtlich vorgegeben“.
* **Anerkennungsvoraussetzung, Gleichbehandlung.** VfGH G58/10 ua (25. 9. 2010, ECLI:AT:VFGH:2010:G58.2010): Aufhebung der Wortfolge „als
  Religionsgemeinschaft durch mindestens 20 Jahre, davon mindestens 10 Jahre“ in § 11 Abs 1 Z 1 des Bekenntnisgemeinschaftengesetzes wegen
  „Verstoß der Regelung gegen das Recht nach Art9 iVm Art14 EMRK auf Nichtdiskriminierung im Bereich der Religionsausübung“.
* **Behördliches Verhalten, das die Anerkennung hindert.** VfGH B714/83 (19. 6. 1986, ECLI:AT:VFGH:1986:B714.1983): „durch behördliches
  Verhalten, das die Anerkennung einer Kirche oder Religionsgesellschaft für den staatlichen Bereich iS des Art15 StGG hindert, kein Eingriff in
  die Glaubens- und Gewissensfreiheit nach Art14 StGG und in die Religionsfreiheit nach Art9 MRK“.
* **Zugehörigkeit als innere Angelegenheit.** VfGH B1168/2012 (27. 11. 2013, ECLI:AT:VFGH:2013:B1168.2012): „Die Frage der Zugehörigkeit oder
  Nichtzugehörigkeit zu einer Kirche oder Religionsgesellschaft ist (jedenfalls auch) eine innere Angelegenheit der Kirche oder
  Religionsgesellschaft iSd Art15 StGG“.
* **Art 63 StV St Germain ändert Art 15 und 16.** VfGH B72/50 (27. 9. 1950, ECLI:AT:VFGH:1950:B72.1950), siehe „Spannungen“.

## Spannungen

### Öffentliche Religionsübung auch für nicht anerkannte Bekenntnisse: Der Wortlaut von Art 16 StGG nennt nur die häusliche Übung
**Art:** Ergänzung

**Wortlaut:** Art 16 StGG (`NOR12000860`): „Den Anhängern eines gesetzlich nicht anerkannten Religionsbekenntnisses ist die häusliche Religionsübung gestattet, in soferne dieselbe weder rechtswidrig, noch sittenverletzend ist.“ Art 15 StGG (`NOR12000055`): „Jede gesetzlich anerkannte Kirche und Religionsgesellschaft hat das Recht der gemeinsamen öffentlichen Religionsübung“.

**Rechtsprechung:** VfGH B72/50, 27. 9. 1950 (ECLI:AT:VFGH:1950:B72.1950, Rechtssatz `JFR_19500927_50B00072_01`, https://ogd.ris.bka.gv.at/Dokument.wxe?Abfrage=Vfgh&Dokumentnummer=JFR_19500927_50B00072_01): „Art. 63 Abs. 2 des Staatsvertrages von St. Germain hat allen Einwohnern Österreichs das Recht eingeräumt, öffentlich oder privat jede Art Glauben, Religion oder Bekenntnis zu üben, sofern deren Übung nicht mit der öffentlichen Ordnung oder mit den guten Sitten unvereinbar ist. Diese Bestimmung, die insofern eine bedeutsame Änderung der Art. 15 und 16 StGG über die allgemeinen Rechte der Staatsbürger gebracht hat, als seither den Anhängern eines gesetzlich nicht anerkannten Bekenntnisses nicht mehr wie ehedem bloß die häusliche, sondern auch die öffentliche Religionsübung gewährleistet ist, ist durch […] unter den unmittelbaren Schutz der Verfassung gestellt.“ Ähnlich, aber zu **Art 14** StGG, VfGH G287/09 (9. 3. 2011, ECLI:AT:VFGH:2011:G287.2009): „Ergänzung des Art14 StGG durch Art63 Abs2 StV St Germain“. B72/50 sagt „Änderung der Art. 15 und 16 StGG“; die Art der Spannung heißt „Ergänzung“, weil der Wortlaut von Art 16 um die öffentliche Übung erweitert wird (so auch G287/09 für Art 14).

**Modell:** Das Modell liest Art 15 und 16 nach dem Wortlaut (`art15`, `art16`) und weist für die öffentliche Religionsübung eines nicht anerkannten Bekenntnisses den eigenen Ausgang `ergaenztDurchArt63` aus, statt zu sagen, sie sei ihm nach Art 15 versagt oder nach Art 16 nicht gestattet. Der Unterschied am Beispiel: `spannung_oeffentliche_uebung` (Art 15: kein Recht für das nicht anerkannte Bekenntnis; Art 16: für die öffentliche Übung nicht erfasst; Rechtsprechung: durch Art 63 Abs 2 ergänzt). Was Art 63 Abs 2 im Einzelnen verlangt (Vereinbarkeit mit öffentlicher Ordnung und guten Sitten), ist nicht modelliert (AP 198).

## Befunde

* **Anerkennung ist ein Parameter (`art15`):** Ob eine Gemeinschaft gesetzlich anerkannt ist, sagt das Modell nicht. Bei `offen` ist das Ergebnis `offen`; die Anerkennung selbst (Bekenntnisgemeinschaftengesetz,
  Anerkennungsgesetz, Einzelgesetze, Islamgesetz 2015) ist nicht gelesen und nicht modelliert.
* **„Nicht aus Art 15“ ist nicht „verboten“ (`nichtAusArt15`):** Das Ergebnis sagt nur, dass das Recht nicht aus Art 15 folgt. Art 9 EMRK, Art 14 StGG und Art 63 Abs 2 StV St Germain
  bleiben daneben anzuwenden.
* **Art 16 ist kein Verbot der öffentlichen Übung (`art16`, `spannung_oeffentliche_uebung`):** Für die öffentliche Übung ist Art 16 nicht erfasst (`nichtErfasst`), das heißt nicht „verboten“
  und nicht „gestattet“; die Rechtsprechung ergänzt sie durch Art 63 Abs 2 (siehe Spannung).
* **Art 16 gilt nicht für anerkannte Gemeinschaften (`art16_anerkannt_nicht_erfasst`).**
* **Die Tatbestandsmerkmale „rechtswidrig“ und „sittenverletzend“ sind Wertungen (`art16_ausgaenge`):** `nichtGestattet` heißt nur, dass Art 16 die Übung nicht gestattet, nicht,
  dass sie verboten ist; bei `offen` bleibt der Ausgang `offen`.
* **Überblick, nicht modelliert:** Das Bundesgesetz über die Rechtspersönlichkeit von religiösen Bekenntnisgemeinschaften (BekenntnisgemeinschaftenG, Gesetzesnummer 10010098, im RIS 16
  Bestimmungen) und das Islamgesetz 2015 (Gesetzesnummer 20009124, 34 Bestimmungen) regeln Erwerb und Inhalt der Rechtsstellung; ihr Inhalt wurde für dieses Paket nicht gelesen.

## Nicht modelliert

* Die Anerkennung als Rechtsakt (Voraussetzungen, Verfahren, Liste der anerkannten Gemeinschaften), die Rechtspersönlichkeit von Bekenntnisgemeinschaften, das Islamgesetz 2015 und die
  Einzelgesetze der Kirchen (Überblick siehe oben).
* Was „innere Angelegenheiten“ sind (VfGH B1168/2012: die Zugehörigkeit „jedenfalls auch“), die Reichweite der „allgemeinen Staatsgesetze“, Art 63 und Art 67 StV St Germain (AP 198),
  Art 17 Abs 4 StGG (Religionsunterricht: `StGG/Unterricht.lean`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGG.Religionsgemeinschaften

open Grundlagen.Wertung

/-- Die Rechte, die Art 15 StGG der gesetzlich anerkannten Kirche und Religionsgesellschaft gibt. -/
inductive Recht where
  /-- Das Recht der gemeinsamen öffentlichen Religionsübung. -/
  | gemeinsameOeffentlicheReligionsuebung
  /-- Selbständige Ordnung und Verwaltung der inneren Angelegenheiten. -/
  | innereAngelegenheiten
  /-- Besitz und Genuss der für Cultus-, Unterrichts- und Wohlthätigkeitszwecke bestimmten Anstalten, Stiftungen und Fonde. -/
  | anstaltenStiftungenFonde
  deriving DecidableEq, Repr

/-- Ergebnis zu Art 15 StGG. -/
inductive Art15Ergebnis where
  /-- Das Recht steht der gesetzlich anerkannten Gemeinschaft nach Art 15 zu. -/
  | zustehend
  /-- Das Recht folgt nicht aus Art 15 (die Gemeinschaft ist nicht anerkannt). Das heißt nicht „verboten“. -/
  | nichtAusArt15
  /-- Die öffentliche Religionsübung folgt nicht aus Art 15; nach VfGH B72/50 gewährt Art 63 Abs 2 StV St Germain sie allen Einwohnern,
      „sofern deren Übung nicht mit der öffentlichen Ordnung oder mit den guten Sitten unvereinbar ist“ (nicht modelliert). Das heißt
      **nicht**, dass die Übung zulässig oder gewährleistet ist: Der Vorbehalt und die Voraussetzung eines Kultus (B72/50) werden hier nicht
      geprüft; der Ausgang verweist nur auf die ergänzende Norm. -/
  | ergaenztDurchArt63
  /-- Nicht entschieden: Ob die Gemeinschaft gesetzlich anerkannt ist, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Art 15 StGG: Die drei Rechte stehen der gesetzlich anerkannten Kirche und Religionsgesellschaft zu (`anerkannt`: Wertung, Voreinstellung
    `offen`). Ist sie nicht anerkannt, folgt kein Recht aus Art 15; für die öffentliche Religionsübung ergänzt Art 63 Abs 2 StV St Germain
    (VfGH B72/50, siehe „Spannungen“). -/
def art15 (r : Recht) (anerkannt : Wertung := .offen) : Art15Ergebnis :=
  match anerkannt with
  | .ja => .zustehend
  | .offen => .offen
  | .nein =>
    match r with
    | .gemeinsameOeffentlicheReligionsuebung => .ergaenztDurchArt63
    | .innereAngelegenheiten => .nichtAusArt15
    | .anstaltenStiftungenFonde => .nichtAusArt15

/-- Alle vier Ausgänge am Beispiel (Nicht-Leerheit). -/
theorem art15_ausgaenge :
    art15 .innereAngelegenheiten .ja = .zustehend ∧ art15 .innereAngelegenheiten .nein = .nichtAusArt15 ∧
    art15 .gemeinsameOeffentlicheReligionsuebung .nein = .ergaenztDurchArt63 ∧ art15 .innereAngelegenheiten = .offen := by
  decide

/-- Ohne Angabe zur Anerkennung bleibt jedes Recht offen (Voreinstellung `offen`, nie „zustehend“). -/
theorem art15_voreinstellung_offen (r : Recht) : art15 r = .offen := by
  cases r <;> rfl

/-- Ergebnis zu Art 16 StGG. -/
inductive Art16Ergebnis where
  /-- Die häusliche Religionsübung ist gestattet (nicht rechtswidrig, nicht sittenverletzend). -/
  | gestattet
  /-- Art 16 gestattet die Übung nicht (rechtswidrig oder sittenverletzend). Das heißt nicht „verboten“ im Übrigen. -/
  | nichtGestattet
  /-- Art 16 erfasst den Fall nicht (die Gemeinschaft ist anerkannt, oder die Übung ist nicht häuslich). Das heißt nicht „verboten“. -/
  | nichtErfasst
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Art 16 StGG: Den Anhängern eines gesetzlich nicht anerkannten Religionsbekenntnisses ist die häusliche Religionsübung gestattet, soweit sie
    weder rechtswidrig noch sittenverletzend ist. `anerkannt`, `rechtswidrig`, `sittenverletzend`: Wertungen (Voreinstellung `offen`);
    `haeuslich`: Die Übung findet im häuslichen Bereich statt (Tatsache). -/
def art16 (haeuslich : Bool) (anerkannt : Wertung := .offen) (rechtswidrig : Wertung := .offen)
    (sittenverletzend : Wertung := .offen) : Art16Ergebnis :=
  let tatbestand := Wertung.und (Wertung.nicht rechtswidrig) (Wertung.nicht sittenverletzend)
  match Wertung.und (Wertung.nicht anerkannt) (Wertung.ofBool haeuslich) with
  | .nein => .nichtErfasst
  | .ja =>
    match tatbestand with
    | .ja => .gestattet
    | .nein => .nichtGestattet
    | .offen => .offen
  | .offen => .offen

/-- Alle vier Ausgänge am Beispiel (Nicht-Leerheit). -/
theorem art16_ausgaenge :
    art16 true .nein .nein .nein = .gestattet ∧ art16 true .nein .ja .nein = .nichtGestattet ∧
    art16 true .ja .nein .nein = .nichtErfasst ∧ art16 true .nein .offen .nein = .offen := by
  decide

/-- Anerkannte Gemeinschaften erfasst Art 16 nicht, gleich wie die übrigen Wertungen stehen. -/
theorem art16_anerkannt_nicht_erfasst (h : Bool) (r s : Wertung) : art16 h .ja r s = .nichtErfasst := by
  cases h <;> cases r <;> cases s <;> rfl

/-- Die öffentliche Übung erfasst Art 16 nicht, gleich wie die Wertungen stehen (der Wortlaut nennt nur die häusliche Übung). -/
theorem art16_oeffentlich_nicht_erfasst (a r s : Wertung) : art16 false a r s = .nichtErfasst := by
  cases a <;> cases r <;> cases s <;> rfl

/-- **Spannung (Ergänzung):** Für die öffentliche Religionsübung eines nicht anerkannten Bekenntnisses sagt Art 15 „kein Recht aus Art 15“ (hier: durch Art 63
    Abs 2 ergänzt), Art 16 „nicht erfasst“; die Rechtsprechung (VfGH B72/50) gewährleistet sie nach Art 63 Abs 2 StV St Germain. -/
theorem spannung_oeffentliche_uebung :
    art15 .gemeinsameOeffentlicheReligionsuebung .nein = .ergaenztDurchArt63 ∧
    art16 false .nein .nein .nein = .nichtErfasst := by
  decide

/-- Ein feststehender Mangel (rechtswidrig `ja`) schlägt Offen bei der Sittenwidrigkeit: `nichtGestattet`. -/
theorem art16_rechtswidrig_schlaegt_offen (s : Wertung) : art16 true .nein .ja s = .nichtGestattet := by
  cases s <;> rfl

end AustrianLawLean.StGG.Religionsgemeinschaften
