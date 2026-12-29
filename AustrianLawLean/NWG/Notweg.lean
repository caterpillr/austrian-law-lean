import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Notwegegesetz: Anspruch, Ausschlüsse, Leistungsfrist und Pfandrecht (RGBl. Nr. 140/1896)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, Gesetzesnummer 10001701. Modelliert: § 1 (`NOR40046868`, im RIS in der Fassung ab 1. Jänner 2005 geführt),
§ 2 (`NOR12021360`), § 4 (`NOR12021362`), § 8 (`NOR12021366`), § 14 (`NOR40046874`), § 15 (`NOR40046875`), § 16 (`NOR40046876`), § 29 Abs 2 (`NOR40046885`). Die Fassung des Bundesgesetzes
BGBl. I Nr. 112/2003 gilt für Anträge, die nach dem 31. Dezember 2004 eingebracht wurden (§ 29 Abs 2); ältere Verfahren sind nicht modelliert.

## Geltungsbeginn

§ 29 Abs 1: die Überschrift zu § 1 sowie §§ 9 bis 20, 21, 25, 26 und 28 in der Fassung BGBl. I Nr. 112/2003 treten mit 1. Jänner 2005 in Kraft.
§ 29 Abs 2: §§ 9 bis 20, 25 und 26 sind auf Verfahren anzuwenden, deren verfahrenseinleitender Antrag nach dem 31. Dezember 2004 eingebracht wurde;
ältere Verfahren gehen nach dem früheren Recht zu Ende. Das Modell rechnet `leistungsfristEndeFuer` (§ 14 Satz 1), `verlaengerungFuer` (§ 14 Satz 2) und
`pfandrechtW` (§ 16) nur für solche Anträge (`fassung`); für frühere Verfahren liefert `leistungsfristEndeFuer` `none`, `verlaengerungFuer` und `pfandrechtW` liefern `offen`. `nichtAusgeschlossenW`, `zulaessigW`
und `ortW` (§§ 1, 2, 4) sind ohne Stichtag modelliert, weil § 29 an ihnen keine Fassung neu festsetzt. Art. 31 betrifft nur Verordnungen.

## Modelliert

**Wörtlich zitiert (Auswahl):**
* § 1: „nicht die Voraussetzungen der Enteignung oder unentgeltlichen Gestattung“ (Satz 1), zur Wegeverbindung: „Weganlage (ein gebahnter Weg)“ und
  „ohne den Bestand einer Weganlage ausgeübte Weggerechtigkeit“ (Satz 2).
* § 2: „Das Begehren um Einräumung eines Nothweges ist unzulässig, wenn der Vortheil des Nothweges nicht die Nachtheile überwiegt“;
  „auffallende Sorglosigkeit des Grundeigenthümers“; „Zur Erzielung einer kürzeren als der bestehenden Wegeverbindung wird ein Nothweg nicht gewährt.“
* § 4 (Alinea 1 bis 3 des Paragraphen, so zitiert in § 11 Abs 3 und § 24): „nur insoweit eingeräumt werden, als durch denselben die regelmäßige
  Bewirtschaftung oder Benützung der zu belastenden Liegenschaften nicht unmöglich gemacht oder erheblich beeinträchtigt wird“; „Gebäude, geschlossene
  Hofräume“; „ist ausgeschlossen“.
* § 14: „Die Leistungsfrist für die Zahlung der Entschädigung beträgt vier Wochen ab Rechtskraft des Beschlusses“; „auf bis zu drei Jahre ab Rechtskraft des
  Beschlusses verlängern“; „besondere Härte“.
* § 15: „Nach Ablauf von vier Wochen nach Rechtskraft des Beschlusses über die Einräumung des Notwegs hat das Gericht von
  Amts wegen die Eintragung des Notwegs in das Grundbuch zu veranlassen.“ „Die Eintragung des Notwegs ist jedoch sogleich
  nach Rechtskraft des Beschlusses zu veranlassen, wenn dafür keine Entschädigung bestimmt worden ist.“
* § 16: „innerhalb von vier Wochen nach Rechtskraft“.
* § 8: „unterliegt nicht der Verjährung“ (Rechtsfolge; im Modell ohne Zeitrechnung, siehe „Nicht modelliert“).

