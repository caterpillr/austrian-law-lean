import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Landeslehrer-Diensthoheitsgesetz 1978: Funktionsperiode, Nominierung, Verhinderung, Senatsbeschluss, Übergang

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Wiener Landeslehrer und Landeslehrerinnen-Diensthoheitsgesetz 1978 (Gesetzesnummer 20000106), geltende Fassung am
30. Dezember 2026 (Text aus dem Zwischenspeicher des Projekts, Sammelabruf der Gruppe, 30. Dezember 2026). Dokumentnummern der
modellierten Paragraphen (geltende Fassung): § 8 `LWI40017686` (seit 1. 9. 2025),
§ 12 `LWI40013066` (seit 1. 1. 2019), § 14 `LWI40013068` (seit 1. 1. 2019),
§ 17 `LWI40013069` (seit 1. 1. 2019), § 18a `LWI40015535` (seit 15. 10. 2022). Zum Verweis in § 17 Abs 2 Z 4 gelesen: § 13 `LWI40013067`, Vorfassungen `LWI40010163` und
`LWI40002267` (siehe `site/fehler/wr-ldhg-17-abs-2-z-4-verweis-13-abs-1.md`).

## Geltungsbeginn

Alle Funktionen gelten für die Fassung vom 30. Dezember 2026. Die Paragraphen wurden in den Fassungen ab 2019 (§§ 12, 14, 17) und
ab 2022 bzw. 2025 (§§ 8, 18a) geprüft. Die älteren Fassungen (vor 1. 1. 2019) sind **nicht** abgeglichen. Die Funktionen
mit einer Frist (`nominierungRechtzeitig`, `ersatzFristWertung`) geben für ein Datum vor `geltungsbeginnWien` (1. Jänner 2019) `offen` aus, nie ein
Ergebnis nach der jüngeren Fassung.

## Zitate

* **§ 14 Abs 1:** „Die Vertreter und Vertreterinnen (Stellvertreter und Stellvertreterinnen) der Landeslehrer und Landeslehrerinnen sind für die
  Dauer von fünf Schuljahren (Funktionsperiode) jeweils vor Ablauf des fünften Schuljahres schriftlich der Bildungsdirektion für Wien zu nominieren
  […]. Das Schuljahr im Sinn dieses Gesetzes beginnt jeweils am 1. September eines Jahres und endet am 31. August des Folgejahres.“
* **§ 14 Abs 2:** „Wird eine Nominierung nicht rechtzeitig vorgenommen, hat die Bildungsdirektion für Wien Landeslehrer oder Landeslehrerinnen
  der entsprechenden Gruppen (§ 13 Abs. 2 bis 4) zu Vertretern oder Vertreterinnen (Stellvertretern oder Stellvertreterinnen) der Landeslehrer
  und Landeslehrerinnen zu bestellen.“
* **§ 17 Abs 2 Z 1 bis 3:** „Ein Vertreter oder eine Vertreterin der Landeslehrer und Landeslehrerinnen gilt auch dann als verhindert, 1. wenn er oder
  sie sich bei Anwendbarkeit des § 7 des Allgemeinen Verwaltungsverfahrensgesetzes 1991 – AVG der Ausübung seines oder ihres Amtes zu enthalten
  hätte; 2. wenn er oder sie länger als drei Monate einer Dienststelle der Bundes- oder Landesverwaltung vorübergehend zur Dienstleistung zugewiesen
  wird, für die Dauer der Zuweisung; 3. wenn es sich um die Leistungsfeststellung, den Disziplinarfall oder die Suspendierung eines anderen
  Vertreters oder einer anderen Vertreterin der Landeslehrer und Landeslehrerinnen desselben Senates handelt;“
