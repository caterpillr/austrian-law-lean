import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.AVG.Fristen

/-!
# Wählerevidenz: Eintragung im Inland und im Ausland (§§ 2, 3 WEviG 2018)

Fassung: RIS, geltende Fassung am 12. Dezember 2026 (Wählerevidenzgesetz 2018, BGBl. I Nr. 106/2016,
Gesetzesnummer 20009720). § 2 (`NOR40251002`, in Kraft seit 1. 1. 2024), § 3 (`NOR40251003`, seit 1. 1. 2024),
§ 13 (`NOR40188289`, seit 1. 1. 2018). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS),
CC BY 4.0.

Zitate:
* **§ 2 Abs 1 Satz 1 WEviG:** „In der Wählerevidenz sind aufgrund der im Melderegister enthaltenen Angaben
  alle Personen zu erfassen, die die österreichische Staatsbürgerschaft besitzen, vor dem 1. Jänner des
  Jahres der Eintragung das 14. Lebensjahr vollendet haben, vom Wahlrecht zum Nationalrat nicht
  ausgeschlossen sind und in der Gemeinde ihren Hauptwohnsitz haben.“
* **§ 3 Abs 1 WEviG:** „Österreicher mit Hauptwohnsitz im Ausland, die das 15. Lebensjahr im Jahr der
  Eintragung vollenden oder vor dem 1. Jänner des Jahres der Eintragung vollendet haben und vom Wahlrecht
  zum Nationalrat nicht ausgeschlossen sind, werden auf Antrag für die Dauer ihres Auslandsaufenthaltes in
  die Wählerevidenz der Gemeinde eingetragen, in der sie in die Europa-Wählerevidenz gemäß dem
  Europa-Wählerevidenzgesetz – EuWEG, BGBl. Nr. 118/1996, eingetragen sind, sofern eine solche Eintragung
  nicht existiert, in die Wählerevidenz der Gemeinde, in der sie den letzten Hauptwohnsitz im Inland hatten;
  sonst in die Wählerevidenz der Gemeinde, in der zumindest ein Elternteil seinen Hauptwohnsitz im Inland
  hat oder zuletzt hatte. Dem Antrag sind die zur Begründung notwendigen Belege anzuschließen.“
* **§ 3 Abs 2 WEviG:** „Kann eine solche Zuordnung nicht vorgenommen werden, so richtet sich der Ort der
  Eintragung in die Wählerevidenz nach folgenden, im Antrag (Abs. 1) glaubhaft gemachten, zum Inland
  bestehenden Lebensbeziehungen, die in der nachstehenden Reihenfolge heranzuziehen sind: 1. Ort der
  Geburt; 2. Hauptwohnsitz des Ehegatten; 3. Hauptwohnsitz nächster Verwandter; 4. Sitz des Dienstgebers;
  5. Eigentums- oder Bestandsrechte an Grundstücken oder Wohnungen; 6. Vermögenswerte; 7. sonstige
  Lebensbeziehungen.“
* **§ 3 Abs 3 WEviG:** „Erfasste Personen, die über einen Antrag gemäß Abs. 1 oder in einem nachfolgenden
  Berichtigungs- oder Beschwerdeverfahren in die Wählerevidenz einer Gemeinde aufgenommen wurden, haben
  gerechnet vom Tag der Eintragung oder Wiedereintragung spätestens alle zehn Jahre das Weiterbestehen der
  Eintragungsvoraussetzung zu erklären, widrigenfalls sie nach Ablauf dieser Frist von Amts wegen aus der
  Wählerevidenz zu streichen sind. Die Gemeinden haben die erfassten Personen spätestens drei Monate vor
  einer bevorstehenden Streichung zu informieren und auf die Möglichkeit, das Weiterbestehen der
  Eintragungsvoraussetzung zu erklären, aufmerksam zu machen.“
* **§ 13 Abs 1 WEviG:** „Für die in diesem Bundesgesetz vorgesehenen Fristen gelten die Bestimmungen der
  §§ 32 und 33 AVG.“

Zu den Fristen siehe `AVG/Fristen.lean` (§§ 32, 33 AVG), zum Lebensalter `Grundlagen/Lebensalter.lean`
(§§ 902, 903 ABGB). Das Wahlrecht zum Nationalrat selbst (Staatsbürgerschaft, 16 Jahre am Wahltag, Ausschluss)
steht in `NRWO/Wahlrecht.lean`; die Wählerevidenz ist die Grundlage der Wählerverzeichnisse
(§ 1 Abs 1 WEviG), nicht das Wahlrecht selbst.

## Rechtsprechung

Abgefragt (12. 12. 2026, Bezeichnung des RIS „WählerevidenzG 2018“): `ris.py judikatur "WählerevidenzG 2018 §2"`
beim VfGH (1 Treffer), VwGH, BVwG und LVwG (je 0 Treffer) und `"WählerevidenzG 2018 §3"` beim VfGH, VwGH und BVwG
(je 0 Treffer). Dazu die Volltextsuche (Suchbegriff: Wählerevidenz Berichtigungsantrag) beim VfGH (3 Rechtssätze,
davon einer zum aufgehobenen Wählerevidenzgesetz 1973).

* **VfGH WIV90/2020 ua, 25. 11. 2020** (zu § 1 und § 2 WählerevidenzG 2018 und der Wr. GemeindewahlO 1996),
  Rechtssatz `ECLI:AT:VFGH:2020:WIV90.2020`: »Keine unrechtmäßige Eintragung einer Person in das Wählerverzeichnis: Die vom Berichtigungsantrag betroffene Person hat nach den Akten, die dem VfGH vorliegen und die auch einen Auszug aus dem Melderegister enthalten, eindeutig ihren Hauptwohnsitz in Wien.«
  Weiter `ECLI:AT:VFGH:2020:WIV90.2020`: »Dem ist zu entgegnen, dass für eine solche Ausnahme von der öffentlichen Einsicht keine gesetzliche Grundlage besteht.«
  Das betrifft die Ausnahme für Personen mit melderechtlicher
  Auskunftssperre. Die Entscheidung erging zum Wählerverzeichnis der Wiener Gemeinderatswahl; dass dasselbe
  für die Eintragung in die Wählerevidenz nach § 2 WEviG gilt, ist eine **Anwendung** (der Rechtssatz nennt
  auch § 1 und § 2 WählerevidenzG 2018 unter den Normen), nicht sein Wortlaut. Der Leitsatz der Entscheidung
  (`ECLI:AT:VFGH:2020:WIV90.2020`) nennt: »Möglichkeit der rechtmäßigen Eintragung in das Wählerverzeichnis für Personen mit Hauptwohnsitz in Wien trotz melderechtlicher Auskunftssperre«.
  `auskunftssperre_unerheblich` zeigt, dass das Modell die Eintragung
  nicht an die Sperre knüpft; der Satz folgt schon aus der Aufzählung des § 2 Abs 1 und ist deshalb ein
  **Gesetzessatz, den die Entscheidung bestätigt**, kein Rechtsprechungssatz im Sinn von `AGENTS.md`. Dieses Paket
  enthält keinen Satz, der über den Wortlaut hinausgeht.

