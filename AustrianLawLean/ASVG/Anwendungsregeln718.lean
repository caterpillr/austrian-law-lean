import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# ASVG: Anwendungsregeln der Novellen 2018 bis 2022, die noch entscheiden (§§ 718, 734, 747, 752 ASVG)

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 713 (`NOR40201632`), § 714 (`NOR40206245`), § 715 (`NOR40206233`), § 716 (`NOR40210859`), § 717 (`NOR40209619`), § 717b (`NOR40210860`), § 718 (`NOR40276454`), § 719 (`NOR40210862`), § 720 (`NOR40210863`), § 721 (`NOR40210431`), § 722 (`NOR40211785`), § 723 (`NOR40213162`), § 724 (`NOR40213393`), § 725 (`NOR40216115`), § 729 (`NOR40223711`), § 730 (`NOR40219003`), § 731 (`NOR40219005`), § 732 (`NOR40219006`), § 734 (`NOR40233128`), § 743 (`NOR40226703`), § 747 (`NOR40269466`), § 752 (`NOR40232071`), § 753 (`NOR40232073`), § 757 (`NOR40235432`), § 760 (`NOR40239414`), § 761a (`NOR40243312`), § 763 (`NOR40242770`), § 767 (`NOR40243304`), § 772 (`NOR40245136`), § 809 (`NOR40269470`).

§ 747 in dieser Fassung gilt vom 1. April 2025 (§ 809 Abs 1 Z 4) bis 30. März 2027: § 809 Abs 2 setzt ihn mit 31. März 2027 außer
Kraft. Für andere Tage rechnet das Modul nicht (`offen`); die Vorfassung ist nicht gelesen.

Zitate:
* **§ 718 Abs 3 ASVG:** „Für die Erstattung von Beiträgen, die vor dem 1. Jänner 2019 entrichtet wurden, sind weiterhin die §§ 70 und 70a in der am 31. Dezember 2019 geltenden Fassung anzuwenden; dies gilt nicht, soweit diese Beiträge zusammen mit Beiträgen, die ab 1. Jänner 2019 entrichtet wurden, für ein bestimmtes Kalenderjahr entrichtet wurden.“
* **§ 718 Abs 4 Satz 1 ASVG:** „§ 131 Abs. 1 tritt zu dem Zeitpunkt in Kraft, den die Bundesministerin für Arbeit, Soziales, Gesundheit und Konsumentenschutz durch Verordnung festsetzt.“
* **§ 718 Abs 4 Satz 2 ASVG:** „Die Verordnung ist zu erlassen, sobald für die Österreichische Gesundheitskasse ein Gesamtvertrag nach § 341 abgeschlossen wurde und ein einheitlicher Leistungskatalog wirksam wird.“
* **§ 718 Abs 15 Satz 1 ASVG:** „dürfen dienstgeberseitig nicht aus dem Grund der Organisationsänderungen durch das Bundesgesetz BGBl. I Nr. 100/2018 gekündigt werden.“
* **§ 734 Satz 1 und 2 ASVG:** „§ 175 Abs. 1a und 1b in der Fassung des Bundesgesetzes BGBl. I Nr. 23/2020 tritt rückwirkend mit 11. März 2020 in Kraft und mit Ablauf des 31. März 2021 außer Kraft.“ „Die Regelung ist auf jene Versicherungsfälle anzuwenden, die ab dem 11. März 2020 eingetreten sind.“
* **§ 752 Abs 3 ASVG:** „§ 175 Abs. 1b in der Fassung der Z 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 61/2021 ist auf jene Versicherungsfälle anzuwenden, die vom 11. März 2020 bis 31. März 2021 eingetreten sind.“
* **§ 747 Abs 2 ASVG:** „ein pauschales Honorar in Höhe von 15 Euro zu bezahlen.“ „Zuzahlungen der Patientinnen und Patienten sind unzulässig.“
* **§ 747 Abs 3 ASVG:** „ein Honorar in Höhe von fünf Euro pro Vial (Impffläschchen) zu bezahlen.“
* **§ 809 Abs 2 ASVG:** „§ 747 samt Überschrift tritt mit 31. März 2027 außer Kraft.“

## Rechtsprechung

