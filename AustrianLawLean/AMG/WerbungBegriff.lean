import AustrianLawLean.Grundlagen.Wertung

/-!
# Werbebeschränkungen: was Werbung ist und was der V. Abschnitt nicht betrifft (§ 50 AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 50 (`NOR40256823`).

* **Begriff (§ 50 Abs 1):** „Als „Werbung für Arzneimittel“ gelten alle Maßnahmen zur Information, zur Marktuntersuchung und Marktbearbeitung und zur Schaffung von Anreizen mit dem Ziel, die
  Verschreibung, die Abgabe, den Verkauf oder den Verbrauch von Arzneimitteln zu fördern.“
* **Beispiele (Abs 1 Z 3 bis 7):** Besuch von Pharmareferenten, Ärztemuster, Anreize durch Vorteile, Sponsern von Verkaufsförderungsveranstaltungen, Übernahme von Reisekosten.
* **Nicht betroffen (Abs 2):** „den Schriftwechsel und gegebenenfalls alle Unterlagen, die nicht Werbezwecken dienen und die zur Beantwortung einer konkreten Anfrage über ein bestimmtes
  Arzneimittel erforderlich sind“; Kataloge und Preislisten ohne Angaben über Arzneimittel; Gesundheitsinformationen ohne (auch indirekten) Bezug auf ein Arzneimittel.
* **Pflichttexte (Abs 3):** genehmigte Fach-, Gebrauchsinformation und Kennzeichnung, „sofern sie zur Erfüllung der in §§ 15 Abs. 1, 16 Abs. 1, 16a Abs. 1, 17 Abs. 1 und 17a Abs.1 genannten
  Verpflichtungen dienen“.

