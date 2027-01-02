import AustrianLawLean.VBG.Universitaetsassistenten
import AustrianLawLean.VBG.AssistentenEntgelt

/-!
# Staff Scientists an Universitäten (§§ 49s bis 49v VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 49s (`NOR40060282`), § 49t (`NOR40060283`), § 49u (`NOR40047718`), § 49v (`NOR40274546`). Die Beträge des § 49v gelten in dieser Fassung
seit 1. Juli 2026; für frühere Tage geben die Betragsfunktionen keine Antwort.

Ergänzend gelesen: Gehaltsgesetz 1956 § 40c (`NOR40274366`), § 78 VBG.

Personenkreis: Staff Scientists (Vertragsbedienstete des Bundes der Entlohnungsgruppe u1, heute als Inhalt des Arbeitsvertrags mit der
Universität, siehe `VBG.Universitaetslehrer`).

Zitate:
* **§ 49s Abs 1 Satz 1 VBG:** „Staff Scientists sind Vertragsbedienstete des Bundes der Entlohnungsgruppe u1 in einem zeitlich unbefristeten Dienstverhältnis.“
* **§ 49v Abs 2 Satz 3 VBG:** „§ 19 ist mit der Maßgabe anzuwenden, dass Vertragsbedienstete nach einer Dienstzeit von sieben Jahren in die Entlohnungsstufe 2 und sodann nach jeweils vier Jahren in die Entlohnungsstufen 3 bis 11 vorrücken.“
* **§ 49v Abs 5 Satz 1 VBG:** „Wird ein Staff Scientist vom Rektorat mit der selbständigen Abhaltung von Lehrveranstaltungen beauftragt, gebührt ihm für die Abhaltung dieser Lehrveranstaltungen eine Abgeltung im Ausmaß von 690,4 € je Semesterstunde.“
* **§ 49v Abs 7 Satz 3 VBG:** „Abweichend von Abs. 2 beträgt die Verweildauer in der Entlohnungsstufe 1 für neu in die Entlohnungsgruppe u1 überstellte Vertragsbedienstete lediglich ein Jahr.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfragen „VBG §49s“ bis „§49v“ am 2. Jänner 2027: je 0 Rechtssätze. Entscheidungstexte nicht durchsucht, VwGH und VfGH nicht
abgefragt.

## Spannungen

Keine.

## Befunde

* Die erste Vorrückung kommt für Staff Scientists nach sieben Jahren, danach alle vier (`vbg_staff_vorrueckung_sieben_dann_vier`).

## Annahmen und Lesarten

* § 49v Abs 2: Stufe nach vollen Monaten der maßgeblichen Dienstzeit (Eingabe); der Vorrückungstermin nach § 19 Abs 2 ist nicht gerechnet.
* § 49v Abs 7 Satz 3: für Überstellte beginnt die Staffel nach einem Jahr statt nach sieben, die Vierjahresschritte bleiben. Gegenlesart: nur die
  erste Stufe dauert ein Jahr ab der Überstellung, ohne Rücksicht auf die schon zurückgelegte Dienstzeit.
* § 49v Abs 5 Satz 2: Die Erhöhungen ab 1. Oktober 2004 sind nicht gerechnet; der Betrag ab dann ist Eingabe (kundgemachter Wert).
* § 49v Abs 4: § 40c GehG ist noch nicht formalisiert; gerechnet werden nur die zwei Monatsbeträge und der Anteil bei Teilbeschäftigung (§ 78).

## Nicht modelliert

Die organisationsrechtliche Zuordnung, die Aufgabenkataloge, die Gutachterlisten, die Leistungsprämien; Anfall, Einstellung und Ruhen der
Vergütung nach § 40c GehG (etwa bei längerer Abwesenheit, § 15 Abs 5 GehG).