## Befunde

* **Die Eintragungsvoraussetzungen sind kumulativ (`eintragbar_iff`).** Fehlt eine, wird nicht eingetragen.
* **Die melderechtliche Auskunftssperre ändert an der Eintragung im Inland nichts
  (`auskunftssperre_unerheblich`)**: Gesetzessatz aus § 2 Abs 1, bestätigt durch VfGH WIV90/2020 (Anwendung, siehe
  oben). **Aber:** Wer eingetragen ist, kann von jedermann eingesehen werden (§ 5 Abs 1 WEviG: Angaben nach § 1 Abs 3,
  also Name, Geburtsdatum und bei Hauptwohnsitz im Inland die Adresse; Suchanfragen sind unzulässig); eine Ausnahme
  für Personen mit Auskunftssperre nennt § 5 Abs 1 nicht. Das Modell bildet die Einsichtnahme nicht ab.
* **Ausland: eine Eintragung nur auf Antrag (`ohne_antrag_keine_eintragung`).**
* **Zwei Wendungen, eine Grenze (`alterAusland_iff`, `inland_gleich_ausland`).** Im Inland muss das 14. Lebensjahr
  vor dem 1. Jänner des Eintragungsjahres vollendet sein (§ 2 Abs 1), im Ausland das 15. Lebensjahr im
  Eintragungsjahr vollendet werden oder schon vollendet sein (§ 3 Abs 1). Mit derselben Lesart der Vollendung
  (unten) erfassen beide dieselben Personen: im Jahr `J` alle, die spätestens am 1. Jänner des Jahres `J - 14`
  geboren sind (`neujahr_geboren`).
* **Reihenfolge der Zuordnung (`eu_evidenz_geht_vor`, `abs2_nur_ohne_abs1`, `geburtsort_vor_ehegatte`):**
  Die Gemeinde der Europa-Wählerevidenz geht dem letzten Hauptwohnsitz vor, dieser dem Elternteil; erst wenn
  keine davon besteht, zählen die Lebensbeziehungen des Abs 2 in der Reihenfolge des Gesetzes. Fehlt jede
  Anknüpfung, liefert das Modell keinen Ort (`keine_anknuepfung_kein_ort`); das Gesetz nennt dafür keinen Ort,
  rechnet aber mit Anträgen, die nicht zur Eintragung führen (§ 3 Abs 6 Satz 3: der Antragsteller ist zu
  verständigen). Die Reihenfolge der sieben Lebensbeziehungen ist für jedes benachbarte Paar geprüft
  (`reihenfolge_benachbart`).
* **Zehn Jahre (`erklaerungsfrist_zehn_jahre`, `streichung_nach_fristablauf`):** Die Frist für die Erklärung
  endet mit dem Ablauf des Tages, der dem Tag der Eintragung nach zehn Jahren entspricht
  (§ 32 Abs 2 AVG, nach § 13 Abs 1 WEviG), und rückt nach § 33 Abs 2 AVG über Wochenenden und Feiertage. Die
  Information drei Monate vor der Streichung ist ein Datumsvergleich (`erklaerungsfrist_beispiel`): am letzten
  rechtzeitigen Tag eine Monatsfrist von drei Monaten, einen Tag später nicht mehr.

## Lesarten und Annahmen

* **„Vor dem 1. Jänner … vollendet“ (§ 2 Abs 1):** Das Modell folgt der Konvention des Repositories
  (`Grundlagen/Lebensalter.lean`, VwGH 95/08/0240: ein Lebensjahr ist mit Ablauf des dem Geburtstag
  vorangehenden Tages vollendet); wer am 1. Jänner Geburtstag hat, hat das Lebensjahr also schon vor dem
  1. Jänner vollendet (`vierzehnVorJahresbeginn`). Nach der engsten Lesart des Wortlauts („vor“ dem 1. Jänner)
  würde der Geburtstag am 1. Jänner selbst nicht genügen; das ändert genau die Fälle von `neujahr_geboren`, in Inland und Ausland
  gleichermaßen. Beide Lesarten stehen als Funktionen nebeneinander (`vierzehnVorJahresbeginn` weit,
  `vierzehnVorJahresbeginnEng` und `alterAuslandEng` eng) und gehen nur für die am 1. Jänner des Jahres `J - 14`
  Geborenen verschieden aus (`neujahr_lesarten`); das Ergebnis für diesen einen Tag ist also von der Lesart
  abhängig und im Modell nicht entschieden. Eine Entscheidung dazu wurde im RIS nicht gefunden (Abfrage oben).
* **Unterschied zu `VoBG/Eintragung.lean`:** Dort (Annahme 2) gilt vereinfacht: Geburtsjahr höchstens Jahr minus 15; das ist die enge
  Lesart (`vierzehnVorJahresbeginnEng`). Für eine am 1. Jänner des Jahres `J - 14` geborene Person geht das Altersmerkmal
  dort anders aus als hier. Auf die Stimmberechtigung beim Volksbegehren wirkt das nach dem Modell nicht,
  solange der letzte Tag des Eintragungszeitraums vor dem 1. Jänner des Jahres `J + 2` liegt: Das Wahlrecht zum
  Nationalrat verlangt dort 16 Jahre am letzten Tag, die am 1. Jänner `J - 14` Geborene ist aber erst an diesem
  1. Jänner `J + 2` 16. Für die Wählerevidenz selbst bleibt der Unterschied.