Abgefragt am 30. Dezember 2026 (OGH, Justiz, Rechtssätze): ‚ASVG §718‘, ‚§734‘, ‚§747‘, ‚§752‘ (je 0 Treffer). VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlaut:**
* § 718 Abs 4 schiebt das Inkrafttreten einer Fassung von § 131 Abs 1 bis zu einer Verordnung auf; das RIS zeigt diese Fassung im Paragraphen mit dem Vermerk ‚zum Inkrafttreten vgl. § 718 Abs. 1 Z 3 und Abs. 4‘. Ob eine Verordnung erlassen wurde, hat dieses Modul nicht geprüft; der Stand ist Eingabe.

## Befunde

* Vor einer Verordnung nach § 718 Abs 4 gilt die angezeigte Neufassung von § 131 Abs 1 nicht (`asvg_fassung131_ohne_verordnung`).

## Annahmen

* Die Fassung von § 175 Abs 1a und 1b ab 1. April 2021 und spätere Änderungen rechnet `ASVG.Arbeitsunfall`; hier nur, welcher Zeitraum welche Regel nach Telearbeit nennt.

## Mutation

Überleben muss die Vertauschung der zwei Voraussetzungen in `verordnungZuErlassen`: die Verknüpfung ist symmetrisch.

## Nicht modelliert

Inkrafttretensdaten, die Neuordnung der Versicherungsträger 2019 und 2020 und abgelaufene Fristen.

## Stellen