@nicht-modelliert p49s/abs1/satz1: Bestimmung des Personenkreises (u1, unbefristet); die Rechtsfolgen stehen in den folgenden Absätzen
@nicht-modelliert p49t/abs2/satz5: die Listen haben Gutachterinnen in angemessener Zahl zu enthalten; Vorgabe an die Listenersteller
@nicht-modelliert p49u/abs1: organisationsrechtliche Zuordnung nach § 100 UG
@nicht-modelliert p49u/abs2/satz1: Mitwirkung nach Widmung des Arbeitsplatzes, Beschreibung
@nicht-modelliert p49u/abs2/satz2: Einleitung des Aufgabenkatalogs
@nicht-modelliert p49u/abs2/z1: Unterstützung und eigene Forschung (Katalog)
@nicht-modelliert p49u/abs2/z2: Unterstützung in der Lehre (Katalog)
@nicht-modelliert p49u/abs2/z3: Organisation und Evaluierung (Katalog)
@nicht-modelliert p49u/abs2/z4: weitere Pflichten nach § 49b Abs 4 oder 6, dort modelliert
@nicht-modelliert p49u/abs3/satz3: persönliche Erfüllung an der Universität, soweit der Gegenstand nichts anderes erfordert
@nicht-modelliert p49v/abs3/satz4: Leistungsprämien nach Ermessen („können“)

## Mutation

`tools/mutiere.py`: 225 Mutanten, 221 gültig, 220 getötet. Der Überlebende ist ein Musterwert über der Schwelle (3 statt 2 Gutachten).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 49s bis 49v VBG (Staff Scientists: Bestellung, Überstellung, Aufgaben, Entgelt und Vorrückung) | `vbg_staff_vorrueckung_sieben_dann_vier`

namespace AustrianLawLean.VBG.StaffScientists

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.Universitaetslehrer

/-! ## Bestellung und anzuwendendes Recht (§ 49s) -/

/-- § 49s Abs 1 Satz 2: Doktorat oder gleich zu wertende Befähigung ist nötig, genügt aber nicht für die Bestellung.
    @key p49s/abs1/satz2 @key p49s/abs1/z1 @key p49s/abs1/z2 -/
def bestellbar (doktorat : Bool) (gleichwertigeBefaehigung : Wertung) : Wertung :=
  match (Wertung.ofBool doktorat).oder gleichwertigeBefaehigung with
  | .nein => .nein
  | _ => .offen

/-- § 49s Abs 2 Z 1: Welche Stellen des Abschnitts I gelten nicht? §§ 10 bis 14, 22 Abs 2 bis 4 und 6, 22a, 22b, 27a Abs 8, 27c, 30 Abs 5 und 6.
    Anders als bei Assistenten gelten §§ 4 Abs 4, 4a, 15, 15a, 19 und 26.
    @key p49s/abs2/satz1 @key p49s/abs2/z1 -/
def abschnittEinsAusgenommen (s : Stelle) : Bool :=
  let n := s.paragraf
  let b := s.buchstabe
  let a := s.absatz
  (decide (10 ≤ n ∧ n ≤ 14)) || (n == 22 && b == 0 && (decide (2 ≤ a ∧ a ≤ 4) || a == 6)) || (n == 22 && (b == 1 || b == 2)) ||
  (n == 27 && b == 1 && a == 8) || (n == 27 && b == 3) || (n == 30 && b == 0 && (a == 5 || a == 6))

/-- § 49s Abs 2 Z 2: Aus den Unterabschnitten 1 und 3 gelten §§ 49b bis 49e, 49o und § 49p Abs 2, 3 und 5, soweit es der Art der Verwendung entspricht
    (offen); andere nicht. `buchstabe`: 2 „b“ … 16 „p“.
    @key p49s/abs2/z2 -/
def unterabschnittAnwendbar (buchstabe absatz : Nat) : Wertung :=
  if decide (2 ≤ buchstabe ∧ buchstabe ≤ 5) || buchstabe = 15 then .offen
  else if buchstabe = 16 && (absatz = 2 || absatz = 3 || absatz = 5) then .offen
  else .nein