* **„Im Jahr der Eintragung vollenden oder vor dem 1. Jänner … vollendet“ (§ 3 Abs 1)** wird in derselben Lesart zu
  der Bedingung, dass das 15. Lebensjahr spätestens mit Ablauf des 31. Dezember des Eintragungsjahres vollendet ist
  (`alterAusland`).
* Zwei Einträge derselben Art im Antrag (etwa nächste Verwandte in zwei Gemeinden): das Modell nimmt den ersten
  Eintrag des Antrags; das Gesetz sagt dazu nichts.
* „Drei Monate vor“ (§ 3 Abs 3 Satz 2) wird mit der Monatsfrist des § 32 Abs 2 AVG vorwärts gerechnet; am
  Monatsende gilt dann die Klemmregel (`information_monatsende`): Information am 31. August gilt für eine
  Streichung am 30. November als rechtzeitig, obwohl der Tag drei Monate vor dem 30. November der 30. August
  ist.
* Ob ein Ausschluss vom Wahlrecht vorliegt (§ 22 NRWO), ist eine Entscheidung des Gerichts und hier eine
  Tatsache der Eingabe (wie in `NRWO/Wahlrecht.lean`).
* „Eintragung“ ist ein Kalendertag; das Jahr dieses Tages ist das „Jahr der Eintragung“.

## Nicht modelliert

* Das Zentrale Wählerregister und die Datenverarbeitung (§ 1 Abs 3, § 4), die Einsichtnahme (§ 5).
* Verlegung zwischen Gemeinden (§ 2 Abs 2), Festnahme und Anhaltung (§ 2 Abs 1 Satz 2) und die Führung im Ausland
  (§ 2 Abs 3 Satz 1): `WEviG/Verlegung.lean`. Offen bleiben dort der Beginn der Zehnjahresfrist und die Beibehaltung
  der Eintragung bei Anhaltung (§ 2 Abs 1 Sätze 2 und 3, Abs 2 letzte Sätze).
* Die Wiederholung: „spätestens alle zehn Jahre“ ist ein wiederkehrender Takt; modelliert ist nur die erste Frist
  ab der Eintragung, nicht, ob die nächste ab der Erklärung läuft.
* Der Antrag, der nicht zu einer Eintragung führt, und die Verständigung des Antragstellers (§ 3 Abs 6 Satz 3).
* Die Anschrift im Ausland und die amtswegige Zusendung der Wahlkarte (§ 3 Abs 4 und 5).
* Die Verständigung per E-Mail (§ 3 Abs 3 Satz 3).
* § 3 Abs 6 Sätze 1, 2 und 4: an welche Gemeinde die Anbringen nach Abs 1 und 3 zu richten sind, das
  Internetangebot der Gemeinden und die Antragstellung im Weg des ZeWaeR mit qualifizierter elektronischer Signatur.
* § 2 Abs 5: Jede Person darf nur einmal in den Wählerevidenzen eingetragen sein, und gestrichene Datensätze
  bleiben zehn Jahre im ZeWaeR; ebenso die automationsunterstützte Ermittlung von Mehrfacheintragungen (§ 4 Abs 5).
  Das Modell prüft jede Eintragung für sich. Die Sätze `inland_gleich_ausland` und `neujahr_geboren` vergleichen
  nur das **Altersmerkmal** von § 2 Abs 1 und § 3 Abs 1 für dasselbe Geburtsdatum; sie sagen nicht, dass
  dieselbe Person in beiden Evidenzen steht (Hauptwohnsitz im Inland und im Ausland schließen einander aus, und
  Abs 5 verbietet die Doppeleintragung).
* § 2 Abs 6: Änderungen der Wählerevidenz nur im Berichtigungs- und Beschwerdeverfahren (§§ 6 bis 10), außer
  Abs 2, § 3 Abs 3 und § 11 Abs 1 und der Behebung von Formgebrechen (siehe `WEviG/Berichtigung.lean` für das Verfahren).
* § 2 Abs 7 und 8: die Verarbeitung der Daten der Melderegister zur Sicherstellung der Richtigkeit und
  Vollständigkeit und die Verknüpfung mit dem zentralen Melderegister für die Zustellung von Wahlkarten oder Stimmkarten.
* Wann eine Lebensbeziehung glaubhaft gemacht ist (Beweiswürdigung): das Modell nimmt die Angaben des Antrags
  als gegeben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 13 WEviG 2018, VfGH WIV90/2020 | `eintragbar_iff`, `auskunftssperre_unerheblich`, `alterAusland_iff`, `inland_gleich_ausland`, `eu_evidenz_geht_vor`, `abs2_nur_ohne_abs1`, `erklaerungsfrist_zehn_jahre`

namespace AustrianLawLean.WEviG.Eintragung

open Grundlagen Grundlagen.Datum

/-! ## Eintragung im Inland (§ 2 Abs 1) -/

/-- Die Tatsachen über eine Person im Inland, auf die § 2 Abs 1 WEviG ankommt. -/
structure Inlandsperson where
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Sie besitzt die österreichische Staatsbürgerschaft (§ 2 Abs 1 Satz 1). -/
  oesterreichischeStaatsbuergerschaft : Bool
  /-- Sie ist vom Wahlrecht zum Nationalrat ausgeschlossen (§ 2 Abs 1 Satz 1; Entscheidung des Gerichts nach
      § 22 NRWO, hier eine Tatsache). -/
  vomWahlrechtAusgeschlossen : Bool
  /-- Sie hat in der Gemeinde ihren Hauptwohnsitz (§ 2 Abs 1 Satz 1). -/
  hauptwohnsitzInGemeinde : Bool
  /-- Für sie besteht eine melderechtliche Auskunftssperre (§ 18 MeldeG). Das Gesetz knüpft die Eintragung
      nicht daran; das Feld gibt es nur, um das zu zeigen (VfGH WIV90/2020). -/
  melderechtlicheAuskunftssperre : Bool
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Satz 1 WEviG: Das 14. Lebensjahr ist „vor dem 1. Jänner des Jahres der Eintragung“ vollendet.
    **Lesart** (Konvention von `Grundlagen/Lebensalter.lean`, VwGH 95/08/0240): das Lebensjahr ist mit Ablauf
    des Tages vor dem Geburtstag vollendet, also am Anfang des Geburtstags
    (`Grundlagen.Datum.vollendetAmAnfang`); `eintragung` ist der Tag der Eintragung. -/