**Modellierte Bestandteile:**
* `Fassung` und `fassung`: welche Fassung gilt, nach dem Antragsdatum (§ 29 Abs 2).
* `nichtAusgeschlossenW`: die Voraussetzungen des § 1 (Wegebedarf, kein vorrangiges Enteignungsverfahren) samt zwei Schranken der Rechtsprechung (Selbstvorsorge, Widmung).
* `zulaessigW`: die Ausschlüsse des § 2 (bloße Abkürzung, Vorteil gegen Nachteile, auffallende Sorglosigkeit).
* `ortW`: die örtlichen Ausschlüsse und Grenzen des § 4 Abs 2 und 3 (Gebäude, Hofräume, Gärten; erhebliche Beeinträchtigung; öffentliche Rücksichten).
* `begehrbarW`: alle drei zusammen (Kleene-Verknüpfung: ein feststehendes „nein“ schlägt ein offenes).
* `vierWochenEnde` und `leistungsfristEndeFuer`: das Ende der Leistungsfrist des § 14 Satz 1 und das Ende der Frist des § 16 (Wortlaut: vier Wochen).
* `verlaengerungNichtAusgeschlossenW`: die Verlängerung des § 14 Satz 2 (nur auf Antrag, höchstens drei Jahre, besondere Härte).
* `eintragungZuVeranlassenW`: der Zeitpunkt der Eintragung des Notwegs nach § 15.
* `pfandrechtW`: das Pfandrecht des § 16 (Entschädigung festgesetzt und nicht rechtzeitig nachgewiesen).

## Annahmen

* **Zählweise:** Der Tag der Rechtskraft zählt bei der Frist „vier Wochen ab Rechtskraft“ nicht mit; das Ende liegt am Tag 28 nach der Rechtskraft
  (Annahme; im Modell `Datum.plusTage 28`).
* **Antragsteller als Eigentümer:** § 1 gibt den Anspruch dem Eigentümer der Liegenschaft, die den Weg braucht (`Eigenthümer`). Das Modell prüft nicht,
  ob der Antragsteller Eigentümer ist; das ist eine Annahme.
* **§ 15:** Ob eine gerichtliche Wartefrist an einem freien Tag später abläuft, sagt das Gesetz nicht: Zwischen dem
  rechnerischen und dem verschobenen Ende ist `offen`.
* **Verschiebung des Fristendes:** Die Leistungsfrist des § 14 ist eine gesetzliche Frist von vier Wochen, die an die Rechtskraft des Beschlusses anknüpft
  und an deren Ende eine Zahlung steht. Es gilt Art 5 EuFrÜb
  (`Grundlagen.Fristende.Regel.zivilrecht`), wie in `Grundlagen/Fristende.lean` für Fristen dieser Art festgelegt. Das ist eine Lesart: § 14 selbst sagt
  nichts zur Verschiebung. Der Karfreitag ist als Feiertag offen (Kalender `argKalender .offen`).
  Dieselbe Lesart gilt für die vier Wochen des § 16.
* **Verlängerung nach vorn:** `verlaengerungNichtAusgeschlossenW` setzt voraus, dass `ende` nach dem Ende der vier Wochen liegt; das prüft die Funktion nicht.
* **Kalender:** Die Feiertage stammen aus dem Kalender des Moduls `Grundlagen/Fristende.lean` und sind für die Jahre des Kalenders gerechnet; die Beispiele liegen
  im Jahr 2026.
* **Drei Jahre:** „auf bis zu drei Jahre“ wird mit `Datum.plusJahre 3` gerechnet, der Jahrestag zählt noch (Lesart).
* **Wegebedarf:** „gänzlich“ mangelnde Wegeverbindung (`fehlt`) ist eine Tatsache; „unzulänglich“ ist eine Wertung (`unzulaenglich`).

## Frühjahr 2020

Die Leistungsfrist des § 14 ist eine Leistungsfrist; § 1 Abs 1 letzter Satz des 1. COVID-19-Justiz-Begleitgesetzes
(BGBl. I Nr. 16/2020) nimmt sie von der Unterbrechung aus, die Hemmung des § 2 betrifft nur Klagen, Anträge und Erklärungen.
Die Wartefrist des § 15 könnte unterbrochen gewesen sein: Ein `ja` für Tage bis zum neu gerechneten Ende (29. Mai 2020) ist
deshalb `offen`. Ob der Nachweis nach § 16 im Frühjahr 2020 rechtzeitig war, ist nicht geprüft; `pfandrechtW` nimmt ihn als
Eingabe.

## Befunde

* **§ 16 nennt eine eigene Frist von vier Wochen** und erwähnt die Verlängerung nach § 14 Satz 2 nicht; das Modell folgt dem Wortlaut. Ob der
  Nachweis rechtzeitig war, ist eine Eingabe (`pfandrechtW`); `vierWochenEnde` rechnet nur den letzten Tag.