example : bestellbar true .nein = .offen ∧ bestellbar false .ja = .offen ∧ bestellbar false .nein = .nein ∧
    abschnittEinsAusgenommen ⟨10, 0, 1⟩ = true ∧ abschnittEinsAusgenommen ⟨15, 0, 1⟩ = false ∧ abschnittEinsAusgenommen ⟨19, 0, 1⟩ = false ∧
    abschnittEinsAusgenommen ⟨26, 0, 1⟩ = false ∧ abschnittEinsAusgenommen ⟨4, 0, 4⟩ = false ∧ abschnittEinsAusgenommen ⟨4, 1, 1⟩ = false ∧
    abschnittEinsAusgenommen ⟨22, 0, 2⟩ = true ∧ abschnittEinsAusgenommen ⟨22, 0, 4⟩ = true ∧ abschnittEinsAusgenommen ⟨22, 0, 5⟩ = false ∧
    abschnittEinsAusgenommen ⟨22, 0, 6⟩ = true ∧ abschnittEinsAusgenommen ⟨22, 1, 1⟩ = true ∧ abschnittEinsAusgenommen ⟨27, 1, 8⟩ = true ∧
    abschnittEinsAusgenommen ⟨27, 3, 1⟩ = true ∧ abschnittEinsAusgenommen ⟨30, 0, 5⟩ = true ∧ abschnittEinsAusgenommen ⟨30, 0, 4⟩ = false ∧
    unterabschnittAnwendbar 2 1 = .offen ∧ unterabschnittAnwendbar 5 1 = .offen ∧ unterabschnittAnwendbar 6 1 = .nein ∧
    unterabschnittAnwendbar 1 1 = .nein ∧ unterabschnittAnwendbar 15 1 = .offen ∧ unterabschnittAnwendbar 16 2 = .offen ∧
    unterabschnittAnwendbar 16 3 = .offen ∧ unterabschnittAnwendbar 16 5 = .offen ∧ unterabschnittAnwendbar 16 1 = .nein ∧
    unterabschnittAnwendbar 16 4 = .nein ∧ unterabschnittAnwendbar 17 2 = .nein := by decide

example : abschnittEinsAusgenommen ⟨9, 0, 1⟩ = false ∧ abschnittEinsAusgenommen ⟨14, 0, 1⟩ = true ∧ abschnittEinsAusgenommen ⟨22, 0, 1⟩ = false ∧
    abschnittEinsAusgenommen ⟨22, 2, 1⟩ = true ∧ abschnittEinsAusgenommen ⟨22, 3, 1⟩ = false ∧ abschnittEinsAusgenommen ⟨27, 1, 7⟩ = false ∧
    abschnittEinsAusgenommen ⟨27, 1, 9⟩ = false ∧ abschnittEinsAusgenommen ⟨27, 0, 1⟩ = false ∧ abschnittEinsAusgenommen ⟨5, 1, 8⟩ = false ∧
    abschnittEinsAusgenommen ⟨5, 0, 8⟩ = false ∧ abschnittEinsAusgenommen ⟨5, 3, 1⟩ = false ∧ abschnittEinsAusgenommen ⟨27, 2, 1⟩ = false ∧
    abschnittEinsAusgenommen ⟨30, 0, 6⟩ = true ∧ abschnittEinsAusgenommen ⟨30, 0, 7⟩ = false := by decide

/-- § 49s Abs 3: Ein Arbeitsplatz darf nur eingerichtet werden, wenn Bedarf und Personalpunkte vorhanden sind; dann bleibt es beim Ermessen.
    @key p49s/abs3/satz1 @key p49s/abs3/z1 @key p49s/abs3/z2 -/
def arbeitsplatzEinrichtbar (bedarf personalpunkte : Bool) : Wertung := if bedarf && personalpunkte then .offen else .nein

/-- Wer die Prüfung des Bedarfs beantragen kann. -/
inductive Antragsteller where
  | leiterDerEinheit
  | assistent
  | andere
  deriving DecidableEq, Repr

/-- § 49s Abs 4: Antrag des Leiters der Einheit oder eines Assistenten; bei einem Assistenten ist eine Stellungnahme des Institutsvorstandes einzuholen.
    `none`: nicht antragsberechtigt; sonst, ob die Stellungnahme nötig ist.
    @key p49s/abs4/satz1 @key p49s/abs4/satz2 -/
def bedarfsantrag : Antragsteller → Option Bool
  | .leiterDerEinheit => some false
  | .assistent => some true
  | .andere => none