* **§ 17 Abs 3:** „Abs. 2 Z 1, 2 und 4 ist auch auf den Stellvertreter oder die Stellvertreterin anzuwenden.“
* **§ 8 Abs 4:** „Die Senate fassen ihre Beschlüsse mit einfacher Stimmenmehrheit. Stimmenthaltung ist unzulässig. Der oder die Vorsitzende gibt
  seine oder ihre Stimme zuletzt ab. Bei Stimmengleichheit gilt jene Anschauung als beschlossen, welcher der oder die Vorsitzende beitritt.“
* **§ 12 Abs 4:** „§ 8 Abs. 1 bis 3 und Abs. 4 letzter Satz sind auf die Disziplinarkommission sowie auf den Disziplinaranwalt oder die
  Disziplinaranwältin (Stellvertreter oder Stellvertreterin) sinngemäß anzuwenden.“
* **§ 12 Abs 1:** „Für die Zugehörigkeit zu einer im § 13 Abs. 2, 3 oder 4 angeführten Gruppe ist die tatsächliche Verwendung des Landeslehrers oder
  der Landeslehrerin im Zeitpunkt (des Beginnes) der Pflichtverletzung maßgebend. Betrifft ein Disziplinarfall mehrere Pflichtverletzungen, ist die
  erste Pflichtverletzung maßgebend.“
* **§ 18a Abs 1 Satz 1 und 3:** „Die Funktionsperiode der am 31. Dezember 2018 bestehenden Leistungsfeststellungskommission und Disziplinarkommission
  endet am 31. August 2019.“ … „Die Mitglieder und Ersatzmitglieder der Leistungsfeststellungs- und Disziplinarkommission, die vor dem 1. Jänner 2019
  bestellt wurden und am 1. Jänner 2019 diese Funktion innehaben, bleiben bis 31. August 2019 weiter im Amt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **Lesart Schuljahr (§ 14 Abs 1):** Die Funktionsperiode beginnt mit dem 1. September des ersten Schuljahres, `s`, und endet mit dem 31. August von
  `s + 5`. Die Nominierung für diese Periode muss vor dem Ende der vorangehenden da sein, also bis zum 31. August `s`
  (`nominierungRechtzeitig`). Das Einlangen der Nominierung (§ 14 Abs 1 Satz 2, „gelten … als bestellt“) setzt keinen anderen Beginn; es wird nicht gerechnet.
  Für die am 31. Dezember 2018 bestehenden Kommissionen gilt § 18a: Ihre Periode endet am 31. August 2019; die nächste Periode beginnt am
  1. September 2019 und endet am 31. August 2024 (`funktionsperiodeEnde 2019`).
* **Lesart „vor Ablauf“ (§ 14 Abs 1):** Der Tag 31. August ist der letzte Tag des Schuljahres. Ob eine Nominierung an diesem Tag noch „vor Ablauf“
  liegt, sagt das Gesetz nicht (`offen`). Das Datum `nominiert` ist der Tag, den die Nominierung trägt. Ob das schriftliche Einlangen (§ 14 Abs 1
  Satz 2) an diesem Tag geschah, ist eine Eingabe: das Modell rechnet mit dem Datum der Nominierung als Einlangenstag (Lesart Einlangen).
* **COVID-19 2020:** Die Nominierung ist bis zum Ende des Schuljahres am 31. August vorzunehmen; keine Funktionsperiode endet im Frühjahr 2020,
  und das Fristende liegt nicht im Zeitraum der Fristenhemmungen (22. März bis 30. April 2020). Eine Hemmung rechnet das Modell nicht.
* **Lesart Ferien (§ 17 Abs 4):** Die Frist von sechs Wochen (42 Tage) ist um die im Schulzeitgesetz 1985 genannten Ferien verlängert. Die Ferien
  werden nicht modelliert. Deshalb gibt es nach 42 Tagen nie ein sicheres „nein“, sondern nur `offen`.
