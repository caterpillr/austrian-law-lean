import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Universitätsreife, Studienberechtigungsprüfung, Eignung und Einsicht in Aufnahmeverfahren (§§ 64 bis 65b UG)

Fassung: RIS, Universitätsgesetz 2002 (Gesetzesnummer `20002128`), geltende Fassung am 31. Dezember 2026.
§ 64 (`NOR40261565`), § 64a (`NOR40196461`), § 65 (`NOR40261566`), § 65a (`NOR40261567`), § 65b (`NOR40232356`).

Fassung: RIS, Universitätsberechtigungsverordnung 1998 (Gesetzesnummer `10010067`), § 2 (`NOR40215543`), § 4 (`NOR40251427`),
§ 6 (`NOR40208150`).

Zitate:
* **§ 64 Abs 1 Z 3 UG:** „eine Urkunde über den Abschluss eines mindestens dreijährigen Studiums (auf Vollzeitbasis
  oder 180 ECTS-Anrechnungspunkte) an einer anerkannten inländischen oder ausländischen postsekundären
  Bildungseinrichtung,“
* **§ 64 Abs 2 Satz 2 UG:** „Anhaltspunkte für das Fehlen eines wesentlichen Unterschiedes liegen insbesondere vor,
  wenn“
* **§ 64a Abs 3 UG (Auszug):** „das 20. Lebensjahr vollendet haben und eine eindeutig über die Erfüllung der
  allgemeinen Schulpflicht hinausgehende erfolgreiche berufliche oder außerberufliche Vorbildung für das
  angestrebte Studium nachweisen.“
* **§ 65b Abs 1 Satz 1 UG:** „Der Studienwerberin oder dem Studienwerber ist Einsicht in die Beurteilungsunterlagen
  und in die Auswertungsprotokolle von Aufnahmeverfahren zu gewähren, wenn sie oder er dies innerhalb von drei
  Monaten ab Bekanntgabe des Ergebnisses verlangt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

§ 64, § 65 und § 65a stehen in dieser Fassung seit 1. Mai 2024, § 64a seit 1. Oktober 2017, § 65b seit
28. Mai 2021. § 64 Abs 3 und 4 in der Fassung BGBl. I Nr. 93/2021 gelten nach § 143 Abs 79 für Studierende, die
ab dem Studienjahr 2022/23 zum Master- oder Doktoratsstudium zugelassen werden; für frühere ist offen.

## Spannungen

### Frist für die Einsicht (§ 65b Abs 1)

**Art:** Ergänzung.
**Wortlaut:** „innerhalb von drei Monaten ab Bekanntgabe des Ergebnisses verlangt“.
**Rechtsprechung:** Hier keine gelesen.
**Modell:** Fällt das Ende auf Samstag, Sonntag oder Feiertag, rechnet das Modell beide Lesarten und lässt die
Tage dazwischen offen.

### Studienberechtigungsprüfung unter 20 (§ 64a Abs 3)

**Art:** Ergänzung.
**Wortlaut:** „Zur Studienberechtigungsprüfung sind Personen zuzulassen, die … das 20. Lebensjahr vollendet haben“.
**Rechtsprechung:** Hier keine gelesen.
**Modell:** Abs 3 ist die einzige Bestimmung, die zur Zulassung berechtigt, und eine Zulassung braucht eine
gesetzliche Grundlage (Art 18 Abs 1 B-VG). Wer 19 ist, ist darum nicht zuzulassen (`nein`).

## Annahmen

* Die besonderen Zusatzprüfungen stehen in der Universitätsberechtigungsverordnung 1998 (§§ 2 und 4 UBVO; §§ 3 und
  5 sind aufgehoben, § 10 Abs 2 und 10). § 2 verlangt sie vor der Zulassung, § 4 vor dem Abschluss der ersten
  Diplom- oder der Bachelorprüfung (Nachweis vor der letzten Teilprüfung, § 6 Abs 3; das Curriculum kann ihn für
  ein Modul früher verlangen, § 6 Abs 4). Welche Gruppe für das gewählte Studium und den Schultyp gilt, ist
  Eingabe; bei mehreren Studienrichtungen je Richtung (§ 9).
* Vollendete Lebensjahre sind Eingabe.

## Nicht modelliert