/-- § 49s Abs 5: Der Besetzung geht eine öffentliche Ausschreibung voran, sofern nicht nach § 49t überstellt wird. true: die Vorgabe ist
    eingehalten.
    @key p49s/abs5 -/
def ausschreibungEingehalten (ausgeschrieben besetzungNach49t : Bool) : Bool := ausgeschrieben || besetzungNach49t

/-- § 49s Abs 6: Keine Kündigung wegen der in Forschung oder Lehre vertretenen Auffassung oder Methode (wie § 49f Abs 9).
    @key p49s/abs6 -/
def kuendigungWegenAuffassungZulaessig (wegenAuffassungOderMethode : Bool) : Wertung :=
  AustrianLawLean.VBG.Universitaetsprofessoren.kuendigungWegenAuffassungZulaessig wegenAuffassungOderMethode

example : arbeitsplatzEinrichtbar true true = .offen ∧ arbeitsplatzEinrichtbar false true = .nein ∧ arbeitsplatzEinrichtbar true false = .nein ∧
    bedarfsantrag .leiterDerEinheit = some false ∧ bedarfsantrag .assistent = some true ∧ bedarfsantrag .andere = none ∧
    ausschreibungEingehalten true false = true ∧ ausschreibungEingehalten false true = true ∧
    ausschreibungEingehalten false false = false ∧ kuendigungWegenAuffassungZulaessig true = .nein ∧
    kuendigungWegenAuffassungZulaessig false = .offen := by decide

/-! ## Überstellung von Assistenten (§ 49t) -/

/-- Angaben zur Überstellung. -/
structure Ueberstellung where
  /-- Assistent des 3. Unterabschnitts. -/
  assistent : Bool
  qualifikationen : Bool
  fachlicheEignung : Bool
  /-- Besetzung ohne öffentliche Ausschreibung (Abs 2). -/
  ohneAusschreibung : Bool
  begruendeteStellungnahmeVorgesetzter : Bool
  /-- Voneinander unabhängige Gutachten fachzuständiger Personen. -/
  unabhaengigeGutachten : Nat
  /-- Die Gutachter stehen auf den Vorschlagslisten. -/
  gutachterAusListe : Bool
  /-- Die Listen enthalten Gutachter für das Fach oder ein nahe verwandtes. -/
  listeHatFachgutachter : Bool

/-- § 49t: Darf der Assistent zum Staff Scientist überstellt werden? Ohne Ausschreibung braucht es zusätzlich die Stellungnahme und zwei Gutachten;
    die Gutachter kommen aus den Listen, außer die Listen haben niemanden für das Fach. Erfüllt: offen (kein Anspruch).
    @key p49t/abs1 @key p49t/abs2/satz1 @key p49t/abs2/satz2 @key p49t/abs2/satz3 @key p49t/abs2/satz4 @key p49t/abs2/satz6 -/
def ueberstellungZulaessig (u : Ueberstellung) : Wertung :=
  if !(u.assistent && u.qualifikationen && u.fachlicheEignung) then .nein
  else if u.ohneAusschreibung && !(u.begruendeteStellungnahmeVorgesetzter && decide (2 ≤ u.unabhaengigeGutachten) &&
      (u.gutachterAusListe || !u.listeHatFachgutachter)) then .nein
  else .offen

def ueberstellungMuster : Ueberstellung :=
  { assistent := true, qualifikationen := true, fachlicheEignung := true, ohneAusschreibung := true, begruendeteStellungnahmeVorgesetzter := true,
    unabhaengigeGutachten := 2, gutachterAusListe := true, listeHatFachgutachter := true }

example : ueberstellungZulaessig ueberstellungMuster = .offen ∧ ueberstellungZulaessig { ueberstellungMuster with assistent := false } = .nein ∧
    ueberstellungZulaessig { ueberstellungMuster with qualifikationen := false } = .nein ∧
    ueberstellungZulaessig { ueberstellungMuster with fachlicheEignung := false } = .nein ∧
    ueberstellungZulaessig { ueberstellungMuster with begruendeteStellungnahmeVorgesetzter := false } = .nein ∧
    ueberstellungZulaessig { ueberstellungMuster with unabhaengigeGutachten := 1 } = .nein ∧
    ueberstellungZulaessig { ueberstellungMuster with gutachterAusListe := false } = .nein ∧
    ueberstellungZulaessig { ueberstellungMuster with gutachterAusListe := false, listeHatFachgutachter := false } = .offen ∧
    ueberstellungZulaessig { ueberstellungMuster with ohneAusschreibung := false, unabhaengigeGutachten := 0 } = .offen := by decide