@nicht-modelliert 10008147/p713/abs1-4: Inkrafttreten und Außerkrafttreten von Regeln über die e-card und Meldungen 2018 und 2019.
@nicht-modelliert 10008147/p714/t1: Inkrafttreten der Datenschutz-Anpassungen mit 25. Mai 2018.
@nicht-modelliert 10008147/p715/t1: Inkrafttreten mit 1. Juli 2018.
@nicht-modelliert 10008147/p716/abs1/satz1: Inkrafttreten mit Kundmachung 2018.
@nicht-modelliert 10008147/p716/abs1/satz2: Anmerkung zu aufgehobenen Absätzen.
@nicht-modelliert 10008147/p716/abs4: Verlängerung befristeter Bestellungen leitender Angestellter bis Ende 2019.
@nicht-modelliert 10008147/p716/abs7: Fortgeltung erloschener Verträge bis Ende 2019.
@nicht-modelliert 10008147/p716/abs8: Rückwirkendes Inkrafttreten mit 2014.
@nicht-modelliert 10008147/p717/t1: Inkrafttreten mit September 2018.
@nicht-modelliert 10008147/p717b/t1: Datenlieferung der Träger binnen 14 Tagen zur Vorbereitung der Verwaltungskörper 2019.
@nicht-modelliert 10008147/p718/abs1/satz1: Einleitung zum Inkrafttreten.
@nicht-modelliert 10008147/p718/abs1/z1-3: Inkrafttretensdaten der Organisationsreform 2019 und 2020.
@nicht-modelliert 10008147/p718/abs1a: Ersetzung einer Fassung von § 717b.
@nicht-modelliert 10008147/p718/abs2: Außerkrafttretensdaten der Reform.
@nicht-modelliert 10008147/p718/abs5/satz1: Außerkrafttreten des § 319a mit Ende 2022.
@nicht-modelliert 10008147/p718/abs5/satz2: Letztmalige Pauschalüberweisung zwischen Trägern für 2019.
@nicht-modelliert 10008147/p718/abs6/satz1: Weitergeltung der Verträge der Gebietskrankenkassen bis zu neuen Abschlüssen; Trägerorganisation, ob es neue gibt, ist Tatsache.
@nicht-modelliert 10008147/p718/abs6/satz2: Kündigungs- und Erlöschensgründe bleiben unberührt; Vertragspartnerrecht der Träger.
@nicht-modelliert 10008147/p718/abs7: Fortbestand der Verträge der Bauernversicherung bis zu einem neuen Gesamtvertrag; Trägerorganisation.
@nicht-modelliert 10008147/p718/abs7a: Nachweis der fachlichen Eignung der Versicherungsvertreter bis Ende 2022.
@nicht-modelliert 10008147/p718/abs8: Auflösung von Betriebskrankenkassen mit 2020.
@nicht-modelliert 10008147/p718/abs8a: Vermögensübergang der vier aufgelösten Betriebskassen an die Gesundheitskasse; Trägerorganisation.
@nicht-modelliert 10008147/p718/abs8b: Vermögensübergang der Kasse der Wiener Verkehrsbetriebe; Trägerorganisation.
@nicht-modelliert 10008147/p718/abs9: Stiftungen der Betriebsunternehmer; Trägerorganisation.
@nicht-modelliert 10008147/p718/abs10: Rechnungswesen und Unterlagen der aufgelösten Kassen 2019 und 2020.
@nicht-modelliert 10008147/p718/abs10a: Übergang der Dienstverhältnisse der Kassenbediensteten 2020.
@nicht-modelliert 10008147/p718/abs11/satz1: Satzung der Gesundheitskasse bis Ende 2020.
@nicht-modelliert 10008147/p718/abs11/satz2: Weitergeltung alter Satzungen bis zur neuen; überholt.
@nicht-modelliert 10008147/p718/abs12: Übergang der Bediensteten des Hauptverbandes 2020; Trägerorganisation.
@nicht-modelliert 10008147/p718/abs13: Kollektivvertragsfähigkeit beim Dachverband; Trägerorganisation.
@nicht-modelliert 10008147/p718/abs14/satz1-4: Entgelt einzelner Funktionsträger der Sozialversicherung.
@nicht-modelliert 10008147/p718/abs15/satz2: Anmerkung zu einem aufgehobenen Absatz.
@nicht-modelliert 10008147/p718/abs17: Ausbildung der Sozialversicherungsbediensteten; Auftrag an den Dachverband.
@nicht-modelliert 10008147/p718/abs18: Welche Abteilungen beim Dachverband bleiben; Trägerorganisation.
@nicht-modelliert 10008147/p718/abs19: Übergang für die Verwaltungskörper bis Ende 2019.
@nicht-modelliert 10008147/p719/t1: Zuständigkeitsvorschriften anderer Bundesgesetze gelten als mitgeändert; reine Verweisregel.
@nicht-modelliert 10008147/p720/t1/satz1-3: Ersetzung der Trägerbezeichnungen in anderen Bundesgesetzen ab 2020; reine Begriffsersetzung.
@nicht-modelliert 10008147/p721/t1: Inkrafttreten mit 2020.
@nicht-modelliert 10008147/p722/abs1: Inkrafttretensdaten 2019.
@nicht-modelliert 10008147/p722/abs2: § 5 Abs 1 Z 17 auch auf noch offene Sachverhalte vor Juli 2019; nur in damals unerledigten Verfahren.
@nicht-modelliert 10008147/p723/t1: Inkrafttreten mit Kundmachung 2019.
@nicht-modelliert 10008147/p724/abs1-2: Inkrafttreten von Regeln über die e-card.
@nicht-modelliert 10008147/p724/abs3: e-cards ohne Lichtbild bis Ende 2020, höchstens drei Jahre gültig; abgelaufen.
@nicht-modelliert 10008147/p725/t1: § 7 Z 1 lit e ab 1. Juli 2019, auch auf davor verwirklichte Sachverhalte; wen § 7 erfasst, rechnet dieses Modul nicht.
@nicht-modelliert 10008147/p729/t1: Inkrafttreten mit 2021.
@nicht-modelliert 10008147/p730/t1: Inkrafttreten mit 2020.
@nicht-modelliert 10008147/p731/abs1-7: Rechtsnachfolge, Abgaben- und Registerfragen der Zusammenführung der Träger 2020.
@nicht-modelliert 10008147/p731/abs8: Inkrafttreten mit 2020.
@nicht-modelliert 10008147/p732/abs1-7: Auflösung und Stiftungen von Betriebskrankenkassen; Trägerorganisation.
@nicht-modelliert 10008147/p743/t1: Inkrafttreten der COVID-19-Freistellungsregeln.
@nicht-modelliert 10008147/p747/abs2/satz3: Kostenersatz des Bundes an die Gesundheitskasse.
@nicht-modelliert 10008147/p752/abs1/satz1: Einleitung zum Inkrafttreten.
@nicht-modelliert 10008147/p752/abs1/z2: Rückwirkendes Inkrafttreten einer Entgeltausnahme 2021.
@nicht-modelliert 10008147/p752/abs2: Außerkrafttreten eines Absatzes von § 734 mit März 2021.
@nicht-modelliert 10008147/p753/t1: Inkrafttreten mit Juli 2021.
@nicht-modelliert 10008147/p757/abs1/satz1: Einleitung zum Inkrafttreten.
@nicht-modelliert 10008147/p757/abs1/z1-3: Inkrafttretensdaten 2021.
@nicht-modelliert 10008147/p757/abs2/satz1: Inkrafttreten der Ticketregel mit Juli 2021.
@nicht-modelliert 10008147/p757/abs2/satz2: Anwendung nur auf Karten, die nach Juni 2021 gekauft wurden; ältere Karten sind abgelaufen.
@nicht-modelliert 10008147/p760/abs1: Inkrafttretensdaten von Freistellungsregeln.
@nicht-modelliert 10008147/p760/abs2: Verordnung darf frühestens im Dezember 2021 in Kraft treten.
@nicht-modelliert 10008147/p761a/t1: Inkrafttreten mit Juli 2022.
@nicht-modelliert 10008147/p763/t1: Inkrafttreten mit 2022.
@nicht-modelliert 10008147/p767/t1: Inkrafttreten mit 2023.
@nicht-modelliert 10008147/p772/t1: Inkrafttreten mit 2023.