* **Lesart Gleichstand (§ 8 Abs 4 Satz 4 und § 12 Abs 4):** Die Disziplinarkommission übernimmt nur den letzten Satz des § 8 Abs 4. Für sie
  steht im Gesetz also nur die Regel bei Stimmengleichheit, nicht die einfache Mehrheit. Liegt keine Gleichheit vor, ist ihr Ergebnis `offen`.
* **Lesart Verhinderung (§ 17 Abs 2 und 3):** Die Aufzählung ist für die „auch dann als verhindert“-Fälle der Z 1 bis 3 vollständig gerechnet; Z 4 ist
  nicht modelliert (siehe unten). Ob ein Vertreter darüber hinaus nach § 17 Abs 1 (Verhinderung im Allgemeinen) ausfällt, ist nicht geregelt; das Modell sagt nur,
  was die Liste trägt. Tritt ein Stellvertreter nach § 17 Abs 4 als Vertreter ein, ist er Vertreter; dann gilt auch Z 3
  für ihn.

## Befunde

* **Gleichstand entscheidet der Vorsitz; bei der Disziplinarkommission ist sonst nichts geregelt.** `lfBeschluss` gibt bei jedem Gleichstand den Ausgang
  nach der Vorsitzstimme, bei Mehrheit die Mehrheit (§ 8 Abs 4 Sätze 1 bis 4). `dkGleichstand` gibt ohne Gleichstand `offen`, weil § 12 Abs 4 nur den letzten
  Satz des § 8 Abs 4 übernimmt und die einfache Mehrheit nicht nennt. Beispiel: zwei zu zwei bei der Disziplinarkommission mit Vorsitz gegen die
  Entscheidung ergibt `nein`, nicht `offen`; drei zu eins ergibt `offen` (Beispiel `dkGleichstand 3 1 false`). (Die Regeln des LDG 1984 sind nicht geprüft.)
* **Ersatz-Nominierung: nie ein sicheres Nein.** `ersatzFristWertung` gibt `ja` bis zum 42. Tag und sonst `offen`: die Ferien können die Frist nur
  verlängern. Der Satz `ersatzFrist_nie_nein` beweist das für alle Daten.
* **Funktionsperiode läuft bis zum 31. August.** `funktionsperiodeEnde` setzt das Ende für jeden Beginn; `nominierungRechtzeitig` antwortet mit `nein`
  erst nach dem 31. August des Jahres, in dem die neue Periode beginnt (bei einem Wochenende erst nach dem nächsten Werktag), und das ist der Fall, in dem § 14 Abs 2 die Bildungsdirektion selbst bestellen lässt.
* **Übergang 2019.** `uebergangBleibtFestgestellt` verlangt Bestellung vor 2019, Amt am 1. Jänner 2019, kein Ausscheiden und ein Datum vom 1. Jänner bis 31. August 2019. Wer nach
  2019 bestellt wurde, fällt nicht hinein; das ist `false`, aber ausdrücklich keine Verneinung der Mitgliedschaft.
* **Verhinderung: nur die Liste trägt.** Ein Stellvertreter wird wegen eines anderen Senatsmitglieds nicht nach § 17 Abs 3 verhindert
  (`stellvertreterVerhindertFestgestellt_drittes_nicht`); ein Vertreter schon (`vertreterVerhindertFestgestellt_drittes`). Die Gruppenbedingung der Z 4
  bleibt offen, weil ihr Verweis ins Leere geht.

## Nicht modelliert

* **§ 1, § 2, § 3 Abs 1 bis 6, § 4:** Zuständigkeiten der Bildungsdirektion, der Landesregierung und der BVAEB (Datenverarbeitung, Pensionskonto).
  Sie begründen keine Frist und keinen Schwellenwert; Ausnahme nur der Verweis auf die Landesregierung.
* **§ 5 Abs 1 bis 3, § 6, § 7:** Zusammensetzung der Leistungsfeststellungskommission, Bestellung der Ersatzmitglieder, Gruppenzugehörigkeit nach
  überwiegender Verwendung. Die Gruppenzugehörigkeit ist eine Tatsachenfrage und kommt als Eingabe in ein späteres Modul.