* @nicht-modelliert 20002128/p64/abs1/satz1: Einleitung der Urkundenliste, gerechnet in den Ziffern.
* @nicht-modelliert 20002128/p64/abs3/satz3: Festlegung des Rektorats, welche Ergänzungsprüfungen Voraussetzung sind.
* @nicht-modelliert 20002128/p64/abs4/satz3: Festlegung des Rektorats, welche Ergänzungsprüfungen Voraussetzung sind.
* @nicht-modelliert 20002128/p64/abs5/satz2: Ermächtigung des Rektorats zu näheren Regelungen.
* @nicht-modelliert 20002128/p64a/abs2/satz1: Verweis auf die Verordnung des Rektorats, die Gruppen folgen.
* @nicht-modelliert 20002128/p64a/abs4: Inhalt des Ansuchens; nur die Staatsangehörigkeit wirkt, gerechnet bei Abs 3.
* @nicht-modelliert 20002128/p64a/abs6: Anforderung an die schriftliche Arbeit.
* @nicht-modelliert 20002128/p64a/abs7: Orientierung am Lehrstoff, Festlegung durch Verordnung.
* @nicht-modelliert 20002128/p64a/abs8: Festlegung der Anforderungen des Wahlfachs durch das Rektorat.
* @nicht-modelliert 20002128/p64a/abs9/satz3: Ort der Ablegung, gerechnet ist die Höchstzahl der Anerkennungen.
* @nicht-modelliert 20002128/p64a/abs11: Bestellung der Prüferinnen.
* @nicht-modelliert 20002128/p64a/abs13/satz3: Sinngemäße Anwendung von § 59 Abs 1 Z 12 und §§ 73, 79; Z 12 steht in `UG/Studierende.lean`.
* @nicht-modelliert 20002128/p64a/abs14/satz1: Ausstellung der Zeugnisse.
* @nicht-modelliert 20002128/p64a/abs14/satz2: Ausstellung des Studienberechtigungszeugnisses.
* @nicht-modelliert 20002128/p64a/abs16: Verordnungsermächtigung.
* @nicht-modelliert 20002128/p65a/abs1: Ziele des Aufnahmeverfahrens für Lehramtsstudien.
* @nicht-modelliert 20002128/p65a/abs2: Grundsätze und Informationsfristen der Universität.
* @nicht-modelliert 20002128/p65a/abs3/satz2: Ausgleichsmaßnahmen bei Bedarf.
* @nicht-modelliert 20002128/p65a/abs4: „können“, Vorkehrungen ohne Änderung der Anforderungen.
* @nicht-modelliert 20002128/p65a/abs5: Verordnung des Rektorats.
* @nicht-modelliert 20002128/p65b/abs1/satz2: Umfang der Unterlagen, die gestellten Fragen zählen dazu.
* @nicht-modelliert 20002128/p65b/abs1/satz3: Gelegenheit zur Rückmeldung.
* @nicht-modelliert 20002128/p65b/abs2: Aufnahmeverfahren sind ohne Bedingung unbeschränkt wiederholbar.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 64, 64a, 65, 65a, 65b UG: Universitätsreife, Studienberechtigungsprüfung, besondere Reife, Einsicht in Aufnahmeverfahren | `drei_jahre_studium_reichen`, `studienberechtigung_bedingungen`, `zusatzpruefung_nach_zeitpunkt`, `zusammensetzung_fuenf`, `einsicht_drei_monate`

namespace AustrianLawLean.UG.Universitaetsreife

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

/-! ## Allgemeine Universitätsreife (§ 64) -/

/-- Die Urkunden des § 64 Abs 1. -/
inductive Urkunde where
  /-- Z 1: österreichische Reife-, Diplom- oder Berufsreifeprüfung oder gleichwertiges Zeugnis. -/
  | reifezeugnis
  /-- Z 2: Studienberechtigung für eine Studienrichtungsgruppe; `passt`: für die Gruppe des gewählten Studiums. -/
  | studienberechtigung (passt : Bool)
  /-- Z 3: Abschluss eines Studiums; Dauer in Jahren (Vollzeit) oder ECTS, an anerkannter Einrichtung. -/
  | postsekundaerAbschluss (jahre ects : Nat) (anerkannteEinrichtung : Bool)
  /-- Z 4: positiv beurteilte Zulassungsprüfung in den künstlerischen Studien. -/
  | zulassungspruefung (kuenstlerischesStudium : Bool)
  /-- Z 5: IB Diploma. -/
  | ibDiploma
  /-- Z 6: Europäisches Abiturzeugnis. -/
  | europaeischesAbitur
  deriving DecidableEq, Repr

/-- Für welche Studien die Reife gebraucht wird: § 64 Abs 3 bis 6 regeln Master, Doktorat und kombinierte Studien
    eigens. -/
inductive Ebene where
  | bachelorOderDiplom
  | masterOderDoktorat
  deriving DecidableEq, Repr