/-- § 49u Abs 3 Satz 1 und 2: Die Aufgaben sind schriftlich festzulegen; Staff Scientist und unmittelbarer Vorgesetzter sind anzuhören.
    @key p49u/abs3/satz1 @key p49u/abs3/satz2 -/
def aufgabenfestlegungOrdnungsgemaess (schriftlich scientistGehoert vorgesetzterGehoert : Bool) : Bool :=
  AustrianLawLean.VBG.Universitaetsassistenten.aufgabenfestlegungOrdnungsgemaess schriftlich scientistGehoert vorgesetzterGehoert

example : aufgabenfestlegungOrdnungsgemaess true true true = true ∧ aufgabenfestlegungOrdnungsgemaess true false true = false := by decide

/-! ## Entgelt (§ 49v) -/

/-- Beginn der geltenden Beträge. -/
def stand2026 : Datum := ⟨2026, 7, 1⟩

/-- § 49v Abs 1: Monatsentgelt der Entlohnungsgruppe u1, Stufen 1 bis 11, in Cent.
    @key p49v/abs1 -/
def tabelle : List Nat := [357630, 404510, 417820, 452530, 487360, 522370, 553300, 584260, 604330, 624530, 637860]

/-- Monatsentgelt der Stufe am Tag `tag`; `none` vor 1. Juli 2026 oder außerhalb der Stufen 1 bis 11. -/
def monatsentgelt (tag : Datum) (stufe : Nat) : Option Nat :=
  if Datum.lt tag stand2026 || stufe = 0 then none else tabelle[stufe - 1]?

/-- § 49v Abs 2 und 7: Entlohnungsstufe nach vollen Monaten der maßgeblichen Dienstzeit; Zeiten der Vorrückungshemmung zählen nicht. Stufe 2 nach sieben
    Jahren (für Überstellte nach einem), dann alle vier Jahre bis 11.
    @key p49v/abs2/satz1 @key p49v/abs2/satz2 @key p49v/abs7/satz1 @key p49v/abs7/satz2 @key p49v/abs7/satz3 -/
def stufe (monate gehemmt : Nat) (ueberstellt : Bool) : Nat :=
  let m := monate - gehemmt
  let erste := if ueberstellt then 12 else 84
  if m < erste then 1 else min (2 + (m - erste) / 48) 11

/-- Befund: Ohne Überstellung Stufe 2 erst nach sieben Jahren, dann alle vier; Stufe 11 nach 43 Jahren. -/
theorem vbg_staff_vorrueckung_sieben_dann_vier :
    stufe 83 0 false = 1 ∧ stufe 84 0 false = 2 ∧ stufe 131 0 false = 2 ∧ stufe 132 0 false = 3 ∧ stufe (43 * 12 - 1) 0 false = 10 ∧
    stufe (43 * 12) 0 false = 11 := by decide

example : stufe 11 0 true = 1 ∧ stufe 12 0 true = 2 ∧ stufe 60 0 true = 3 ∧ stufe 90 6 false = 2 ∧ stufe 90 7 false = 1 ∧
    stufe 1000 0 false = 11 ∧ monatsentgelt ⟨2027, 1, 1⟩ 1 = some 357630 ∧ monatsentgelt ⟨2027, 1, 1⟩ 11 = some 637860 ∧
    monatsentgelt ⟨2027, 1, 1⟩ 7 = some 553300 ∧ monatsentgelt ⟨2027, 1, 1⟩ 12 = none ∧ monatsentgelt ⟨2027, 1, 1⟩ 0 = none ∧
    monatsentgelt ⟨2026, 7, 1⟩ 2 = some 404510 ∧ monatsentgelt ⟨2026, 6, 30⟩ 2 = none ∧
    tabelle = [357630, 404510, 417820, 452530, 487360, 522370, 553300, 584260, 604330, 624530, 637860] := by decide