* **§ 8 Abs 1 bis 3:** Ruhen und Ende der Mitgliedschaft (Disziplinarverfahren, Suspendierung, Urlaub, Präsenzdienst); Eingaben eines späteren Moduls.
* **§ 9, § 10 (Senatsbesetzung Abs 1 bis 3), § 11:** Disziplinarbehörden, Senatseinrichtung und Senatsbesetzung bei mehreren Beschuldigten. Die
  Senatsgröße (vier Mitglieder) steht nur im Text; keine Funktion nutzt sie. § 11 ist entfallen (LGBl. Nr. 33/2013).
* **§ 12 Abs 2 und 3, Abs 5:** Verfahren gegen Ruhestandsangehörige (Senat, der unmittelbar vor dem Ausscheiden zuständig war), Disziplinaranwalt,
  Funktionsperiode der Disziplinarsenate. Abs 2 ist eine Zuständigkeitsregel ohne Zahl; Abs 5 wiederholt die Frist des § 14 Abs 1 für die
  Disziplinarsenate und ist hier nicht getrennt modelliert.
* **§ 13:** Gruppen der Vertreter (Abs 2 bis 4), Verteilung nach d'Hondt (Abs 1, Verweis auf § 87 Abs 6 bis 8 Wiener Gemeindewahlordnung 1996;
  nicht abgeglichen), Bildungsregionen (Abs 5), Stellvertretende Reihung (Abs 6).
* **§ 14 Abs 2 und § 17 Abs 1:** Nachbestellung und Eintritt der Stellvertreter. Die Reihung nach § 13 Abs 6 ist nicht modelliert.
* **§ 17 Abs 2 Z 4:** Die Verhinderung bei Zuweisung außerhalb der Bildungsregion. Das Gesetz verweist auf § 13 Abs 1 Z 2 und 5 sowie § 13 Abs 3 Z 2;
  § 13 Abs 1 hat keine Ziffern, es ist also unklar, ob Abs 2 gemeint ist. Die Gruppenbedingung ist deshalb `offen`, nicht modelliert.
* **§ 18:** Verwendung der Geldstrafen und Geldbußen durch Verordnung der Landesregierung; keine Berechnung.
* **§ 18a Abs 1 Satz 2 und 4:** anhängige Verfahren der alten Kommissionen werden neu durchgeführt; Nachbesetzung bei Ausscheiden vor dem 1. September 2019.
* **§ 18a Abs 2 bis 4:** Übergang der pensionsrechtlichen Verfahren zur BVAEB (31. 12. 2020) und Vorbereitungshandlungen mit Datenverarbeitung.
* **§ 20 Abs 3:** Zuständigkeit der Landesregierung für die Verleihung von Lehrerstellen bei schulfesten Stellen.
* **§ 20:** Verweisungen auf andere Wiener Landesgesetze (jeweils geltende Fassung) und auf Bundesgesetze (Fassung vom 1. 9. 2022).

## Rechtsprechung

RIS-Suche am 30. Dezember 2026 (Vwgh, Lvwg, Vfgh, nach Titel und Worten): ein Rechtssatz, VwGH
2002/09/0017 vom 6. 4. 2005 (ECLI:AT:VWGH:2005:2002090017.X01), zu § 9 in einer früheren Fassung (Stadtschulrat als Dienstbehörde);
er betrifft keine hier modellierte Stelle. Die Auslegung beruht deshalb auf dem Wortlaut.

## Stellen