/-- § 64 Abs 1: Weist die Urkunde die allgemeine Universitätsreife für ein Bachelor- oder Diplomstudium nach? Sonst
    sagt Abs 1 nichts (Abs 2 kann helfen). Für Master- und Doktoratsstudien offen: dafür gilt `reifeWeiterfuehrend`.
    * @key 20002128/p64/abs1/z1
    * @key 20002128/p64/abs1/z2
    * @key 20002128/p64/abs1/z3
    * @key 20002128/p64/abs1/z4
    * @key 20002128/p64/abs1/z5
    * @key 20002128/p64/abs1/z6 -/
def reifeDurchUrkunde (e : Ebene) (u : Urkunde) : Wertung :=
  match e with
  | .masterOderDoktorat => .offen
  | .bachelorOderDiplom =>
      match u with
      | .reifezeugnis | .ibDiploma | .europaeischesAbitur => .ja
      | .studienberechtigung passt => if passt then .ja else .offen
      | .postsekundaerAbschluss jahre ects anerkannt =>
          if anerkannt && (decide (3 ≤ jahre) || decide (180 ≤ ects)) then .ja else .offen
      | .zulassungspruefung kunst => if kunst then .ja else .offen

/-- § 64 Abs 1 und Abs 2 Satz 1: Ist die allgemeine Universitätsreife für ein Bachelor- oder Diplomstudium
    nachgewiesen? Durch eine Urkunde des Abs 1 oder durch eine ausländische Qualifikation ohne wesentlichen
    Unterschied zum österreichischen Reifezeugnis (Wertung). Für Master und Doktorat offen.
    * @key 20002128/p64/abs2/satz1 -/
def reifeNachgewiesen (e : Ebene) (urkunde : Urkunde) (auslandOhneWesentlichenUnterschied : Wertung) : Wertung :=
  match e with
  | .masterOderDoktorat => .offen
  | .bachelorOderDiplom => Wertung.oder (reifeDurchUrkunde e urkunde) auslandOhneWesentlichenUnterschied

/-- § 64 Abs 2 Satz 2: Die drei Anhaltspunkte liegen zusammen vor (Zugang zu allen Hochschulsektoren im
    Ausstellungsstaat, Schulzeit mindestens zwölf Jahre, sechs allgemeinbildende Fächer). Sie sind nur
    Anhaltspunkte („insbesondere“), darum sonst offen.
    * @key 20002128/p64/abs2/satz2
    * @key 20002128/p64/abs2/z1
    * @key 20002128/p64/abs2/z2
    * @key 20002128/p64/abs2/z3 -/
def anhaltspunkt (alleSektoren : Bool) (schuljahre : Nat) (sechsFaecher : Bool) : Wertung :=
  if alleSektoren && decide (12 ≤ schuljahre) && sechsFaecher then .ja else .offen

/-- § 64 Abs 2 Schlussteil: Wie viele Ergänzungsprüfungen darf das Rektorat höchstens vorschreiben? Bei nur elf
    Schuljahren oder fehlenden Ausbildungsinhalten vier, sonst nach dieser Bestimmung keine.
    * @key 20002128/p64/abs2/s1 -/
def ergaenzungspruefungenHoechstens (schuljahre : Nat) (sechsFaecher : Bool) : Nat :=
  if schuljahre = 11 || !sechsFaecher then 4 else 0

/-- Welches Studium angestrebt ist (§ 64 Abs 3 bis 6). -/
inductive Ziel where
  | master
  | doktorat
  /-- Kombiniertes Master- und Doktoratsstudium (Abs 6 verweist auf Abs 3). -/
  | kombiniert
  deriving DecidableEq, Repr

/-- Was die Person abgeschlossen hat. -/
inductive Abschluss where
  | bachelor (innerhalbStudienzeit besondererErfolg : Bool)
  | diplomOderMaster
  /-- Anderes Studium mindestens desselben Bildungsniveaus. -/
  | anderesGleichesNiveau
  /-- Ein im Curriculum des Masterstudiums definiertes Studium. -/
  | imCurriculumDefiniert
  deriving DecidableEq, Repr

/-- § 64 Abs 3 bis 6: Weist der Abschluss an einer anerkannten Einrichtung die allgemeine Universitätsreife nach?
    Für das Master- und kombinierte Studium genügt ein fachlich in Frage kommender Bachelor oder ein gleichwertiges
    oder im Curriculum genanntes Studium, für das Doktorat Diplom oder Master, ein Bachelor nur innerhalb der
    Studienzeit und mit besonderem Erfolg. Vor dem Studienjahr 2022/23 ist offen.
    * @key 20002128/p64/abs3/satz1
    * @key 20002128/p64/abs4/satz1
    * @key 20002128/p64/abs5/satz1
    * @key 20002128/p64/abs6 -/