* **Die Verlängerung hängt an einem Antrag.** Ohne Antrag gibt es nach § 14 Satz 2 keine Verlängerung; das ist feststehend und ergibt `nein`.
* **Der Ausschluss durch Gebäude, Hofräume und Gärten ist feststehend,** der Ausschluss durch erhebliche Beeinträchtigung ist eine Wertung.
* **Die Rechtsprechung verengt den Anspruch (§§ 1, 2) über den Wortlaut hinaus:** Die Möglichkeit der Selbstvorsorge schließt den Notstand aus (RS0071033), und
  maßgeblich ist die rechtlich zulässige, nicht die bloß tatsächliche Nutzung (RS0070989). Beides ist im Modell eine eigene Wertung
  (`selbstvorsorgeMoeglich`, `nutzungRechtlichMoeglich`; Satz `selbstvorsorge_schliesst_aus` für die erste).

## Rechtsprechung

Die Bestimmungen des Gesetzes sind nach RS0070966 einschränkend auszulegen.

* OGH RS0071033 (`ECLI:AT:OGH0002:1984:RS0071033`): Die Möglichkeit der Selbstvorsorge und die grob fahrlässig versäumte Gelegenheit dazu schließen den
  Notstand aus. Im Modell: `Wegebedarf.selbstvorsorgeMoeglich`.
* OGH RS0070989 (`ECLI:AT:OGH0002:1993:RS0070989`): Der Bedarf richtet sich nach der öffentlich-rechtlichen Widmung; eine angestrebte Umwidmung genügt nur,
  wenn konkret in naher Zukunft mit ihr zu rechnen ist und sie dem öffentlichen Recht nicht widerspricht. Im Modell: `Wegebedarf.nutzungRechtlichMoeglich`. Ebenso RS0070979 (`ECLI:AT:OGH0002:1964:RS0070979`, Bauparzelle).
* OGH RS0070994 (`ECLI:AT:OGH0002:1974:RS0070994`), RS0079860 (`ECLI:AT:OGH0002:1982:RS0079860`), RS0079863 (`ECLI:AT:OGH0002:1976:RS0079863`): Was eine ordentliche
  Bewirtschaftung oder Benützung ist (Nutzen nach Natur und Beschaffenheit, auch als Baugrund, Zufahrt mit dem Auto); Teil der Wertung `unzulaenglich`.
  Nach RS0052715 (`ECLI:AT:OGH0002:1995:RS0052715`) ist die Notwendigkeit eine Frage des Einzelfalls.
* OGH RS0071130 (`ECLI:AT:OGH0002:1977:RS0071130`): Auffallende Sorglosigkeit (§ 2) ist grobe Fahrlässigkeit. RS0071117, RS0118156, RS0118155
  (`ECLI:AT:OGH0002:2003:RS0118155`), RS0071051: Auch ein Käufer kann sorglos sein, der Erwerb ohne Anbindung allein
  schließt den Notweg aber nicht aus. Nach RS0071074 soll nur der schuldlose Erwerber geschützt werden. Teil der Wertung `sorglosigkeit`.
  Nach RS0142727 ist der Antrag nicht allein deshalb rechtsmissbräuchlich, weil im Bewusstsein des fehlenden Anschlusses gekauft wurde.
* OGH RS0118157 (`ECLI:AT:OGH0002:2003:RS0118157`): § 4 Abs 2 schließt den Notweg aus, wenn er die einheitliche Bewirtschaftung oder Benützung unmöglich machte oder
  erheblich erschwerte. Teil der Wertung `erheblichBeeintraechtigt`.
* OGH RS0071235 (`ECLI:AT:OGH0002:1956:RS0071235`), RS0125805: Der Schutz der Hausgärten (§ 4 Abs 3) hängt nicht an der Gartengröße und erfasst auch gewerblich
  genützte Gärten und als Vorgarten genützte Nutzungsflächen; Teil der Tatsache `durchEingefriedetenGarten`. Zum geschlossenen Hof: RS0071230.
* OGH RS0128862 (`ECLI:AT:OGH0002:2013:RS0128862`): Trifft der Bebauungsplan keine ausdrücklich dem Weg entsprechende Festlegung, ist er nicht schon deshalb zu versagen; Teil der
  Wertung `oeffentlicheRuecksichten`.