@nicht-modelliert 20000106/p8/abs1: Ruhen der Mitgliedschaft; Eingabe eines späteren Moduls.
@nicht-modelliert 20000106/p8/abs2: Ende der Mitgliedschaft; Tatsachen ohne Berechnung.
@nicht-modelliert 20000106/p8/abs3: Dienstpflicht und Verschwiegenheit ohne Zahl.
@key 20000106/p8/abs4
@key 20000106/p12/abs1
@nicht-modelliert 20000106/p12/abs2: Zuständigkeit im Disziplinarverfahren gegen Ruhestandsangehörige; ohne Zahl.
@nicht-modelliert 20000106/p12/abs3: Disziplinaranwaltschaft; Organisation.
@key 20000106/p12/abs4
@nicht-modelliert 20000106/p12/abs5: Funktionsperiode der Disziplinarsenate; wiederholt § 14 Abs 1, nicht getrennt modelliert.
@key 20000106/p14/abs1/satz1-2
@nicht-modelliert 20000106/p14/abs2: Bestellung durch die Bildungsdirektion bei versäumter Nominierung; Reihung nicht modelliert.
@key 20000106/p17@LWI40013069/abs1/satz1-3
@key 20000106/p17@LWI40013069/abs2/satz1
@key 20000106/p17@LWI40013069/abs2/z1-3
@nicht-modelliert 20000106/p17@LWI40013069/abs2/z4: Verweis auf § 13 Abs 1 Z 2 und 5 geht ins Leere (siehe site/fehler); Bedingung bleibt offen.
@key 20000106/p17@LWI40013069/abs3
@key 20000106/p17@LWI40013069/abs4
@key 20000106/p18a/abs1
@nicht-modelliert 20000106/p18a/abs2-4: Übergang der pensionsrechtlichen Aufgaben; ohne Berechnung.

-/

namespace AustrianLawLean.WrLDHG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der geprüften Fassung von § 14 und § 17 (Fassung seit 1. Jänner 2019; Dokumentnummern `LWI40013068`, `LWI40013069`). -/
def geltungsbeginnWien : Datum := ⟨2019, 1, 1⟩

/-- § 14 Abs 1 Satz 1 und Satz 2: Die Funktionsperiode beginnt mit dem 1. September des Schuljahres `s` und endet mit dem 31. August des fünften
    Folgejahres (Lesart Schuljahr, siehe Dateikopf). -/
def funktionsperiodeEnde (s : Nat) : Datum := ⟨s + 5, 8, 31⟩

/-- Ausgewiesen: Die Funktionsperiode 2018/19 endet am 31. August 2023. -/
theorem funktionsperiode_2018 : funktionsperiodeEnde 2018 = ⟨2023, 8, 31⟩ := rfl

/-- § 14 Abs 1 „jeweils vor Ablauf des fünften Schuljahres“ mit § 14 Abs 2 als Folge einer verspäteten Nominierung. `s`: das
    Jahr, in dem die neue Funktionsperiode am 1. September beginnt; nominiert wird vor dem Ende der laufenden Periode, also bis
    zum 31. August `s`. An diesem Tag `offen` (Lesart „vor Ablauf“). Fällt der 31. August auf ein Wochenende, bleibt es bis zum
    nächsten Werktag `offen` (eine Verschiebung regelt das Gesetz nicht). -/
def nominierungRechtzeitig (s : Nat) (nominiert : Datum) : Wertung :=
  if Datum.lt nominiert geltungsbeginnWien then .offen
  else if Datum.lt nominiert ⟨s, 8, 31⟩ then .ja
  else if Datum.toTag nominiert ≤ (Fristende.endeAvgOderArt5 ⟨s, 8, 31⟩).spaet then .offen
  else .nein

/-- Für die Periode ab 1. September 2023: am 30. August rechtzeitig. -/
example : nominierungRechtzeitig 2023 ⟨2023, 8, 30⟩ = .ja := by decide

/-- Am 31. August: nicht entschieden (Lesart). -/
example : nominierungRechtzeitig 2023 ⟨2023, 8, 31⟩ = .offen := by decide