def reifeWeiterfuehrend (studienjahr : Nat) (ziel : Ziel) (a : Abschluss) (anerkannt : Bool)
    (fachlichInFrage : Wertung) : Wertung :=
  if studienjahr < 2022 || !anerkannt then .offen
  else match ziel, a with
    | .master, .imCurriculumDefiniert => .ja
    | .kombiniert, .imCurriculumDefiniert => .ja
    | .doktorat, .imCurriculumDefiniert => .offen
    | .doktorat, .bachelor inZeit erfolg => if inZeit && erfolg then fachlichInFrage else .offen
    | .doktorat, _ => fachlichInFrage
    | _, _ => fachlichInFrage

/-- § 64 Abs 3 Satz 2, Abs 4 Satz 2: Kommt die vorgeschriebene Ergänzungsprüfung noch rechtzeitig? Bis zum Ende
    des zweiten Semesters des Master- oder Doktoratsstudiums; `semester` ist das Semester der Ablegung.
    * @key 20002128/p64/abs3/satz2
    * @key 20002128/p64/abs4/satz2 -/
def ergaenzungRechtzeitig (semester : Nat) : Bool := decide (semester ≤ 2)

/-! ## Studienberechtigungsprüfung (§ 64a) -/

/-- § 64a Abs 2: Die zehn Studienrichtungsgruppen.
    * @key 20002128/p64a/abs2/z1
    * @key 20002128/p64a/abs2/z2
    * @key 20002128/p64a/abs2/z3
    * @key 20002128/p64a/abs2/z4
    * @key 20002128/p64a/abs2/z5
    * @key 20002128/p64a/abs2/z6
    * @key 20002128/p64a/abs2/z7
    * @key 20002128/p64a/abs2/z8
    * @key 20002128/p64a/abs2/z9
    * @key 20002128/p64a/abs2/z10 -/
inductive Gruppe where
  | geisteswissenschaften | ingenieur | kunst | natur | recht | sozialWirtschaft | theologie | medizin | lehramt
  | paedagogik
  deriving DecidableEq, Repr

/-- § 64a Abs 1 und 3 mit Abs 4 Z 2: Ist die Person zur Studienberechtigungsprüfung zuzulassen? Sie hat keine
    Reifeprüfung, strebt ein Studium der Gruppe an, ist mindestens 20, hat eine eindeutig über die Schulpflicht
    hinausgehende Vorbildung und die EU- oder EWR-Staatsangehörigkeit oder gehört zu einer Personengruppe. `ja` setzt
    alles voraus. Unter 20 nein (siehe Spannungen), ohne Vorbildung nein; mit Reifeprüfung, ohne Studienwunsch oder
    ohne Staatsangehörigkeit und Gruppe offen.
    * @key 20002128/p64a/abs1
    * @key 20002128/p64a/abs3 -/
def studienberechtigungZulassung (strebtAn ohneReifepruefung : Bool) (alterJahre : Nat) (vorbildung : Wertung)
    (euOderGruppe : Bool) : Wertung :=
  if !strebtAn || !ohneReifepruefung then .offen
  else if alterJahre < 20 then .nein
  else if !euOderGruppe then .offen
  else vorbildung

/-- § 64a Abs 5 Z 1 bis 3: Ist die Zusammensetzung der fünf Prüfungen zulässig? Eine Arbeit, zwei oder drei
    Pflichtfächer, ein oder zwei Wahlfächer, zusammen fünf.
    * @key 20002128/p64a/abs5/satz1
    * @key 20002128/p64a/abs5/z1
    * @key 20002128/p64a/abs5/z2
    * @key 20002128/p64a/abs5/z3 -/
def zusammensetzungZulaessig (pflicht wahl : Nat) : Bool :=
  (pflicht == 2 || pflicht == 3) && (wahl == 1 || wahl == 2) && (1 + pflicht + wahl == 5)

/-- § 64a Abs 9 Satz 1 und 2: Ist eine weitere Prüfung auf Antrag anzuerkennen? Positiv beurteilt an einer
    anerkannten Bildungseinrichtung und inhaltlich und umfangmäßig gleichwertig (Wertung), solange noch nicht vier
    anerkannt sind. Ohne Antrag oder anerkannte Einrichtung offen.
    * @key 20002128/p64a/abs9/satz1 -/