@nicht-modelliert 10008147/p809/abs1/satz1: Einleitung zum Inkrafttreten.
@nicht-modelliert 10008147/p809/abs1/z1-3: Inkrafttretensdaten von Änderungen 2025 und 2026, außerhalb von § 747.
@nicht-modelliert 10008147/p809/abs1/z5-6: Rückwirkendes Inkrafttreten von Übergangsregeln zu § 796, außerhalb dieses Moduls.
@nicht-modelliert 10008147/p809/abs3: Rezeptgebühr 2026 nicht vervielfacht; außerhalb dieses Moduls (`ASVG.Rezeptgebuehr`).
@nicht-modelliert 10008147/p809/abs4: Obergrenze der Rezeptgebühren 2026 bis 2029; außerhalb dieses Moduls.
@nicht-modelliert 10008147/p809/abs5/satz1-2: Vorlagefristen der Gesundheitskasse gegenüber dem Bund für den Kostenersatz; Behördenfrist.
@nicht-modelliert 10008147/p809/abs6/satz1-2: Krankenversicherungsbeitrag 2025 bei Ausgleichszulage; Jahr vorbei.
@nicht-modelliert 10008147/p809/abs7/satz1-2: Einrichtung eines Gesundheitsreformfonds; Gesetzesauftrag.
@nicht-modelliert 10008147/p809/abs8/satz1-2: Evaluierungsauftrag an das Ministerium.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 718, 734, 747, 752, 809 ASVG | `asvg_erstattung_alt`, `asvg_fassung131_ohne_verordnung`, `asvg_telearbeit_zeitraum`, `asvg_impfung747_zeit`

namespace AustrianLawLean.ASVG.Anwendungsregeln718

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Beitragserstattung -/

/-- § 718 Abs 3: Gelten für die Erstattung dieser Beiträge die §§ 70 und 70a in der Fassung 2019? `zusammenMitNeuen`: Sie
    wurden mit Beiträgen ab 2019 für ein bestimmtes Kalenderjahr entrichtet („soweit“: je Beitragsteil).
    @key 10008147/p718/abs3 -/
def altesErstattungsrecht (entrichtet : Datum) (zusammenMitNeuen : Bool) : Bool :=
  Datum.lt entrichtet ⟨2019, 1, 1⟩ && !zusammenMitNeuen

theorem asvg_erstattung_alt :
    altesErstattungsrecht ⟨2018, 12, 31⟩ false = true ∧ altesErstattungsrecht ⟨2019, 1, 1⟩ false = false ∧
    altesErstattungsrecht ⟨2018, 6, 1⟩ true = false := by decide

/-! ## Wahlarzt: die aufgeschobene Fassung von § 131 Abs 1 -/

/-- Stand der Verordnung nach § 718 Abs 4. -/
inductive Verordnung where
  | unbekannt
  | keine
  | setztFest (ab : Datum)
  deriving Repr

/-- § 718 Abs 4 Satz 1: Gilt die aufgeschobene Fassung von § 131 Abs 1 am Tag?
    @key 10008147/p718/abs4/satz1 -/
def neueFassung131 (v : Verordnung) (tag : Datum) : Wertung :=
  match v with
  | .unbekannt => .offen
  | .keine => .nein
  | .setztFest ab => if Datum.le ab tag then .ja else .nein