* OGH RS0135439 (`ECLI:AT:OGH0002:2025:RS0135439`): § 4 Abs 1 Satz 2 ergänzt die Abwägung des § 2; Teil der Wertung `vorteilUeberwiegt`.
* OGH RS0070896 (`ECLI:AT:OGH0002:1956:RS0070896`), RS0071034: Unter mehreren Eigentümern duldet grundsätzlich den Notweg, für den er am wenigsten empfindlich ist. Nicht modelliert.
* OGH RS0134373 (`ECLI:AT:OGH0002:2023:RS0134373`): Notweg über öffentliches Wassergut ist kein Fall des § 4 Abs 8 zweiter Fall WRG. Nicht modelliert.
* OGH 5 Ob 77/67, 31. Mai 1967, ECLI:AT:OGH0002:1967:0050OB00077.67.0531.000 (Entscheidungstext): Das Gericht muss zum Einwand der auffallenden Sorglosigkeit
  Stellung nehmen.

Abfragen nach Norm (Justiz, Rechtssätze): `NWG §1` 40 Treffer, `NWG §2` 34 Treffer, jeweils die zehn neuesten gelesen. `NWG §4` 17 Treffer (die zehn neuesten gelesen), `NWG §14`
1 Treffer (RS0071327, 1936, Gutachten zur Entschädigung nach der früheren Fassung), `NWG §16` 10 Treffer (alle zum Verfahren nach der früheren Fassung des
§ 16). Die übrigen Treffer sind nicht gelesen. Zur Verlängerung nach § 14 und zum Pfandrecht nach § 16 in der Fassung ab 2005 war keine Entscheidung darunter.

## Nicht modelliert

* § 4 Abs 1 (Bedürfnis als Maßstab für Art, Umfang und Richtung, geringstmögliche Belastung und Auslagen, Weganlagen möglichst einschränken):
  Gestaltung im Einzelfall; in die Abwägung des § 2 wirkt er nach RS0135439 hinein.
* § 3 (Art der Servitut), § 5 und § 6 (Höhe der Entschädigung, Schaden, Mehrauslagen der Wegerhaltung): Wertung im Einzelfall.
* § 7 (Übernahme des Grundes gegen Einlösungspreis, Wertverminderung): Wertung und Schätzung.
* § 9 bis § 13 (Verfahren vor dem Bezirksgericht, Antragsinhalt, Verhandlung, Stellungnahme der Verwaltungsbehörde, Einbeziehung weiterer
  Liegenschaften, Entscheidungsinhalt): Verfahrensrecht nach dem Außerstreitgesetz, nicht modelliert.
* § 14 Satz 3 (Verzinsung der Entschädigung bei Verlängerung).
* § 17 bis § 19 (Eigentumswechsel während des Verfahrens und danach): Rechtsnachfolge ohne Rechenregel.
* § 20 (Übernahme bei Zwangsversteigerung ohne Anrechnung), § 21 (Vorrang vor Steuern und Abgaben): Rangfragen, nicht modelliert.
* § 22 (gerichtlicher Erlag bei dinglichen Rechten Dritter, Sicherheitsbestätigung): Wertung der Sicherheit.
* § 23 und § 24 (Erweiterung, spätere Aufhebung oder Änderung der Servitut): Wertung der wichtigen Änderung der Verhältnisse und der Billigkeit.
* § 25 (Kosten; Interventionskosten der Verwaltungsbehörde): Notwendigkeit der Kosten ist Wertung.
* § 26 bis § 28 und Art. 31 (Vollstreckung nach der EO, Gebührenfreiheit, Inkrafttreten): kein eigener Regelungsgehalt für das Modell.
* § 8 (keine Verjährung): als Rechtsfolge in den Kopf aufgenommen, ohne Zeitrechnung im Modell.
* Verfahren und Fassung vor 1. Jänner 2005 (§§ 9 bis 20, 25, 26 in der früheren Fassung).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NWG.Notweg

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und nicht)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristfunktion argKalender rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (beruehrt2020 spaeter spaetestesEnde)

/-! ## Fassung nach dem Antragsdatum (§ 29 Abs 2) -/

/-- Die Fassung, die für einen Antrag gilt: `neu` für Anträge nach dem 31. Dezember 2004, sonst `vorher` (nicht modelliert). -/
inductive Fassung where
  | neu
  | vorher
  deriving DecidableEq, Repr

/-- Der erste Tag der neuen Fassung (§ 29 Abs 2 Satz 1). -/
def neueFassungAb : Datum := { jahr := 2005, monat := 1, tag := 1 }

/-- Ein Datum als Hilfsfunktion für Beispiele. -/
def tagDatum (j m t : Nat) : Datum := { jahr := j, monat := m, tag := t }

