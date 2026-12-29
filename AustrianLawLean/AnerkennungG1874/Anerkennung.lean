import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.BekenntnisgemeinschaftenG.Rechtspersoenlichkeit

/-!
# Gesetzliche Anerkennung von Religionsgesellschaften (Gesetz RGBl. Nr. 68/1874, Gesetzesnummer 10009173): §§ 1, 5, 10, 11

Fassung: RIS, Gesetz betreffend die gesetzliche Anerkennung von Religionsgesellschaften (Gesetzesnummer 10009173), Stand 29. Dezember 2026.
Der Text ist seit 27. Mai 1874 unverändert in der Sammlung des RIS (Dokumentnummern: § 1 `NOR40006935`, § 5 `NOR40006939`, § 10
`NOR40006944`, § 11 `NOR40006945`, alle ab 27. Mai 1874). Der Text nennt noch den „Cultusminister“ und die „Landesbehörde“; das Modell
übernimmt die Stellen und sagt nicht, welches Organ heute zuständig ist (Lesart: der Minister bzw. die Landesregierung nach dem
jeweils geltenden Organisationsrecht; nicht gelesen).

Zitate (wörtlich, RIS):
* **§ 1:** „Den Anhängern eines bisher gesetzlich nicht anerkannten Religionsbekenntnisses wird die Anerkennung als Religionsgesellschaft
  unter nachfolgenden Voraussetzungen ertheilt: 1. Daß ihre Religionslehre, ihr Gottesdienst, ihre Verfassung, sowie die gewählte
  Benennung nichts Gesetzwidriges oder sittlich Anstößiges enthält; 2. daß die Errichtung und der Bestand wenigstens Einer nach den
  Anforderungen dieses Gesetzes eingerichteten Cultusgemeinde gesichert ist.“
* **§ 5 Satz 2:** „Vor ertheilter Genehmigung darf die Constituirung der Cultusgemeinde nicht stattfinden.“
* **§ 10:** „Als Seelsorger kann in der Cultusgemeinde nur ein österreichischer Staatsbürger angestellt werden, dessen Verhalten in
  sittlicher und staatsbürgerlicher Hinsicht vorwurfsfrei ist und dessen allgemeine Bildung mindestens durch Vollendung des
  Gymnasialstudiums erprobt ist.“
* **§ 11 Satz 3 bis 5:** „Wird von der Landesbehörde binnen 30 Tagen nach geschehener Anzeige keine Einwendung erhoben, so steht der
  Anstellung des betreffenden Seelsorgers nichts im Wege. Gegen eine von der Landesbehörde erhobene Einwendung steht die Berufung an den
  Cultusminister offen. Wird der Berufung nicht Folge gegeben, so darf die Anstellung nicht stattfinden.“

Zusammenspiel mit dem Bekenntnisgemeinschaftengesetz: Nach § 11 BekenntnisgemeinschaftenG (RRBG 1998, Gesetzesnummer 10010098) gelten
für eine Anerkennung nach diesem Gesetz zusätzlich die Voraussetzungen des § 11 jenes Gesetzes. Der VwGH hat im Rechtssatz
ECLI:AT:VWGH:2016:2013100256.X02 (Erkenntnis vom 27. April 2016, 2013/10/0256) festgehalten, dass diese Voraussetzungen im Verfahren nach
dem Anerkennungsgesetz zu beachten sind. Das Modell führt sie als Eingabe `b11` (Wertung) und setzt sie mit § 1 zusammen.

Rechtsprechung (Quelle, kein weiterer Rechtssatz): Der VwGH 2016-04-27, 2013/10/0256, ECLI:AT:VWGH:2016:2013100256.X04, sagt, bei Erfüllung
der Voraussetzungen komme eine Anerkennung grundsätzlich in Betracht. Der VfGH hat Anerkennungsbescheide und die Frage des Islam
behandelt (E 1. Dezember 2010, VfSlg. 19240, im VwGH-Rechtssatz zitiert). Ein Vorabentscheidungsersuchen (EU-Register EU 2021/0003,
EuGH-Zahl C-372/21, VwGH Ro 2020/10/0018, 1. Juni 2021, ECLI:AT:VWGH:2021:RO2020100018.J01) betrifft die Vereinbarkeit der
Anerkennung als Voraussetzung für Subventionen mit Art 56 AEUV; eine Entscheidung haben wir nicht gelesen. Es steht als Spannung
offen und ist nicht im Modell entschieden.

