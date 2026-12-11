import AustrianLawLean.StVStGermain.Grundsaetze
import AustrianLawLean.StGG.Grundrechte
import AustrianLawLean.EMRK.Diskriminierung

/-!
# Staatsvertrag von St. Germain: Gleichheit und Freiheit ohne Unterschied der Rasse, Sprache oder Religion (Art 63, 66 Satz 1 bis 4, 67)

**Karte „Grundrechte“:** Grundrecht: Gleichheit vor dem Gesetz ohne Unterschied der Rasse, Sprache oder Religion (Art 66 Satz 1), Schutz von Leben und Freiheit und freie Religionsübung der Einwohner (Art 63),
freier Gebrauch jeder Sprache (Art 66 Satz 3), Erleichterungen beim Gebrauch der Sprache vor Gericht (Art 66 Satz 4), gleiche Behandlung der Minderheiten (Art 67). Schablone: die Gleichheitsprüfung aus AP 191
(`StGG.Grundrechte.gleichheit_pruefe`, Art 2 StGG) für Art 66 Satz 1; die Merkmale kommen aus `EMRK.Diskriminierung.Merkmal` (`rasse`, `sprache`, `religion`, `geburt`); nicht doppelt modelliert.

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Staatsvertrag von St. Germain, StGBl. Nr. 303/1920 (Gesetzesnummer 10000044): Art 63 `NOR12000956`, Art 66 `NOR12000959`, Art 67 `NOR40034348`.
Verfassungsrang nach Art 149 Abs 1 B-VG: siehe `StVStGermain.Grundsaetze`.

* **Art 63:** „Artikel 63. Österreich verpflichtet sich, allen Einwohnern Österreichs ohne Unterschied der Geburt, Staatsangehörigkeit, Sprache, Rasse oder Religion vollen und ganzen Schutz von Leben und Freiheit zu gewähren. Alle Einwohner Österreichs haben das Recht, öffentlich oder privat jede Art Glauben, Religion oder Bekenntnis frei zu üben, sofern deren Übung nicht mit der öffentlichen Ordnung oder mit den guten Sitten unvereinbar ist.“
* **Art 66:** „Artikel 66. Alle österreichischen Staatsangehörigen ohne Unterschied der Rasse, der Sprache oder Religion sind vor dem Gesetze gleich und genießen dieselben bürgerlichen und politischen Rechte. Unterschiede in Religion, Glauben oder Bekenntnis sollen keinem österreichischen Staatsangehörigen beim Genuß der bürgerlichen und politischen Rechte nachteilig sein, wie namentlich bei Zulassung zu öffentlichen Stellungen, Ämtern und Würden oder bei den verschiedenen Berufs- und Erwerbstätigkeiten. Keinem österreichischen Staatsangehörigen werden im freien Gebrauch irgend einer Sprache im Privat- oder Geschäftsverkehr, in Angelegenheiten der Religion, der Presse oder irgend einer Art von Veröffentlichungen oder in öffentlichen Versammlungen, Beschränkungen auferlegt. Unbeschadet der Einführung einer Staatssprache durch die österreichische Regierung werden nicht deutschsprechenden österreichischen Staatsangehörigen angemessene Erleichterungen beim Gebrauche ihrer Sprache vor Gericht in Wort oder Schrift geboten werden.“
* **Art 67:** „Artikel 67. Österreichische Staatsangehörige, die einer Minderheit nach Rasse, Religion oder Sprache angehören, genießen dieselbe Behandlung und dieselben Garantien, rechtlich und faktisch, wie die anderen österreichischen Staatsangehörigen; insbesondere haben sie dasselbe Recht, auf ihre eigenen Kosten Wohltätigkeits-, religiöse oder soziale Einrichtungen, Schulen und andere Erziehungsanstalten zu errichten, zu verwalten und zu beaufsichtigen mit der Berechtigung, in denselben ihre eigene Sprache nach Belieben zu gebrauchen und ihre Religion frei zu üben.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die RIS-Texte sind nicht in Absätze gegliedert. Der VfGH nennt den vierten Satz des Art 66 in G55/87 „Abs 4“; das Modell sagt „Satz 4“ und folgt dem Wortlaut des RIS.

## Rechtsprechung (Rechtssätze des VfGH, gelesen am 11. Dezember 2026)

Abgefragt: `ris.py judikatur "StV St. Germain Art66" --gericht Vfgh` (12 Treffer, alle als Rechtssatz gelesen).