/-- § 718 Abs 4 Satz 2: Muss die Verordnung erlassen werden? Beide Voraussetzungen.
    @key 10008147/p718/abs4/satz2 -/
def verordnungZuErlassen (gesamtvertrag katalogWirksam : Wertung) : Wertung := Wertung.und gesamtvertrag katalogWirksam

theorem asvg_fassung131_ohne_verordnung :
    neueFassung131 .keine ⟨2027, 1, 1⟩ = .nein ∧ neueFassung131 .unbekannt ⟨2027, 1, 1⟩ = .offen ∧
    neueFassung131 (.setztFest ⟨2027, 1, 1⟩) ⟨2027, 1, 1⟩ = .ja ∧
    neueFassung131 (.setztFest ⟨2027, 1, 1⟩) ⟨2026, 12, 31⟩ = .nein := by decide

theorem asvg_verordnung_beides :
    verordnungZuErlassen .ja .ja = .ja ∧ verordnungZuErlassen .ja .nein = .nein ∧
    verordnungZuErlassen .nein .ja = .nein ∧ verordnungZuErlassen .offen .ja = .offen := by decide

/-! ## Kündigungsschutz der Sozialversicherungsbediensteten -/

/-- § 718 Abs 15 Satz 1: Verbietet er diese Kündigung durch den Dienstgeber? Bediensteter der Sozialversicherung in aufrechtem
    Dienstverhältnis am 31. Dezember 2018 und Kündigung wegen der Organisationsänderungen. `false` heißt nicht, dass die
    Kündigung sonst zulässig ist.
    @key 10008147/p718/abs15/satz1 -/
def kuendigungVerboten (dienstverhaeltnisEnde2018 wegenReform : Bool) : Bool := dienstverhaeltnisEnde2018 && wegenReform

theorem asvg_kuendigung_reform :
    kuendigungVerboten true true = true ∧ kuendigungVerboten true false = false ∧ kuendigungVerboten false true = false := by
  decide

/-! ## Unfall bei Telearbeit 2020 und 2021 -/

/-- Welche Telearbeitsregel für einen Versicherungsfall mit diesem Tag genannt ist. -/
inductive TelearbeitsRegel where
  /-- Vor dem 11. März 2020: keine der beiden. -/
  | davor
  /-- § 175 Abs 1a und 1b der COVID-19-Fassungen (§§ 734, 752 Abs 3). -/
  | covid
  /-- Ab 1. April 2021 (§ 752 Abs 1 Z 1): die dauerhafte Fassung samt späteren. -/
  | ab2021
  deriving DecidableEq, Repr

/-- §§ 734, 752 Abs 1 Z 1 und Abs 3: die Regel nach dem Tag des Versicherungsfalls.
    @key 10008147/p734/t1/satz1
    @key 10008147/p734/t1/satz2
    @key 10008147/p752/abs1/z1
    @key 10008147/p752/abs1/z3
    @key 10008147/p752/abs3 -/
def telearbeitsRegel (tag : Datum) : TelearbeitsRegel :=
  if Datum.lt tag ⟨2020, 3, 11⟩ then .davor else if Datum.le tag ⟨2021, 3, 31⟩ then .covid else .ab2021

theorem asvg_telearbeit_zeitraum :
    telearbeitsRegel ⟨2020, 3, 10⟩ = .davor ∧ telearbeitsRegel ⟨2020, 3, 11⟩ = .covid ∧
    telearbeitsRegel ⟨2021, 3, 31⟩ = .covid ∧ telearbeitsRegel ⟨2021, 4, 1⟩ = .ab2021 := by decide

/-! ## Impfung gegen SARS-CoV-2 -/

/-- Wo geimpft wird. -/
inductive Impfstelle where
  /-- Niedergelassene Ärztin, niedergelassener Arzt, Gruppenpraxis oder Primärversorgungseinheit (§ 747 Abs 1). -/
  | niedergelassen
  /-- Selbständiges Ambulatorium (§ 747 Abs 1). -/
  | ambulatorium
  /-- Von einem Bundesland oder einer Gemeinde eingerichtete öffentliche Impfstelle (§ 747 Abs 2a). -/
  | oeffentlich
  /-- Jede andere Stelle, etwa Spital oder Betrieb: § 747 nennt sie nicht. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 809 Abs 1 Z 4 und Abs 2: Der gelesene § 747 gilt vom 1. April 2025 bis 30. März 2027.
    @key 10008147/p809/abs1/z4
    @key 10008147/p809/abs2 -/