Lesarten des Modells:
* **Merkmale des § 1 Z 1** sind vier Wertungen (Religionslehre, Gottesdienst, Verfassung, Benennung); sie werden mit „und“ verbunden,
  weil der Text jedes Merkmal gleichermaßen verlangt.
* **§ 1 Z 2** verlangt wenigstens eine Cultusgemeinde; die Zahl ist eine Tatsache (`0` heißt nein).
* **§ 1 Einleitung** gilt nur für ein bisher nicht anerkanntes Bekenntnis (Eingabe `neu`); für ein schon anerkanntes ist die Anerkennung nach diesem Paragraphen `nein`.
* **§ 1 Z 2** verlangt, dass die Errichtung und der Bestand einer Cultusgemeinde „gesichert ist“. Das ist eine Wertung (Eingabe `cultusgemeinde`), kein Zählwert: Eine schon bestehende Gemeinde ist nicht verlangt.
* **Die Einwendungsfrist** (§ 11 Satz 3): 30 Tage ab der Anzeige. Die Anzeige ist der Tag des Einlangens bei der Behörde (Eingabe). Der Tag der Anzeige zählt nicht mit; das Ende ist der Tag 30 danach. Ob ein Ende auf einem freien Tag rückt, ist offen (Lesart, `GrundverkehrFrist.endeMitOderOhne`; § 33 Abs 2 AVG oder Art 5 EuFrÜb, nicht entschieden). Fällt die Frist in die Zeit vom 22. März bis 30. April 2020, ist das Ergebnis `offen`: Ob die Frühjahrshemmung eine Entscheidungsfrist (§ 2 COVID-19-VwBG) oder eine Frist im anhängigen Verfahren (§ 1) betrifft, ist nicht entschieden.
* **Ohne fristgerechte Einwendung** (Eingabe: nur eine innerhalb der Frist erhobene Einwendung zählt) steht die Anstellung frei, sobald die Frist abgelaufen ist. Während der Frist ist das Ergebnis offen, weil die
  Behörde noch einwenden kann.
* **Eine Einwendung mit Berufung**: Wird der Berufung nicht Folge gegeben, darf die Anstellung nicht stattfinden (`nein`). Wird die
  Berufung nicht erledigt oder ihr Folge gegeben, sagt der Text nichts (`offen`).
* **§ 10** setzt voraus, dass der Seelsorger österreichischer Staatsbürger ist und das Gymnasialstudium vollendet hat; die Vorwurfsfreiheit
  ist eine Wertung.

## Geltungsbeginn

Das Gesetz gilt seit der Kundmachung im Mai 1874 (RGBl. Nr. 68/1874; das RIS führt die Gesamtfassung ab 27. Mai 1874). Die Fristen
sind Behördenfristen des geltenden Verfahrensrechts, die Zeitrechnung nach dem Datummodul. Für Fristen, die in die Zeit vom 22. März bis 30. April 2020 fallen, ist das Ergebnis offen (siehe Lesarten).

## Nicht modelliert

* **§ 1 Z 1 und Z 2 zu Gesetzwidrigkeit und Sittenwidrigkeit** im Einzelnen: Die vier Merkmale des § 1 Z 1 sind Wertungen (Eingaben).
* **§ 2** (Anerkennung durch den Minister, die Rechte nach den Staatsgesetzen): der Rechtsfolgenkatalog verweist auf andere Gesetze
  (Abgaben-, Schul-, Rundfunk- und Personenstandsrecht, vgl. VwGH 2004-06-29, 2003/01/0576). Nicht nachgebaut.
* **§ 3** (Zugehörigkeit nach der Verfassung), **§ 4** (Genehmigung der Cultusgemeinden und Bezirke), **§ 6** (Statute), **§ 7** (Beitrittserklärung vor der politischen Behörde, mit der Wirkung eines Austritts), **§ 8** (Mitglieder), **§ 9** (Vorstand): Organisations- und Verfahrensregeln ohne Rechtsfolge, die mit
  Eingaben gerechnet würde; die Zuständigkeit des Ministers zur Bestätigung (§ 9 Satz 3) ist nicht modelliert.
* **§ 5 Satz 1** (hinreichende Mittel für die Cultusgemeinde): Wertung, die der Aufrufer mitbringt; keine Rechenregel im Text.
* **§ 10 zur Anstellung auch bei mehr als einer Gemeinde**, § 11 Satz 5 (Bestätigung durch den Minister): nicht modelliert.
* **§ 12** (Entfernung des Seelsorgers, Ersatz durch die Regierung): Verfahrensregel mit Wertungen (verbrecherische oder strafbare
  Handlungen, Gefährdung der öffentlichen Ordnung); nicht modelliert.