/-- Vor der geprüften Fassung (vor 1. Jänner 2019): `offen`, auch wenn das Datum sonst passt. -/
example : nominierungRechtzeitig 2019 ⟨2018, 12, 31⟩ = .offen := by decide

/-- Am 1. September: zu spät, § 14 Abs 2 greift. -/
example : nominierungRechtzeitig 2023 ⟨2023, 9, 1⟩ = .nein := by decide

/-- Der 31. August 2019 ist ein Samstag: am Montag, 2. September, noch `offen`, am 3. September zu spät. -/
example : nominierungRechtzeitig 2019 ⟨2019, 9, 2⟩ = .offen ∧ nominierungRechtzeitig 2019 ⟨2019, 9, 3⟩ = .nein := by
  decide +kernel

/-- Eine Nominierung zwei Jahre nach dem Beginn der Periode ist zu spät. -/
example : nominierungRechtzeitig 2019 ⟨2021, 6, 1⟩ = .nein := by decide

/-- Ersatz-Nominierung § 17 Abs 4: sechs Wochen (42 Tage) ab Kenntnis. Die Ferien verlängern die Frist; sie fehlen im Modell. Innerhalb von 42 Tagen
    `ja`, sonst `offen`. Nie `nein`. -/
def ersatzFristWertung (kenntnis nominiert : Datum) : Wertung :=
  if Datum.lt kenntnis geltungsbeginnWien then .offen
  else if Datum.le kenntnis nominiert && Datum.toTag nominiert - Datum.toTag kenntnis ≤ 42 then .ja else .offen

/-- Ausgewiesen: Die Ersatz-Nominierung am 42. Tag ist rechtzeitig, am 43. Tag `offen`. -/
example : ersatzFristWertung ⟨2025, 1, 1⟩ ⟨2025, 2, 12⟩ = .ja := by decide

example : ersatzFristWertung ⟨2025, 1, 1⟩ ⟨2025, 2, 13⟩ = .offen := by decide

/-- Die Ersatz-Frist liefert nie ein sicheres „nein“: Die Ferien können die Frist nur verlängern (§ 17 Abs 4 Satz 1). -/
theorem ersatzFrist_nie_nein (kenntnis nominiert : Datum) : ersatzFristWertung kenntnis nominiert ≠ .nein := by
  unfold ersatzFristWertung
  repeat' split
  all_goals decide

/-- Verhinderung nach § 17 Abs 2 Z 1 bis 3. Die Tatsachen sind Eingaben ohne Voreinstellung. -/
structure Verhinderungsfakten where
  /-- Z 1: Ausschluss nach § 7 AVG. -/
  ausgeschlossen : Bool
  /-- Z 2: länger als drei Monate einer Dienststelle der Bundes- oder Landesverwaltung zur Dienstleistung zugewiesen. -/
  zugewiesenUeberDreiMonate : Bool
  /-- Z 3: Leistungsfeststellung, Disziplinarfall oder Suspendierung eines anderen Vertreters desselben Senats. -/
  anderesMitgliedDesSenats : Bool
  deriving Repr

/-- § 17 Abs 2: Der Vertreter gilt als verhindert, wenn eine der Z 1 bis 3 vorliegt. `false` heißt nur: keine dieser Ziffern ist erfüllt. -/
def vertreterVerhindertFestgestellt (f : Verhinderungsfakten) : Bool :=
  f.ausgeschlossen || f.zugewiesenUeberDreiMonate || f.anderesMitgliedDesSenats

/-- § 17 Abs 3: Für den Stellvertreter gelten Z 1, 2 und 4 (Z 3 nicht). Z 4 ist nicht modelliert; diese Funktion prüft also nur Z 1 und 2. `false` heißt nur: Z 1 und 2 sind nicht erfüllt. -/
def stellvertreterVerhindertFestgestellt (f : Verhinderungsfakten) : Bool :=
  f.ausgeschlossen || f.zugewiesenUeberDreiMonate