def gelesen747 (tag : Datum) : Bool := Datum.le ⟨2025, 4, 1⟩ tag && Datum.lt tag ⟨2027, 3, 31⟩

/-- § 747 Abs 1, 2 Satz 2 und 2a: Darf von der geimpften Person eine Zuzahlung verlangt werden? `nein` nur am Tag des Geltungszeitraums
    bei einer genannten Stelle und dem vom Bund zur Verfügung gestellten und finanzierten Impfstoff; sonst sagt § 747 nichts
    (`offen`).
    @key 10008147/p747/abs1
    @key 10008147/p747/abs2/satz2
    @key 10008147/p747/abs2a -/
def zuzahlung747 (tag : Datum) (stelle : Impfstelle) (bundesimpfstoff : Bool) : Wertung :=
  if gelesen747 tag && stelle != .sonst && bundesimpfstoff then .nein else .offen

/-- Wer die Leistung erbringt. -/
inductive Impfleistung where
  /-- Eine Impfstelle: je Impfung. -/
  | impfungen (stelle : Impfstelle) (anzahl : Nat)
  /-- Öffentliche Apotheke: je Vial bezogenen Impfstoffs. -/
  | apothekenVials (anzahl : Nat)

/-- § 747 Abs 2 Satz 1, Abs 2a und 3: Honorar der Österreichischen Gesundheitskasse in Cent. `none` außerhalb des
    Geltungszeitraums, ohne Bundesimpfstoff oder bei einer nicht genannten Stelle: dazu sagt § 747 nichts.
    @key 10008147/p747/abs2/satz1
    @key 10008147/p747/abs3 -/
def honorar747 (tag : Datum) (bundesimpfstoff : Bool) (l : Impfleistung) : Option Nat :=
  if !(gelesen747 tag && bundesimpfstoff) then none else
  match l with
  | .impfungen stelle n => if stelle = .sonst then none else some (1500 * n)
  | .apothekenVials n => some (500 * n)

theorem asvg_impfung747 :
    zuzahlung747 ⟨2026, 12, 30⟩ .niedergelassen true = .nein ∧ zuzahlung747 ⟨2026, 12, 30⟩ .ambulatorium true = .nein ∧
    zuzahlung747 ⟨2026, 12, 30⟩ .oeffentlich true = .nein ∧ zuzahlung747 ⟨2026, 12, 30⟩ .sonst true = .offen ∧
    zuzahlung747 ⟨2026, 12, 30⟩ .niedergelassen false = .offen ∧
    honorar747 ⟨2026, 12, 30⟩ true (.impfungen .niedergelassen 3) = some 4500 ∧
    honorar747 ⟨2026, 12, 30⟩ true (.impfungen .oeffentlich 1) = some 1500 ∧
    honorar747 ⟨2026, 12, 30⟩ true (.impfungen .sonst 3) = none ∧
    honorar747 ⟨2026, 12, 30⟩ false (.impfungen .niedergelassen 3) = none ∧
    honorar747 ⟨2026, 12, 30⟩ true (.apothekenVials 3) = some 1500 ∧
    honorar747 ⟨2026, 12, 30⟩ false (.apothekenVials 3) = none := by decide +kernel

/-- Grenztage: ab 1. April 2025 und bis 30. März 2027; davor und danach offen. -/
theorem asvg_impfung747_zeit :
    zuzahlung747 ⟨2025, 3, 31⟩ .niedergelassen true = .offen ∧ zuzahlung747 ⟨2025, 4, 1⟩ .niedergelassen true = .nein ∧
    zuzahlung747 ⟨2027, 3, 30⟩ .niedergelassen true = .nein ∧ zuzahlung747 ⟨2027, 3, 31⟩ .niedergelassen true = .offen ∧
    honorar747 ⟨2025, 3, 31⟩ true (.apothekenVials 1) = none ∧ honorar747 ⟨2025, 4, 1⟩ true (.apothekenVials 1) = some 500 ∧
    honorar747 ⟨2027, 3, 30⟩ true (.apothekenVials 1) = some 500 ∧ honorar747 ⟨2027, 3, 31⟩ true (.apothekenVials 1) = none := by
  decide +kernel

end AustrianLawLean.ASVG.Anwendungsregeln718