/-- Eingebracht nach dem 31. Dezember 2004 gilt die neue Fassung (`le neueFassungAb antrag`). -/
def fassung (antrag : Datum) : Fassung :=
  if Datum.le neueFassungAb antrag then .neu else .vorher

example : fassung (tagDatum 2005 1 1) = .neu := by decide
example : fassung (tagDatum 2004 12 31) = .vorher := by decide

/-! ## Anspruch auf Einräumung (§ 1) -/

/-- Der Wegebedarf nach § 1 Satz 1. `fehlt` ist eine Tatsache (gänzlich keine Wegeverbindung; nach Satz 2 zählt auch eine Weggerechtigkeit ohne
    Weganlage als Verbindung). `selbstvorsorgeMoeglich` (`ja`: der Eigentümer kann sich selbst helfen oder hat die Gelegenheit grob fahrlässig
    versäumt, RS0071033) und `nutzungRechtlichMoeglich` (`ja`: die Nutzung entspricht der Widmung oder eine Umwidmung ist konkret in naher Zukunft zu
    erwarten, die dem öffentlichen Recht nicht widerspricht, RS0070989) sind Schranken der Rechtsprechung. `unzulaenglich` ist eine Wertung (die
    Wegeverbindung erscheint unzulänglich). `andereRegelung` ist eine Wertung (Enteignung oder unentgeltliche Gestattung nach § 365 ABGB
    oder einem anderen Gesetz treten ein). -/
structure Wegebedarf where
  fehlt : Bool
  unzulaenglich : Wertung
  andereRegelung : Wertung
  selbstvorsorgeMoeglich : Wertung
  nutzungRechtlichMoeglich : Wertung

/-- Steht dem Begehren nach § 1 nichts entgegen? Notwendige Bedingung, keine Befugnis: `ja` heißt nur, dass der Wegebedarf besteht und kein
    anderes Verfahren vorgeht. -/
def nichtAusgeschlossenW (w : Wegebedarf) : Wertung :=
  und (if w.fehlt then .ja else w.unzulaenglich)
    (und (nicht w.andereRegelung) (und (nicht w.selbstvorsorgeMoeglich) w.nutzungRechtlichMoeglich))

example : nichtAusgeschlossenW ⟨true, .offen, .nein, .nein, .ja⟩ = .ja := by decide
example : nichtAusgeschlossenW ⟨false, .nein, .nein, .nein, .ja⟩ = .nein := by decide
example : nichtAusgeschlossenW ⟨false, .offen, .nein, .nein, .ja⟩ = .offen := by decide
example : nichtAusgeschlossenW ⟨true, .offen, .ja, .nein, .ja⟩ = .nein := by decide
example : nichtAusgeschlossenW ⟨true, .offen, .nein, .nein, .nein⟩ = .nein := by decide

/-- **Rechtsprechungssatz** (OGH RS0071033, `ECLI:AT:OGH0002:1984:RS0071033`): Kann sich der Eigentümer selbst helfen, gibt es auch bei gänzlich
    fehlender Wegeverbindung keinen Notweg. Der Wortlaut des § 1 nennt diese Schranke nicht. -/
theorem selbstvorsorge_schliesst_aus (w : Wegebedarf) (h : w.selbstvorsorgeMoeglich = .ja) : nichtAusgeschlossenW w = .nein := by
  obtain ⟨f, u, a, s, n⟩ := w
  subst h
  cases f <;> cases u <;> cases a <;> cases n <;> rfl

/-! ## Ausschlüsse (§ 2) -/

/-- Die Ausschlüsse des § 2. `kuerzer` (Tatsache): der Nothweg soll nur eine kürzere als die bestehende Wegeverbindung erzielen; dann „wird
    ein Nothweg nicht gewährt“. `vorteilUeberwiegt` (Wertung, `ja`): der Vorteil überwiegt die Nachteile für die belasteten Liegenschaften.
    `sorglosNachInkrafttreten` (Tatsache): die auffallende Sorglosigkeit des Grundeigentümers ist nach dem Inkrafttreten am 4. August 1896
    eingetreten; nur dann greift der Ausschluss durch `sorglosigkeit` (Wertung). -/
structure Zulaessigkeit where
  kuerzer : Bool
  vorteilUeberwiegt : Wertung
  sorglosNachInkrafttreten : Bool
  sorglosigkeit : Wertung

/-- Ist das Begehren nach § 2 zulässig? Eine kürzere Wegeverbindung gibt feststehend `nein`, auch bei offenen Wertungen. -/
def zulaessigW (z : Zulaessigkeit) : Wertung :=
  if z.kuerzer then .nein
  else und z.vorteilUeberwiegt (nicht (if z.sorglosNachInkrafttreten then z.sorglosigkeit else .nein))