/-- Ein Vertreter, der nur wegen eines anderen Senatsmitglieds (Z 3) betroffen ist, ist verhindert. -/
theorem vertreterVerhindertFestgestellt_drittes (f : Verhinderungsfakten) (h : f.anderesMitgliedDesSenats = true) :
    vertreterVerhindertFestgestellt f = true := by
  unfold vertreterVerhindertFestgestellt
  rw [h]
  simp

/-- Der Stellvertreter ist dagegen nicht nach Z 3 verhindert (§ 17 Abs 3). -/
theorem stellvertreterVerhindertFestgestellt_drittes_nicht :
    stellvertreterVerhindertFestgestellt ⟨false, false, true⟩ = false := rfl

/-- Beispiel: Ein Stellvertreter wird durch Z 2 verhindert. -/
example : stellvertreterVerhindertFestgestellt ⟨false, true, false⟩ = true := rfl

/-- Senatsbeschluss der Leistungsfeststellungskommission (§ 8 Abs 4): einfache Mehrheit; bei Gleichstand entscheidet die Vorsitzstimme, die zuletzt
    abgegeben wird. Stimmenthaltung ist unzulässig, die Stimmen `ja` und `nein` ergeben zusammen die Senatsgröße (mit der
    Stimme des Vorsitzes). Hat die Seite, auf der der Vorsitz gestimmt hat, keine Stimme, ist die Eingabe unmöglich: `offen`. -/
def lfBeschluss (ja nein : Nat) (vorsitzJa : Bool) : Wertung :=
  if (vorsitzJa && ja == 0) || (!vorsitzJa && nein == 0) then .offen
  else if nein < ja then .ja
  else if ja < nein then .nein
  else if vorsitzJa then .ja
  else .nein

/-- Der Disziplinarsenat übernimmt nur den letzten Satz des § 8 Abs 4 (§ 12 Abs 4). Ohne Gleichstand steht im Gesetz keine Regel: `offen`. Bei
    Gleichstand entscheidet die Vorsitzstimme. -/
def dkGleichstand (ja nein : Nat) (vorsitzJa : Bool) : Wertung :=
  if (vorsitzJa && ja == 0) || (!vorsitzJa && nein == 0) then .offen
  else if ja = nein then (if vorsitzJa then .ja else .nein) else .offen

/-- Gleichstand bei der Leistungsfeststellung: Die Vorsitzstimme entscheidet, auf welcher Seite der Gleichheit das Ergebnis liegt. -/
example : lfBeschluss 2 2 true = .ja := by decide

example : lfBeschluss 2 2 false = .nein := by decide

/-- Mehrheit ohne Gleichstand: Die Vorsitzstimme ändert nichts. -/
example : lfBeschluss 3 1 false = .ja := by decide

/-- Gleichstand bei der Disziplinarkommission mit Vorsitz gegen den Antrag: `nein`. -/
example : dkGleichstand 2 2 false = .nein := by decide

/-- Ohne Stimme kein Beschluss, und die Seite des Vorsitzes hat immer mindestens dessen Stimme. -/
example : lfBeschluss 0 0 true = .offen ∧ lfBeschluss 0 0 false = .offen ∧ lfBeschluss 0 3 true = .offen ∧
    lfBeschluss 3 0 false = .offen ∧ lfBeschluss 1 0 true = .ja ∧ lfBeschluss 0 1 false = .nein ∧
    dkGleichstand 0 0 true = .offen ∧ dkGleichstand 0 0 false = .offen ∧ dkGleichstand 1 1 true = .ja := by decide

/-- Ohne Gleichstand schweigt die Disziplinarkommission: `offen`, nicht `nein`. -/
example : dkGleichstand 3 1 false = .offen := by decide

