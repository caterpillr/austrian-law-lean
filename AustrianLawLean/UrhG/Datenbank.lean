import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UrhG.Schutzdauer

/-!
# Geschützte Datenbanken (§§ 76c, 76d, 76e UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 76c (`NOR12040041`), § 76d (`NOR40241419`), § 76e (`NOR12040047`).

* **Schutz:** Wer wesentlich in Beschaffung, Überprüfung oder Darstellung investiert, hat das Recht an wesentlichen Teilen.
* **Frei:** privat bei nicht elektronisch einzeln zugänglichen Datenbanken, Wissenschaft und Unterricht ohne Erwerbszweck mit Quelle; daneben gelten nach § 76d Abs 5 unter anderem § 41, § 42 Abs 7, §§ 42d, 42g und 42h (Text- und
  Data-Mining), § 56f und § 57 Abs 3a (hier nicht gerechnet).
* **Dauer:** 15 Jahre; ein wesentlicher Umbau beginnt neu.
* **Vertrag:** Er darf harmlose Nutzung unwesentlicher Teile nicht verbieten.

* **Geltung:** Heutige Fassung; § 76d seit 1. Jänner 2022, §§ 76c und 76e seit 1. Jänner 1998. Datenbanken, deren Herstellung zwischen 1. Jänner 1983 und 31. Dezember 1997 abgeschlossen war, sind mit Frist ab 1. Jänner 1998 geschützt; ältere nicht. Wer überhaupt geschützt ist (§§ 97 bis 99c), ist nicht
  gerechnet.

Zitate:
* **§ 76c Abs 1 UrhG:** „Eine Datenbank (§ 40f Abs. 1) genießt den Schutz nach diesem Abschnitt, wenn für die Beschaffung, Überprüfung oder Darstellung ihres Inhalts eine nach Art oder Umfang wesentliche
  Investition erforderlich war.“
* **§ 76d Abs 4 Satz 1 UrhG:** „Das Schutzrecht an Datenbanken erlischt 15 Jahre nach Abschluß der Herstellung der Datenbank, wenn aber die Datenbank vor dem Ablauf dieser Frist veröffentlicht wird,
  15 Jahre nach der Veröffentlichung.“