/-- § 49v Abs 3 Satz 1 bis 3: abgegolten wie bei Assistenten (§ 49q Abs 6).
    @key p49v/abs3/satz1 @key p49v/abs3/satz2 @key p49v/abs3/satz3 -/
def abgegolten (l : Leistung) : Bool := AustrianLawLean.VBG.AssistentenEntgelt.abgegolten l

/-- § 49v Abs 4: Staff Scientists, die als Oberärzte im Klinischen Bereich verwendet werden, erhalten die monatliche Vergütung nach § 40c GehG (mit § 78 VBG);
    bei einer die Grenzen voll ausschöpfenden KA-AZG-Vereinbarung der höhere Betrag. Bei Teilbeschäftigung anteilig (`teil` von `voll`). `none`: nicht
    als Oberärztin oder Oberarzt, oder vor 1. Juli 2026.
    @key p49v/abs4 -/
def oberarztVerguetung (tag : Datum) (oberarztKlinisch kaAzgVoll : Bool) (teil voll : Nat) : Option Nat :=
  if Datum.lt tag stand2026 || !oberarztKlinisch then none
  else some (AustrianLawLean.VBG.Universitaetsprofessoren.entgeltTeilbeschaeftigt (if kaAzgVoll then 76130 else 55770) teil voll)

/-- § 49v Abs 5: Abgeltung je Semesterstunde Lehre im Auftrag des Rektorats in Cent. Bis 30. September 2004 690,4 €, danach erhöht sich der Betrag
    jährlich; der kundgemachte Wert ist Eingabe.
    @key p49v/abs5/satz1 @key p49v/abs5/satz2 -/
def abgeltungJeSemesterstunde (tag : Datum) (valorisiert : Option Nat) : Option Nat :=
  if Datum.lt tag ⟨2004, 10, 1⟩ then some 69040 else valorisiert

/-- § 49v Abs 6: Anrechnung wie § 49n Abs 5; Abgeltung in Cent für `stunden` Semesterstunden der Art.
    @key p49v/abs6/satz1 @key p49v/abs6/z1 @key p49v/abs6/z2 @key p49v/abs6/z3 @key p49v/abs6/z4 @key p49v/abs6/s1 -/
def lehrabgeltung (betragJeStunde : Nat) (a : AustrianLawLean.BDG.UniversitaetsAssistenten.Lehrart) (stunden : Nat) : Nat :=
  betragJeStunde * AustrianLawLean.VBG.Universitaetsassistenten.anrechnungHundertstel a stunden / 100

example : abgegolten .mehrleistung = true ∧ abgegolten .journaldienst = false ∧
    oberarztVerguetung ⟨2027, 1, 1⟩ true false 1 1 = some 55770 ∧ oberarztVerguetung ⟨2027, 1, 1⟩ true true 1 1 = some 76130 ∧
    oberarztVerguetung ⟨2027, 1, 1⟩ true false 20 40 = some 27885 ∧ oberarztVerguetung ⟨2027, 1, 1⟩ false true 1 1 = none ∧
    oberarztVerguetung ⟨2026, 6, 30⟩ true true 1 1 = none ∧ oberarztVerguetung ⟨2026, 7, 1⟩ true false 1 1 = some 55770 ∧
    abgeltungJeSemesterstunde ⟨2004, 9, 30⟩ none = some 69040 ∧ abgeltungJeSemesterstunde ⟨2004, 10, 1⟩ none = none ∧
    abgeltungJeSemesterstunde ⟨2027, 1, 1⟩ (some 100000) = some 100000 ∧ lehrabgeltung 100000 .wissenschaftlich 2 = 200000 ∧
    lehrabgeltung 100000 .kuenstlerischOderPraktisch 2 = 150000 ∧ lehrabgeltung 100000 .kuenstlerischeAssistenz 2 = 130000 ∧
    lehrabgeltung 100000 .anleitend 2 = 100000 := by decide

end AustrianLawLean.VBG.StaffScientists