* **VfGH B111/48 ua** (13. 12. 1948, ECLI:AT:VFGH:1948:B111.1948, Rechtssatz `JFR_19481213_48B00111_01`): Art 66 macht dasselbe Recht geltend wie Art 2 StGG (näher Art 7 B-VG). Das trägt die Wahl der Schablone: Art 66 Satz 1 wird wie die Gleichheitsprüfung nach Art 2 StGG geprüft.
* **VfGH B39/48** (13. 12. 1948): Art 66 sei eine Bestimmung, „die im wesentlichen den gleichen Inhalt wie die Bestimmungen der Bundesverfassung hinsichtlich der Gleichheit enthält“ (Wortlaut im Kopf von `StVStGermain.Grundsaetze`).
* **VfGH B65/74** (7. 6. 1974, ECLI:AT:VFGH:1974:B65.1974, Rechtssatz `JFR_19740607_74B00065_01`), im Wortlaut: „Das Gleichheitsrecht ist nur österreichischen Staatsbürgern gewährleistet (Art. 2 StGG, Art 7 B-VG, Art. 66 Staatsvertrag von St. Germain en Laye, Art. 6 Staatsvertrag von Wien).“
  Und: Art 14 EMRK „hat den Personenkreis, dem in Österreich das Recht auf Gleichheit vor dem Gesetz zusteht, nicht erweitert“. Das trägt den Personenkreis von Art 66: **Staatsangehörige**, nicht alle Einwohner; Art 63 spricht dagegen von „Einwohnern“.
* **VfGH B39/70** (8. 12. 1972, ECLI:AT:VFGH:1972:B39.1972, Rechtssatz `JFR_19721208_70B00039_01`): Die Unterscheidung zwischen anerkannten und nicht anerkannten Religionsgesellschaften ist „an sich“ sachlich gerechtfertigt; Art 63 und 66 enthalten gegenüber der früheren Rechtslage nur insofern Neues, „als sie das Recht der gemeinsamen öffentlichen Religionsausübung, das nach Art. 15 nur den gesetzlich anerkannten Kirchen und Religionsgesellschaften gestattet war, auf alle religiösen Vereinigungen und überhaupt auf alle Einwohner des Staates ausdehnen, falls nicht Rücksichten der öffentlichen Ordnung oder die guten Sitten dem entgegenstehen“ (Zitat aus VfSlg 802/1927).
  Das trägt die Schranke der Religionsübung in Art 63 Satz 2 (öffentliche Ordnung, gute Sitten) und zeigt, dass Art 63 und 66 im Übrigen „nur mit mehr Worten“ sagen, was schon das Staatsgrundgesetz von 1867 enthielt.
* **VfGH B13/88; B150/88** (12. 12. 1988, ECLI:AT:VFGH:1988:B13.1988, Rechtssatz `JFR_10118788_88B00013_01`): nennt Art 63 und Art 66 als „im Verfassungsrang stehende“ Bestimmungen im Zusammenhang mit Art 15 StGG und Art 9 EMRK (Genaueres siehe `StVStGermain.Grundsaetze`, Belege).
* **VfGH G55/87 ua** (12. 12. 1987, `JFR_10128788_87G00055_01`): Satz 4 des Art 66 („Abs 4“ nach dem VfGH) gewährt „bloß angemessene Erleichterungen“ beim Gebrauch der Sprache vor Gericht; Art 7 Z 3 Satz 1 StV Wien geht weiter (jedermann, ohne Nachweis der Zugehörigkeit): siehe `StVWien.Minderheitenrechte`.
* **VfGH B1085/07** (12. 6. 2008): Aus den Minderheitenrechten folgt keine Pflicht zu zweisprachigen Organwaltern; die Beiziehung eines Dolmetschers nach § 15 Abs 3 Volksgruppengesetz ist unbedenklich (siehe `VoGrG.Amtssprache`).

EGMR-Entscheidungen sind nicht gelesen.

## Modell

* **Art 66 Satz 1 (`pruefeSatz1`):** Ist das Merkmal nicht eines der drei genannten (Rasse, Sprache, Religion), greift Satz 1 nicht (`merkmalNichtGenannt`); das sagt **nichts** über andere Gleichheitsnormen (Art 2 StGG, Art 7 B-VG: `BVG.Gleichheit`).
  Ist das Merkmal genannt, entscheidet `gleichheit_pruefe` (Staatsangehörigkeit als Tatsache; `ungleichbehandelt` und `sachlich` als Wertungen). Der Maßstab der Rechtfertigung ist für Art 66 **nicht gelesen** (`art66Massstab = ungeklaert`); der strenge Maßstab für diskriminierungsverdächtige Merkmale
  (VfGH G230/2021, zu Art 7 Abs 1 Satz 2 B-VG und Art 14 EMRK) ist nur ein Hinweis auf eine mögliche Übertragung, keine Aussage über Art 66.
