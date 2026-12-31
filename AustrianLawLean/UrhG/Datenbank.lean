import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UrhG.Schutzdauer

/-!
# Geschützte Datenbanken (§§ 76c, 76d, 76e UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 76c (`NOR12040041`), § 76d (`NOR40241419`), § 76e (`NOR12040047`).

* **Schutz:** Wer wesentlich in Beschaffung, Überprüfung oder Darstellung investiert, hat das Recht an wesentlichen Teilen.
* **Frei:** privat bei nicht elektronisch einzeln zugänglichen Datenbanken, Wissenschaft und Unterricht ohne Erwerbszweck mit Quelle.
* **Dauer:** 15 Jahre; ein wesentlicher Umbau beginnt neu.
* **Vertrag:** Er darf harmlose Nutzung unwesentlicher Teile nicht verbieten.

* **Geltung:** Heutige Fassung; § 76d seit 1. Jänner 2022, §§ 76c und 76e seit 1. Jänner 1998. Die Übergangsregel für vor 1998 hergestellte Datenbanken (Frist ab 1. Jänner 1998) ist wegen Ablaufs ohne Bedeutung.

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

/-- § 76d Abs 1 und 2: Ist die Handlung dem Hersteller vorbehalten? Für die ganze Datenbank oder einen wesentlichen Teil; wiederholt und systematisch auch mit unwesentlichen Teilen, wenn es der normalen
    Verwertung entgegensteht oder unzumutbar beeinträchtigt (nur die Handlungen des Satzes 2, nicht das Zurverfügungstellen). Verleihen ist nicht vorbehalten (Abs 2).
    * @key 10001848/p76d/abs1/satz1
    * @key 10001848/p76d/abs1/satz2
    * @key 10001848/p76d/abs2 -/
def herstellerVorbehalt (h : Handlung) (wesentlich wiederholtUndSystematisch stoertNormaleVerwertungOderUnzumutbar : Wertung) : Wertung :=
  match h with
  | .verleihen => nein
  | .zurVerfuegungStellen => match wesentlich with | .nein => Wertung.offen | w => w
  | _ => oder wesentlich (und wiederholtUndSystematisch stoertNormaleVerwertungOderUnzumutbar)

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

/-- § 76d Abs 4: letztes Jahr des Schutzes: 15 Jahre nach Abschluss der Herstellung oder, wenn vorher veröffentlicht, nach der Veröffentlichung.
    * @key 10001848/p76d/abs4/satz1 -/
def datenbankEnde (herstellung : Nat) (veroeffentlicht : Option Nat) : Nat := endeAbSchaffung 15 herstellung veroeffentlicht

/-- § 76e: Ist die Klausel, unwesentliche Teile nicht zu nutzen, insoweit unwirksam? Wenn der Nutzer rechtmäßig, die Datenbank veröffentlicht ist und die Handlung weder stört noch unzumutbar beeinträchtigt.
    `nein` heißt nur: § 76e macht sie nicht unwirksam.
    * @key 10001848/p76e/t1 -/
def klauselUnwirksam (rechtmaessigerNutzer veroeffentlicht unwesentlicheTeile stoertNormaleVerwertung beeintraechtigtUnzumutbar : Wertung) : Wertung :=
  und (und (und rechtmaessigerNutzer veroeffentlicht) unwesentlicheTeile) (oder stoertNormaleVerwertung beeintraechtigtUnzumutbar).nicht

/-- **Investition und Umbau:** Nur das Sammeln zählt; eine wesentlich umgebaute Datenbank ist neu. -/
theorem datenbank_schutz :
    datenbankGeschuetzt ja ja = ja ∧ datenbankGeschuetzt ja nein = nein ∧ datenbankGeschuetzt nein ja = nein ∧
    alsNeueDatenbank ja ja = ja ∧ alsNeueDatenbank ja nein = nein ∧ alsNeueDatenbank nein ja = nein ∧
    datenbankEnde 2000 none = 2015 ∧ datenbankEnde 2000 (some 2010) = 2025 ∧ datenbankEnde 2000 (some 2016) = 2015 := by decide

/-- **Nutzung:** Der private Ausdruck aus einer Online-Datenbank ist nicht frei; die Klausel über harmlose Einzelabfragen ist unwirksam. -/
theorem datenbank_nutzung :
    herstellerVorbehalt .vervielfaeltigen ja nein nein = ja ∧ herstellerVorbehalt .vervielfaeltigen nein ja ja = ja ∧ herstellerVorbehalt .vervielfaeltigen nein ja nein = nein ∧
    herstellerVorbehalt .verleihen ja ja ja = nein ∧ herstellerVorbehalt .zurVerfuegungStellen ja nein nein = ja ∧ herstellerVorbehalt .zurVerfuegungStellen nein ja ja = Wertung.offen ∧
    herstellerVorbehalt .senden nein nein ja = nein ∧
    wesentlicherTeilFrei .privat ja ja nein nein nein = nein ∧ wesentlicherTeilFrei .privat ja nein nein nein nein = ja ∧ wesentlicherTeilFrei .privat nein nein nein nein nein = nein ∧
    wesentlicherTeilFrei .wissenschaftOderUnterricht ja ja ja ja ja = ja ∧ wesentlicherTeilFrei .wissenschaftOderUnterricht ja ja ja ja nein = nein ∧ wesentlicherTeilFrei .wissenschaftOderUnterricht ja ja nein ja ja = nein ∧
    wesentlicherTeilFrei .anderes ja nein ja ja ja = nein ∧
    klauselUnwirksam ja ja ja nein nein = ja ∧ klauselUnwirksam ja ja ja ja nein = nein ∧ klauselUnwirksam ja ja ja nein ja = nein ∧ klauselUnwirksam nein ja ja nein nein = nein ∧
    klauselUnwirksam ja nein ja nein nein = nein ∧ klauselUnwirksam ja ja nein nein nein = nein := by decide

end AustrianLawLean.UrhG.Datenbank