* **§ 76e UrhG:** „Eine vertragliche Vereinbarung, durch die sich der rechtmäßige Benutzer einer veröffentlichten Datenbank gegenüber dem Hersteller verpflichtet, die Vervielfältigung, Verbreitung,
  Rundfunksendung oder öffentliche Wiedergabe von nach Art und Umfang unwesentlichen Teilen der Datenbank zu unterlassen, ist insoweit unwirksam, als diese Handlungen weder der normalen Verwertung der
  Datenbank entgegenstehen noch die berechtigten Interessen des Datenbankherstellers unzumutbar beeinträchtigen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur "UrhG §76c"` (6), `§76d` (4), `§76e` (0), Justiz, nur als Rechtssatz:
* **RS0122224:** »Für die Beurteilung, ob eine wesentliche Investition vorliegt, ist zwischen den (allein relevanten) Kosten der Beschaffung, Überprüfung und Darstellung des Datenbankinhalts und den nicht
  berücksichtigungsfähigen Kosten der Datenerzeugung als eine der Datenbankherstellung vorgeschaltete Tätigkeit zu unterscheiden.«
* **RS0116296:** »§ 7 UrhG ist auf das Leistungsschutzrecht gemäss §76c UrhG nicht analog anzuwenden.«
* **RS0122221:** »Für das österreichische Firmenbuch besteht daher ein Schutzrecht nach § 76d UrhG.«

## Befunde

* **Erzeugte Daten zählen nicht:** Die Investition in das Erzeugen der Daten begründet den Schutz nicht (RS0122224).

## Nicht modelliert

* @nicht-modelliert 10001848/p76c/abs3: Schutz unabhängig vom Urheberrecht; Klarstellung ohne Rechenfolge.
* @nicht-modelliert 10001848/p76c/abs4: Rechte am Inhalt bleiben unberührt; Vorbehalt.
* @nicht-modelliert 10001848/p76d/abs4/satz2: Berechnung nach § 64 ist in der Fristfunktion enthalten.
* @nicht-modelliert 10001848/p76d/abs5: Liste der entsprechend geltenden Bestimmungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 76c, 76d, 76e UrhG: Datenbankschutz, Verwertungsrecht, private und wissenschaftliche Nutzung, Dauer, Vertragsschranke, OGH RS0122224, RS0116296 | `datenbank_schutz`, `datenbank_nutzung`

namespace AustrianLawLean.UrhG.Datenbank

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.UrhG.Schutzdauer (endeAbSchaffung)
open AustrianLawLean.Grundlagen (Datum)

/-- § 76c Abs 1: Genießt die Datenbank Schutz? Datenbank (§ 40f Abs 1) mit nach Art oder Umfang wesentlicher Investition in Beschaffung, Überprüfung oder Darstellung; das Erzeugen der Daten zählt nicht (RS0122224).
    * @key 10001848/p76c/abs1 -/
def datenbankGeschuetzt (istDatenbank wesentlicheInvestitionOhneErzeugungskosten : Wertung) : Wertung := und istDatenbank wesentlicheInvestitionOhneErzeugungskosten

/-- § 76c Abs 2: Gilt die geänderte Datenbank als neue? Wesentlich geänderter Inhalt, und die Änderung (auch die mehreren zusammen) erforderte eine wesentliche Investition.
    * @key 10001848/p76c/abs2 -/
def alsNeueDatenbank (inhaltWesentlichGeaendert aenderungenZusammenWesentlichInvestiert : Wertung) : Wertung := und inhaltWesentlichGeaendert aenderungenZusammenWesentlichInvestiert

/-- Die Handlung. -/
inductive Handlung where
  | vervielfaeltigen
  | verbreiten
  | senden
  | oeffentlichWiedergeben
  | zurVerfuegungStellen
  /-- Verleihen (§ 16a Abs 3). -/
  | verleihen
  deriving DecidableEq, Repr

/-- § 76d Abs 1, 2 und 5: Ist die Handlung dem Hersteller vorbehalten? `schutzLaeuft`: die Datenbank ist noch geschützt (`datenbankEnde`). Für die ganze Datenbank oder einen wesentlichen Teil; wiederholt und systematisch auch
    mit unwesentlichen Teilen, wenn es der normalen Verwertung entgegensteht oder unzumutbar beeinträchtigt (Satz 2 nennt das Zurverfügungstellen nicht: dort ist ohne wesentlichen Teil `nein`, wenn auch die Wiederholung nicht
    in Betracht kommt, sonst `offen`). Verleihen ist nicht vorbehalten (Abs 2), das Verbreiten nicht mehr bei erschöpften Stücken (`erschoepft`, Abs 5 mit § 16 Abs 3). `ja` heißt: vorbehalten, soweit keine freie Nutzung
    greift (`wesentlicherTeilFrei`).
    * @key 10001848/p76d/abs1/satz1
    * @key 10001848/p76d/abs1/satz2
    * @key 10001848/p76d/abs2 -/
def herstellerVorbehalt (h : Handlung) (wesentlich wiederholtUndSystematisch stoertNormaleVerwertungOderUnzumutbar erschoepft schutzLaeuft : Wertung) : Wertung :=
  let wiederholt := und wiederholtUndSystematisch stoertNormaleVerwertungOderUnzumutbar
  und schutzLaeuft (match h with
    | .verleihen => nein
    | .zurVerfuegungStellen => oder wesentlich (match wiederholt with | .nein => nein | _ => Wertung.offen)
    | .verbreiten => und erschoepft.nicht (oder wesentlich wiederholt)
    | _ => oder wesentlich wiederholt)

/-- Zweck der Vervielfältigung eines wesentlichen Teils. -/
inductive Zweck where
  | privat
  | wissenschaftOderUnterricht
  | anderes
  deriving DecidableEq, Repr

/-- § 76d Abs 3: Darf ein wesentlicher Teil einer veröffentlichten Datenbank vervielfältigt werden? Privat nicht bei elektronisch einzeln zugänglichen Elementen; für Wissenschaft oder Unterricht im
    gerechtfertigten Umfang, ohne Erwerbszweck und mit Quelle. Sonst trägt Abs 3 es nicht (`nein` heißt nur: diese Ausnahme hilft nicht).
    * @key 10001848/p76d/abs3/satz1
    * @key 10001848/p76d/abs3/z1
    * @key 10001848/p76d/abs3/z2 -/
def wesentlicherTeilFrei (z : Zweck) (veroeffentlicht einzelnElektronischZugaenglich umfangGerechtfertigt ohneErwerbszweck quelleAngegeben : Wertung) : Wertung :=
  und veroeffentlicht (match z with
    | .privat => einzelnElektronischZugaenglich.nicht
    | .wissenschaftOderUnterricht => und (und umfangGerechtfertigt ohneErwerbszweck) quelleAngegeben
    | .anderes => nein)

/-- § 76d Abs 4 mit der Übergangsregel: letztes Jahr des Schutzes: 15 Jahre nach Abschluss der Herstellung oder, wenn vorher veröffentlicht, nach der Veröffentlichung. Bei Herstellung 1983 bis 1997 zählt die Frist ab 1. Jänner
    1998. `none`: vor 1983 hergestellt (kein Schutz) oder Veröffentlichung vor der Herstellung.
    * @key 10001848/p76d/abs4/satz1
    * @key 10001848/art4@NOR12160367/abs2/satz1
    * @key 10001848/art4@NOR12160367/abs2/satz2 -/
def datenbankEnde (herstellung : Nat) (veroeffentlicht : Option Nat) : Option Nat :=
  if herstellung < 1983 || (match veroeffentlicht with | some v => decide (v < herstellung) | none => false) then none
  else if herstellung ≤ 1997 then some (endeAbSchaffung 15 1997 (veroeffentlicht.filter (1997 < ·)))
  else some (endeAbSchaffung 15 herstellung veroeffentlicht)

/-- § 76e: Ist die Klausel, unwesentliche Teile nicht zu nutzen, insoweit unwirksam? Vertrag ab 1. Jänner 1998, geschützte und veröffentlichte Datenbank, rechtmäßiger Benutzer, und die Handlung stört weder noch beeinträchtigt sie
    unzumutbar. `nein` heißt nur: § 76e macht sie nicht unwirksam.
    * @key 10001848/p76e/t1
    * @key 10001848/art4@NOR12160367/abs3 -/
def klauselUnwirksam (vertragstag : Datum) (geschuetzt rechtmaessigerNutzer veroeffentlicht unwesentlicheTeile stoertNormaleVerwertung beeintraechtigtUnzumutbar : Wertung) : Wertung :=
  if vertragstag.lt ⟨1998, 1, 1⟩ then nein
  else und (und (und (und geschuetzt rechtmaessigerNutzer) veroeffentlicht) unwesentlicheTeile) (oder stoertNormaleVerwertung beeintraechtigtUnzumutbar).nicht

/-- **Investition und Umbau:** Nur das Sammeln zählt; eine wesentlich umgebaute Datenbank ist neu. -/
theorem datenbank_schutz :
    datenbankGeschuetzt ja ja = ja ∧ datenbankGeschuetzt ja nein = nein ∧ datenbankGeschuetzt nein ja = nein ∧
    alsNeueDatenbank ja ja = ja ∧ alsNeueDatenbank ja nein = nein ∧ alsNeueDatenbank nein ja = nein ∧
    datenbankEnde 2000 none = some 2015 ∧ datenbankEnde 2000 (some 2010) = some 2025 ∧ datenbankEnde 2000 (some 2016) = some 2015 ∧ datenbankEnde 1990 none = some 2012 ∧ datenbankEnde 1990 (some 1995) = some 2012 ∧
    datenbankEnde 1990 (some 2005) = some 2020 ∧ datenbankEnde 1983 none = some 2012 ∧ datenbankEnde 1982 none = none ∧ datenbankEnde 1997 none = some 2012 ∧ datenbankEnde 1998 none = some 2013 ∧
    datenbankEnde 2000 (some 1999) = none ∧
    datenbankEnde 2000 (some 2000) = some 2015 ∧ datenbankEnde 1990 (some 1998) = some 2013 := by decide

/-- **Nutzung:** Der private Ausdruck aus einer Online-Datenbank ist nicht frei; die Klausel über harmlose Einzelabfragen ist unwirksam. -/
theorem datenbank_nutzung :
    herstellerVorbehalt .vervielfaeltigen ja nein nein nein ja = ja ∧ herstellerVorbehalt .vervielfaeltigen nein ja ja nein ja = ja ∧ herstellerVorbehalt .vervielfaeltigen nein ja nein nein ja = nein ∧
    herstellerVorbehalt .verleihen ja ja ja nein ja = nein ∧ herstellerVorbehalt .zurVerfuegungStellen ja nein nein nein ja = ja ∧ herstellerVorbehalt .zurVerfuegungStellen nein ja ja nein ja = Wertung.offen ∧
    herstellerVorbehalt .zurVerfuegungStellen nein nein ja nein ja = nein ∧ herstellerVorbehalt .senden nein nein ja nein ja = nein ∧
    herstellerVorbehalt .verbreiten ja nein nein ja ja = nein ∧ herstellerVorbehalt .verbreiten ja nein nein nein ja = ja ∧ herstellerVorbehalt .verbreiten ja nein nein Wertung.offen ja = Wertung.offen ∧
    herstellerVorbehalt .vervielfaeltigen ja nein nein ja ja = ja ∧ herstellerVorbehalt .vervielfaeltigen ja nein nein nein nein = nein ∧ herstellerVorbehalt .vervielfaeltigen ja nein nein nein Wertung.offen = Wertung.offen ∧
    wesentlicherTeilFrei .privat ja ja nein nein nein = nein ∧ wesentlicherTeilFrei .privat ja nein nein nein nein = ja ∧ wesentlicherTeilFrei .privat nein nein nein nein nein = nein ∧
    wesentlicherTeilFrei .wissenschaftOderUnterricht ja ja ja ja ja = ja ∧ wesentlicherTeilFrei .wissenschaftOderUnterricht ja ja ja ja nein = nein ∧ wesentlicherTeilFrei .wissenschaftOderUnterricht ja ja nein ja ja = nein ∧
    wesentlicherTeilFrei .anderes ja nein ja ja ja = nein ∧
    klauselUnwirksam ⟨2027, 1, 1⟩ ja ja ja ja nein nein = ja ∧ klauselUnwirksam ⟨2027, 1, 1⟩ ja ja ja ja ja nein = nein ∧ klauselUnwirksam ⟨2027, 1, 1⟩ ja ja ja ja nein ja = nein ∧
    klauselUnwirksam ⟨2027, 1, 1⟩ ja nein ja ja nein nein = nein ∧ klauselUnwirksam ⟨2027, 1, 1⟩ ja ja nein ja nein nein = nein ∧ klauselUnwirksam ⟨2027, 1, 1⟩ ja ja ja nein nein nein = nein ∧
    klauselUnwirksam ⟨2027, 1, 1⟩ nein ja ja ja nein nein = nein ∧ klauselUnwirksam ⟨2027, 1, 1⟩ Wertung.offen ja ja ja nein nein = Wertung.offen ∧
    klauselUnwirksam ⟨1998, 1, 1⟩ ja ja ja ja nein nein = ja ∧ klauselUnwirksam ⟨1997, 12, 31⟩ ja ja ja ja nein nein = nein := by decide

end AustrianLawLean.UrhG.Datenbank