def anerkennungPflicht (antrag anerkannteEinrichtung : Bool) (gleichwertig : Wertung) (schonAnerkannt : Nat) : Wertung :=
  if 4 ≤ schonAnerkannt then .nein
  else if antrag && anerkannteEinrichtung then gleichwertig
  else .offen

/-- § 64a Abs 9 Satz 2: Dürfen `n` Prüfungen anerkannt werden? Höchstens vier.
    * @key 20002128/p64a/abs9/satz2 -/
def anerkennungenZulaessig (n : Nat) : Bool := decide (n ≤ 4)

/-- § 64a Abs 10: Befreiung vom Wahlfach auf Ansuchen mit Meister- oder Befähigungsprüfung.
    * @key 20002128/p64a/abs10 -/
def wahlfachBefreiung (meisterOderBefaehigung ansuchen : Bool) : Bool := meisterOderBefaehigung && ansuchen

/-- § 64a Abs 12 Satz 1 bis 3: Lage nach `negativ` negativen Antritten derselben Prüfung. -/
inductive Antrittslage where
  | wiederholungMoeglich (kommissionell : Bool)
  /-- Die Zulassung zur Studienberechtigungsprüfung für diese Gruppe ist erloschen, neu ist an dieser Universität
      ausgeschlossen. -/
  | erloschen
  deriving DecidableEq, Repr

/-- § 64a Abs 12: zwei Wiederholungen, die letzte kommissionell.
    * @key 20002128/p64a/abs12/satz1
    * @key 20002128/p64a/abs12/satz2
    * @key 20002128/p64a/abs12/satz3
    * @key 20002128/p64a/abs12/satz4
    * @key 20002128/p64a/abs12/satz5 -/
def nachNegativ (negativ : Nat) : Antrittslage :=
  if 3 ≤ negativ then .erloschen else .wiederholungMoeglich (negativ == 2)

/-- § 64a Abs 13 Satz 1 und 2: Gesamturteil „bestanden“, wenn keine der fünf Prüfungen (Abs 5, anerkannte zählen
    als bestanden) „nicht bestanden“ ist. Mit einer anderen Zahl von Einträgen ist die Prüfung nicht vollständig und
    das Ergebnis offen.
    * @key 20002128/p64a/abs13/satz1
    * @key 20002128/p64a/abs13/satz2 -/
def gesamtBestanden (pruefungen : List Bool) : Wertung :=
  if pruefungen.length = 5 then Wertung.ofBool (pruefungen.all id) else .offen

/-- § 64a Abs 14 Satz 3 und Abs 15: Berechtigt das Zeugnis der Gruppe `erworben` zu einem Studium der Gruppe
    `gewaehlt`? Es gilt an jeder Universität, Pädagogischen Hochschule und Fachhochschule.
    * @key 20002128/p64a/abs14/satz3
    * @key 20002128/p64a/abs15 -/
def berechtigtZuStudium (erworben gewaehlt : Gruppe) : Bool := erworben == gewaehlt

/-! ## Besondere Universitätsreife und Eignung (§§ 65, 65a) -/

/-- Wann die UBVO die Zusatzprüfung für das gewählte Studium verlangt. -/
inductive Zusatzpruefung where
  | keine
  /-- § 2 UBVO: vor der Zulassung. -/
  | vorZulassung
  /-- § 4 UBVO: erst vor dem Abschluss der ersten Diplom- oder der Bachelorprüfung. -/
  | vorAbschluss
  /-- Nicht geklärt, welche Gruppe gilt. -/
  | unbekannt
  deriving DecidableEq, Repr

/-- § 65 mit §§ 2, 4 UBVO: Steht die besondere Universitätsreife der Zulassung entgegen? `ja`: sie steht nicht
    entgegen; `nein` nur, wenn die Zusatzprüfung vor der Zulassung fehlt. Entfall nach der Schule:
    `zusatzpruefungEntfaellt` (dann ist `keine` zu übergeben).
    * @key 20002128/p65/t1 -/
def besondereReife (wann : Zusatzpruefung) (nachgewiesen : Bool) : Wertung :=
  match wann with
  | .keine | .vorAbschluss => .ja
  | .vorZulassung => Wertung.ofBool nachgewiesen
  | .unbekannt => if nachgewiesen then .ja else .offen

/-- Die Fächer der Zusatzprüfungen. -/
inductive Zusatzfach where
  | latein
  | griechisch
  | darstellendeGeometrie
  | biologie
  deriving DecidableEq, Repr