* **Art 63 Satz 1 (`pruefeSchutz`):** Einwohner (nicht nur Staatsangehörige), Unterschied im Schutz von Leben und Freiheit, angeknüpft an Geburt, Staatsangehörigkeit, Sprache, Rasse oder Religion. Das Modell kennt die Anknüpfung `staatsangehoerigkeit` eigens (`Anknuepfung63`), weil `EMRK.Diskriminierung.Merkmal` sie nicht führt. Der Wortlaut nennt keine Rechtfertigung; das Modell erfindet keine.
* **Art 63 Satz 2 (`pruefeReligionsuebung`):** Recht der Einwohner, Glauben, Religion oder Bekenntnis öffentlich oder privat frei zu üben, **sofern** die Übung nicht mit öffentlicher Ordnung oder guten Sitten unvereinbar ist; die Unvereinbarkeit ist eine Wertung.
* **Art 66 Satz 3 (`pruefeSprachgebrauch`):** Keine Beschränkungen im freien Sprachgebrauch in den genannten Bereichen (Privat- und Geschäftsverkehr, Religion, Presse, Veröffentlichungen, öffentliche Versammlungen). Ein **anderer** Bereich (etwa der Verkehr mit Behörden) fällt nicht unter Satz 3 (`bereichNichtGenannt`), das ist kein Umkehrschluss auf „Beschränkung erlaubt“.
* **Art 66 Satz 4 (`pruefeGerichtssprache`):** „Unbeschadet der Einführung einer Staatssprache“ werden nicht deutschsprechenden Staatsangehörigen „angemessene Erleichterungen“ beim Gebrauch ihrer Sprache vor Gericht in Wort oder Schrift „geboten werden“. Der Inhalt der Erleichterung (Dolmetscher, zweisprachige Verhandlung) steht nicht im Wortlaut und wird nicht entschieden.
* **Art 67 (`pruefeMinderheitengleichheit`, `pruefeEinrichtung`):** Gleiche Behandlung „rechtlich und faktisch“ für Staatsangehörige, die einer Minderheit nach Rasse, Religion oder Sprache angehören; Recht, auf eigene Kosten Einrichtungen und Schulen zu errichten, zu verwalten und zu beaufsichtigen. Der Wortlaut nennt keine Rechtfertigung; eine Rechtfertigungsprüfung wie bei Art 66 Satz 1 ist für Art 67 **nicht gelesen** und daher nicht modelliert.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Ob ungleich behandelt wird, ob die Differenzierung sachlich ist, ob ein Unterschied im Schutz besteht, ob die Religionsübung mit der öffentlichen Ordnung vereinbar ist, ob eine Beschränkung vorliegt und ob jemand einer Minderheit angehört, sind Wertungen ohne Voreinstellung
(der Aufrufer gibt `ja`, `nein` oder `offen` an). Jeder Ergebnistyp hat den Ausgang `offen`; er heißt nie „zulässig“. Ein feststehender Mangel schlägt `offen` (z. B. kein Staatsangehöriger: `nichtBetroffen`, gleich welche Wertung offen ist).
Alle Ausgänge, die ein „ja“ ausdrücken, heißen `…Festgestellt` oder beschreiben nur den Wortlaut (`unterschiedFestgestellt`).

## Befunde

* **Personenkreis verschieden (`personenkreis_verschieden`):** Art 66 Satz 1 schützt nur Staatsangehörige, Art 63 alle Einwohner: Ein Fremder ist bei Art 66 `nichtBetroffen`, bei Art 63 geschützt (B65/74).
* **Nicht genanntes Merkmal ist kein Freibrief (`merkmal_nicht_genannt_nicht_gerechtfertigt`):** Ein anderes Merkmal (etwa das Geschlecht) ergibt bei Art 66 Satz 1 `merkmalNichtGenannt`, nie `sachlichGerechtfertigt`.
* **Fremder Sprachgebrauch im Amt ist von Satz 3 nicht erfasst (`behoerdenverkehr_nicht_satz3`):** Für den Verkehr mit Behörden gilt nicht Satz 3, sondern Satz 4 (Gericht) und die Spezialnormen (`StVWien.Minderheitenrechte`, `VoGrG.Amtssprache`).
* **Offene Unvereinbarkeit schlägt nicht zugunsten der Übung (`religionsuebung_offen_bleibt_offen`):** Ist offen, ob die Religionsübung mit der öffentlichen Ordnung vereinbar ist, ist das Ergebnis `offen`, weder „geschützt“ noch „Schranke greift“.