* **§ 13** (Vereinigung mehrerer Cultusgemeinden), **§ 14** (staatlicher Beistand bei Umlagen), **§ 15** (Aufsicht und Zwangsmittel): nicht
  modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 5, 10, 11 RGBl. Nr. 68/1874 (Anerkennungsgesetz) | `anerkennung`, `anstellungFrei`, `seelsorgerBedingungErfuellt`, `konstituierungBedingungErfuellt`

namespace AustrianLawLean.AnerkennungG1874

open AustrianLawLean.Grundlagen

/-- Die vier Merkmale des § 1 Z 1 („nichts Gesetzwidriges oder sittlich Anstößiges“), je eine Wertung. -/
structure Merkmale1 where
  /-- Religionslehre. -/
  lehre : Wertung.Wertung
  /-- Gottesdienst. -/
  gottesdienst : Wertung.Wertung
  /-- Verfassung. -/
  verfassung : Wertung.Wertung
  /-- Benennung. -/
  benennung : Wertung.Wertung

/-- § 1 Z 1: alle vier Merkmale müssen bejaht sein. -/
def merkmaleOhneMakel (m : Merkmale1) : Wertung.Wertung :=
  Wertung.Wertung.und (Wertung.Wertung.und (Wertung.Wertung.und m.lehre m.gottesdienst) m.verfassung) m.benennung

/-- § 1 Einleitung und Z 1 und Z 2. `neu` ist die Tatsache, dass das Bekenntnis bisher nicht anerkannt ist (sonst `nein`).
`cultusgemeinde` ist die Wertung, dass Errichtung und Bestand ‚gesichert‘ sind (§ 1 Z 2). -/
def paragraph1 (neu : Bool) (m : Merkmale1) (cultusgemeinde : Wertung.Wertung) : Wertung.Wertung :=
  if neu then Wertung.Wertung.und (merkmaleOhneMakel m) cultusgemeinde else .nein

/-- Die Anerkennung nach diesem Gesetz (§ 1 mit den Voraussetzungen des § 11 BekenntnisgemeinschaftenG). Ein `ja` nach § 1 allein
reicht nicht: `b11` muss ebenfalls bejaht sein (Lesart: „zusätzlich“ nach § 11 des anderen Gesetzes, siehe Kopf). -/
def anerkennung (neu : Bool) (m : Merkmale1) (cultusgemeinde b11 : Wertung.Wertung) : Wertung.Wertung :=
  Wertung.Wertung.und (paragraph1 neu m cultusgemeinde) b11

/-- § 5 Satz 2 („Vor ertheilter Genehmigung darf die Constituirung … nicht stattfinden“): notwendige Bedingung. Ohne Genehmigung `nein`;
mit Genehmigung ist nur diese Bedingung erfüllt, nicht schon die Konstituierung zulässig (weitere Voraussetzungen nicht geprüft). -/
def konstituierungBedingungErfuellt (genehmigt : Bool) : Wertung.Wertung :=
  if genehmigt then .ja else .nein

/-- § 10 („nur ein österreichischer Staatsbürger … Vollendung des Gymnasialstudiums“): notwendige Bedingung. Staatsbürgerschaft und
Gymnasium sind Tatsachen; fehlt eine, `nein`. Sonst gilt nur die Wertung der Vorwurfsfreiheit, ohne sie zu entscheiden. -/
def seelsorgerBedingungErfuellt (staatsbuerger gymnasium : Bool) (vorwurfsfrei : Wertung.Wertung) : Wertung.Wertung :=
  if staatsbuerger && gymnasium then vorwurfsfrei else .nein

/-- § 11 Satz 3 bis 5: Ergebnis für den Tag `heute` nach der Anzeige am Tag `anzeige`. Die Frist ist 30 Tage nach der Anzeige, als
Behördenfrist (`GrundverkehrFrist.behoerdenfrist`). Ohne fristgerechte Einwendung: `offen` während der Frist, danach `ja`
(nur ‚keine Einwendung steht entgegen‘). Mit einer Einwendung: `nein`, wenn die Berufung abgewiesen ist, sonst `offen`.
In der Zeit vom 22. März bis 30. April 2020 ist das Ergebnis `offen` (Lesart nicht entschieden, siehe Kopf). -/
def anstellungFrei (anzeige heute : Datum) (einwendung berufungAbgewiesen : Bool) : Wertung.Wertung :=
  if einwendung then
    (if berufungAbgewiesen then .nein else .offen)
  else if GrundverkehrFrist.beruehrt2020 anzeige (anzeige.plusTage 30) then .offen
  else
    match GrundverkehrFrist.behoerdenfrist anzeige (anzeige.plusTage 30) heute with
    | .ja => .offen
    | .nein => .ja
    | .offen => .offen