def vierzehnVorJahresbeginn (geb eintragung : Datum) : Bool :=
  vollendetAmAnfang geb ⟨eintragung.jahr, 1, 1⟩ 14

/-- § 2 Abs 1 Satz 1 WEviG: Die Person ist in der Wählerevidenz der Gemeinde zu erfassen (alle vier
    Voraussetzungen). `eintragung` ist der Tag der Eintragung. -/
def eintragbarImInland (p : Inlandsperson) (eintragung : Datum) : Bool :=
  p.oesterreichischeStaatsbuergerschaft && vierzehnVorJahresbeginn p.geburt eintragung &&
    !p.vomWahlrechtAusgeschlossen && p.hauptwohnsitzInGemeinde

/-- § 2 Abs 1 Satz 1 WEviG: Die vier Voraussetzungen gelten gemeinsam. -/
theorem eintragbar_iff (p : Inlandsperson) (d : Datum) :
    eintragbarImInland p d = true ↔
      p.oesterreichischeStaatsbuergerschaft = true ∧ vierzehnVorJahresbeginn p.geburt d = true ∧
        p.vomWahlrechtAusgeschlossen = false ∧ p.hauptwohnsitzInGemeinde = true := by
  simp only [eintragbarImInland, Bool.and_eq_true, Bool.not_eq_true']
  constructor
  · rintro ⟨⟨⟨a, b⟩, c⟩, e⟩
    exact ⟨a, b, c, e⟩
  · rintro ⟨a, b, c, e⟩
    exact ⟨⟨⟨a, b⟩, c⟩, e⟩

/-- **Anwendung von VfGH WIV90/2020** (siehe Dateikopf, `## Rechtsprechung`): Eine melderechtliche
    Auskunftssperre ändert nichts daran, ob die Person im Inland einzutragen ist. -/
theorem auskunftssperre_unerheblich (p : Inlandsperson) (b : Bool) (d : Datum) :
    eintragbarImInland { p with melderechtlicheAuskunftssperre := b } d = eintragbarImInland p d := by
  rfl

/-- Ein Beispiel, das alle Voraussetzungen erfüllt: Österreicherin, geboren am 20. Mai 2010, Hauptwohnsitz in
    der Gemeinde, nicht ausgeschlossen, mit Auskunftssperre. -/
def musterPerson : Inlandsperson where
  geburt := ⟨2010, 5, 20⟩
  oesterreichischeStaatsbuergerschaft := true
  vomWahlrechtAusgeschlossen := false
  hauptwohnsitzInGemeinde := true
  melderechtlicheAuskunftssperre := true

/-- Nicht-Leerheit und beide Seiten jeder Voraussetzung (Eintragung am 2. Februar 2025: das 14. Lebensjahr
    der am 20. Mai 2010 Geborenen ist am 20. Mai 2024 vollendet): ohne Auskunftssperre ebenso eingetragen, ohne
    Staatsbürgerschaft, mit Ausschluss oder ohne Hauptwohnsitz in der Gemeinde nicht. -/
example :
    eintragbarImInland musterPerson ⟨2025, 2, 2⟩ = true ∧
    eintragbarImInland { musterPerson with melderechtlicheAuskunftssperre := false } ⟨2025, 2, 2⟩ = true ∧
    eintragbarImInland { musterPerson with oesterreichischeStaatsbuergerschaft := false } ⟨2025, 2, 2⟩ = false ∧
    eintragbarImInland { musterPerson with vomWahlrechtAusgeschlossen := true } ⟨2025, 2, 2⟩ = false ∧
    eintragbarImInland { musterPerson with hauptwohnsitzInGemeinde := false } ⟨2025, 2, 2⟩ = false := by
  decide

/-- Die Grenze der Jahrgänge im Inland beidseitig (§ 2 Abs 1): Wer am 31. Dezember 2011 geboren ist, hat das
    14. Lebensjahr am 31. Dezember 2025 vollendet, also „vor dem 1. Jänner 2026“, und ist 2026 einzutragen. Wer
    am 2. Jänner 2012 geboren ist, vollendet es erst am 2. Jänner 2026 und wird erst 2027 erfasst. -/
theorem inland_jahrgangsgrenze :
    vierzehnVorJahresbeginn ⟨2011, 12, 31⟩ ⟨2026, 1, 2⟩ = true ∧
    vierzehnVorJahresbeginn ⟨2012, 1, 2⟩ ⟨2026, 1, 2⟩ = false ∧
    vierzehnVorJahresbeginn ⟨2012, 1, 2⟩ ⟨2027, 1, 2⟩ = true := by
  decide

/-! ## Eintragung im Ausland (§ 3 Abs 1) -/

/-- Die Tatsachen über eine Person mit Hauptwohnsitz im Ausland, auf die § 3 Abs 1 WEviG ankommt. -/
structure Auslandsperson where
  /-- Geburtsdatum. -/
  geburt : Datum
  /-- Sie ist Österreicher (§ 3 Abs 1). -/
  oesterreicher : Bool
  /-- Sie hat den Hauptwohnsitz im Ausland (§ 3 Abs 1). -/
  hauptwohnsitzImAusland : Bool
  /-- Sie ist vom Wahlrecht zum Nationalrat ausgeschlossen (§ 3 Abs 1). -/
  vomWahlrechtAusgeschlossen : Bool
  /-- Sie hat den Antrag gestellt (§ 3 Abs 1: „auf Antrag“). -/
  antragGestellt : Bool
  deriving DecidableEq, Repr

/-- § 3 Abs 1 WEviG: Das 15. Lebensjahr wird „im Jahr der Eintragung“ vollendet oder ist „vor dem 1. Jänner des
    Jahres der Eintragung“ vollendet, das heißt: spätestens mit Ablauf des 31. Dezember des Eintragungsjahres
    vollendet. **Lesart:** dieselbe Konvention der Vollendung wie bei `vierzehnVorJahresbeginn` (Vollendung mit
    Ablauf des Tages vor dem Geburtstag, also am Anfang des Geburtstags): Der 15. Geburtstag darf spätestens der
    1. Jänner des Folgejahres sein. -/
def alterAusland (geb eintragung : Datum) : Bool :=
  vollendetAmAnfang geb ⟨eintragung.jahr + 1, 1, 1⟩ 15

/-- § 3 Abs 1 WEviG: Die Person wird auf Antrag in die Wählerevidenz eingetragen (Voraussetzungen des Satzes
    1; welche Gemeinde, regeln Abs 1 und 2: `eintragungsort`). -/
def eintragbarImAusland (p : Auslandsperson) (eintragung : Datum) : Bool :=
  p.oesterreicher && p.hauptwohnsitzImAusland && alterAusland p.geburt eintragung &&
    !p.vomWahlrechtAusgeschlossen && p.antragGestellt

/-- Ohne Antrag wird niemand aus dem Ausland eingetragen (§ 3 Abs 1: „auf Antrag“). -/
theorem ohne_antrag_keine_eintragung (p : Auslandsperson) (d : Datum) (h : p.antragGestellt = false) :
    eintragbarImAusland p d = false := by
  simp [eintragbarImAusland, h]

/-- Das Altersmerkmal des § 2 Abs 1 (Lesart des Modells): Das 14. Lebensjahr ist vor dem 1. Jänner des
    Eintragungsjahres vollendet, genau wenn der Jahrgang höchstens `J - 15` ist oder der Geburtstag auf den
    1. Jänner des Jahres `J - 14` fällt (für ein gültiges Geburtsdatum). -/
theorem vierzehn_iff (geb d : Datum) (hg : geb.gueltig = true) :
    vierzehnVorJahresbeginn geb d = true ↔
      geb.jahr + 15 ≤ d.jahr ∨ (geb.jahr + 14 = d.jahr ∧ geb.monat = 1 ∧ geb.tag = 1) := by
  have h28 := tageImMonat_28_31 (geb.jahr + 14) geb.monat
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg
  have := h28 hg.1.1.1 hg.1.1.2
  simp [vierzehnVorJahresbeginn, vollendetAmAnfang, geburtstag, le]
  by_cases h1 : geb.jahr + 14 < d.jahr <;>
    by_cases h2 : min geb.tag (tageImMonat (geb.jahr + 14) geb.monat) ≤ 1 <;> simp [h1, h2] <;> omega

/-- Dasselbe Altersmerkmal im Ausland (§ 3 Abs 1, Lesart des Modells): Jahrgang höchstens `J - 15` oder Geburt
    am 1. Jänner des Jahres `J - 14`. -/
theorem alterAusland_iff (geb d : Datum) (hg : geb.gueltig = true) :
    alterAusland geb d = true ↔
      geb.jahr + 15 ≤ d.jahr ∨ (geb.jahr + 14 = d.jahr ∧ geb.monat = 1 ∧ geb.tag = 1) := by
  have h28 := tageImMonat_28_31 (geb.jahr + 15) geb.monat
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg
  have := h28 hg.1.1.1 hg.1.1.2
  simp [alterAusland, vollendetAmAnfang, geburtstag, le]
  by_cases h1 : geb.jahr + 15 < d.jahr + 1 <;>
    by_cases h2 : min geb.tag (tageImMonat (geb.jahr + 15) geb.monat) ≤ 1 <;> simp [h1, h2] <;> omega

/-- Befund: Die Wendungen des § 2 Abs 1 (14. Lebensjahr vor dem 1. Jänner) und des § 3 Abs 1 (15. Lebensjahr im
    Eintragungsjahr oder früher) ergeben in der Lesart des Modells für jedes gültige Geburtsdatum dieselbe
    Grenze. -/
theorem inland_gleich_ausland (geb d : Datum) (hg : geb.gueltig = true) :
    vierzehnVorJahresbeginn geb d = alterAusland geb d := by
  have h1 := vierzehn_iff geb d hg
  have h2 := alterAusland_iff geb d hg
  cases h : vierzehnVorJahresbeginn geb d <;> cases h' : alterAusland geb d <;> simp_all <;> omega

/-- Der Randfall am Beispiel (Eintragung im März 2026): Wer am 31. Dezember 2011 oder am 1. Jänner 2012
    geboren ist, wird im Inland und im Ausland 2026 erfasst, wer am 2. Jänner 2012 geboren ist, in keinem von
    beiden, erst 2027. -/
theorem neujahr_geboren :
    vierzehnVorJahresbeginn ⟨2011, 12, 31⟩ ⟨2026, 3, 1⟩ = true ∧ alterAusland ⟨2011, 12, 31⟩ ⟨2026, 3, 1⟩ = true ∧
    vierzehnVorJahresbeginn ⟨2012, 1, 1⟩ ⟨2026, 3, 1⟩ = true ∧ alterAusland ⟨2012, 1, 1⟩ ⟨2026, 3, 1⟩ = true ∧
    vierzehnVorJahresbeginn ⟨2012, 1, 2⟩ ⟨2026, 3, 1⟩ = false ∧ alterAusland ⟨2012, 1, 2⟩ ⟨2026, 3, 1⟩ = false ∧
    vierzehnVorJahresbeginn ⟨2012, 1, 2⟩ ⟨2027, 3, 1⟩ = true ∧ alterAusland ⟨2012, 1, 2⟩ ⟨2027, 3, 1⟩ = true := by
  decide

/-- **Enge Lesart** von „vor dem 1. Jänner des Jahres der Eintragung vollendet“ (§ 2 Abs 1): Der 14. Geburtstag liegt
    spätestens am 31. Dezember des Vorjahres; wer am 1. Jänner Geburtstag hat, genügt nicht. -/
def vierzehnVorJahresbeginnEng (geb eintragung : Datum) : Bool :=
  vollendetAmAnfang geb ⟨eintragung.jahr - 1, 12, 31⟩ 14

/-- Enge Lesart für § 3 Abs 1: Der 15. Geburtstag liegt spätestens am 31. Dezember des Eintragungsjahres. -/
def alterAuslandEng (geb eintragung : Datum) : Bool :=
  vollendetAmAnfang geb ⟨eintragung.jahr, 12, 31⟩ 15

/-- Die beiden Lesarten des Neujahrstags (Eintragung im März 2026): Wer am 1. Jänner 2012 geboren ist, wird in der
    weiten Lesart (Vollendung mit Ablauf des Vortags des Geburtstags) 2026 erfasst, in der engen erst 2027;
    sonst gehen beide gleich aus (31. Dezember 2011 immer, 2. Jänner 2012 erst 2027). -/
theorem neujahr_lesarten :
    vierzehnVorJahresbeginn ⟨2012, 1, 1⟩ ⟨2026, 3, 1⟩ = true ∧ vierzehnVorJahresbeginnEng ⟨2012, 1, 1⟩ ⟨2026, 3, 1⟩ = false ∧
    alterAusland ⟨2012, 1, 1⟩ ⟨2026, 3, 1⟩ = true ∧ alterAuslandEng ⟨2012, 1, 1⟩ ⟨2026, 3, 1⟩ = false ∧
    vierzehnVorJahresbeginnEng ⟨2012, 1, 1⟩ ⟨2027, 3, 1⟩ = true ∧ alterAuslandEng ⟨2012, 1, 1⟩ ⟨2027, 3, 1⟩ = true ∧
    vierzehnVorJahresbeginnEng ⟨2011, 12, 31⟩ ⟨2026, 3, 1⟩ = true ∧ alterAuslandEng ⟨2011, 12, 31⟩ ⟨2026, 3, 1⟩ = true ∧
    vierzehnVorJahresbeginnEng ⟨2012, 1, 2⟩ ⟨2026, 3, 1⟩ = false ∧ alterAuslandEng ⟨2012, 1, 2⟩ ⟨2026, 3, 1⟩ = false := by
  decide

/-- `inland_gleich_ausland` angewandt: Für eine am 1. Jänner 2012 Geborene gehen beide Altersmerkmale im Jahr 2026
    gleich aus. -/
example : vierzehnVorJahresbeginn ⟨2012, 1, 1⟩ ⟨2026, 3, 1⟩ = alterAusland ⟨2012, 1, 1⟩ ⟨2026, 3, 1⟩ :=
  inland_gleich_ausland _ _ (by decide)

/-- Beide Seiten jeder Voraussetzung im Ausland (Eintragung am 15. Juni 2026; Geburtsjahrgang 2011 genügt, am
    2. Jänner 2012 Geborene noch nicht): Antrag, Österreicher, Hauptwohnsitz im Ausland, kein Ausschluss. -/
example :
    let p : Auslandsperson :=
      { geburt := ⟨2011, 7, 4⟩, oesterreicher := true, hauptwohnsitzImAusland := true,
        vomWahlrechtAusgeschlossen := false, antragGestellt := true }
    eintragbarImAusland p ⟨2026, 6, 15⟩ = true ∧
    eintragbarImAusland { p with geburt := ⟨2012, 1, 2⟩ } ⟨2026, 6, 15⟩ = false ∧
    eintragbarImAusland { p with antragGestellt := false } ⟨2026, 6, 15⟩ = false ∧
    eintragbarImAusland { p with oesterreicher := false } ⟨2026, 6, 15⟩ = false ∧
    eintragbarImAusland { p with hauptwohnsitzImAusland := false } ⟨2026, 6, 15⟩ = false ∧
    eintragbarImAusland { p with vomWahlrechtAusgeschlossen := true } ⟨2026, 6, 15⟩ = false := by
  decide

/-! ## Ort der Eintragung (§ 3 Abs 1 und 2) -/

/-- Die Lebensbeziehungen des § 3 Abs 2 WEviG Z 1 bis 7 zum Inland. -/
inductive Lebensbeziehung where
  /-- Z 1: Ort der Geburt. -/
  | geburtsort
  /-- Z 2: Hauptwohnsitz des Ehegatten. -/
  | ehegatte
  /-- Z 3: Hauptwohnsitz nächster Verwandter. -/
  | verwandte
  /-- Z 4: Sitz des Dienstgebers. -/
  | dienstgeber
  /-- Z 5: Eigentums- oder Bestandsrechte an Grundstücken oder Wohnungen. -/
  | liegenschaft
  /-- Z 6: Vermögenswerte. -/
  | vermoegen
  /-- Z 7: sonstige Lebensbeziehungen. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 3 Abs 2 WEviG: Die Lebensbeziehungen in der Reihenfolge, in der sie heranzuziehen sind (Z 1 bis 7). -/
def Lebensbeziehung.reihenfolge : List Lebensbeziehung :=
  [.geburtsort, .ehegatte, .verwandte, .dienstgeber, .liegenschaft, .vermoegen, .sonstige]

/-- Die Anknüpfungen eines Antrags nach § 3 Abs 1 und 2 WEviG. Eine Gemeinde ist eine Nummer. -/
structure Anknuepfungen where
  /-- Die Gemeinde, in der die Person in die Europa-Wählerevidenz eingetragen ist (Abs 1 erste Stufe). -/
  euWaehlerevidenz : Option Nat
  /-- Die Gemeinde des letzten Hauptwohnsitzes im Inland (Abs 1 zweite Stufe). -/
  letzterHauptwohnsitz : Option Nat
  /-- Eine Gemeinde, in der zumindest ein Elternteil den Hauptwohnsitz im Inland hat oder zuletzt hatte
      (Abs 1 dritte Stufe). -/
  elternteil : Option Nat
  /-- Die im Antrag glaubhaft gemachten Lebensbeziehungen mit der Gemeinde, auf die sie weisen (Abs 2). -/
  beziehungen : List (Lebensbeziehung × Nat)
  deriving Repr

/-- Woraus sich der Ort der Eintragung ergibt. -/
inductive Grund where
  /-- Abs 1: Eintragung in die Europa-Wählerevidenz. -/
  | euWaehlerevidenz
  /-- Abs 1: letzter Hauptwohnsitz im Inland. -/
  | letzterHauptwohnsitz
  /-- Abs 1: Hauptwohnsitz eines Elternteils. -/
  | elternteil
  /-- Abs 2: eine Lebensbeziehung. -/
  | beziehung (b : Lebensbeziehung)
  deriving DecidableEq, Repr

/-- § 3 Abs 1 und 2 WEviG: Der Ort der Eintragung und sein Grund. `none` heißt: aus den Anknüpfungen ergibt sich
    kein Ort; das Gesetz nennt dann keinen Ort (das Modell erfindet nichts); nach § 3 Abs 6 Satz 3 ist der
    Antragsteller zu verständigen, wenn der Antrag nicht zu einer Eintragung geführt hat. `eintragbarImAusland`
    prüft nur die persönlichen Voraussetzungen; eingetragen wird, wenn zusätzlich ein Ort bestimmbar ist. Die Stufen des Abs 1
    gehen vor; Abs 2 greift nur, wenn „eine solche Zuordnung nicht vorgenommen werden“ kann. -/
def eintragungsort (a : Anknuepfungen) : Option (Nat × Grund) :=
  match a.euWaehlerevidenz with
  | some g => some (g, .euWaehlerevidenz)
  | none =>
    match a.letzterHauptwohnsitz with
    | some g => some (g, .letzterHauptwohnsitz)
    | none =>
      match a.elternteil with
      | some g => some (g, .elternteil)
      | none =>
        Lebensbeziehung.reihenfolge.findSome? fun b =>
          (a.beziehungen.lookup b).map fun g => (g, Grund.beziehung b)

/-- Die Gemeinde der Europa-Wählerevidenz geht jeder anderen Anknüpfung vor (§ 3 Abs 1). -/
theorem eu_evidenz_geht_vor (g : Nat) (a : Anknuepfungen) (h : a.euWaehlerevidenz = some g) :
    eintragungsort a = some (g, .euWaehlerevidenz) := by
  simp [eintragungsort, h]

/-- Der letzte Hauptwohnsitz geht dem Elternteil und den Lebensbeziehungen vor, wenn es keine
    Europa-Wählerevidenz gibt (§ 3 Abs 1). -/
theorem letzter_hauptwohnsitz_geht_vor (g : Nat) (a : Anknuepfungen) (h1 : a.euWaehlerevidenz = none)
    (h2 : a.letzterHauptwohnsitz = some g) :
    eintragungsort a = some (g, .letzterHauptwohnsitz) := by
  simp [eintragungsort, h1, h2]

/-- Abs 2 greift nur, wenn keine der drei Stufen des Abs 1 eine Gemeinde liefert: Kommt der Ort aus einer
    Lebensbeziehung, sind die drei Stufen leer. -/
theorem abs2_nur_ohne_abs1 (a : Anknuepfungen) (g : Nat) (b : Lebensbeziehung)
    (h : eintragungsort a = some (g, .beziehung b)) :
    a.euWaehlerevidenz = none ∧ a.letzterHauptwohnsitz = none ∧ a.elternteil = none := by
  unfold eintragungsort at h
  cases h1 : a.euWaehlerevidenz <;> cases h2 : a.letzterHauptwohnsitz <;> cases h3 : a.elternteil <;>
    simp_all

/-- Fehlt jede Anknüpfung, ergibt sich kein Ort (das Gesetz nennt dafür keinen Ort, § 3 Abs 6 Satz 3). -/
theorem keine_anknuepfung_kein_ort :
    eintragungsort ⟨none, none, none, []⟩ = none := by
  decide

/-- Beispiel für Abs 2 (Nicht-Leerheit): Weder Europa-Wählerevidenz noch Inlandswohnsitz noch Elternteil; im
    Antrag sind der Sitz des Dienstgebers (Gemeinde 7) und Vermögen (Gemeinde 3) glaubhaft gemacht, der
    Ehegatte wohnt in Gemeinde 5. Die Reihenfolge des Gesetzes entscheidet, nicht die Reihenfolge im Antrag:
    Ehegatte (Z 2) vor Dienstgeber (Z 4) vor Vermögen (Z 6). -/
example :
    eintragungsort ⟨none, none, none, [(.vermoegen, 3), (.dienstgeber, 7), (.ehegatte, 5)]⟩ =
      some (5, .beziehung .ehegatte) := by
  decide

/-- Der Ort der Geburt (Z 1) geht dem Hauptwohnsitz des Ehegatten (Z 2) vor, in jeder Reihenfolge im
    Antrag. -/
theorem geburtsort_vor_ehegatte (g h : Nat) :
    eintragungsort ⟨none, none, none, [(.ehegatte, h), (.geburtsort, g)]⟩ = some (g, .beziehung .geburtsort) ∧
    eintragungsort ⟨none, none, none, [(.geburtsort, g), (.ehegatte, h)]⟩ = some (g, .beziehung .geburtsort) := by
  have hne : (Lebensbeziehung.geburtsort == Lebensbeziehung.ehegatte) = false := by decide
  simp [eintragungsort, Lebensbeziehung.reihenfolge, List.lookup, hne]

/-- Die Reihenfolge des § 3 Abs 2 für die benachbarten Paare Z 2/Z 3 bis Z 6/Z 7 und Z 7 allein (Z 1/Z 2 steht in `geburtsort_vor_ehegatte`): Liegen die frühere und die spätere
    Lebensbeziehung beide vor, gilt die frühere, in jeder Reihenfolge im Antrag. -/
theorem reihenfolge_benachbart :
    eintragungsort ⟨none, none, none, [(.ehegatte, 2), (.verwandte, 3)]⟩ = some (2, .beziehung .ehegatte) ∧
    eintragungsort ⟨none, none, none, [(.verwandte, 3), (.ehegatte, 2)]⟩ = some (2, .beziehung .ehegatte) ∧
    eintragungsort ⟨none, none, none, [(.dienstgeber, 4), (.verwandte, 3)]⟩ = some (3, .beziehung .verwandte) ∧
    eintragungsort ⟨none, none, none, [(.verwandte, 3), (.dienstgeber, 4)]⟩ = some (3, .beziehung .verwandte) ∧
    eintragungsort ⟨none, none, none, [(.liegenschaft, 5), (.dienstgeber, 4)]⟩ = some (4, .beziehung .dienstgeber) ∧
    eintragungsort ⟨none, none, none, [(.dienstgeber, 4), (.liegenschaft, 5)]⟩ = some (4, .beziehung .dienstgeber) ∧
    eintragungsort ⟨none, none, none, [(.vermoegen, 6), (.liegenschaft, 5)]⟩ = some (5, .beziehung .liegenschaft) ∧
    eintragungsort ⟨none, none, none, [(.liegenschaft, 5), (.vermoegen, 6)]⟩ = some (5, .beziehung .liegenschaft) ∧
    eintragungsort ⟨none, none, none, [(.sonstige, 7), (.vermoegen, 6)]⟩ = some (6, .beziehung .vermoegen) ∧
    eintragungsort ⟨none, none, none, [(.vermoegen, 6), (.sonstige, 7)]⟩ = some (6, .beziehung .vermoegen) ∧
    eintragungsort ⟨none, none, none, [(.sonstige, 7)]⟩ = some (7, .beziehung .sonstige) := by
  decide

/-- Beispiele für Abs 1: Europa-Wählerevidenz (Gemeinde 1), sonst letzter Hauptwohnsitz (Gemeinde 2), sonst
    Elternteil (Gemeinde 3). -/
example :
    eintragungsort ⟨some 1, some 2, some 3, []⟩ = some (1, .euWaehlerevidenz) ∧
    eintragungsort ⟨none, some 2, some 3, []⟩ = some (2, .letzterHauptwohnsitz) ∧
    eintragungsort ⟨none, none, some 3, [(.geburtsort, 9)]⟩ = some (3, .elternteil) := by
  decide

/-! ## Zehn Jahre und die Information drei Monate vorher (§ 3 Abs 3) -/

/-- § 3 Abs 3 Satz 1 WEviG, § 13 Abs 1 WEviG, § 32 Abs 2 und § 33 Abs 2 AVG: Letzter Tag der Frist von zehn
    Jahren („spätestens alle zehn Jahre“), gerechnet vom Tag der Eintragung oder Wiedereintragung; fällt er auf
    einen freien Tag, der nächste Tag, der keiner ist. Der Kalender `k` ist ein Parameter. -/
def erklaerungsfristEnde (k : AVG.Fristen.Kalender) (eintragung : Datum) : AVG.Fristen.Tag :=
  AVG.Fristen.fristEndeMonate k eintragung 120

/-- § 3 Abs 3 Satz 1 WEviG: Frühestens am Tag nach dem Ablauf der Frist wird von Amts wegen gestrichen
    („nach Ablauf dieser Frist“; Lesart: der Tag danach), wenn die Erklärung ausgeblieben ist. -/
def fruehesteStreichung (k : AVG.Fristen.Kalender) (eintragung : Datum) : AVG.Fristen.Tag :=
  erklaerungsfristEnde k eintragung + 1

/-- § 3 Abs 3 Satz 2 WEviG: Wurde die Person am Tag `info` informiert, liegt die Information „spätestens drei
    Monate vor“ der Streichung am Tag `streichung`, wenn `info` plus drei Monate (§ 32 Abs 2 AVG) nicht nach
    der Streichung liegt. **Lesart:** „drei Monate vor“ wird mit der Monatsfrist des § 32 Abs 2 AVG gerechnet;
    der Wortlaut sagt es nicht. -/
def informationRechtzeitig (info streichung : Datum) : Bool :=
  le (plusMonate info 3) streichung

/-- Die Frist von zehn Jahren endet ohne Verschiebung am Tag, der dem Tag der Eintragung nach zehn Jahren
    entspricht (`plusJahre`), wenn dieser Tag kein freier Tag ist. -/
theorem erklaerungsfrist_zehn_jahre (k : AVG.Fristen.Kalender) (e : Datum)
    (h : AVG.Fristen.frei k (plusJahre e 10).toTag = false) :
    erklaerungsfristEnde k e = (plusJahre e 10).toTag := by
  exact AVG.Fristen.werktag_bleibt k 13 _ h

/-- Die Streichung kommt nie vor dem Ablauf der zehn Jahre. -/
theorem streichung_nach_fristablauf (k : AVG.Fristen.Kalender) (e : Datum) :
    erklaerungsfristEnde k e < fruehesteStreichung k e := by
  simp [fruehesteStreichung]

/-- Ein Beispiel (Wochenendkalender ohne Feiertage): Eingetragen am Montag, 16. März 2026; zehn Jahre später ist
    der 16. März 2036 ein Sonntag, die Frist endet am Montag, 17. März 2036, und gestrichen wird frühestens am
    18. März 2036. Die Information musste dann spätestens am 18. Dezember 2035 erfolgen: am 18. Dezember 2035
    plus drei Monate ist der 18. März 2036, einen Tag später (19. Dezember 2035) ist es der 19. März 2036. -/
theorem erklaerungsfrist_beispiel :
    erklaerungsfristEnde ⟨[], []⟩ ⟨2026, 3, 16⟩ = (⟨2036, 3, 17⟩ : Datum).toTag ∧
    fruehesteStreichung ⟨[], []⟩ ⟨2026, 3, 16⟩ = (⟨2036, 3, 18⟩ : Datum).toTag ∧
    informationRechtzeitig ⟨2035, 12, 18⟩ ⟨2036, 3, 18⟩ = true ∧
    informationRechtzeitig ⟨2035, 12, 19⟩ ⟨2036, 3, 18⟩ = false := by
  decide

/-- `erklaerungsfrist_zehn_jahre` angewandt (Wochenendkalender): Eingetragen am Dienstag, 17. März 2026; der
    17. März 2036 ist ein Montag, die Frist endet ohne Verschiebung an diesem Tag. -/
example : erklaerungsfristEnde ⟨[], []⟩ ⟨2026, 3, 17⟩ = (plusJahre ⟨2026, 3, 17⟩ 10).toTag :=
  erklaerungsfrist_zehn_jahre _ _ (by decide)

/-- Am Monatsende gilt die Klemmregel (Lesart): Information am 31. August 2035 plus drei Monate ist der
    30. November 2035, also rechtzeitig für eine Streichung am 30. November 2035, obwohl der Tag drei Monate davor
    der 30. August ist; am 1. September ist es zu spät. -/
theorem information_monatsende :
    informationRechtzeitig ⟨2035, 8, 31⟩ ⟨2035, 11, 30⟩ = true ∧
    informationRechtzeitig ⟨2035, 9, 1⟩ ⟨2035, 11, 30⟩ = false := by
  decide

end AustrianLawLean.WEviG.Eintragung