/-- Bei einer Mehrheit (`nein < ja`) entscheidet die Leistungsfeststellungskommission mit `ja`, egal welche Vorsitzstimme. -/
theorem lfBeschluss_mehrheit (ja nein : Nat) (v : Bool) (h : nein < ja) (hv : v = false → nein ≠ 0) :
    lfBeschluss ja nein v = .ja := by
  unfold lfBeschluss
  have hj : ja ≠ 0 := by omega
  cases v with
  | true => simp [h, hj]
  | false => simp [h, hv rfl]

/-- Ohne Gleichstand gibt die Disziplinarkommission keine Entscheidung nach dieser Regel: `offen`. -/
theorem dkGleichstand_ohne_gleichheit (ja nein : Nat) (v : Bool) (h : ja ≠ nein) : dkGleichstand ja nein v = .offen := by
  unfold dkGleichstand
  split <;> first | rfl | simp [h]

/-- Übergang § 18a Abs 1: Mitglieder, die vor dem 1. Jänner 2019 bestellt wurden und am 1. Jänner 2019 im Amt sind, bleiben bis
    31. August 2019. `nichtAusgeschieden`: Das Mitglied ist bis zum Tag `am` nicht ausgeschieden (§ 18a Abs 1 Satz 4, § 8 Abs 2).
    Die Eingaben sind Tatsachen; `false` heißt nur, dass § 18a das Verbleiben nicht anordnet. -/
def uebergangBleibtFestgestellt (bestelltVor2019 imAmt2019 nichtAusgeschieden : Bool) (am : Datum) : Bool :=
  bestelltVor2019 && imAmt2019 && nichtAusgeschieden && Datum.le ⟨2019, 1, 1⟩ am && Datum.le am ⟨2019, 8, 31⟩

/-- Am 31. August 2019 noch im Amt. -/
example : uebergangBleibtFestgestellt true true true ⟨2019, 8, 31⟩ = true := rfl

/-- Am 1. September 2019 nicht mehr. -/
example : uebergangBleibtFestgestellt true true true ⟨2019, 9, 1⟩ = false := rfl

/-- Nach 2019 bestellt: nicht von § 18a erfasst (`false` heißt hier nur ‚nicht erfasst‘). -/
example : uebergangBleibtFestgestellt false true true ⟨2019, 8, 1⟩ = false := rfl

/-- Ausgeschieden: § 18a hält das Mitglied nicht im Amt. -/
example : uebergangBleibtFestgestellt true true false ⟨2019, 5, 1⟩ = false := rfl

/-- Die erste Pflichtverletzung maßgebend (§ 12 Abs 1 Satz 2): der früheste Zeitpunkt der Liste. -/
def fruehere (a b : Datum) : Datum := if Datum.le a b then a else b

def ersteVerletzung : List Datum → Option Datum
  | [] => none
  | d :: ds => some (ds.foldl fruehere d)

example : ersteVerletzung [⟨2020, 5, 1⟩, ⟨2019, 3, 3⟩, ⟨2021, 1, 1⟩] = some ⟨2019, 3, 3⟩ := by decide

/-- Keine Pflichtverletzung, keine Gruppe: `none`. -/
example : ersteVerletzung [] = none := rfl

/-- Grenzen der Stichtage und der Abstimmung. -/
example : nominierungRechtzeitig 2023 ⟨2019, 1, 1⟩ = .ja ∧ ersatzFristWertung ⟨2018, 12, 31⟩ ⟨2019, 1, 1⟩ = .offen ∧
    ersatzFristWertung ⟨2019, 1, 1⟩ ⟨2019, 1, 1⟩ = .ja ∧
    vertreterVerhindertFestgestellt ⟨true, false, false⟩ = true ∧ lfBeschluss 1 3 true = .nein ∧
    uebergangBleibtFestgestellt true true true ⟨2018, 12, 31⟩ = false ∧
    uebergangBleibtFestgestellt true true true ⟨2019, 1, 1⟩ = true := by decide +kernel

end AustrianLawLean.WrLDHG
