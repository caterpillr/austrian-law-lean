import AustrianLawLean.ASVG.Berufskrankheit671

/-!
# Liste der Berufskrankheiten (Anlage 1 zum ASVG) und Altfälle 2024 (§ 798 ASVG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): Anl. 1 (`NOR40264384`), § 798 (`NOR40260729`), § 803 (`NOR40264383`).
Die Liste gilt in dieser Fassung; die Änderungen von 2024 gelten ab 1. März 2024 (§ 798 Abs 1, § 803 Abs 1 Z 3). Für die vier neuen Nummern (5.2.2, 5.2.3, 7.4.2, 7.7.1) wirkt die Liste auf frühere
Versicherungsfälle nur nach § 798 Abs 2; die übrigen früheren Fälle richten sich nach der damaligen Fassung, die hier nicht gerechnet wird.

Zitate:
* **Anlage 1 Nr 2.1:** „Hauterkrankungen, wenn und solange sie zur Aufgabe schädigender Tätigkeiten zwingen (eine Aufgabe der schädigenden Tätigkeit ist nicht erforderlich, wenn die Hautkrankheit eine Erscheinungsform einer Allgemeinerkrankung ist“
* **Anlage 1 Nr 4.3:** „nach mindestens dreijähriger regelmäßiger Tätigkeit unter Tag und bei anderen Personen nach mindestens dreijähriger regelmäßiger Tätigkeit in kniender oder hockender Stellung“
* **Anlage 1, Kapitel 6:** „nicht anwendbar, sofern die Krankheit und der verursachende Stoff unter „7. Maligne Erkrankungen“ angeführt sind“
* **Anlage 1, Kapitel 7:** „nicht anwendbar, sofern bereits zu einer Krankheit nach „6. Durch chemische Einwirkungen verursachte Krankheiten“ betreffend den selben verursachenden Stoff ein Antrag gestellt oder ein Verfahren von Amts wegen eingeleitet wurde“
* **§ 798 Abs 2 Satz 1 ASVG:** „so sind an ihn/sie oder an seine/ihre Hinterbliebenen die Leistungen der Unfallversicherung zu erbringen, wenn der Versicherungsfall nach dem 31. Dezember 1955 eingetreten ist.“
* **§ 798 Abs 2 Satz 2 ASVG:** „Die Leistungen sind frühestens ab 1. März 2024 zu erbringen, wenn der Antrag bis zum Ablauf des 28. Februar 2025 gestellt wird; wird der Antrag nach dem 28. Februar 2025 gestellt, so gebühren die Leistungen frühestens ab dem Tag der Antragstellung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (RIS Justiz, Rechtssätze unter der Norm ‚ASVG §177‘, 35 Treffer, alle gelesen, abgerufen am 30. Dezember 2026); § 798: 0 Treffer. Volltextsuche, VwGH und VfGH
nicht abgefragt. Die Rechtssätze nennen die frühere Nummerierung (Nr 19, 30, 33, 46; heute 2.1, 1.6, 5.1.1, 3.3).
* RS0084346: »Die Aufgabe der schädigenden Erwerbstätigkeit ist daher Voraussetzung für den Eintritt des Versicherungsfalles, sie bildet ein Tatbestandsmerkmal dieser beiden Berufskrankheiten.«
* RS0134626: »Ein Versicherungsschutz dafür besteht nur bei Vorliegen der Voraussetzungen des § 177 ASVG iVm der Anlage 1.« (Infektionskrankheiten; ausgenommen Ansteckung durch ein unfallartiges Ereignis)
* RS0084375: »Die Bezeichnung einer bestimmten Krankheit als Berufskrankheit bedeutet nur, dass sie rechtlich generell geeignet ist, eine Berufskrankheit zu sein, stellt jedoch - von der Beweislast aus gesehen - keine Kausalitätsvermutung auf.«
* RS0130959: »Mit der Ausübung einer Berufstätigkeit in einem Unternehmen der Land‑ und Forstwirtschaft ist ein signifikant höheres Risiko, sich eine FSME oder Borreliose zuzuziehen, verbunden.«

## Befunde

* **Manche Krankheiten nur mit Aufgabe der Arbeit (`asvg_anl1_aufgabe_noetig`):** Hauterkrankungen und allergisches Asthma zählen nur, wenn sie zur Aufgabe
  der schädigenden Tätigkeit zwingen (Wortlaut) und diese Tätigkeit auch aufgegeben ist (RS0084346).
* **Nicht jeder Betrieb (`asvg_anl1_unternehmen`):** Infektionskrankheiten zählen nur in den genannten Einrichtungen und vergleichbar gefährdeten Unternehmen.

## Annahmen und Lesarten

* Die Voraussetzungen sind die der Liste; dass die Krankheit durch die Beschäftigung verursacht ist (§ 177 Abs 1), bleibt Eingabe von `ASVG.Arbeitsunfall.berufskrankheit`
  (`voraussetzungen` liefert dort den Parameter `voraussetzungenErfuellt`).
* Die Bezeichnungen der Krankheiten sind gekürzt wiedergegeben; maßgeblich ist der Wortlaut der Anlage. Die Ursache, die die Bezeichnung nennt (etwa ‚durch Asbest‘),
  gehört zur Krankheit und ist mit der Verursachung zu prüfen.
* Ob ein Ausschluss bei Kapitel 6 und 7 vorliegt (Vorrang des anderen Kapitels, Nr 5.3.1 und 3.1), sind Eingaben; `voraussetzungen` rechnet sie mit.
* Nr 1.6 und 2.1: Der Wortlaut sagt ‚zur Aufgabe schädigender Tätigkeiten zwingen‘; dass die Tätigkeit tatsächlich aufgegeben sein muss, steht nicht dort, sondern
  kommt aus OGH RS0084346. Deshalb sind es zwei Eingaben (`aufgabeDerTaetigkeitErzwungen`, `taetigkeitAufgegeben`).
* ‚Regelmäßige Tätigkeit‘ beim Meniskus ist in Monaten zu erfassen; drei Jahre sind 36 Monate.
* Die Nummern 5.2.4, 5.2.5 und 6.2.11 bis 6.2.15 wurden mit Wirkung vom 1. März 2024 geändert (§ 803 Abs 1 Z 3); das Modell benützt die heutige Nummerierung.
* Die Einzelfallfeststellung nach § 177 Abs 2 gilt für Krankheiten außerhalb der Liste und steht in `ASVG.Arbeitsunfall`.

## Nicht modelliert

* @nicht-modelliert 10008147/anl1/t1/satz1-13: Inhaltsverzeichnis und Überschriften der Liste; kein eigener Rechtssatz.
* @nicht-modelliert 10008147/anl1/t1/satz32: Überschrift ‚Lärm‘.
* @nicht-modelliert 10008147/anl1/t1/satz34: Überschrift ‚Mechanische Einwirkungen‘.
* @nicht-modelliert 10008147/anl1/t1/satz40: Überschrift ‚Strahlen‘.
* @nicht-modelliert 10008147/anl1/t1/satz43: Überschrift ‚Metalle und Metalloide‘.
* @nicht-modelliert 10008147/anl1/t1/satz54: Überschrift ‚Lösemittel‘.
* @nicht-modelliert 10008147/anl1/t1/satz70: Überschrift ‚Maligne Erkrankungen der Lunge‘.
* @nicht-modelliert 10008147/anl1/t1/satz80: Überschrift ‚Maligne Erkrankungen des Bluts‘.
* @nicht-modelliert 10008147/anl1/t1/satz84: Überschrift ‚Niere und ableitende Harnwege‘.
* @nicht-modelliert 10008147/anl1/t1/satz88: Überschrift ‚Haut‘.
* @nicht-modelliert 10008147/anl1/t1/satz91: Überschrift ‚HNO-Bereich‘.
* @nicht-modelliert 10008147/anl1/t1/satz94: Überschrift ‚hepatobiliäres System‘.
* @nicht-modelliert 10008147/anl1/t1/satz98: Überschrift ‚Geschlechtsorgane‘.
* @nicht-modelliert 10008147/p798/abs1: Inkrafttreten der §§ 177, 363 und der Anlage 1 mit 1. März 2024; die Liste ist in der heutigen Fassung modelliert.
* @nicht-modelliert 10008147/p803/abs1/z3/satz1-2: Rückwirkende Nummerierung der Anlage 1 mit 1. März 2024 (siehe Annahmen).

## Mutationstest

`tools/mutiere.py`, 30. Dezember 2026: 637 Mutanten über das ganze Modul, alle gültig und getötet; nach den Änderungen an den Voraussetzungen
und Ausschlüssen dort erneut (`voraussetzungen`, `bedingungErfuellt`, `kapitelZulaessig`, `andereNummerZulaessig`): 34 Mutanten, alle getötet. Im ersten Lauf überlebten vor allem Änderungen an Nummern, Unternehmen und Bedingungen einzelner Einträge;
dagegen stehen nun `asvg_anl1_nummern`, `asvg_anl1_beschraenkte_eintraege`, `asvg_anl1_bedingte_eintraege` und `asvg_anl1_neu2024`
(Abschriften zum Gegenlesen, keine eigene Rechtsaussage). Die Bezeichnungen der Krankheiten werden von keinem Satz geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anlage 1 ASVG (Berufskrankheiten), § 798 Abs 2, OGH RS0084346, RS0134626 | `asvg_anl1_aufgabe_noetig`, `asvg_anl1_unternehmen`, `asvg_798_altfall`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Berufskrankheitenliste

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Nummer der Liste, etwa 5.2.2 oder 2.1 (dritte Stelle 0). -/
structure Nummer where
  a : Nat
  b : Nat
  c : Nat
  deriving DecidableEq, Repr

/-- Spalte 3: in welchen Unternehmen die Krankheit zählt. -/
inductive Unternehmen where
  | alle
  | hartmetall
  | gesundheitUndVergleichbare
  | tierkontakt
  | landForstUndVergleichbare
  | bergbauStollenTunnel
  | glasEisenMetall
  | chemischeIndustrie
  | holzverarbeitung
  deriving DecidableEq, Repr

/-- Die Zusatzbedingung, die die Liste an die Krankheit knüpft. -/
inductive Bedingung where
  | keine
  /-- Objektiv feststellbare Leistungsminderung von Atmung oder Kreislauf (Nr 1.7: und). -/
  | leistungsminderung
  /-- Wenn und solange sie zur Aufgabe schädigender Tätigkeiten zwingt. -/
  | zwingtZurAufgabe
  /-- Wie `zwingtZurAufgabe`; keine Aufgabe nötig, wenn die Hautkrankheit Erscheinungsform einer Allgemeinerkrankung durch Stoffe der Liste ist (6. und 7.4.). -/
  | zwingtZurAufgabeHaut
  /-- Objektiver Funktionsverlust der Lunge und bestimmender Einfluss des Antigens bei der Erwerbsarbeit. -/
  | antigenBestimmend
  /-- Mindestens drei Jahre regelmäßige Tätigkeit (unter Tag oder kniend/hockend). -/
  | dreiJahre
  /-- Regelmäßige, nach Dauer und Ausmaß erhebliche Exposition. -/
  | expositionErheblich
  deriving DecidableEq, Repr

structure Eintrag where
  nummer : Nummer
  krankheit : String
  unternehmen : Unternehmen
  bedingung : Bedingung
  deriving DecidableEq, Repr

private def e (a b c : Nat) (k : String) (u : Unternehmen) (bed : Bedingung) : Eintrag := ⟨⟨a, b, c⟩, k, u, bed⟩

/-- Die Liste der Anlage 1 (73 Einträge).

    @key 10008147/anl1/t1/satz14
    @key 10008147/anl1/t1/satz15
    @key 10008147/anl1/t1/satz16
    @key 10008147/anl1/t1/satz17
    @key 10008147/anl1/t1/satz18
    @key 10008147/anl1/t1/satz19
    @key 10008147/anl1/t1/satz20
    @key 10008147/anl1/t1/satz21
    @key 10008147/anl1/t1/satz22
    @key 10008147/anl1/t1/satz23
    @key 10008147/anl1/t1/satz24
    @key 10008147/anl1/t1/satz25
    @key 10008147/anl1/t1/satz26
    @key 10008147/anl1/t1/satz27
    @key 10008147/anl1/t1/satz28
    @key 10008147/anl1/t1/satz29
    @key 10008147/anl1/t1/satz30
    @key 10008147/anl1/t1/satz31
    @key 10008147/anl1/t1/satz33
    @key 10008147/anl1/t1/satz35
    @key 10008147/anl1/t1/satz36
    @key 10008147/anl1/t1/satz37
    @key 10008147/anl1/t1/satz38
    @key 10008147/anl1/t1/satz39
    @key 10008147/anl1/t1/satz41
    @key 10008147/anl1/t1/satz42
    @key 10008147/anl1/t1/satz44
    @key 10008147/anl1/t1/satz45
    @key 10008147/anl1/t1/satz46
    @key 10008147/anl1/t1/satz47
    @key 10008147/anl1/t1/satz48
    @key 10008147/anl1/t1/satz49
    @key 10008147/anl1/t1/satz50
    @key 10008147/anl1/t1/satz51
    @key 10008147/anl1/t1/satz52
    @key 10008147/anl1/t1/satz53
    @key 10008147/anl1/t1/satz55
    @key 10008147/anl1/t1/satz56
    @key 10008147/anl1/t1/satz57
    @key 10008147/anl1/t1/satz58
    @key 10008147/anl1/t1/satz59
    @key 10008147/anl1/t1/satz60
    @key 10008147/anl1/t1/satz61
    @key 10008147/anl1/t1/satz62
    @key 10008147/anl1/t1/satz63
    @key 10008147/anl1/t1/satz64
    @key 10008147/anl1/t1/satz65
    @key 10008147/anl1/t1/satz66
    @key 10008147/anl1/t1/satz67
    @key 10008147/anl1/t1/satz68
    @key 10008147/anl1/t1/satz69
    @key 10008147/anl1/t1/satz71
    @key 10008147/anl1/t1/satz72
    @key 10008147/anl1/t1/satz73
    @key 10008147/anl1/t1/satz74
    @key 10008147/anl1/t1/satz75
    @key 10008147/anl1/t1/satz76
    @key 10008147/anl1/t1/satz77
    @key 10008147/anl1/t1/satz78
    @key 10008147/anl1/t1/satz79
    @key 10008147/anl1/t1/satz81
    @key 10008147/anl1/t1/satz82
    @key 10008147/anl1/t1/satz83
    @key 10008147/anl1/t1/satz85
    @key 10008147/anl1/t1/satz86
    @key 10008147/anl1/t1/satz87
    @key 10008147/anl1/t1/satz89
    @key 10008147/anl1/t1/satz90
    @key 10008147/anl1/t1/satz92
    @key 10008147/anl1/t1/satz93
    @key 10008147/anl1/t1/satz95
    @key 10008147/anl1/t1/satz96
    @key 10008147/anl1/t1/satz97
    @key 10008147/anl1/t1/satz99
    @key 10008147/anl1/t1/satz100 -/
def liste : List Eintrag := [
  e 1 1 0 "Staublungenerkrankungen (Silikose oder Silikatose)" .alle .leistungsminderung,
  e 1 2 0 "Siliko-Tuberkulose" .alle .keine,
  e 1 3 0 "Asbestose" .alle .leistungsminderung,
  e 1 4 0 "Lunge durch Aluminium" .alle .keine,
  e 1 5 0 "Lungenfibrose durch Hartmetallstaub" .hartmetall .keine,
  e 1 6 0 "Allergisches Asthma bronchiale samt Rhinopathie" .alle .zwingtZurAufgabe,
  e 1 7 0 "Atemwege durch chemisch-irritative oder toxische Stoffe" .alle .leistungsminderung,
  e 1 8 0 "Exogen-allergische Alveolitis" .alle .antigenBestimmend,
  e 1 9 0 "Atemwege durch Rohbaumwoll- oder Flachsstaub" .alle .keine,
  e 2 1 0 "Hauterkrankungen" .alle .zwingtZurAufgabeHaut,
  e 3 1 0 "Infektionskrankheiten" .gesundheitUndVergleichbare .keine,
  e 3 2 0 "Von Tieren auf Menschen übertragbare Krankheiten" .tierkontakt .keine,
  e 3 3 0 "Durch Zeckenbiss übertragbare Krankheiten" .landForstUndVergleichbare .keine,
  e 3 4 0 "Tropenkrankheiten, Fleckfieber" .alle .keine,
  e 3 5 0 "Wurmkrankheit der Bergleute" .bergbauStollenTunnel .keine,
  e 4 1 0 "Schleimbeutel, Sehnenscheiden, Sehnen- und Muskelansätze" .alle .keine,
  e 4 2 0 "Abrissbrüche der Wirbeldornfortsätze" .alle .keine,
  e 4 3 0 "Meniskusschäden" .alle .dreiJahre,
  e 5 1 1 "Lärmschwerhörigkeit" .alle .keine,
  e 5 2 1 "Vibrationsbedingte Erkrankungen" .alle .keine,
  e 5 2 2 "Hypothenar-/Thenar-Hammersyndrom" .alle .keine,
  e 5 2 3 "Fokale Dystonie bei Instrumentalmusikerinnen und Instrumentalmusikern" .alle .keine,
  e 5 2 4 "Arbeit in Druckluft" .alle .keine,
  e 5 2 5 "Druckschädigung der Nerven" .alle .keine,
  e 5 3 1 "Ionisierende Strahlen" .alle .keine,
  e 5 3 2 "Grauer Star" .glasEisenMetall .keine,
  e 6 1 1 "Blei" .alle .keine,
  e 6 1 2 "Phosphor" .alle .keine,
  e 6 1 3 "Quecksilber" .alle .keine,
  e 6 1 4 "Arsen" .alle .keine,
  e 6 1 5 "Mangan" .alle .keine,
  e 6 1 6 "Cadmium" .alle .keine,
  e 6 1 7 "Beryllium" .alle .keine,
  e 6 1 8 "Chrom" .alle .keine,
  e 6 1 9 "Vanadium" .alle .keine,
  e 6 1 10 "Nickel" .alle .keine,
  e 6 2 1 "Benzol, Homologe, Styrol" .alle .keine,
  e 6 2 2 "Nitro- und Aminoverbindungen des Benzols" .alle .keine,
  e 6 2 3 "Halogen-Kohlenwasserstoffe" .alle .keine,
  e 6 2 4 "Salpetersäureester" .alle .keine,
  e 6 2 5 "Schwefelkohlenstoff" .alle .keine,
  e 6 2 6 "Schwefelwasserstoff" .alle .keine,
  e 6 2 7 "Kohlenmonoxid" .alle .keine,
  e 6 2 8 "Fluorose" .alle .keine,
  e 6 2 9 "Zähne durch Säuren" .alle .keine,
  e 6 2 10 "Hornhaut durch Benzochinon" .chemischeIndustrie .keine,
  e 6 2 11 "Dimethylformamid" .alle .keine,
  e 6 2 12 "Butyl-, Methyl- und Isopropylalkohol" .alle .keine,
  e 6 2 13 "Phenole und Katechole" .alle .keine,
  e 6 2 14 "Halogenierte Alkyl-, Aryl- oder Alkylaryloxide" .alle .keine,
  e 6 2 15 "Polyneuropathie oder Enzephalopathie durch organische Lösungsmittel" .alle .expositionErheblich,
  e 7 1 1 "Rippenfell-, Herzbeutel-, Bauchfellkrebs durch Asbest" .alle .keine,
  e 7 1 2 "Lungenkrebs durch Asbest" .alle .keine,
  e 7 1 3 "Lungenkrebs durch Siliziumdioxid bei Silikose" .alle .keine,
  e 7 1 4 "Lungenkrebs durch Chrom VI" .alle .keine,
  e 7 1 5 "Atemwegs- und Lungenkrebs durch Nickel" .alle .keine,
  e 7 1 6 "Lungenkrebs durch Arsen" .alle .keine,
  e 7 1 7 "Lungenkrebs durch Cadmium" .alle .keine,
  e 7 1 8 "Lungenkrebs durch Beryllium" .alle .keine,
  e 7 1 9 "Lungenkrebs durch ionisierende Strahlen" .alle .keine,
  e 7 2 1 "Blut und lymphatisches System durch Benzol" .alle .keine,
  e 7 2 2 "Blutkrebs durch ionisierende Strahlen" .alle .keine,
  e 7 3 1 "Harnwege durch aromatische Amine" .alle .keine,
  e 7 3 2 "Nierenkrebs durch Cadmium" .alle .keine,
  e 7 3 3 "Nierenkrebs durch Trichlorethen" .alle .keine,
  e 7 4 1 "Hautkrebs durch Ruß, Teer, Pech, Mineralöle und ähnliche Stoffe" .alle .keine,
  e 7 4 2 "Plattenepithelkarzinom und aktinische Keratosen durch UV-Licht" .alle .keine,
  e 7 5 1 "Adenokarzinome der Nase durch Hartholzstaub" .holzverarbeitung .keine,
  e 7 5 2 "Kehlkopfkrebs durch Asbest" .alle .keine,
  e 7 6 1 "Hepatozelluläres Karzinom bei Hepatitis B, C" .gesundheitUndVergleichbare .keine,
  e 7 6 2 "Leberkrebs durch Vinylchlorid" .alle .keine,
  e 7 7 1 "Ovarialkarzinom nach Asbestexposition" .alle .keine,
  e 8 1 0 "Anaphylaktische Reaktionen nach Latex-Exposition" .alle .keine]

/-- Der Eintrag zu einer Nummer. -/
def eintrag (n : Nummer) : Option Eintrag := liste.find? (·.nummer = n)

/-- Spalte 3: Passt das Unternehmen? Bei ‚Alle Unternehmen‘ immer; sonst die Eingabe `imBezeichneten` (dazu zählt die vergleichbare Gefährdung). -/
def unternehmenPasst (u : Unternehmen) (imBezeichneten : Wertung) : Wertung :=
  if u = .alle then ja else imBezeichneten

/-- Die Tatsachen zur Zusatzbedingung. -/
structure Zusatz where
  leistungsminderung : Wertung
  aufgabeDerTaetigkeitErzwungen : Wertung
  /-- Die schädigende Tätigkeit ist tatsächlich aufgegeben (RS0084346, nicht im Wortlaut der Anlage). -/
  taetigkeitAufgegeben : Wertung
  /-- Hautkrankheit als Erscheinungsform einer Allgemeinerkrankung durch Stoffe der Liste (Nr 2.1). -/
  erscheinungAllgemeinerkrankung : Wertung
  funktionsverlustUndAntigen : Wertung
  /-- Monate regelmäßiger Tätigkeit unter Tag oder kniend/hockend (Nr 4.3); `bergmann`: unter Tag, sonst kniend/hockend. -/
  meniskusMonate : Nat
  expositionErheblich : Wertung
  /-- Kapitel 6: Krankheit und Stoff stehen auch unter Kapitel 7. -/
  unter7Angefuehrt : Wertung
  /-- Kapitel 7: zum selben Stoff ist nach Kapitel 6 schon ein Antrag gestellt oder ein Verfahren eingeleitet. -/
  nach6BereitsBeantragt : Wertung
  /-- Nr 7.2.2: die Krankheit ist schon nach 5.3.1 gemeldet oder das Verfahren eingeleitet. -/
  nach531 : Wertung
  /-- Nr 7.6.1: die Hepatitis B oder C ist schon nach 3.1 gemeldet oder das Verfahren eingeleitet. -/
  nach31 : Wertung

/-- Ist die Zusatzbedingung erfüllt?

    @key 10008147/anl1/t1/satz23
    @key 10008147/anl1/t1/satz31 -/
def bedingungErfuellt (z : Zusatz) : Bedingung → Wertung
  | .keine => ja
  | .leistungsminderung => z.leistungsminderung
  | .zwingtZurAufgabe => und z.aufgabeDerTaetigkeitErzwungen z.taetigkeitAufgegeben
  | .zwingtZurAufgabeHaut => oder (und z.aufgabeDerTaetigkeitErzwungen z.taetigkeitAufgegeben) z.erscheinungAllgemeinerkrankung
  | .antigenBestimmend => z.funktionsverlustUndAntigen
  | .dreiJahre => ofBool (36 ≤ z.meniskusMonate)
  | .expositionErheblich => z.expositionErheblich

/-- Kapitel 6 gilt nicht, wenn Krankheit und Stoff unter Kapitel 7 stehen; Kapitel 7 nicht, wenn nach Kapitel 6 zum selben Stoff schon ein Antrag
    gestellt oder ein Verfahren eingeleitet wurde. `nein` heißt: ausgeschlossen.

    @key 10008147/anl1/t1/satz42
    @key 10008147/anl1/t1/satz69 -/
def kapitelZulaessig (n : Nummer) (unter7Angefuehrt nach6BereitsBeantragt : Wertung) : Wertung :=
  if n.a = 6 then nicht unter7Angefuehrt else if n.a = 7 then nicht nach6BereitsBeantragt else ja

/-- Die besonderen Ausschlüsse in den Nummern 7.2.2 (schon nach 5.3.1 gemeldet oder von Amts wegen eingeleitet) und 7.6.1 (Hepatitis B, C schon nach 3.1).
    `nein` heißt: ausgeschlossen.

    @key 10008147/anl1/t1/satz82
    @key 10008147/anl1/t1/satz95 -/
def andereNummerZulaessig (n : Nummer) (nach531 nach31 : Wertung) : Wertung :=
  if n = ⟨7, 2, 2⟩ then nicht nach531 else if n = ⟨7, 6, 1⟩ then nicht nach31 else ja

/-- Die Voraussetzungen der Liste für die Nummer `n` samt den Ausschlüssen (§ 177 Abs 1, Parameter `voraussetzungenErfuellt` in
    `ASVG.Arbeitsunfall.berufskrankheit`); `none`: die Nummer steht nicht in der Liste. -/
def voraussetzungen (n : Nummer) (imBezeichneten : Wertung) (z : Zusatz) : Option Wertung :=
  (eintrag n).map fun x => und (und (unternehmenPasst x.unternehmen imBezeichneten) (bedingungErfuellt z x.bedingung))
    (und (kapitelZulaessig n z.unter7Angefuehrt z.nach6BereitsBeantragt) (andereNummerZulaessig n z.nach531 z.nach31))

/-! ## § 798 Abs 2: Krankheiten, die erst 2024 aufgenommen wurden -/

/-- § 798 Abs 2 Satz 1: erst durch BGBl I Nr 18/2024 aufgenommen.

    @key 10008147/p798/abs2/satz1 -/
def neu2024 (n : Nummer) : Bool := n = ⟨5, 2, 2⟩ || n = ⟨5, 2, 3⟩ || n = ⟨7, 4, 2⟩ || n = ⟨7, 7, 1⟩

/-- § 798 Abs 2 Satz 1: Erfasst die Altfallregel den Fall (dieselbe Struktur wie § 671 Abs 3, `ASVG.Berufskrankheit671.erfasst`)?
    `leidetAm1Maerz2024` oder `davorGestorben`, Versicherungsfall nach dem 31. Dezember 1955. `none`: nicht einschlägig.

    @key 10008147/p798/abs2/satz1 -/
def erfasst798 (n : Nummer) (leidetAm1Maerz2024 davorGestorben : Bool) (versicherungsfall : Datum) : Option Wertung :=
  Berufskrankheit671.erfasst (ofBool (neu2024 n)) leidetAm1Maerz2024 davorGestorben versicherungsfall

/-- § 798 Abs 2 Satz 2: frühester Beginn der Leistungen: bei Antrag bis 28. Februar 2025 der 1. März 2024, sonst der Antragstag.

    @key 10008147/p798/abs2/satz2 -/
def fruehesterBeginn798 (antrag : Datum) : Datum :=
  if antrag.le ⟨2025, 2, 28⟩ then ⟨2024, 3, 1⟩ else antrag

/-! ## Sätze -/

/-- Alle Zusatztatsachen und Ausschlüsse verneint, außer den angegebenen Monaten. -/
private def keine (monate : Nat) : Zusatz := ⟨nein, nein, nein, nein, nein, monate, nein, nein, nein, nein, nein⟩

/-- **Satz (Aufgabe der Tätigkeit):** Hauterkrankung und allergisches Asthma zählen erst, wenn die Aufgabe erzwungen und erfolgt ist; bei der Haut zählt die Erscheinungsform einer
    Allgemeinerkrankung trotzdem. -/
theorem asvg_anl1_aufgabe_noetig :
    voraussetzungen ⟨2, 1, 0⟩ ja (keine 0) = some nein ∧ voraussetzungen ⟨1, 6, 0⟩ ja (keine 0) = some nein ∧
    voraussetzungen ⟨2, 1, 0⟩ nein { keine 0 with aufgabeDerTaetigkeitErzwungen := ja } = some nein ∧
    voraussetzungen ⟨1, 6, 0⟩ nein { keine 0 with taetigkeitAufgegeben := ja } = some nein ∧
    voraussetzungen ⟨2, 1, 0⟩ nein { keine 0 with aufgabeDerTaetigkeitErzwungen := ja, taetigkeitAufgegeben := ja } = some ja ∧
    voraussetzungen ⟨1, 6, 0⟩ nein { keine 0 with aufgabeDerTaetigkeitErzwungen := ja, taetigkeitAufgegeben := ja } = some ja ∧
    voraussetzungen ⟨2, 1, 0⟩ nein { keine 0 with erscheinungAllgemeinerkrankung := ja } = some ja ∧
    voraussetzungen ⟨1, 6, 0⟩ nein { keine 0 with erscheinungAllgemeinerkrankung := ja } = some nein ∧
    voraussetzungen ⟨1, 6, 0⟩ nein { keine 0 with aufgabeDerTaetigkeitErzwungen := offen, taetigkeitAufgegeben := ja } = some offen := by decide

/-- **Satz (Unternehmen):** Infektionskrankheiten zählen nicht in jedem Betrieb; Lärm in jedem. -/
theorem asvg_anl1_unternehmen :
    voraussetzungen ⟨3, 1, 0⟩ nein (keine 0) = some nein ∧ voraussetzungen ⟨3, 1, 0⟩ ja (keine 0) = some ja ∧
    voraussetzungen ⟨3, 1, 0⟩ offen (keine 0) = some offen ∧ voraussetzungen ⟨5, 1, 1⟩ nein (keine 0) = some ja ∧
    voraussetzungen ⟨9, 9, 9⟩ ja (keine 0) = none := by decide

/-- **Satz (Meniskus):** 35 Monate reichen nicht, 36 reichen. -/
theorem asvg_anl1_meniskus :
    voraussetzungen ⟨4, 3, 0⟩ nein (keine 35) = some nein ∧ voraussetzungen ⟨4, 3, 0⟩ nein (keine 36) = some ja := by decide

/-- **Satz (Zusatzbedingungen):** Silikose braucht die Leistungsminderung, Alveolitis den Funktionsverlust mit dem Antigen, die Polyneuropathie die erhebliche Exposition. -/
theorem asvg_anl1_zusatz :
    voraussetzungen ⟨1, 1, 0⟩ nein (keine 0) = some nein ∧
    voraussetzungen ⟨1, 1, 0⟩ nein { keine 0 with leistungsminderung := ja } = some ja ∧
    voraussetzungen ⟨1, 8, 0⟩ nein (keine 0) = some nein ∧
    voraussetzungen ⟨1, 8, 0⟩ nein { keine 0 with funktionsverlustUndAntigen := ja } = some ja ∧
    voraussetzungen ⟨6, 2, 15⟩ nein (keine 0) = some nein ∧
    voraussetzungen ⟨6, 2, 15⟩ nein { keine 0 with expositionErheblich := ja } = some ja := by decide

/-- **Satz (Zahl der Einträge und Eindeutigkeit):** Die Liste hat 73 Einträge, keine Nummer doppelt. -/
theorem asvg_anl1_nummern_eindeutig : liste.length = 73 ∧ (liste.map (·.nummer)).Nodup := by decide

/-- **Satz (Nummern der Liste):** Die Anlage 1 führt genau diese Nummern in dieser Reihenfolge. Abschrift zum Gegenlesen. -/
theorem asvg_anl1_nummern : liste.map (·.nummer) =
    [⟨1,1,0⟩, ⟨1,2,0⟩, ⟨1,3,0⟩, ⟨1,4,0⟩, ⟨1,5,0⟩, ⟨1,6,0⟩, ⟨1,7,0⟩, ⟨1,8,0⟩, ⟨1,9,0⟩, ⟨2,1,0⟩, ⟨3,1,0⟩, ⟨3,2,0⟩, ⟨3,3,0⟩,
     ⟨3,4,0⟩, ⟨3,5,0⟩, ⟨4,1,0⟩, ⟨4,2,0⟩, ⟨4,3,0⟩, ⟨5,1,1⟩, ⟨5,2,1⟩, ⟨5,2,2⟩, ⟨5,2,3⟩, ⟨5,2,4⟩, ⟨5,2,5⟩, ⟨5,3,1⟩, ⟨5,3,2⟩,
     ⟨6,1,1⟩, ⟨6,1,2⟩, ⟨6,1,3⟩, ⟨6,1,4⟩, ⟨6,1,5⟩, ⟨6,1,6⟩, ⟨6,1,7⟩, ⟨6,1,8⟩, ⟨6,1,9⟩, ⟨6,1,10⟩, ⟨6,2,1⟩, ⟨6,2,2⟩, ⟨6,2,3⟩,
     ⟨6,2,4⟩, ⟨6,2,5⟩, ⟨6,2,6⟩, ⟨6,2,7⟩, ⟨6,2,8⟩, ⟨6,2,9⟩, ⟨6,2,10⟩, ⟨6,2,11⟩, ⟨6,2,12⟩, ⟨6,2,13⟩, ⟨6,2,14⟩, ⟨6,2,15⟩,
     ⟨7,1,1⟩, ⟨7,1,2⟩, ⟨7,1,3⟩, ⟨7,1,4⟩, ⟨7,1,5⟩, ⟨7,1,6⟩, ⟨7,1,7⟩, ⟨7,1,8⟩, ⟨7,1,9⟩, ⟨7,2,1⟩, ⟨7,2,2⟩, ⟨7,3,1⟩, ⟨7,3,2⟩,
     ⟨7,3,3⟩, ⟨7,4,1⟩, ⟨7,4,2⟩, ⟨7,5,1⟩, ⟨7,5,2⟩, ⟨7,6,1⟩, ⟨7,6,2⟩, ⟨7,7,1⟩, ⟨8,1,0⟩] := by decide +kernel

/-- **Satz (Nur in bestimmten Unternehmen):** Genau diese Einträge sind auf Unternehmen beschränkt; alle anderen zählen in jedem Unternehmen. -/
theorem asvg_anl1_beschraenkte_eintraege :
    (liste.filter (fun x => decide (x.unternehmen ≠ .alle))).map (fun x => (x.nummer, x.unternehmen)) =
    [(⟨1,5,0⟩, .hartmetall), (⟨3,1,0⟩, .gesundheitUndVergleichbare), (⟨3,2,0⟩, .tierkontakt),
     (⟨3,3,0⟩, .landForstUndVergleichbare), (⟨3,5,0⟩, .bergbauStollenTunnel), (⟨5,3,2⟩, .glasEisenMetall),
     (⟨6,2,10⟩, .chemischeIndustrie), (⟨7,5,1⟩, .holzverarbeitung), (⟨7,6,1⟩, .gesundheitUndVergleichbare)] := by decide +kernel

/-- **Satz (Nur mit Zusatzbedingung):** Genau diese Einträge knüpfen eine weitere Bedingung an; alle anderen zählen ohne sie. -/
theorem asvg_anl1_bedingte_eintraege :
    (liste.filter (fun x => decide (x.bedingung ≠ .keine))).map (fun x => (x.nummer, x.bedingung)) =
    [(⟨1,1,0⟩, .leistungsminderung), (⟨1,3,0⟩, .leistungsminderung), (⟨1,6,0⟩, .zwingtZurAufgabe),
     (⟨1,7,0⟩, .leistungsminderung), (⟨1,8,0⟩, .antigenBestimmend), (⟨2,1,0⟩, .zwingtZurAufgabeHaut), (⟨4,3,0⟩, .dreiJahre),
     (⟨6,2,15⟩, .expositionErheblich)] := by decide +kernel

/-- **Satz (Neu seit 2024):** Genau vier Einträge sind neu, die § 798 Abs 2 für ältere Versicherungsfälle öffnet. -/
theorem asvg_anl1_neu2024 :
    (liste.filter (fun x => neu2024 x.nummer)).map (·.nummer) = [⟨5,2,2⟩, ⟨5,2,3⟩, ⟨7,4,2⟩, ⟨7,7,1⟩] := by decide +kernel

/-- **Satz (Kapitelvorrang):** Ein Kapitel-6-Fall ist ausgeschlossen, wenn Kapitel 7 ihn führt; Kapitel 7, wenn schon nach 6 beantragt; die Sondersätze 7.2.2 und 7.6.1. -/
theorem asvg_anl1_vorrang :
    kapitelZulaessig ⟨6, 1, 6⟩ ja nein = nein ∧ kapitelZulaessig ⟨6, 1, 6⟩ nein ja = ja ∧
    kapitelZulaessig ⟨7, 3, 2⟩ nein ja = nein ∧ kapitelZulaessig ⟨7, 3, 2⟩ ja nein = ja ∧ kapitelZulaessig ⟨5, 1, 1⟩ ja ja = ja ∧
    andereNummerZulaessig ⟨7, 2, 2⟩ ja nein = nein ∧ andereNummerZulaessig ⟨7, 6, 1⟩ nein ja = nein ∧
    andereNummerZulaessig ⟨7, 2, 2⟩ nein ja = ja ∧ andereNummerZulaessig ⟨7, 6, 1⟩ ja nein = ja ∧
    andereNummerZulaessig ⟨1, 1, 0⟩ ja ja = ja := by decide

/-- **Satz (Ausschlüsse in den Voraussetzungen):** Hepatitis, die schon nach 3.1 gemeldet ist, zählt nicht noch einmal nach 7.6.1; ebenso 7.2.2 nach 5.3.1
    und die beiden Kapitel untereinander. -/
theorem asvg_anl1_ausschluss :
    voraussetzungen ⟨7, 6, 1⟩ ja (keine 0) = some ja ∧ voraussetzungen ⟨7, 6, 1⟩ ja { keine 0 with nach31 := ja } = some nein ∧
    voraussetzungen ⟨7, 2, 2⟩ ja { keine 0 with nach531 := ja } = some nein ∧
    voraussetzungen ⟨7, 3, 2⟩ ja { keine 0 with nach6BereitsBeantragt := ja } = some nein ∧
    voraussetzungen ⟨6, 1, 6⟩ ja { keine 0 with unter7Angefuehrt := ja } = some nein ∧
    voraussetzungen ⟨6, 1, 6⟩ ja { keine 0 with unter7Angefuehrt := offen } = some offen := by decide

/-- **Satz (Altfall 2024):** Nur die vier neuen Nummern; Versicherungsfall nach 1955; Antragsfrist bis 28. Februar 2025. -/
theorem asvg_798_altfall :
    erfasst798 ⟨7, 7, 1⟩ true false ⟨1956, 1, 1⟩ = some ja ∧ erfasst798 ⟨7, 7, 1⟩ true false ⟨1955, 12, 31⟩ = none ∧
    erfasst798 ⟨5, 2, 2⟩ false true ⟨2000, 1, 1⟩ = some ja ∧ erfasst798 ⟨5, 2, 3⟩ false false ⟨2000, 1, 1⟩ = none ∧
    erfasst798 ⟨7, 4, 2⟩ true false ⟨2000, 1, 1⟩ = some ja ∧ erfasst798 ⟨5, 2, 4⟩ true false ⟨2000, 1, 1⟩ = none ∧
    fruehesterBeginn798 ⟨2025, 2, 28⟩ = ⟨2024, 3, 1⟩ ∧ fruehesterBeginn798 ⟨2025, 3, 1⟩ = ⟨2025, 3, 1⟩ := by decide

end AustrianLawLean.ASVG.Berufskrankheitenliste