example : zulaessigW ⟨true, .ja, true, .ja⟩ = .nein := by decide
example : zulaessigW ⟨true, .offen, true, .offen⟩ = .nein := by decide
example : zulaessigW ⟨false, .ja, true, .ja⟩ = .nein := by decide
example : zulaessigW ⟨false, .ja, false, .ja⟩ = .ja := by decide
example : zulaessigW ⟨false, .nein, false, .ja⟩ = .nein := by decide
example : zulaessigW ⟨false, .offen, true, .nein⟩ = .offen := by decide

/-- Ausgewiesen (entfaltet die Definition): Zur bloßen Abkürzung gibt es keinen Nothweg, unabhängig von allen Wertungen (§ 2 letzter Satz). -/
theorem kuerzer_schliesst_aus (z : Zulaessigkeit) (h : z.kuerzer = true) : zulaessigW z = .nein := by
  unfold zulaessigW
  simp [h]

/-! ## Örtliche Ausschlüsse und Grenzen (§ 4) -/

/-- Die Führung des Notwegs nach § 4 Abs 2 und 3. Tatsachen: `durchGebaeude`, `durchGeschlossenenHof`, `durchEingefriedetenGarten` (Garten bei einem Wohnhaus,
    eingefriedet zum Verhindern des Zutritts fremder Personen); diese Ausschlüsse stehen in der dritten Alinea. Wertungen:
    `erheblichBeeintraechtigt` (zweite Alinea: die regelmäßige Bewirtschaftung oder Benützung wird erheblich beeinträchtigt, `ja`) und
    `oeffentlicheRuecksichten` (dritte Alinea: öffentliche Rücksichten stehen entgegen, `ja`; § 11 Abs 3). -/
structure Fuehrung where
  durchGebaeude : Bool
  durchGeschlossenenHof : Bool
  durchEingefriedetenGarten : Bool
  erheblichBeeintraechtigt : Wertung
  oeffentlicheRuecksichten : Wertung

/-- Ist die Führung des Notwegs nach § 4 Abs 2 und 3 nicht ausgeschlossen? Die Tatsachen-Ausschlüsse geben feststehend `nein`; sonst darf die Beeinträchtigung nicht
    erheblich und den öffentlichen Rücksichten nichts entgegen sein. -/
def ortW (f : Fuehrung) : Wertung :=
  if f.durchGebaeude || f.durchGeschlossenenHof || f.durchEingefriedetenGarten then .nein
  else und (nicht f.erheblichBeeintraechtigt) (nicht f.oeffentlicheRuecksichten)

example : ortW ⟨true, false, false, .nein, .nein⟩ = .nein := by decide
example : ortW ⟨false, false, false, .nein, .nein⟩ = .ja := by decide
example : ortW ⟨false, false, false, .ja, .offen⟩ = .nein := by decide
example : ortW ⟨false, false, false, .offen, .nein⟩ = .offen := by decide
example : ortW ⟨false, true, false, .nein, .nein⟩ = .nein := by decide
example : ortW ⟨false, false, true, .nein, .nein⟩ = .nein := by decide

/-! ## Der Anspruch insgesamt -/

/-- Der Notweg ist nach §§ 1, 2 und 4 nicht ausgeschlossen. Eine Voraussetzung mit feststehendem `nein` entscheidet; ist keine
    feststehend, bleibt das Ergebnis `offen`, wo eine Wertung offen ist. -/
def begehrbarW (w : Wegebedarf) (z : Zulaessigkeit) (f : Fuehrung) : Wertung :=
  und (nichtAusgeschlossenW w) (und (zulaessigW z) (ortW f))

example : begehrbarW ⟨true, .ja, .nein, .nein, .ja⟩ ⟨false, .ja, false, .nein⟩ ⟨false, false, false, .nein, .nein⟩ = .ja := by decide
example : begehrbarW ⟨true, .offen, .nein, .nein, .ja⟩ ⟨true, .offen, false, .offen⟩ ⟨false, false, false, .offen, .offen⟩ = .nein := by decide
example : begehrbarW ⟨true, .ja, .nein, .offen, .ja⟩ ⟨false, .ja, false, .nein⟩ ⟨false, false, false, .nein, .nein⟩ = .offen := by decide

/-! ## Fristen (§ 14 Satz 1, § 16) -/