Seit 1. Jänner 2024 gilt Abs 2 Z 3 in der heutigen Fassung (§ 95 Abs 22, BGBl. I Nr. 186/2023); ältere Vorgänge beantwortet das Modul nicht.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur` (Justiz und VwGH, nur Rechtssätze, Volltexte nicht gelesen) zu § 50:

* RS0108558 (OGH, ECLI:AT:OGH0002:1997:RS0108558): »Arzneimittelwerbung liegt nicht nur dann vor, wenn die Bezeichnung des Arzneimittels genannt wird, sondern auch dann, wenn den angesprochenen Verkehrs- kreisen aufgrund der Werbeaussagen klar ist, für welches Arzneimittel geworben wird.«
* RS0117614 (OGH, ECLI:AT:OGH0002:2003:RS0117614): »Arzneimittelwerbung iS des § 51 AMG ist bei richtlinienkonformer Auslegung jede Maßnahme, die der Absatzförderung dient.«
* RS0117613 (OGH, ECLI:AT:OGH0002:2003:RS0117613): Maßgeblich ist die objektive Zweckbestimmung der Angaben, nicht die Absicht des Werbenden.
* VwGH 99/10/0209 (ECLI:AT:VWGH:2002:1999100209.X02): »Die Versendung von Briefsendungen, die Werbeaussagen enthalten, stellt eine Maßnahme der "Werbung" im Sinn des § 50 Abs. 1 AMG dar.«

Das Modell nimmt die Absatzförderung als Eingabe (`werbung`); ob ein Text sie bezweckt, ist keine Rechenfrage.

## Spannungen

Keine gefunden.

## Annahmen

* **Aufgezählte Beispiele:** Z 3 bis 7 sind nach „Sie umfasst insbesondere“ Werbung, ohne dass das Förderungsziel eigens geprüft wird. Für Z 1 und 2 (Laien-, Fachwerbung) und jede andere
  Maßnahme kommt es auf das Ziel an.

## Nicht modelliert

* @nicht-modelliert p50/abs1/satz2: Einleitung der Aufzählung; ihr Inhalt steht in den Ziffern.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 50 AMG: Begriff der Arzneimittelwerbung und Ausnahmen | `amg_besuch_und_muster_sind_werbung`, `amg_ausnahmen_eng`

namespace AustrianLawLean.AMG.WerbungBegriff

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung

/-- Die Maßnahme. -/
inductive Massnahme where
  /-- Eine an Verbraucher gerichtete Darstellung (Z 1). -/
  | anVerbraucher
  /-- Eine Darstellung für zur Verschreibung oder Abgabe Befugte (Z 2). -/
  | anFachkreise
  /-- Besuch eines Pharmareferenten bei Befugten (Z 3). -/
  | pharmareferentenBesuch
  /-- Abgabe von Ärztemustern (Z 4). -/
  | aerztemuster
  /-- Anreize durch Gewähren, Anbieten oder Versprechen von Vorteilen (Z 5). -/
  | vorteile
  /-- Sponsern von Verkaufsförderungsveranstaltungen mit Befugten (Z 6). -/
  | sponsern
  /-- Übernahme von Reise- und Aufenthaltskosten und Teilnahmegebühren berufsbezogener wissenschaftlicher Veranstaltungen (Z 7). -/
  | reisekosten
  /-- Eine andere Maßnahme. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Worauf sich ein Ausschluss des Abs 2 oder 3 stützt. -/
inductive Ausschluss where
  /-- Keiner. -/
  | keiner
  /-- Abs 2 Z 1: Schriftwechsel oder Unterlage zu einer Anfrage. `werbezweck`: dient Werbezwecken; `konkreteAnfrage`: beantwortet eine konkrete Anfrage über ein bestimmtes Arzneimittel;
      `erforderlich`: dafür erforderlich. -/
  | anfrage (werbezweck konkreteAnfrage erforderlich : Bool)
  /-- Abs 2 Z 2: Verkaufskatalog oder Preisliste; `angabenUeberArzneimittel`: enthält solche Angaben. -/
  | katalog (angabenUeberArzneimittel : Bool)
  /-- Abs 2 Z 3: Information über Gesundheit oder Krankheiten; `bezug`: nimmt (auch indirekt) auf ein Arzneimittel Bezug. -/
  | gesundheitsinfo (bezug : Wertung)
  /-- Abs 3: genehmigte Fachinformation, Gebrauchsinformation oder Kennzeichnung; `erfuelltPflicht`: dient der Pflicht nach §§ 15, 16, 16a, 17 oder 17a. -/
  | pflichttext (genehmigt erfuelltPflicht : Bool)
  deriving DecidableEq, Repr

/-- § 50 Abs 2 und 3: Greift ein Ausschluss? Bei Gesundheitsinformationen hängt es an der Wertung zum Bezug.
    * @key p50/abs2/satz1
    * @key p50/abs2/z1
    * @key p50/abs2/z2
    * @key p50/abs2/z3
    * @key p50/abs3 -/
def ausgeschlossen : Ausschluss → Wertung
  | .keiner => .nein
  | .anfrage w k e => ofBool (!w && k && e)
  | .katalog angaben => ofBool (!angaben)
  | .gesundheitsinfo bezug => nicht bezug
  | .pflichttext g p => ofBool (g && p)

/-- § 50 Abs 1: Gehört die Maßnahme zur Arzneimittelwerbung? `foerderungsziel`: Sie hat das Ziel, Verschreibung, Abgabe, Verkauf oder Verbrauch zu fördern.
    * @key p50/abs1/satz1
    * @key p50/abs1/z1
    * @key p50/abs1/z2
    * @key p50/abs1/z3
    * @key p50/abs1/z4
    * @key p50/abs1/z5
    * @key p50/abs1/z6
    * @key p50/abs1/z7 -/
def werbung (m : Massnahme) (foerderungsziel : Wertung) (a : Ausschluss) : Wertung :=
  und (nicht (ausgeschlossen a)) (match m with
    | .anVerbraucher | .anFachkreise | .sonstige => foerderungsziel
    | _ => .ja)

/-- Besuche von Pharmareferenten, Ärztemuster, Vorteile, Sponsern und Reisekosten sind Werbung, auch ohne Prüfung des Ziels. -/
theorem amg_besuch_und_muster_sind_werbung :
    werbung .pharmareferentenBesuch .offen .keiner = .ja ∧ werbung .aerztemuster .nein .keiner = .ja ∧ werbung .vorteile .offen .keiner = .ja ∧
    werbung .sponsern .offen .keiner = .ja ∧ werbung .reisekosten .offen .keiner = .ja ∧ werbung .sonstige .nein .keiner = .nein ∧
    werbung .anVerbraucher .ja .keiner = .ja ∧ werbung .anFachkreise .offen .keiner = .offen := by
  decide

/-- Die Ausnahmen greifen nur mit allen Bedingungen: eine Antwort mit Werbezweck, ein Katalog mit Angaben über Arzneimittel, eine Gesundheitsinformation mit indirektem Bezug und ein
    Beipacktext, der keiner Pflicht dient, bleiben im Abschnitt. -/
theorem amg_ausnahmen_eng :
    ausgeschlossen .keiner = .nein ∧
    ausgeschlossen (.anfrage false true true) = .ja ∧ ausgeschlossen (.anfrage true true true) = .nein ∧ ausgeschlossen (.anfrage false false true) = .nein ∧
    ausgeschlossen (.anfrage false true false) = .nein ∧ ausgeschlossen (.katalog false) = .ja ∧ ausgeschlossen (.katalog true) = .nein ∧
    ausgeschlossen (.gesundheitsinfo .nein) = .ja ∧ ausgeschlossen (.gesundheitsinfo .ja) = .nein ∧ ausgeschlossen (.gesundheitsinfo .offen) = .offen ∧
    ausgeschlossen (.pflichttext true true) = .ja ∧ ausgeschlossen (.pflichttext true false) = .nein ∧ ausgeschlossen (.pflichttext false true) = .nein ∧
    werbung .anVerbraucher .ja (.gesundheitsinfo .nein) = .nein := by
  decide

end AustrianLawLean.AMG.WerbungBegriff