## Spannungen

Keine. Der Wortlaut von Art 66 Satz 1 und der Rechtssatz des VfGH, er sage im Wesentlichen dasselbe wie Art 2 StGG (B111/48, B39/48), stehen nicht in Widerspruch; der Unterschied im Personenkreis (Staatsangehörige gegenüber Einwohner in Art 63) steht im Wortlaut selbst. (AGENTS.md 4.8: keine Spannung ohne Rechtsprechung dahinter.)

## Nicht modelliert

* Rechtsfolgen einer Verletzung (Aufhebung, Beschwerde, Verfahren): nicht Gegenstand dieses Moduls.
* Das Verhältnis von Art 66 Satz 2 (Religionsunterschiede nicht nachteilig bei Zulassung zu öffentlichen Stellungen, Berufs- und Erwerbstätigkeiten) zu Art 6 StGG und zur Religionsfreiheit (Art 14 bis 16 StGG, Art 9 EMRK): Satz 2 ist nur als Merkmal Religion in Satz 1 erfasst.
* Der Maßstab der Rechtfertigung bei Art 66 und Art 67 (nicht gelesen).
* Anwendbarkeit auf juristische Personen und Religionsgemeinschaften (anerkannt oder nicht anerkannt; siehe `StGG.Religionsgemeinschaften`); B39/70 betrifft die Unterscheidung nach dem Anerkennungsgesetz von 1874.
* EGMR-Rechtsprechung und Unionsrecht (nicht gelesen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StVStGermain.Gleichheit

open Grundlagen.Wertung
open EMRK.Diskriminierung (Merkmal)
open StGG.Grundrechte (GleichheitsErgebnis gleichheit_pruefe)
open StVStGermain.Grundsaetze (Artikel)

/-! ## Art 66 Satz 1: Gleichheit ohne Unterschied der Rasse, Sprache oder Religion -/

/-- Die in Art 66 Satz 1 genannten Merkmale: Rasse, Sprache, Religion (Wortlaut „ohne Unterschied der Rasse, der Sprache oder Religion“). -/
def art66Merkmal : Merkmal → Bool
  | .rasse => true
  | .sprache => true
  | .religion => true
  | _ => false

/-- Ergebnis der Prüfung von Art 66 Satz 1. -/
inductive Ergebnis66 where
  /-- Das Merkmal ist keines der drei genannten; Satz 1 greift nicht. Sagt nichts über andere Gleichheitsnormen und nie „zulässig“. -/
  | merkmalNichtGenannt
  /-- Das Ergebnis der Gleichheitsprüfung nach der Schablone von Art 2 StGG (Staatsangehörigkeit, Ungleichbehandlung, Sachlichkeit). -/
  | gleichheit (e : GleichheitsErgebnis)
  deriving DecidableEq, Repr

/-- **Art 66 Satz 1:** Merkmal genannt? Wenn ja, `gleichheit_pruefe` (Staatsangehöriger: Tatsache; `ungleichbehandelt`, `sachlich`: Wertungen). -/
def pruefeSatz1 (staatsangehoeriger : Bool) (m : Merkmal) (ungleichbehandelt sachlich : Wertung) : Ergebnis66 :=
  if art66Merkmal m then .gleichheit (gleichheit_pruefe staatsangehoeriger ungleichbehandelt sachlich) else .merkmalNichtGenannt

/-- Der Maßstab der Rechtfertigung bei Art 66 ist nicht gelesen; das Modell führt ihn als `ungeklaert` (nicht als „besonders schwerwiegend“). -/
def art66Massstab : EMRK.Diskriminierung.Massstab := .ungeklaert

theorem art66_massstab_ungeklaert : art66Massstab = .ungeklaert := rfl

/-- Nicht-Leerheit: Jeder Ausgang der Prüfung von Art 66 Satz 1 ist erreichbar. -/
theorem pruefeSatz1_alle_ausgaenge :
    pruefeSatz1 true .geschlecht .ja .ja = .merkmalNichtGenannt ∧
    pruefeSatz1 false .sprache .ja .ja = .gleichheit .nichtBetroffen ∧
    pruefeSatz1 true .sprache .nein .ja = .gleichheit .keineUngleichbehandlung ∧
    pruefeSatz1 true .rasse .ja .ja = .gleichheit .sachlichGerechtfertigt ∧
    pruefeSatz1 true .religion .ja .nein = .gleichheit .unsachlich ∧
    pruefeSatz1 true .sprache .ja .offen = .gleichheit .offen := by
  decide

/-- **Nicht genanntes Merkmal ist kein Freibrief:** Satz 1 ergibt für ein anderes Merkmal nie „sachlich gerechtfertigt“, gleich wie die Wertungen stehen. -/
theorem merkmal_nicht_genannt_nicht_gerechtfertigt (st : Bool) (u s : Wertung) :
    pruefeSatz1 st .geschlecht u s = .merkmalNichtGenannt ∧ pruefeSatz1 st .geburt u s ≠ .gleichheit .sachlichGerechtfertigt := by
  cases st <;> cases u <;> cases s <;> decide

/-- Die drei genannten Merkmale sind genau Rasse, Sprache und Religion; die übrigen neun Merkmale von Art 14 EMRK nicht. -/
theorem art66_drei_merkmale :
    art66Merkmal .rasse = true ∧ art66Merkmal .sprache = true ∧ art66Merkmal .religion = true ∧
    art66Merkmal .hautfarbe = false ∧ art66Merkmal .nationaleMinderheit = false := by
  decide

/-- **Personenkreis:** Art 66 Satz 1 schützt nur Staatsangehörige (B65/74): Ein Fremder ist `nichtBetroffen`, auch wenn die Wertungen offen sind. -/
theorem fremder_nicht_betroffen (m : Merkmal) (h : art66Merkmal m = true) (u s : Wertung) :
    pruefeSatz1 false m u s = .gleichheit .nichtBetroffen := by
  simp [pruefeSatz1, h, gleichheit_pruefe]

/-- **Bestimmt bleibt bestimmt:** Ist das Ergebnis schon entschieden, ändert eine Entscheidung der offenen Wertungen es nicht. -/
theorem pruefeSatz1_bestimmt_bleibt (st : Bool) (m : Merkmal) {u u' s s' : Wertung}
    (hu : Wertung.Verfeinert u u') (hs : Wertung.Verfeinert s s')
    (hb : pruefeSatz1 st m u s ≠ .gleichheit .offen) (hn : pruefeSatz1 st m u s ≠ .merkmalNichtGenannt) :
    pruefeSatz1 st m u' s' = pruefeSatz1 st m u s := by
  unfold pruefeSatz1 at *
  by_cases h : art66Merkmal m = true
  · simp only [h, ite_true] at *
    have hb' : gleichheit_pruefe st u s ≠ .offen := fun e => hb (by rw [e])
    rw [StGG.Grundrechte.gleichheit_bestimmt_bleibt st hu hs hb']
  · simp [h] at hn

/-! ## Art 63: Schutz von Leben und Freiheit, Religionsübung -/

/-- Die in Art 63 Satz 1 genannten Anknüpfungen: Geburt, Staatsangehörigkeit, Sprache, Rasse, Religion. Die Staatsangehörigkeit führt
    `EMRK.Diskriminierung.Merkmal` nicht, deshalb eine eigene Aufzählung. -/
inductive Anknuepfung63 where
  | geburt
  | staatsangehoerigkeit
  | sprache
  | rasse
  | religion
  deriving DecidableEq, Repr

/-- Zuordnung eines Merkmals nach Art 14 EMRK zu einer Anknüpfung des Art 63 (soweit genannt). -/
def Anknuepfung63.ofMerkmal : Merkmal → Option Anknuepfung63
  | .geburt => some .geburt
  | .sprache => some .sprache
  | .rasse => some .rasse
  | .religion => some .religion
  | _ => none

/-- Ergebnis der Prüfung von Art 63 Satz 1. -/
inductive SchutzErgebnis where
  /-- Kein Einwohner Österreichs: Art 63 ist nicht eröffnet (sagt nicht, dass kein Schutz besteht). -/
  | nichtBetroffen
  /-- Der Schutz knüpft an keine der fünf genannten Anknüpfungen an; Art 63 Satz 1 greift nicht. Nie „zulässig“. -/
  | anknuepfungNichtGenannt
  /-- Kein Unterschied im Schutz von Leben und Freiheit. -/
  | keinUnterschied
  /-- Der Wortlaut „ohne Unterschied“ ist verletzt: Ein Unterschied im Schutz knüpft an ein genanntes Merkmal an (eine Rechtfertigung nennt der Wortlaut nicht). -/
  | unterschiedFestgestellt
  | offen
  deriving DecidableEq, Repr

/-- **Art 63 Satz 1:** `einwohner` (Tatsache), `anknuepfung` (`none`: nicht genannt), `unterschied` (Wertung: Besteht ein Unterschied im Schutz von Leben und Freiheit?). Feststehender Mangel schlägt `offen`:
    kein Einwohner und `unterschied = nein` gehen vor. -/
def pruefeSchutz (einwohner : Bool) (anknuepfung : Option Anknuepfung63) (unterschied : Wertung) : SchutzErgebnis :=
  if einwohner = false then .nichtBetroffen
  else match anknuepfung with
    | none => .anknuepfungNichtGenannt
    | some _ => match unterschied with
      | .nein => .keinUnterschied
      | .ja => .unterschiedFestgestellt
      | .offen => .offen

theorem pruefeSchutz_alle_ausgaenge :
    pruefeSchutz false (some .sprache) .ja = .nichtBetroffen ∧
    pruefeSchutz true none .ja = .anknuepfungNichtGenannt ∧
    pruefeSchutz true (some .staatsangehoerigkeit) .nein = .keinUnterschied ∧
    pruefeSchutz true (some .rasse) .ja = .unterschiedFestgestellt ∧
    pruefeSchutz true (some .religion) .offen = .offen := by
  decide

/-- **Personenkreis verschieden:** Ein Fremder mit Wohnsitz in Österreich ist bei Art 63 geschützt (Unterschied wegen der Staatsangehörigkeit festgestellt), bei Art 66 Satz 1 `nichtBetroffen`. -/
theorem personenkreis_verschieden :
    pruefeSchutz true (some .staatsangehoerigkeit) .ja = .unterschiedFestgestellt ∧
    pruefeSatz1 false .sprache .ja .ja = .gleichheit .nichtBetroffen := by
  decide

/-- Ergebnis der Prüfung von Art 63 Satz 2. -/
inductive ReligionsErgebnis where
  /-- Kein Einwohner: Art 63 nicht eröffnet. -/
  | nichtBetroffen
  /-- Die Übung ist nach dem Wortlaut geschützt: Sie ist mit öffentlicher Ordnung und guten Sitten vereinbar. -/
  | geschuetzt
  /-- Die Schranke greift: Die Übung ist mit öffentlicher Ordnung oder guten Sitten unvereinbar; dann besteht das Recht nach dem Wortlaut („sofern“) nicht. -/
  | schrankeGreift
  | offen
  deriving DecidableEq, Repr

/-- **Art 63 Satz 2:** `unvereinbar` (Wertung): Ist die Übung mit der öffentlichen Ordnung oder mit den guten Sitten unvereinbar? -/
def pruefeReligionsuebung (einwohner : Bool) (unvereinbar : Wertung) : ReligionsErgebnis :=
  if einwohner = false then .nichtBetroffen
  else match unvereinbar with
    | .nein => .geschuetzt
    | .ja => .schrankeGreift
    | .offen => .offen

theorem religionsuebung_alle_ausgaenge :
    pruefeReligionsuebung false .ja = .nichtBetroffen ∧ pruefeReligionsuebung true .nein = .geschuetzt ∧
    pruefeReligionsuebung true .ja = .schrankeGreift ∧ pruefeReligionsuebung true .offen = .offen := by
  decide

/-- **Offene Unvereinbarkeit:** Ist die Unvereinbarkeit offen, ist das Ergebnis `offen`, nie „geschützt“. -/
theorem religionsuebung_offen_bleibt_offen : pruefeReligionsuebung true .offen ≠ .geschuetzt := by
  decide

/-! ## Art 66 Satz 3: freier Sprachgebrauch -/

/-- Die Bereiche, in denen Art 66 Satz 3 dem Staatsangehörigen den freien Gebrauch jeder Sprache gewährleistet. `anderer` ist jeder andere Bereich (etwa der Verkehr mit Behörden). -/
inductive Bereich where
  | privatverkehr
  | geschaeftsverkehr
  | religion
  | presse
  | veroeffentlichung
  | oeffentlicheVersammlung
  | anderer
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung von Art 66 Satz 3. -/
inductive SprachErgebnis where
  /-- Kein Staatsangehöriger: Satz 3 nicht eröffnet. -/
  | nichtBetroffen
  /-- Der Bereich ist keiner der genannten; Satz 3 greift nicht. Kein Umkehrschluss auf „Beschränkung zulässig“. -/
  | bereichNichtGenannt
  | keineBeschraenkung
  /-- Beschränkung des freien Sprachgebrauchs in einem genannten Bereich: widerspricht dem Wortlaut („werden … Beschränkungen auferlegt“ ist ausgeschlossen). -/
  | beschraenkungFestgestellt
  | offen
  deriving DecidableEq, Repr

/-- **Art 66 Satz 3.** -/
def pruefeSprachgebrauch (staatsangehoeriger : Bool) (b : Bereich) (beschraenkung : Wertung) : SprachErgebnis :=
  if staatsangehoeriger = false then .nichtBetroffen
  else match b with
    | .anderer => .bereichNichtGenannt
    | _ => match beschraenkung with
      | .nein => .keineBeschraenkung
      | .ja => .beschraenkungFestgestellt
      | .offen => .offen

theorem sprachgebrauch_alle_ausgaenge :
    pruefeSprachgebrauch false .presse .ja = .nichtBetroffen ∧
    pruefeSprachgebrauch true .anderer .ja = .bereichNichtGenannt ∧
    pruefeSprachgebrauch true .privatverkehr .nein = .keineBeschraenkung ∧
    pruefeSprachgebrauch true .geschaeftsverkehr .ja = .beschraenkungFestgestellt ∧
    pruefeSprachgebrauch true .oeffentlicheVersammlung .offen = .offen := by
  decide

/-- **Behördenverkehr ist nicht Satz 3:** Für den Verkehr mit Behörden (Bereich `anderer`) gibt Satz 3 nichts her, gleich wie die Beschränkung steht. -/
theorem behoerdenverkehr_nicht_satz3 (beschr : Wertung) :
    pruefeSprachgebrauch true .anderer beschr = .bereichNichtGenannt := by
  cases beschr <;> rfl

/-! ## Art 66 Satz 4: Sprache vor Gericht -/

/-- Ergebnis der Prüfung von Art 66 Satz 4. -/
inductive GerichtErgebnis where
  /-- Kein Staatsangehöriger oder deutschsprechend: Satz 4 nicht eröffnet. -/
  | nichtBetroffen
  /-- Nach dem Wortlaut sind „angemessene Erleichterungen“ beim Gebrauch der Sprache vor Gericht zu bieten. Welche (Dolmetscher, zweisprachige Verhandlung), steht nicht im Wortlaut. -/
  | angemesseneErleichterungen
  | offen
  deriving DecidableEq, Repr

/-- **Art 66 Satz 4:** Staatsangehöriger und nicht deutschsprechend (Tatsache); `deutschsprechend` als `Wertung`, weil die Sprachkenntnis eine Wertung sein kann. Die Staatssprachenklausel („unbeschadet der Einführung einer Staatssprache“) nimmt der Erleichterung nicht den Anspruch. -/
def pruefeGerichtssprache (staatsangehoeriger : Bool) (deutschsprechend : Wertung) : GerichtErgebnis :=
  if staatsangehoeriger = false then .nichtBetroffen
  else match deutschsprechend with
    | .ja => .nichtBetroffen
    | .nein => .angemesseneErleichterungen
    | .offen => .offen

theorem gerichtssprache_alle_ausgaenge :
    pruefeGerichtssprache false .nein = .nichtBetroffen ∧ pruefeGerichtssprache true .ja = .nichtBetroffen ∧
    pruefeGerichtssprache true .nein = .angemesseneErleichterungen ∧ pruefeGerichtssprache true .offen = .offen := by
  decide

/-- Art 66 Satz 4 setzt Art 66 als herleitbar voraus: Verfassungsrang und Beleg (B65/74, G55/87). -/
theorem art66_herleitbar : Artikel.art66.rechtsfolgeHerleitbar = .ja := by decide

/-! ## Art 67: gleiche Behandlung der Minderheiten, eigene Einrichtungen -/

/-- Ergebnis der Prüfung von Art 67 (Gleichbehandlung). -/
inductive MinderheitErgebnis where
  /-- Kein Staatsangehöriger oder keine Minderheit nach Rasse, Religion oder Sprache: Art 67 nicht eröffnet. -/
  | nichtBetroffen
  | gleichBehandelt
  /-- Abweichende Behandlung „rechtlich oder faktisch“: Der Wortlaut verlangt dieselbe Behandlung; eine Rechtfertigung ist nicht gelesen. -/
  | ungleichBehandelt
  | offen
  deriving DecidableEq, Repr

/-- **Art 67 (Gleichbehandlung):** Staatsangehöriger (Tatsache), Minderheit (Wertung), Ungleichbehandlung rechtlich oder faktisch (Wertung). Kein Staatsangehöriger oder `minderheit = nein`: `nichtBetroffen`. -/
def pruefeMinderheitengleichheit (staatsangehoeriger : Bool) (minderheit ungleich : Wertung) : MinderheitErgebnis :=
  if staatsangehoeriger = false then .nichtBetroffen
  else match minderheit with
    | .nein => .nichtBetroffen
    | .ja => match ungleich with
      | .nein => .gleichBehandelt
      | .ja => .ungleichBehandelt
      | .offen => .offen
    | .offen => match ungleich with
      | .nein => .gleichBehandelt
      | _ => .offen

theorem minderheitengleichheit_alle_ausgaenge :
    pruefeMinderheitengleichheit false .ja .ja = .nichtBetroffen ∧ pruefeMinderheitengleichheit true .nein .ja = .nichtBetroffen ∧
    pruefeMinderheitengleichheit true .ja .nein = .gleichBehandelt ∧ pruefeMinderheitengleichheit true .ja .ja = .ungleichBehandelt ∧
    pruefeMinderheitengleichheit true .ja .offen = .offen ∧ pruefeMinderheitengleichheit true .offen .ja = .offen := by
  decide

/-- **Offen ist nie „ungleich behandelt“:** Ist die Minderheitszugehörigkeit offen, kommt nie `ungleichBehandelt` heraus. -/
theorem minderheit_offen_nie_ungleich (u : Wertung) : pruefeMinderheitengleichheit true .offen u ≠ .ungleichBehandelt := by
  cases u <;> decide

/-- Die Art der Einrichtung in Art 67: Wohltätigkeits-, religiöse oder soziale Einrichtungen, Schulen und andere Erziehungsanstalten. `andere` ist jede sonstige Einrichtung (nicht genannt). -/
inductive Einrichtung where
  | wohltaetigkeit
  | religioes
  | sozial
  | schule
  | erziehungsanstalt
  | andere
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung des Rechts auf eigene Einrichtungen nach Art 67. -/
inductive EinrichtungErgebnis where
  | nichtBetroffen
  /-- Die Einrichtung ist nicht genannt oder nicht auf eigene Kosten; vom Recht des Art 67 nicht erfasst. Kein Umkehrschluss auf „untersagt“ oder „erlaubt“. -/
  | nichtErfasst
  /-- Das Recht ist nach dem Wortlaut gegeben und wird nicht eingeschränkt. -/
  | rechtUneingeschraenkt
  /-- Das Recht wird eingeschränkt, obwohl es nach dem Wortlaut besteht („dasselbe Recht“ wie andere Staatsangehörige). -/
  | einschraenkungFestgestellt
  | offen
  deriving DecidableEq, Repr

/-- **Art 67 (Einrichtungen):** Staatsangehöriger der Minderheit (Tatsache), Art der Einrichtung, `aufEigeneKosten` (Tatsache), `eingeschraenkt` (Wertung). -/
def pruefeEinrichtung (minderheitsangehoeriger : Bool) (e : Einrichtung) (aufEigeneKosten : Bool) (eingeschraenkt : Wertung) :
    EinrichtungErgebnis :=
  if minderheitsangehoeriger = false then .nichtBetroffen
  else if e = .andere ∨ aufEigeneKosten = false then .nichtErfasst
  else match eingeschraenkt with
    | .nein => .rechtUneingeschraenkt
    | .ja => .einschraenkungFestgestellt
    | .offen => .offen

theorem einrichtung_alle_ausgaenge :
    pruefeEinrichtung false .schule true .ja = .nichtBetroffen ∧ pruefeEinrichtung true .andere true .ja = .nichtErfasst ∧
    pruefeEinrichtung true .schule false .ja = .nichtErfasst ∧ pruefeEinrichtung true .schule true .nein = .rechtUneingeschraenkt ∧
    pruefeEinrichtung true .sozial true .ja = .einschraenkungFestgestellt ∧ pruefeEinrichtung true .religioes true .offen = .offen := by
  decide

end AustrianLawLean.StVStGermain.Gleichheit