/-- § 2 Abs 2 bis 6 und § 4 Abs 2 bis 4 UBVO: Entfällt die Zusatzprüfung wegen des Unterrichts an der höheren
    Schule? Latein mit mindestens zehn Wochenstunden erfolgreich abgeschlossen; Griechisch zehn, Darstellende
    Geometrie und Biologie vier Wochenstunden nach der 8. Schulstufe erfolgreich besucht. `wochenstunden` zählt nur
    solche. Biologie entfällt auch, wenn das zuständige Organ feststellt, dass das Aufnahmeverfahren die Kenntnisse
    enthält (§ 2 Abs 6). `false`: nach diesen Absätzen entfällt sie nicht. -/
def zusatzpruefungEntfaellt (f : Zusatzfach) (wochenstunden : Nat) (imAufnahmeverfahrenFestgestellt : Bool) : Bool :=
  match f with
  | .latein | .griechisch => decide (10 ≤ wochenstunden)
  | .darstellendeGeometrie => decide (4 ≤ wochenstunden)
  | .biologie => decide (4 ≤ wochenstunden) || imAufnahmeverfahrenFestgestellt

/-- § 65a Abs 3 Satz 1: Ist vom Nachweis eines Eignungskriteriums abzusehen? Wenn es wegen einer Behinderung nach
    dem BGStG nicht erfüllt werden kann und die wesentlichen Anforderungen des Berufs erfüllt werden.
    * @key 20002128/p65a/abs3/satz1 -/
def abstandVomKriterium (wegenBehinderungNichtErfuellbar wesentlicheAnforderungen : Wertung) : Wertung :=
  Wertung.und wegenBehinderungNichtErfuellbar wesentlicheAnforderungen

/-! ## Einsicht in Aufnahmeverfahren (§ 65b) -/

/-- § 65b Abs 1 Satz 1: Kommt das Verlangen auf Einsicht rechtzeitig (drei Monate ab Bekanntgabe des Ergebnisses)?
    Vor dem 28. Mai 2021 ist offen.
    * @key 20002128/p65b/abs1/satz1 -/
def einsichtRechtzeitig (k : Fristkalender) (bekanntgabe verlangen : Datum) : Wertung :=
  if Datum.lt bekanntgabe ⟨2021, 5, 28⟩ then .offen
  else inFristVerschiebungOffen k (bekanntgabe.plusMonate 3) verlangen

/-- Teile der Unterlagen. -/
inductive Unterlage where
  | beurteilung
  /-- Multiple-Choice-Fragen samt Antwortmöglichkeiten. -/
  | multipleChoice
  | persoenlicheEignung
  deriving DecidableEq, Repr

/-- § 65b Abs 1 Satz 5: Besteht das Einsichtsrecht für diese Unterlage? Fragen zur persönlichen Eignung sind
    ausgenommen.
    * @key 20002128/p65b/abs1/satz5 -/
def einsichtUmfasst : Unterlage → Bool
  | .persoenlicheEignung => false
  | _ => true

/-- § 65b Abs 1 Satz 4 bis 6: Darf die Unterlage vervielfältigt werden? Nicht Multiple-Choice-Fragen samt Antworten
    und nicht Fragen zur persönlichen Eignung.
    * @key 20002128/p65b/abs1/satz4
    * @key 20002128/p65b/abs1/satz6 -/
def vervielfaeltigen : Unterlage → Bool
  | .beurteilung => true
  | _ => false

/-! ## Sätze und Beispiele -/

/-- **Studium statt Matura:** Für ein Bachelor- oder Diplomstudium weist ein mindestens dreijähriges oder 180 ECTS
    umfassendes Studium an einer anerkannten Einrichtung die Reife nach; kürzer oder nicht anerkannt sagt Abs 1
    nichts. Für Master und Doktorat bleibt es offen. -/
theorem drei_jahre_studium_reichen :
    reifeDurchUrkunde .bachelorOderDiplom (.postsekundaerAbschluss 3 0 true) = .ja ∧
    reifeDurchUrkunde .bachelorOderDiplom (.postsekundaerAbschluss 2 180 true) = .ja ∧
    reifeDurchUrkunde .bachelorOderDiplom (.postsekundaerAbschluss 2 179 true) = .offen ∧
    reifeDurchUrkunde .bachelorOderDiplom (.postsekundaerAbschluss 4 240 false) = .offen ∧
    reifeDurchUrkunde .bachelorOderDiplom .reifezeugnis = .ja ∧ reifeDurchUrkunde .bachelorOderDiplom .ibDiploma = .ja ∧
    reifeDurchUrkunde .bachelorOderDiplom .europaeischesAbitur = .ja ∧
    reifeDurchUrkunde .bachelorOderDiplom (.studienberechtigung true) = .ja ∧
    reifeDurchUrkunde .bachelorOderDiplom (.studienberechtigung false) = .offen ∧
    reifeDurchUrkunde .bachelorOderDiplom (.zulassungspruefung true) = .ja ∧
    reifeDurchUrkunde .bachelorOderDiplom (.zulassungspruefung false) = .offen ∧
    reifeDurchUrkunde .masterOderDoktorat .reifezeugnis = .offen := by decide