/-- „Vier Wochen ab Rechtskraft“: der Tag 28 nach der Rechtskraft (Zählweise als Annahme im Kopf), verschoben nach Art 5 EuFrÜb, wenn er auf einen
    freien Tag fällt (`Fristfunktion.zivilrecht`). Das Ergebnis ist `am` oder `offen` zwischen zwei Tagen (Karfreitag). Die
    Leistungsfrist wurde im Frühjahr 2020 nicht unterbrochen; für die Nachweisfrist des § 16 ist das nicht geprüft. -/
def vierWochenEnde (rechtskraft : Datum) : Ende :=
  Fristfunktion.ende Fristfunktion.zivilrecht (argKalender .offen) (rechtskraft.plusTage 28).toTag

/-- Das Ende der Leistungsfrist des § 14 Satz 1 für einen Antrag vom Tag `antrag`; `none` für ältere Verfahren (nicht modelliert). -/
def leistungsfristEndeFuer (antrag rechtskraft : Datum) : Option Ende :=
  match fassung antrag with
  | .neu => some (vierWochenEnde rechtskraft)
  | .vorher => none

example : leistungsfristEndeFuer (tagDatum 2025 3 1) (tagDatum 2026 2 28) = some (.am (tagDatum 2026 3 30).toTag) := by decide
example : leistungsfristEndeFuer (tagDatum 2026 3 1) (tagDatum 2026 3 6) = some (.offen (tagDatum 2026 4 3).toTag (tagDatum 2026 4 7).toTag) := by
  decide
example : leistungsfristEndeFuer (tagDatum 2004 12 31) (tagDatum 2004 12 1) = none := by decide

/-- § 14 Satz 2: Auf Antrag und bei besonderer Härte kann die Leistungsfrist auf bis zu drei Jahre ab Rechtskraft verlängert werden. `rechtskraft` und
    `ende` sind die Daten des Beschlusses und der verlängerten Frist; drei Jahre werden mit `Datum.plusJahre` gerechnet. Ohne Antrag oder wenn die Frist
    über drei Jahre hinausreicht, ist die Verlängerung ausgeschlossen (`nein`); sonst entscheidet die Härte (`haerte`, Wertung). -/
def verlaengerungNichtAusgeschlossenW (antrag : Bool) (haerte : Wertung) (rechtskraft ende : Datum) : Wertung :=
  if antrag && Datum.le ende (rechtskraft.plusJahre 3) then haerte else .nein

/-- Die Verlängerung nach § 14 Satz 2 für einen Antrag vom Tag `antragDatum`; für ältere Verfahren `offen` (nicht modelliert, § 29 Abs 2). -/
def verlaengerungFuer (antragDatum : Datum) (antrag : Bool) (haerte : Wertung) (rechtskraft ende : Datum) : Wertung :=
  match fassung antragDatum with
  | .vorher => .offen
  | .neu => verlaengerungNichtAusgeschlossenW antrag haerte rechtskraft ende

example : verlaengerungFuer (tagDatum 2026 3 1) true .ja (tagDatum 2026 3 1) (tagDatum 2029 3 1) = .ja := by decide
example : verlaengerungFuer (tagDatum 2004 12 31) true .ja (tagDatum 2004 12 1) (tagDatum 2007 12 1) = .offen := by decide

example : verlaengerungNichtAusgeschlossenW true .ja (tagDatum 2026 3 1) (tagDatum 2029 3 1) = .ja := by decide
example : verlaengerungNichtAusgeschlossenW true .ja (tagDatum 2026 3 1) (tagDatum 2029 3 2) = .nein := by decide
example : verlaengerungNichtAusgeschlossenW false .ja (tagDatum 2026 3 1) (tagDatum 2026 6 1) = .nein := by decide
example : verlaengerungNichtAusgeschlossenW true .offen (tagDatum 2026 3 1) (tagDatum 2026 9 1) = .offen := by decide

/-- Ausgewiesen (entfaltet die Definition): Nach mehr als drei Jahren ab Rechtskraft ist eine Verlängerung ausgeschlossen, auch bei Antrag und Härte. -/
theorem verlaengerung_ueber_drei_jahre (a : Bool) (h : Wertung) (rechtskraft ende : Datum)
    (hende : Datum.lt (rechtskraft.plusJahre 3) ende = true) :
    verlaengerungNichtAusgeschlossenW a h rechtskraft ende = .nein := by
  unfold verlaengerungNichtAusgeschlossenW
  have h2 : Datum.le ende (rechtskraft.plusJahre 3) = false := Datum.le_eq_false_of_lt ende (rechtskraft.plusJahre 3) hende
  simp [h2]