/-! ## Sätze -/

/-- Ohne Voraussetzungen des § 11 BekenntnisgemeinschaftenG kein `ja` (Zusammenspiel der beiden Gesetze). -/
theorem anerkennung_ja_braucht_b11 (neu : Bool) (m : Merkmale1) (c b : Wertung.Wertung) (h : anerkennung neu m c b = .ja) : b = .ja := by
  unfold anerkennung at h
  cases hp : paragraph1 neu m c <;> cases b <;> simp_all [Wertung.Wertung.und]

/-- Ohne Cultusgemeinde (Wertung `nein`) ist das Ergebnis `nein`, auch wenn alle Merkmale bejaht und § 11 offen ist (§ 1 Z 2). -/
theorem und_nein_rechts (x : Wertung.Wertung) : Wertung.Wertung.und x .nein = .nein := by
  cases x <;> rfl

theorem anerkennung_ohne_cultusgemeinde (neu : Bool) (m : Merkmale1) (b : Wertung.Wertung) : anerkennung neu m .nein b = .nein := by
  cases neu
  · rfl
  · show Wertung.Wertung.und (Wertung.Wertung.und (merkmaleOhneMakel m) .nein) b = .nein
    rw [und_nein_rechts]
    rfl

/-- Nach einer Einwendung mit abgewiesener Berufung darf die Anstellung nicht stattfinden (§ 11 Satz 5). -/
theorem anstellung_abgewiesen_nein (anzeige heute : Datum) : anstellungFrei anzeige heute true true = .nein := by
  simp [anstellungFrei]

/-- Beispiele zu § 1 und § 11 Satz 3: ohne Cultusgemeinde nein; mit allen Merkmalen und § 11 ja; mit offenem Merkmal offen. -/
example :
    anerkennung true ⟨.ja, .ja, .ja, .ja⟩ .ja .ja = .ja ∧
    anerkennung true ⟨.ja, .ja, .ja, .ja⟩ .nein .ja = .nein ∧
    anerkennung true ⟨.offen, .ja, .ja, .ja⟩ .ja .ja = .offen ∧
    anerkennung true ⟨.ja, .ja, .ja, .ja⟩ .ja .nein = .nein ∧
    anerkennung false ⟨.ja, .ja, .ja, .ja⟩ .ja .ja = .nein := by
  decide

/-- Beispiel zur Einwendungsfrist (§ 11 Satz 3): Anzeige am 2. März 2026 (ein Montag); der 30. Tag ist der 1. April 2026. Am 1. April
noch offen, am 2. April ohne Einwendung frei. Mit Einwendung und abgewiesener Berufung nein, sonst offen. -/
example :
    anstellungFrei ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ false false = .offen ∧
    anstellungFrei ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ false false = .ja ∧
    anstellungFrei ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ true true = .nein ∧
    anstellungFrei ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ true false = .offen := by
  decide

/-- Frühjahrshemmung 2020: Anzeige am 10. März 2020, rechnerisches Ende am 9. April 2020. Die Frist fällt in die Zeit vom 22. März bis
30. April 2020; das Ergebnis bleibt bis zur Klärung der Lesart `offen` (am 11. und am 12. Mai 2020). -/
example : anstellungFrei ⟨2020, 3, 10⟩ ⟨2020, 5, 11⟩ false false = .offen ∧ anstellungFrei ⟨2020, 3, 10⟩ ⟨2020, 5, 12⟩ false false = .offen := by
  decide

/-- Beispiele § 5 Satz 2 und § 10. -/
example :
    konstituierungBedingungErfuellt false = .nein ∧ konstituierungBedingungErfuellt true = .ja ∧
    seelsorgerBedingungErfuellt true true .offen = .offen ∧ seelsorgerBedingungErfuellt true false .ja = .nein ∧
    seelsorgerBedingungErfuellt false true .ja = .nein := by
  decide

end AustrianLawLean.AnerkennungG1874