example : anhaltspunkt true 12 true = .ja ∧ anhaltspunkt true 11 true = .offen ∧ anhaltspunkt false 12 true = .offen ∧
    anhaltspunkt true 12 false = .offen ∧ ergaenzungspruefungenHoechstens 11 true = 4 ∧
    ergaenzungspruefungenHoechstens 12 true = 0 ∧ ergaenzungspruefungenHoechstens 12 false = 4 ∧
    reifeNachgewiesen .bachelorOderDiplom (.studienberechtigung false) .ja = .ja ∧
    reifeNachgewiesen .bachelorOderDiplom (.studienberechtigung false) .nein = .offen ∧
    reifeNachgewiesen .bachelorOderDiplom .reifezeugnis .nein = .ja ∧
    reifeNachgewiesen .masterOderDoktorat .reifezeugnis .ja = .offen := by decide

example : reifeWeiterfuehrend 2026 .master (.bachelor false false) true .ja = .ja ∧
    reifeWeiterfuehrend 2026 .master (.bachelor false false) true .nein = .nein ∧
    reifeWeiterfuehrend 2021 .master (.bachelor false false) true .ja = .offen ∧
    reifeWeiterfuehrend 2022 .master (.bachelor false false) true .ja = .ja ∧
    reifeWeiterfuehrend 2026 .master (.bachelor false false) false .ja = .offen ∧
    reifeWeiterfuehrend 2026 .master .imCurriculumDefiniert true .nein = .ja ∧
    reifeWeiterfuehrend 2026 .master .anderesGleichesNiveau true .ja = .ja ∧
    reifeWeiterfuehrend 2026 .master .diplomOderMaster true .ja = .ja ∧
    reifeWeiterfuehrend 2026 .master .diplomOderMaster true .nein = .nein ∧
    reifeWeiterfuehrend 2026 .doktorat .diplomOderMaster true .ja = .ja ∧
    reifeWeiterfuehrend 2026 .doktorat .anderesGleichesNiveau true .ja = .ja ∧
    reifeWeiterfuehrend 2026 .doktorat (.bachelor true true) true .ja = .ja ∧
    reifeWeiterfuehrend 2026 .doktorat (.bachelor true false) true .ja = .offen ∧
    reifeWeiterfuehrend 2026 .doktorat (.bachelor false true) true .ja = .offen ∧
    reifeWeiterfuehrend 2026 .doktorat .imCurriculumDefiniert true .ja = .offen ∧
    reifeWeiterfuehrend 2026 .kombiniert (.bachelor false false) true .ja = .ja ∧
    reifeWeiterfuehrend 2026 .kombiniert .imCurriculumDefiniert true .nein = .ja ∧
    reifeWeiterfuehrend 2026 .kombiniert .diplomOderMaster true .ja = .ja ∧
    ergaenzungRechtzeitig 2 = true ∧ ergaenzungRechtzeitig 3 = false := by decide

/-- **Studienberechtigungsprüfung:** Zuzulassen ist, wer keine Reifeprüfung hat, ein Studium der Gruppe anstrebt, 20
    ist, die Vorbildung hat und EU-Bürgerin ist oder zu einer Personengruppe gehört; mit 19 oder ohne Vorbildung
    nicht. -/
theorem studienberechtigung_bedingungen :
    studienberechtigungZulassung true true 20 .ja true = .ja ∧ studienberechtigungZulassung true true 19 .ja true = .nein ∧
    studienberechtigungZulassung false true 20 .ja true = .offen ∧ studienberechtigungZulassung true false 20 .ja true = .offen ∧
    studienberechtigungZulassung true true 20 .ja false = .offen ∧ studienberechtigungZulassung true true 20 .nein true = .nein ∧
    studienberechtigungZulassung false true 19 .ja true = .offen ∧ studienberechtigungZulassung true true 20 .offen true = .offen := by
  decide