/-! ## Eintragung in das Grundbuch (§ 15) -/

/-- Der spätestmögliche Ablauf der Wartefrist des § 15, wenn sie im Frühjahr 2020 neu begonnen hat: 28 Tage ab dem 1. Mai 2020. -/
def wartefristNeubeginnEnde : Datum := ⟨2020, 5, 29⟩

/-- § 15: Hat das Gericht am Tag `tag` die Eintragung des Notwegs zu veranlassen (die Wartefrist ist abgelaufen)? Ohne bestimmte
    Entschädigung sogleich ab Rechtskraft, sonst nach Ablauf von vier Wochen; der erste Tag ist der des Antrags auf den Notweg
    (ältere Verfahren `offen`). Im Frühjahr 2020 siehe Dateikopf. -/
def eintragungZuVeranlassenW (antrag : Datum) (entschaedigungBestimmt : Bool) (rechtskraft tag : Datum) : Wertung :=
  match fassung antrag with
  | .vorher => .offen
  | .neu =>
    if Datum.lt tag rechtskraft then .nein
    else if !entschaedigungBestimmt then .ja
    else
      let ende := rechtskraft.plusTage 28
      match nicht (rechtzeitigMitOderOhneVerschiebung ende tag) with
      | .ja =>
        if beruehrt2020 rechtskraft ende && Datum.le tag (spaetestesEnde (spaeter ende wartefristNeubeginnEnde)) then .offen
        else .ja
      | w => w

/-- Vier Wochen nach dem 1. März 2027 (Ostermontag, 29. März): an diesem Tag noch nicht, am 30. März offen, am 31. März ja;
    ohne Entschädigung schon am Tag der Rechtskraft. -/
example : eintragungZuVeranlassenW (tagDatum 2026 1 1) true ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = .nein
    ∧ eintragungZuVeranlassenW (tagDatum 2026 1 1) true ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = .offen
    ∧ eintragungZuVeranlassenW (tagDatum 2026 1 1) true ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .ja
    ∧ eintragungZuVeranlassenW (tagDatum 2026 1 1) false ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja
    ∧ eintragungZuVeranlassenW (tagDatum 2026 1 1) false ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .nein
    ∧ eintragungZuVeranlassenW (tagDatum 2004 12 31) true ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ = .offen := by decide +kernel

/-- Frühjahr 2020: Rechtskraft am 2. März, die vier Wochen enden rechnerisch am 30. März; bis 29. Mai 2020 offen, danach ja. -/
example : eintragungZuVeranlassenW (tagDatum 2019 1 1) true ⟨2020, 3, 2⟩ ⟨2020, 4, 15⟩ = .offen
    ∧ eintragungZuVeranlassenW (tagDatum 2019 1 1) true ⟨2020, 3, 2⟩ ⟨2020, 5, 29⟩ = .offen
    ∧ eintragungZuVeranlassenW (tagDatum 2019 1 1) true ⟨2020, 3, 2⟩ ⟨2020, 5, 30⟩ = .ja := by decide +kernel

/-- § 16: Das Pfandrecht für die Entschädigung ist einzutragen, wenn die Entschädigung festgesetzt ist und der Nachweis der Berichtigung oder
    Hinterlegung der Entschädigung samt Zinsen nicht innerhalb von vier Wochen nach Rechtskraft erbracht ist. `nachweisRechtzeitig` (`ja`: innerhalb dieser Frist erbracht; verspätet ist `nein`) ist eine Tatsache, die der Aufrufer feststellt; `offen`, solange sie nicht feststeht. Die Frist ist im Wortlaut
    vier Wochen, auch wenn § 14 Satz 2 die Leistungsfrist verlängert hat (Wortlautfrage, Kopf). Für ältere Verfahren `offen`. -/
def pfandrechtW (antrag : Datum) (entschaedigungFestgesetzt : Bool) (nachweisRechtzeitig : Wertung) : Wertung :=
  match fassung antrag with
  | .vorher => .offen
  | .neu => if entschaedigungFestgesetzt then nicht nachweisRechtzeitig else .nein

example : pfandrechtW (tagDatum 2026 3 1) true .nein = .ja := by decide
example : pfandrechtW (tagDatum 2026 3 1) false .nein = .nein := by decide
example : pfandrechtW (tagDatum 2026 3 1) true .offen = .offen := by decide
example : pfandrechtW (tagDatum 2026 3 1) true .ja = .nein := by decide
example : pfandrechtW (tagDatum 2004 12 31) true .nein = .offen := by decide

end AustrianLawLean.NWG.Notweg