/-- **Fünf Prüfungen:** Zulässig sind nur drei Pflichtfächer mit einem Wahlfach oder zwei mit zwei. -/
theorem zusammensetzung_fuenf :
    zusammensetzungZulaessig 3 1 = true ∧ zusammensetzungZulaessig 2 2 = true ∧ zusammensetzungZulaessig 3 2 = false ∧
    zusammensetzungZulaessig 2 1 = false ∧ zusammensetzungZulaessig 1 3 = false ∧ zusammensetzungZulaessig 4 0 = false := by
  decide

example : anerkennungenZulaessig 4 = true ∧ anerkennungenZulaessig 5 = false ∧ wahlfachBefreiung true true = true ∧
    wahlfachBefreiung true false = false ∧ wahlfachBefreiung false true = false ∧
    anerkennungPflicht true true .ja 3 = .ja ∧ anerkennungPflicht true true .ja 4 = .nein ∧
    anerkennungPflicht true true .nein 0 = .nein ∧ anerkennungPflicht false true .ja 0 = .offen ∧
    anerkennungPflicht true false .ja 0 = .offen ∧
    nachNegativ 1 = .wiederholungMoeglich false ∧ nachNegativ 2 = .wiederholungMoeglich true ∧ nachNegativ 3 = .erloschen ∧
    gesamtBestanden [true, true, true, true, true] = .ja ∧ gesamtBestanden [true, false, true, true, true] = .nein ∧
    gesamtBestanden [] = .offen ∧ gesamtBestanden [true, true, true, true] = .offen ∧
    berechtigtZuStudium .recht .recht = true ∧ berechtigtZuStudium .recht .medizin = false ∧
    abstandVomKriterium .ja .ja = .ja ∧ abstandVomKriterium .ja .nein = .nein ∧ abstandVomKriterium .nein .ja = .nein := by decide

/-- **Latein für Rechtswissenschaften:** Die fehlende Zusatzprüfung nach § 4 UBVO hindert die Zulassung nicht, eine
    nach § 2 UBVO schon. -/
theorem zusatzpruefung_nach_zeitpunkt :
    besondereReife .vorAbschluss false = .ja ∧ besondereReife .vorZulassung false = .nein ∧
    besondereReife .vorZulassung true = .ja ∧ besondereReife .keine false = .ja ∧
    besondereReife .unbekannt false = .offen ∧ besondereReife .unbekannt true = .ja := by decide

example : zusatzpruefungEntfaellt .latein 10 false = true ∧ zusatzpruefungEntfaellt .latein 9 true = false ∧
    zusatzpruefungEntfaellt .griechisch 10 false = true ∧ zusatzpruefungEntfaellt .griechisch 9 false = false ∧
    zusatzpruefungEntfaellt .darstellendeGeometrie 4 false = true ∧
    zusatzpruefungEntfaellt .darstellendeGeometrie 3 true = false ∧
    zusatzpruefungEntfaellt .biologie 4 false = true ∧ zusatzpruefungEntfaellt .biologie 3 false = false ∧
    zusatzpruefungEntfaellt .biologie 0 true = true := by decide

/-- **Einsicht:** Drei Monate ab Bekanntgabe am 1. März 2028: bis 1. Juni (Donnerstag) rechtzeitig, am 2. nicht.
    Am 31. Oktober 2027 bekanntgegeben endet die Frist am 31. Jänner 2028. -/
theorem einsicht_drei_monate :
    einsichtRechtzeitig argKalender ⟨2028, 3, 1⟩ ⟨2028, 6, 1⟩ = .ja ∧
    einsichtRechtzeitig argKalender ⟨2028, 3, 1⟩ ⟨2028, 6, 2⟩ = .nein ∧
    einsichtRechtzeitig argKalender ⟨2027, 10, 31⟩ ⟨2028, 1, 31⟩ = .ja ∧
    einsichtRechtzeitig argKalender ⟨2027, 10, 31⟩ ⟨2028, 2, 1⟩ = .nein ∧
    einsichtRechtzeitig argKalender ⟨2021, 5, 27⟩ ⟨2021, 6, 1⟩ = .offen ∧
    einsichtRechtzeitig argKalender ⟨2021, 5, 28⟩ ⟨2021, 6, 1⟩ = .ja := by
  decide +kernel

example : einsichtUmfasst .beurteilung = true ∧ einsichtUmfasst .multipleChoice = true ∧
    einsichtUmfasst .persoenlicheEignung = false ∧ vervielfaeltigen .beurteilung = true ∧
    vervielfaeltigen .multipleChoice = false ∧ vervielfaeltigen .persoenlicheEignung = false := by decide

end AustrianLawLean.UG.Universitaetsreife
