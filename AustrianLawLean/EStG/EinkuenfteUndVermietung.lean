import AustrianLawLean.EStG.Einkunftsarten
import AustrianLawLean.EStG.Vermietung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-! # Einkünfte, Bewirtung, Liebhaberei und Grundanteil bei der Vermietung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 30.12.2026, GrundanteilV §§ 1 bis 3 (NOR40180727, NOR40180728, NOR40180729), LVO §§ 1, 2 und 8 (NOR40261129, NOR40261130, NOR40261133), EStG 1988 § 16 (NOR40282686), § 19 (NOR40246107), § 20 (NOR40248368) und § 124b (NOR40282710).
Zitate ohne Änderungsvermerk wurden am 20.12.2026 gelesen, damals: § 16 `NOR40274823`, § 124b `NOR40280839`.

§ 2 Abs 1 GrundanteilV (Auszug): „In Gemeinden mit weniger als 100 000 Einwohnern sind als Anteil des Grund und Bodens 20% auszuscheiden, wenn der durchschnittliche Quadratmeterpreis für als Bauland gewidmete und voll aufgeschlossene unbebaute Grundstücke (baureifes Land) weniger als 400 Euro beträgt.“

§ 3 Abs 2 Satz 2 GrundanteilV: „Eine erhebliche Abweichung ist dann gegeben, wenn der tatsächliche Anteil des Grund und Bodens um zumindest 50% abweicht.“

Das Modul hat vier voneinander unabhängige Teile in eigenen Namensräumen: die Bewirtung von Geschäftsfreunden (`Bewirtung.abzug`, § 20 Abs 1 Z 3 EStG), die zeitliche Zuordnung von Rückzahlungen (`Einkunftsarten.rueckzahlungJahr`, § 19 Abs 2 EStG), die Liebhabereivermutung bei der Gebäudeüberlassung (`Liebhaberei.beurteile` und `horizont`, LVO) und den pauschalen Grundanteil (`Grundanteil.pauschale`, GrundanteilV).

## Rechtsprechung

ErläutRV 1534 BlgNR XXVII. GP zum AbgÄG 2022 betreffen Teilstrich 1 und 2 von § 19 Abs 1 Z 2. Die Materialien ersetzen keine Entscheidung zu Teilstrich 3 und 4.

## Stellen außerhalb der Kernregel

@nicht-modelliert 10004570/p16: Nur die Aufteilung des Grundanteils nach lit d Satz 2 bis 4 ist Gegenstand dieses Moduls (`Grundanteil`); die übrigen Werbungskosten und die Absetzung für Abnutzung stehen in anderen Modulen (`EStG.Vermietung`, `EStG.AbsetzungAbnutzung`).
@nicht-modelliert 10004570/p19: Zufluss und Abfluss im Übrigen (Abs 1 und 3, regelmäßig wiederkehrende Einnahmen) stehen in `EStG.Einkunftsarten`; hier wird nur die Zuordnung von Rückzahlungen nach Abs 2 gerechnet.
@nicht-modelliert 10004570/p20: Die übrigen nicht abzugsfähigen Aufwendungen und Ausgaben des § 20 sind nicht Gegenstand dieses Moduls; hier steht nur die Bewirtung von Geschäftsfreunden (Abs 1 Z 3).
@nicht-modelliert 10004570/p20/abs1/z3/satz4: Die Durchschnittssätze für Steuerpflichtige mit Ausfuhrumsätzen sind eine Verordnungsermächtigung und stehen nicht im Modell.
@nicht-modelliert 10004570/p20/abs1/z3/satz5: Der Begriff der Ausfuhrumsätze gehört zu den Durchschnittssätzen von Satz 4, die nicht modelliert sind.
@nicht-modelliert 10004570/p124b: Die übrigen Anwendungsbestimmungen des § 124b sind nicht Gegenstand dieses Moduls; hier stehen nur Z 354 (Bewirtung 2020) und Z 399 (Zuordnung von Rückzahlungen).
@nicht-modelliert 10004804/p1: Welche Betätigung unter § 1 Abs 1 oder Abs 2 fällt, entscheidet vor dem Modul; das Ergebnis steht in den Eingaben (gebaeude).
@nicht-modelliert 10004804/p2/abs1: Die Umstände der Absicht (Ausmaß der Verluste, Marktverhalten und weitere) sind das Gesamtbild und stecken in der Eingabe endeVorGewinn und im Ergebnis `Bewertung.gesamtbild`; sie werden nicht gerechnet.
@nicht-modelliert 10004804/p2/abs4/satz1: Die Prüfung der Gesamtgewinnerwartung bei Betätigungen nach § 1 Abs 2 selbst ist nicht modelliert; nur die Länge des absehbaren Zeitraums steht in `Liebhaberei.horizontZ3`.
@nicht-modelliert 10004804/p2/abs4/satz2: Die Folge der Liebhaberei bei Betätigungen nach § 1 Abs 2 ist nicht modelliert.
@nicht-modelliert 10004804/p8/abs1: Der Beginn der Anwendung der Abschnitte I und II im Jahr 1993 liegt vor dem Modellbereich.
@nicht-modelliert 10004804/p8/abs2: Das Außerkrafttreten der Verordnung von 1990 liegt vor dem Modellbereich.
@nicht-modelliert 10004804/p8/abs3/satz2: Die Erklärung bis 31. Dezember 1999, die neue Fassung auf alle nicht rechtskräftig veranlagten Jahre anzuwenden, ist eine Verfahrenserklärung und nicht modelliert.
@nicht-modelliert 20009521/p3/abs1/satz2: Die Beweismittel (etwa ein Gutachten) stecken in der Eingabe nachweis.
@nicht-modelliert 20009521/p3/abs1/satz3: Die freie Beweiswürdigung der Behörde ist eine Wertung; das Ergebnis steht in der Eingabe nachweis.

## Befunde

* **Annahme** (`Grundanteil.pauschale`) — GrundanteilV §§ 1 bis 3. Ohne Nachweis gelten 20, 30 oder 40 Prozent (§ 2 Abs 1 und 2) nach der Einwohnerzahl der letzten vor dem Beginn des Kalenderjahres der ersten Absetzung veröffentlichten Volkszählung (Abs 3), bei bereits vermieteten Grundstücken nach den Verhältnissen vom 1. Jänner 2016 (Abs 4). Die Geschäftseinheiten sind mindestens die angefangenen 400 m² Nutzfläche der Geschäftsräume (Abs 2 Satz 2, „jedenfalls“). Eine fehlende Volkszählung oder keine Einheit ist ein eigener Ausgang.
* **Lesart** (`Grundanteil.AbweichungBezug`) — GrundanteilV § 3 Abs 2 Satz 2. Die Abweichung des tatsächlichen Anteils „um zumindest 50%“ lässt offen, wovon die 50 % gerechnet werden: vom pauschalen oder vom tatsächlichen Anteil. Das Modell trägt beide Lesarten als Eingabe. Die Grenze von 50 % selbst steht im Wortlaut.
* **Modellgrenze** (`Liebhaberei.horizont`) — LVO § 2 Abs 3 und § 8 Abs 3. Der absehbare Zeitraum bei der Gebäudeüberlassung beträgt 25 und 28 Jahre für einen absehbaren Zeitraum, der nicht vor dem 14. November 1997 und vor dem 1. Jänner 2024 beginnt (§ 8 Abs 3 Satz 1 und die Fassung vor BGBl. II Nr. 89/2024), 30 und 33 Jahre für einen später beginnenden (§ 8 Abs 3 Satz 3). Davor galt der übliche Kalkulationszeitraum (`Horizont.frueheresRecht`). Die Betätigungen nach § 1 Abs 2 Z 3 haben 20 und 23, später 25 und 28 Jahre (`horizontZ3`, § 8 Abs 3 Satz 4); die Richtlinie der Verwaltung zitiert das als „§ 8 Abs. 4“.
* **Modellgrenze** (`Bewirtung.abzug`) — EStG § 20 Abs 1 Z 3. Der Zeitraum 2020 bis 2026 ist die Modellgrenze und sagt nichts über einen Wegfall der Regel ab 2027 aus. Ob die Aufwendungen Bewirtung von Geschäftsfreunden sind, ist eine Eingabe.
* **Wortlautfrage** (`Einkunftsarten.rueckzahlungJahr`) — EStG § 19 Abs 2 und § 124b Z 399 Satz 3. Gilt die Alternative auch für Teilstrich 3 und 4? Bei Förderung mit Anspruch 2020, Besteuerung 2021 und Rückzahlung 2023 bleibt die Alternative offen. Regeljahr ist im Modell das Abflussjahr.

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026, dieses Modul): 178 Mutanten, 168 gültig, 166 getötet, 2 überlebt, 10 ungültig (Fehler in einer Definition). Die zwei Überlebenden in `erheblich` sind gleichwertig: `≤` statt `<` beim Unterschied ändert nichts, weil bei Gleichheit der Unterschied 0 ist; der zweite betraf die frühere Konstante für 50 %, die beim Integrationsreview durch den Vergleich mit dem Doppelten der Abweichung ersetzt wurde (die Beispiele zu `erheblich` decken die Grenze bei genau 50 % von beiden Seiten ab). Sätze ohne brechenden Mutanten: `schranken`, `lt_falsch`, `vierzig_wie_vermietung`, `foldl_mem` (Hilfs- und Gleichheitssätze). Definitionen ohne Killer: keine. Nicht mutiert: `beispielV`, `beispielZ`.

## Nicht modelliert

* Kleine Vermietung, Bewirtungsvorsteuer und die verfahrensrechtliche Umsetzung einer abweichenden Zuordnung.
-/
-- Modultabelle: § 16, 19, 20, 124b EStG, §§ 1, 2, 8 LVO, §§ 1 bis 3 GrundanteilV | `grundfall`, `zweites_halbjahr_2020`, `abzug_nur_wenn_nachgewiesen`, `unmoeglicheReihenfolge`, `insolvenz_abflussjahr`, `anlaufzeitraumFrist`, `satz4_geht_vor`, `horizont_ab_2024`, `horizont_bis_2023`, `grundanteil_nachweis_geht_vor`, `pauschal_hoechstens_vierzig`, `vierzig_wie_vermietung`, `massgebliche_veroeffentlicht_vor_jahr`

/- EStG 1988, § 20 Abs. 1 Z 3 Satz 2 und 3 und § 124b Z 354, RIS 10004570.
   Bewirtung von Geschäftsfreunden 2020–2026. Keine Pauschalierung,
   keine Aussage über Umsatzsteuer, Mitarbeiteressen oder andere Werbung. -/
namespace AustrianLawLean.EStG.Bewirtung
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Ergebnis für die Bewirtung von Geschäftsfreunden. Jeder Grund, aus dem kein Betrag folgt, ist ein eigener Ausgang. -/
inductive Abzug where
  /-- Das Datum ist kein gültiger Kalendertag. -/
  | eingabeUngueltig
  /-- Die Aufwendung fällt vor 2020 oder nach 2026: außerhalb des Modells. -/
  | ausserhalbZeitraum
  /-- Es ist keine Bewirtung von Geschäftsfreunden (etwa Mitarbeiter): Diese Regel gilt nicht. -/
  | keineBewirtungVonGeschaeftsfreunden
  /-- Eine Wertung ist offen. -/
  | offen
  /-- Der Nachweis fehlt oder die Bewirtung dient nicht der Werbung oder die betriebliche Veranlassung überwiegt nicht weitaus: nicht abzugsfähig (Satz 1). -/
  | nichtAbzugsfaehig
  /-- Abzugsfähig in Viertelcent (ein Viertel Cent: so sind 50 % und 75 % ganzzahlig); das Vierfache der Kosten wäre der volle Betrag. -/
  | abzugsfaehig (viertelcent : Nat)
  deriving DecidableEq, Repr

/-- Der abzugsfähige Teil der Aufwendungen für die Bewirtung von Geschäftsfreunden. Es zählt das Datum des Anfallens der Aufwendungen.
    Eingaben: ob es Bewirtung von Geschäftsfreunden ist, ob der Steuerpflichtige nachweist, dass sie der Werbung dient, und ob die betriebliche oder berufliche Veranlassung weitaus
    überwiegt. Nur wenn beides nachgewiesen ist, ist die Hälfte abzugsfähig; nach dem 30. Juni 2020 und vor dem 1. Jänner 2021 75 %.

    Modellgrenze — EStG § 20 Abs 1 Z 3. Der Zeitraum 2020 bis 2026 ist die Modellgrenze und sagt nichts über einen Wegfall der Regel ab 2027 aus.
    @key 10004570/p20/abs1/z3/satz1
    @key 10004570/p20/abs1/z3/satz2
    @key 10004570/p20/abs1/z3/satz3
    @key 10004570/p124b/z354 -/
def abzug (tag : Datum) (kostenCent : Nat)
    (geschaeftsfreunde werbung weitausUeberwiegendBetrieblichOderBeruflich : Wertung) : Abzug :=
  if !tag.gueltig then .eingabeUngueltig
  else if tag.jahr < 2020 || 2026 < tag.jahr then .ausserhalbZeitraum
  else match geschaeftsfreunde with
    | .nein => .keineBewirtungVonGeschaeftsfreunden
    | .offen => .offen
    | .ja =>
      match werbung.und weitausUeberwiegendBetrieblichOderBeruflich with
      | .nein => .nichtAbzugsfaehig
      | .offen => .offen
      | .ja => .abzugsfaehig (kostenCent * (if tag.jahr = 2020 ∧ 7 ≤ tag.monat then 3 else 2))

/-- **Grundfall 2021 bis 2026:** Wer die Voraussetzungen nachweist, darf die Hälfte der Aufwendungen abziehen (zwei Viertelcent je Cent). -/
theorem grundfall (d : Datum) (k : Nat) (hg : d.gueltig = true)
    (h : 2021 ≤ d.jahr) (h2 : d.jahr ≤ 2026) :
    abzug d k .ja .ja .ja = .abzugsfaehig (k * 2) := by
  simp [abzug, hg, Wertung.und, show ¬ d.jahr < 2020 by omega,
    show ¬ 2026 < d.jahr by omega, show d.jahr ≠ 2020 by omega]

/-- **Zweites Halbjahr 2020:** Für Aufwendungen nach dem 30. Juni 2020 und vor dem 1. Jänner 2021 sind 75 % abzugsfähig (drei Viertelcent je Cent), bis 30. Juni 2020 die Hälfte. -/
theorem zweites_halbjahr_2020 (d : Datum) (k : Nat) (hg : d.gueltig = true) (hj : d.jahr = 2020) :
    abzug d k .ja .ja .ja = .abzugsfaehig (k * (if 7 ≤ d.monat then 3 else 2)) := by
  by_cases hm : 7 ≤ d.monat <;>
    simp [abzug, hg, Wertung.und, hj, hm]

/-- **Nur wenn nachgewiesen:** Ein abzugsfähiger Betrag setzt Bewirtung von Geschäftsfreunden, Nachweis der Werbung und weit überwiegende betriebliche Veranlassung voraus (Satz 3: „können … abgezogen werden“, nur bei Nachweis). -/
theorem abzug_nur_wenn_nachgewiesen (d : Datum) (k : Nat) (g w u : Wertung) (a : Nat)
    (h : abzug d k g w u = .abzugsfaehig a) : g = .ja ∧ w = .ja ∧ u = .ja := by
  unfold abzug at h
  split at h <;> try (simp at h; done)
  split at h <;> try (simp at h; done)
  cases g <;> cases w <;> cases u <;> simp_all [Wertung.und]

example : abzug ⟨2020,6,30⟩ 1 .ja .ja .ja = .abzugsfaehig 2 ∧
    abzug ⟨2020,7,1⟩ 1 .ja .ja .ja = .abzugsfaehig 3 ∧
    abzug ⟨2020,12,31⟩ 1 .ja .ja .ja = .abzugsfaehig 3 ∧
    abzug ⟨2021,1,1⟩ 1 .ja .ja .ja = .abzugsfaehig 2 ∧
    abzug ⟨2019,12,31⟩ 1 .ja .ja .ja = .ausserhalbZeitraum ∧
    abzug ⟨2027,1,1⟩ 1 .ja .ja .ja = .ausserhalbZeitraum ∧
    abzug ⟨2026,2,30⟩ 1 .ja .ja .ja = .eingabeUngueltig ∧
    abzug ⟨2026,1,1⟩ 9699 .ja .ja .offen = .offen ∧
    abzug ⟨2026,1,1⟩ 9699 .ja .nein .offen = .nichtAbzugsfaehig ∧
    abzug ⟨2026,1,1⟩ 9699 .ja .ja .nein = .nichtAbzugsfaehig ∧
    abzug ⟨2026,1,1⟩ 9699 .nein .ja .ja = .keineBewirtungVonGeschaeftsfreunden ∧
    abzug ⟨2026,1,1⟩ 9699 .offen .ja .ja = .offen := by decide
end AustrianLawLean.EStG.Bewirtung

/- § 19 Abs. 2, § 124b Z 399 EStG 1988, RIS 10004570.
   Zeitliche Zuordnung einer abzugsfähigen, einzelnen Rückzahlung außerhalb
   der Gewinnermittlung und Wiederkehrregel. § 16 Abs. 2 vorab geprüft.
   Bei Pensionen muss ein Bescheid vorliegen, der Bezug nach § 25 muss
   Abs. 1 Z 1 lit. c erfüllen. Nur bereits qualifizierte Einnahmen. -/
namespace AustrianLawLean.EStG.Einkunftsarten

/-- Ob eine Zuordnung zu einem anderen Jahr möglich ist (Z 399 Satz 3: „kann“). -/
inductive Alternative where
  /-- Keine abweichende Zuordnung. -/
  | keine
  /-- Eine Zuordnung zu diesem Jahr ist möglich, aber keine Automatik. -/
  | moeglich (jahr : Nat)
  /-- Ob die Alternative für diese Einnahme gilt, ist nach dem Wortlaut offen. -/
  | auslegungOffen
  deriving DecidableEq, Repr

/-- Die Zuordnung einer Rückzahlung zu einem Kalenderjahr. -/
structure Zuordnung where
  /-- Das Jahr nach § 19 Abs 2. -/
  regeljahr : Nat
  /-- Mögliches abweichendes Jahr nach § 124b Z 399 Satz 3, keine Automatik. -/
  alternativ : Alternative
  deriving DecidableEq, Repr

/-- Ergebnis der Zuordnung einer Rückzahlung. Jeder Grund, aus dem keine Zuordnung folgt, ist ein eigener Ausgang. -/
inductive Rueckzahlung where
  /-- Der Abfluss liegt vor dem Anspruchsjahr oder dem Besteuerungsjahr: unmögliche Reihenfolge der Jahre. -/
  | reihenfolgeUnmoeglich
  /-- Altrecht: Vor 2022 gilt die neue Zuordnung der Teilstriche 1 und 2 nur auf Antrag in einem offenen Verfahren; ohne Antrag rechnet das Modell nicht. -/
  | altrechtOhneAntrag
  /-- Die Zuordnung. -/
  | zugeordnet (z : Zuordnung)
  deriving DecidableEq, Repr

/-- Altfälle vor 2022 der ersten beiden Teilstriche nur bei Antrag im
    offenen Verfahren. Keine Aussage über die verfahrensrechtliche Umsetzung.
    Die Zuordnung nach Satz 3 gilt nur für die Teilstriche 1 und 2 (Pensionen, Bezüge, Rehabilitationsgeld, Arbeitslosengeld); für Insolvenznachzahlungen und
    Förderungen gilt Satz 1 (Abflussjahr).

    Wortlautfrage — EStG § 19 Abs 2 und § 124b Z 399 Satz 3. Gilt die Alternative auch für
    Teilstrich 3 und 4? Bei Förderung mit Anspruch 2020, Besteuerung 2021 und Rückzahlung 2023
    bleibt die Alternative offen. Regeljahr ist im Modell das Abflussjahr.
    @key 10004570/p19/abs1/z2
    @key 10004570/p19/abs2/satz1
    @key 10004570/p19/abs2/satz3
    @key 10004570/p124b/z399 -/
def rueckzahlungJahr (art : RueckwirkendeEinnahme)
    (anspruch besteuert abfluss : Nat) (antragImOffenenVerfahren : Bool) : Rueckzahlung :=
  if anspruch > abfluss || besteuert > abfluss then .reihenfolgeUnmoeglich else
  let neu := decide (2022 ≤ abfluss) || antragImOffenenVerfahren
  match art with
  | .pensionNachzahlung | .bezugNachParagraph25
  | .rehabilitationsgeldWiedereingliederungsgeld
  | .arbeitslosengeldUmschulungsgeldNotstandshilfe =>
    if neu then .zugeordnet ⟨rueckzahlungAbflussJahr anspruch,
      if besteuert != anspruch then .moeglich besteuert else .keine⟩ else .altrechtOhneAntrag
  | .insolvenzNachzahlung | .foerderungOeffentlicheMittel =>
    -- § 19 Abs. 2 Satz 1. Für Teilstrich 3 und 4 wird aus dem offenen
    -- Wortlaut von Z 399 Satz 3 kein weiteres Abflussjahr abgeleitet.
    .zugeordnet ⟨abfluss, if neu && besteuert != anspruch && besteuert != abfluss
      then .auslegungOffen else .keine⟩

/-- **Unmögliche Reihenfolge:** Liegt der Abfluss vor dem Anspruchsjahr, gibt es keine Zuordnung. -/
theorem unmoeglicheReihenfolge (art : RueckwirkendeEinnahme) (a b c : Nat)
    (h : c < a) (antrag : Bool) : rueckzahlungJahr art a b c antrag = .reihenfolgeUnmoeglich := by
  simp [rueckzahlungJahr, h]

/-- **Insolvenznachzahlung und Förderung:** Für die Teilstriche 3 und 4 gilt § 19 Abs 2 Satz 1: Das Regeljahr ist das Abflussjahr, in allen Fällen mit geordneten Jahren (Satz 3 gilt nur für Teilstrich 1 und 2). -/
theorem insolvenz_abflussjahr (art : RueckwirkendeEinnahme) (a b c : Nat) (antrag : Bool)
    (hart : art = .insolvenzNachzahlung ∨ art = .foerderungOeffentlicheMittel) (h1 : a ≤ c) (h2 : b ≤ c) :
    ∃ z : Zuordnung, rueckzahlungJahr art a b c antrag = .zugeordnet z ∧ z.regeljahr = c := by
  have h5 : ¬ ((decide (a > c) || decide (b > c)) = true) := by simp; omega
  rcases hart with rfl | rfl <;>
  · unfold rueckzahlungJahr
    simp only [h5]
    exact ⟨_, rfl, rfl⟩

example : rueckzahlungJahr .insolvenzNachzahlung 2020 2023 2023 false = .zugeordnet ⟨2023,.keine⟩ ∧
    rueckzahlungJahr .foerderungOeffentlicheMittel 2020 2021 2023 false = .zugeordnet ⟨2023,.auslegungOffen⟩ ∧
    rueckzahlungJahr .pensionNachzahlung 2024 2025 2026 false = .zugeordnet ⟨2024,.moeglich 2025⟩ ∧
    rueckzahlungJahr .pensionNachzahlung 2024 2024 2026 false = .zugeordnet ⟨2024,.keine⟩ ∧
    rueckzahlungJahr .insolvenzNachzahlung 2020 2020 2021 false = .zugeordnet ⟨2021,.keine⟩ ∧
    rueckzahlungJahr .pensionNachzahlung 2020 2020 2021 false = .altrechtOhneAntrag ∧
    rueckzahlungJahr .pensionNachzahlung 2020 2020 2021 true = .zugeordnet ⟨2020,.keine⟩ ∧
    rueckzahlungJahr .pensionNachzahlung 2025 2024 2023 false = .reihenfolgeUnmoeglich ∧
    rueckzahlungJahr .pensionNachzahlung 2021 2021 2022 false = .zugeordnet ⟨2021,.keine⟩ := by decide
end AustrianLawLean.EStG.Einkunftsarten

namespace AustrianLawLean.Liebhaberei
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
/- LVO 10004804 § 2 Abs. 2–4 und § 8 Abs. 3. Nur § 1 Abs. 1, Ertragsteuer,
   keine Fälle §§ 4–6. Ununterbrochene Jahreszählung auch bei Übertragung.
   Vorbereitung bezeichnet nur die Lage im Fünfjahresfenster. -/

/-- Ergebnis der Einordnung eines Jahres nach dem Anlaufzeitraum (§ 2 Abs 2 und 3). -/
inductive Bewertung where
  /-- Beginn oder erstes Anfallen von Aufwendungen sind unbekannt. -/
  | datenFehlen
  /-- Das Jahr liegt vor dem Beginn und vor dem ersten Anfallen von Aufwendungen. -/
  | davor
  /-- Das Jahr liegt nach dem ersten Anfallen von Aufwendungen und vor dem Beginn der Betätigung, innerhalb des Fünfjahresfensters: Anlaufzeitraum möglich. -/
  | vorbereitung
  /-- Gebäudeüberlassung: Der Anlaufzeitraum gilt nicht (Abs 3 Satz 1), maßgeblich ist die Prognose über den absehbaren Zeitraum. -/
  | gebaeudePrognose
  /-- Das Jahr liegt im Anlaufzeitraum: Einkünfte liegen jedenfalls vor. -/
  | anlauf
  /-- Ob im Anlaufzeitraum vor dem Gesamtgewinn die Betätigung beendet wird (Satz 4), ist offen. -/
  | anlaufOffen
  /-- Nach dem Anlaufzeitraum (oder bei Beendigung vor dem Gesamtgewinn) entscheidet das Gesamtbild der Verhältnisse. -/
  | gesamtbild
  deriving DecidableEq, Repr

/-- Einordnung des Jahres nach § 2 Abs 2: Die ersten drei Kalenderjahre ab Beginn der Betätigung, längstens die ersten fünf ab dem erstmaligen Anfallen von Aufwendungen, sind der Anlaufzeitraum (Satz 1).
    Dies gilt nicht bei der Gebäudeüberlassung (Abs 3 Satz 1) und nicht, wenn mit Beendigung vor dem Gesamtgewinn zu rechnen ist (Satz 4, dann auch nicht in den Jahren vor dem Beginn).
    Eingaben: Beginn und erstes Anfallen der Aufwendungen als Jahr (none gleich unbekannt), das beobachtete Jahr, ob es um eine Gebäudeüberlassung geht und die Wertung, ob die Betätigung
    vor dem Gesamtgewinn beendet wird.
    @key 10004804/p2/abs2/satz1
    @key 10004804/p2/abs2/satz2
    @key 10004804/p2/abs2/satz3
    @key 10004804/p2/abs2/satz4
    @key 10004804/p2/abs3/satz1 -/
def beurteile (beginn kosten : Option Nat) (jahr : Nat) (gebaeude : Bool) (endeVorGewinn : Wertung) : Bewertung :=
  match beginn, kosten with
  | some b, some k =>
    if jahr < min b k then .davor
    else if gebaeude then .gebaeudePrognose
    else if b + 3 ≤ jahr ∨ k + 5 ≤ jahr then .gesamtbild
    else match endeVorGewinn with
      | .ja => .gesamtbild
      | .offen => .anlaufOffen
      | .nein => if jahr < b then .vorbereitung else .anlauf
  | _, _ => .datenFehlen

/-- Das Ergebnis der Länge des absehbaren Zeitraums. -/
inductive Horizont where
  /-- Das Datum ist kein gültiger Kalendertag. -/
  | eingabeUngueltig
  /-- Der absehbare Zeitraum beginnt vor dem 14. November 1997: Es galt der übliche Kalkulationszeitraum und nicht die festen Jahre (§ 8 Abs 3 Satz 1). -/
  | frueheresRecht
  /-- Der absehbare Zeitraum in Jahren ab Beginn der entgeltlichen Überlassung und der Höchstzeitraum ab dem erstmaligen Anfallen von Aufwendungen. -/
  | jahre (normal hoechstens : Nat)
  deriving DecidableEq, Repr

/-- Der absehbare Zeitraum bei Gebäudeüberlassung nach § 2 Abs 3 Satz 3: 25 und 28 Jahre, für einen absehbaren Zeitraum, der nach dem 31. Dezember 2023 beginnt, 30 und 33 Jahre
    (§ 8 Abs 3 Satz 3 idF BGBl. II Nr. 89/2024). Der Beginn des absehbaren Zeitraums ist der Beginn der entgeltlichen Überlassung; die Fassung seit 14. November 1997 gilt, wenn er nicht vor diesem Tag begann
    (§ 8 Abs 3 Satz 1).
    @key 10004804/p2/abs3/satz2
    @key 10004804/p2/abs3/satz3
    @key 10004804/p8/abs3/satz1
    @key 10004804/p8/abs3/satz3 -/
def horizont (beginnZeitraum : Datum) : Horizont :=
  if !beginnZeitraum.gueltig then .eingabeUngueltig
  else if beginnZeitraum.lt ⟨1997, 11, 14⟩ then .frueheresRecht
  else if beginnZeitraum.lt ⟨2024, 1, 1⟩ then .jahre 25 28 else .jahre 30 33

/-- Der absehbare Zeitraum bei Betätigungen nach § 1 Abs 2 Z 3 (Eigenheime, Eigentumswohnungen, Mietwohngrundstücke mit qualifizierten Nutzungsrechten) nach § 2 Abs 4 Satz 3: 20 und 23 Jahre,
    für einen absehbaren Zeitraum nach dem 31. Dezember 2023 25 und 28 Jahre (§ 8 Abs 3 Satz 4). Die Wahl der neuen Fassung nach § 8 Abs 3 Satz 2 ist nicht modelliert.
    @key 10004804/p2/abs4/satz3
    @key 10004804/p8/abs3/satz4 -/
def horizontZ3 (beginnZeitraum : Datum) : Horizont :=
  if !beginnZeitraum.gueltig then .eingabeUngueltig
  else if beginnZeitraum.lt ⟨1997, 11, 14⟩ then .frueheresRecht
  else if beginnZeitraum.lt ⟨2024, 1, 1⟩ then .jahre 20 23 else .jahre 25 28

/-- **Anlaufzeitraum:** Im Anlaufzeitraum liegt das Jahr zwischen dem Beginn und dem dritten Kalenderjahr danach und innerhalb der ersten fünf Kalenderjahre ab dem ersten Anfallen von Aufwendungen. -/
theorem anlaufzeitraumFrist (b k j : Nat) (g : Bool) (e : Wertung)
    (h : beurteile (some b) (some k) j g e = .anlauf) : b ≤ j ∧ j < b + 3 ∧ j < k + 5 := by
  simp only [beurteile] at h
  repeat' (split at h <;> try contradiction)
  all_goals omega

/-- **Satz 4 geht vor:** Ist mit der Beendigung der Betätigung vor dem Gesamtgewinn zu rechnen, wird nie ein Anlaufzeitraum angenommen: weder in den Jahren ab dem Beginn noch in den Vorbereitungsjahren. -/
theorem satz4_geht_vor (b k j : Nat) (g : Bool) :
    beurteile (some b) (some k) j g .ja ≠ .anlauf ∧ beurteile (some b) (some k) j g .ja ≠ .vorbereitung := by
  simp only [beurteile]
  split <;> (try split) <;> (try split) <;> simp

private theorem schranken (d : Datum) (hg : d.gueltig = true) :
    1 ≤ d.monat ∧ d.monat ≤ 12 ∧ 1 ≤ d.tag ∧ d.tag ≤ 31 := by
  have h31 := Datum.tag_le_31 d hg
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg
  omega

private theorem lt_falsch (d e : Datum) (hd : d.gueltig = true) (he : e.gueltig = true)
    (h : e.schluessel ≤ d.schluessel) : d.lt e = false := by
  cases hc : d.lt e
  · rfl
  · have := (Datum.lt_iff_schluessel d e hd he).mp hc
    omega

/-- **Absehbarer Zeitraum seit 2024:** Beginnt der absehbare Zeitraum der Gebäudeüberlassung nach dem 31. Dezember 2023, sind es 30 und 33 Jahre. -/
theorem horizont_ab_2024 (d : Datum) (hg : d.gueltig = true) (h : 2024 ≤ d.jahr) : horizont d = .jahre 30 33 := by
  have hs := schranken d hg
  have e1 : (⟨1997, 11, 14⟩ : Datum).gueltig = true := by decide
  have e2 : (⟨2024, 1, 1⟩ : Datum).gueltig = true := by decide
  have h1 : d.lt ⟨1997, 11, 14⟩ = false := lt_falsch _ _ hg e1 (by dsimp only [Datum.schluessel]; omega)
  have h2 : d.lt ⟨2024, 1, 1⟩ = false := lt_falsch _ _ hg e2 (by dsimp only [Datum.schluessel]; omega)
  simp [horizont, hg, h1, h2]

/-- **Absehbarer Zeitraum bis 2023:** Beginnt der absehbare Zeitraum nach dem 13. November 1997 und vor dem 1. Jänner 2024, sind es 25 und 28 Jahre. -/
theorem horizont_bis_2023 (d : Datum) (hg : d.gueltig = true) (h : d.jahr ≤ 2023) (h2 : 1998 ≤ d.jahr) :
    horizont d = .jahre 25 28 := by
  have hs := schranken d hg
  have e1 : (⟨1997, 11, 14⟩ : Datum).gueltig = true := by decide
  have e2 : (⟨2024, 1, 1⟩ : Datum).gueltig = true := by decide
  have h1 : d.lt ⟨1997, 11, 14⟩ = false := lt_falsch _ _ hg e1 (by dsimp only [Datum.schluessel]; omega)
  have h3 : d.lt ⟨2024, 1, 1⟩ = true :=
    (Datum.lt_iff_schluessel _ _ hg e2).mpr (by dsimp only [Datum.schluessel]; omega)
  simp [horizont, hg, h1, h3]

example : beurteile (some 2025) (some 2022) 2023 false .nein = .vorbereitung ∧
  beurteile (some 2026) (some 2020) 2025 false .nein = .gesamtbild ∧
  beurteile (some 2025) (some 2026) 2025 false .nein = .anlauf ∧
  beurteile (some 2025) (some 2022) 2023 false .ja = .gesamtbild ∧
  beurteile (some 2025) (some 2022) 2023 false .offen = .anlaufOffen ∧
  beurteile (some 2025) (some 2025) 2025 false .offen = .anlaufOffen ∧
  beurteile (some 2025) (some 2025) 2024 false .nein = .davor ∧
  beurteile (some 2025) (some 2025) 2025 true .nein = .gebaeudePrognose ∧
  beurteile (some 2025) (some 2025) 2028 false .nein = .gesamtbild ∧
  beurteile (some 2025) (some 2025) 2027 false .nein = .anlauf ∧
  beurteile none (some 2025) 2025 false .nein = .datenFehlen ∧
  beurteile (some 2025) none 2025 false .nein = .datenFehlen ∧
  beurteile (some 2030) (some 2022) 2026 false .nein = .vorbereitung ∧
  beurteile (some 2030) (some 2022) 2027 false .nein = .gesamtbild := by decide

example : horizont ⟨2023,12,31⟩ = .jahre 25 28 ∧ horizont ⟨2024,1,1⟩ = .jahre 30 33 ∧
  horizont ⟨1997,11,13⟩ = .frueheresRecht ∧ horizont ⟨1997,11,14⟩ = .jahre 25 28 ∧
  horizont ⟨2023,2,30⟩ = .eingabeUngueltig ∧
  horizontZ3 ⟨2023,12,31⟩ = .jahre 20 23 ∧ horizontZ3 ⟨2024,1,1⟩ = .jahre 25 28 ∧
  horizontZ3 ⟨1997,11,13⟩ = .frueheresRecht ∧ horizontZ3 ⟨1997,11,14⟩ = .jahre 20 23 ∧
  horizontZ3 ⟨1998,1,1⟩ = .jahre 20 23 ∧ horizontZ3 ⟨1996,12,31⟩ = .frueheresRecht ∧
  horizontZ3 ⟨2023,2,30⟩ = .eingabeUngueltig := by decide
end AustrianLawLean.Liebhaberei

namespace AustrianLawLean.Grundanteil
open AustrianLawLean.Grundlagen

/- GrundanteilV 20009521 §§ 1–3, EStG § 16 Abs. 1 Z 8 lit. d Satz 2 bis 4.
   Private Vermietung, entgeltlicher Erwerb, keine Herstellung,
   kein Betriebsvermögen oder GmbH. Einwohner vom letzten vor Jahresbeginn
   veröffentlichten Zensus des ersten AfA-Jahres. Baureifes Land in Cent/m².
   Geschäftseinheiten je angefangene 400 m² mindestens. -/

/-- § 2 Abs 1 und 2: der pauschale Anteil des Grund und Bodens in Prozent. In Gemeinden mit weniger als 100 000 Einwohnern und einem Preis des baureifen Landes unter 400 Euro (40 000 Cent) je
    Quadratmeter 20 %; sonst 30 % bei mehr als 10 Wohn- oder Geschäftseinheiten und 40 % bei bis zu 10.
    @key 20009521/p2/abs1
    @key 20009521/p2/abs2 -/
def grundProzent (einwohner preis einheiten : Nat) : Nat :=
  if einwohner < 100000 ∧ preis < 40000 then 20 else if einheiten > 10 then 30 else 40

/-- Eine veröffentlichte Volkszählung: der Tag der Veröffentlichung und die Einwohnerzahl der Gemeinde. -/
structure Volkszaehlung where
  /-- Tag der Veröffentlichung des Ergebnisses. -/
  veroeffentlicht : Datum
  /-- Einwohnerzahl der Gemeinde. -/
  einwohner : Nat

/-- Ergebnis der Bestimmung der Einwohnerzahl. -/
inductive Einwohner where
  /-- Vor dem Beginn des Kalenderjahres ist keine Volkszählung veröffentlicht. -/
  | keineVolkszaehlung
  /-- Die maßgebliche Einwohnerzahl. -/
  | zahl (n : Nat)
  deriving DecidableEq, Repr

/-- § 2 Abs 3: Die Einwohnerzahl ist das jeweils letzte Ergebnis einer Volkszählung, das vor dem Beginn des Kalenderjahres veröffentlicht worden ist, in dem erstmalig eine Absetzung für Abnutzung
    angesetzt wird (hier: `afaJahr`).
    @key 20009521/p2/abs3 -/
def massgebliche (zs : List Volkszaehlung) (afaJahr : Nat) : Einwohner :=
  match (zs.filter (fun z => z.veroeffentlicht.gueltig && z.veroeffentlicht.lt ⟨afaJahr, 1, 1⟩)).foldl
      (fun (acc : Option Volkszaehlung) z => match acc with
        | none => some z
        | some a => if a.veroeffentlicht.lt z.veroeffentlicht then some z else some a) none with
  | none => .keineVolkszaehlung
  | some z => .zahl z.einwohner

/-- § 2 Abs 4: Für Grundstücke, die beim Inkrafttreten der Verordnung schon vermietet waren, zählen die Verhältnisse zum 1. Jänner 2016, sonst das Jahr der ersten Absetzung für Abnutzung.
    @key 20009521/p2/abs4 -/
def stichtagsjahr (bereitsVermietet : Bool) (erstesAfaJahr : Nat) : Nat :=
  if bereitsVermietet then 2016 else erstesAfaJahr

/-- Die Zahl der Wohn- und Geschäftseinheiten: Die Geschäftseinheiten sind mindestens die angefangenen 400 m² Nutzfläche (§ 2 Abs 2, „jedenfalls“); die tatsächlich gezählten können mehr sein.
    @key 20009521/p2/abs2 -/
def einheitenZahl (wohn geschaeft geschaeftsflaecheM2 : Nat) : Nat :=
  wohn + max geschaeft ((geschaeftsflaecheM2 + 399) / 400)

/-- Die Verhältnisse für den pauschalen Anteil. Alle Felder sind Eingaben, die der Aufrufer zum maßgeblichen Zeitpunkt feststellt. -/
structure Verhaeltnisse where
  /-- Die veröffentlichten Volkszählungen der Gemeinde. -/
  volkszaehlungen : List Volkszaehlung
  /-- Das Kalenderjahr, in dem erstmals eine Absetzung für Abnutzung angesetzt wird. -/
  erstesAfaJahr : Nat
  /-- Das Grundstück war beim Inkrafttreten der Verordnung schon vermietet (Abs 4). -/
  bereitsVermietetBeiInkrafttreten : Bool
  /-- Der durchschnittliche Quadratmeterpreis baureifen Landes in Cent. -/
  preisCent : Nat
  /-- Die Zahl der Wohneinheiten. -/
  wohneinheiten : Nat
  /-- Die Zahl der tatsächlich gezählten Geschäftseinheiten. -/
  geschaeftseinheiten : Nat
  /-- Die Nutzfläche der Geschäftsräume in Quadratmetern. -/
  geschaeftsflaecheM2 : Nat

/-- Der pauschale Prozentsatz oder der Grund, warum es keinen gibt. -/
inductive Prozent where
  /-- Keine Volkszählung vor dem maßgeblichen Jahr veröffentlicht. -/
  | keineVolkszaehlung
  /-- Das Gebäude hat keine Einheit: Eingabefehler. -/
  | keineEinheiten
  /-- Der pauschale Anteil in Prozent. -/
  | prozent (p : Nat)
  deriving DecidableEq, Repr

/-- Der pauschale Prozentsatz nach § 2 Abs 1 bis 4 aus den Verhältnissen. -/
def pauschalProzent (v : Verhaeltnisse) : Prozent :=
  match massgebliche v.volkszaehlungen (stichtagsjahr v.bereitsVermietetBeiInkrafttreten v.erstesAfaJahr) with
  | .keineVolkszaehlung => .keineVolkszaehlung
  | .zahl n =>
    let e := einheitenZahl v.wohneinheiten v.geschaeftseinheiten v.geschaeftsflaecheM2
    if e = 0 then .keineEinheiten else .prozent (grundProzent n v.preisCent e)

/-- Die Lage der tatsächlichen Verhältnisse (§ 3 Abs 2): offen, offenkundig nicht abweichend, oder offenkundig mit einem bestimmten tatsächlichen Anteil in Basispunkten (10 000 gleich 100 %). -/
inductive Befund where
  /-- Die Frage der Offenkundigkeit ist nicht festgestellt. -/
  | offen
  /-- Es ist nicht offenkundig, dass die tatsächlichen Verhältnisse abweichen. -/
  | keineOffenkundigkeit
  /-- Offenkundig ist der tatsächliche Anteil in Basispunkten. -/
  | offenkundig (basispunkte : Nat)

/-- Die Lesart zu § 3 Abs 2 Satz 2: Wovon die 50 % gerechnet werden (Lesart, keine Voreinstellung). -/
inductive AbweichungBezug where
  /-- Die Abweichung ist mindestens die Hälfte des pauschalen Anteils. -/
  | vomPauschalanteil
  /-- Die Abweichung ist mindestens die Hälfte des tatsächlichen Anteils. -/
  | vomTatsaechlichenAnteil
  deriving DecidableEq, Repr

/-- Weicht der tatsächliche Anteil „um zumindest 50 %“ vom pauschalen ab? Die Abweichung ist der Betrag der Differenz; die Bezugsgröße bestimmt die Lesart. Zumindest 50 % heißt: das Doppelte der Abweichung ist mindestens die Bezugsgröße.
    @key 20009521/p3/abs2/satz2 -/
def erheblich (l : AbweichungBezug) (pauschalBp tatsaechlichBp : Nat) : Bool :=
  let diff := if pauschalBp ≤ tatsaechlichBp then tatsaechlichBp - pauschalBp else pauschalBp - tatsaechlichBp
  let bezug := match l with
    | .vomPauschalanteil => pauschalBp
    | .vomTatsaechlichenAnteil => tatsaechlichBp
  decide (bezug ≤ 2 * diff)

/-- Ergebnis der Ermittlung des Anteils des Grund und Bodens. -/
inductive Ergebnis where
  /-- Keine Volkszählung vor dem maßgeblichen Jahr veröffentlicht. -/
  | keineVolkszaehlung
  /-- Das Gebäude hat keine Einheit: Eingabefehler. -/
  | keineEinheiten
  /-- Der tatsächliche Anteil liegt über 10 000 Basispunkten: Eingabefehler. -/
  | anteilUngueltig
  /-- Die Offenkundigkeit ist nicht festgestellt. -/
  | offen
  /-- Der Anteil wird nachgewiesen und ist nicht pauschal zu ermitteln (§ 3 Abs 1). -/
  | nachgewiesen
  /-- Die tatsächlichen Verhältnisse weichen offenkundig erheblich ab: nicht pauschal (§ 3 Abs 2). -/
  | abweichung
  /-- Der pauschale Anteil in Prozent. -/
  | pauschal (prozent : Nat)
  deriving DecidableEq, Repr

/-- Der Anteil des Grund und Bodens: Mit Nachweis ist er nicht pauschal zu ermitteln (§ 3 Abs 1 Satz 1), ohne Nachweis gilt die Pauschale nach § 2, außer die tatsächlichen Verhältnisse weichen offenkundig
    erheblich ab (§ 3 Abs 2). Eine fehlende Tatsachenfeststellung zur Offenkundigkeit bleibt offen.

    Annahme — GrundanteilV § 3 Abs 2. Die 50 % rechnet die Lesart vom pauschalen oder vom tatsächlichen Anteil.
    @key 20009521/p1
    @key 20009521/p3/abs1/satz1
    @key 20009521/p3/abs2/satz1
    @key 10004570/p16/abs1/z8/litd/satz2
    @key 10004570/p16/abs1/z8/litd/satz3
    @key 10004570/p16/abs1/z8/litd/satz4 -/
def pauschale (v : Verhaeltnisse) (l : AbweichungBezug) (nachweis : Bool) (lage : Befund) : Ergebnis :=
  if nachweis then .nachgewiesen
  else match pauschalProzent v with
    | .keineVolkszaehlung => .keineVolkszaehlung
    | .keineEinheiten => .keineEinheiten
    | .prozent p =>
      match lage with
      | .offen => .offen
      | .keineOffenkundigkeit => .pauschal p
      | .offenkundig t =>
        if t > 10000 then .anteilUngueltig
        else if erheblich l (p * 100) t then .abweichung else .pauschal p

/-- **Der Nachweis geht vor:** Wird der Anteil nachgewiesen, ist er nicht pauschal zu ermitteln, gleich welche Verhältnisse und Lage angegeben sind (§ 3 Abs 1 Satz 1). -/
theorem grundanteil_nachweis_geht_vor (v : Verhaeltnisse) (l : AbweichungBezug) (t : Befund) :
    pauschale v l true t = .nachgewiesen := by simp [pauschale]

/-- **Höchstens 40 %:** Der pauschale Anteil ist 20, 30 oder 40, nie mehr als 40 Prozent. -/
theorem pauschal_hoechstens_vierzig (e p n : Nat) : grundProzent e p n ≤ 40 := by
  unfold grundProzent
  split <;> (try split) <;> omega

/-- **Die 40 % stehen auch im Modul zur Vermietung:** Beträgt der pauschale Anteil des Grund und Bodens 40 %, ist der Gebäudeanteil der Anschaffungskosten derselbe wie der in `EStG.Vermietung.gebaeudeanteil`
    (§ 16 Abs 1 Z 8 lit d Satz 2); bei 20 oder 30 Prozent ersetzt die Verordnung diesen Satz. -/
theorem vierzig_wie_vermietung (e p n ak : Nat) (h : grundProzent e p n = 40) :
    ak - ak * grundProzent e p n / 100 = EStG.Vermietung.gebaeudeanteil ak := by
  rw [h]; rfl

private theorem foldl_mem (l : List Volkszaehlung) (acc : Option Volkszaehlung) (r : Volkszaehlung)
    (h : l.foldl (fun (acc : Option Volkszaehlung) z => match acc with
        | none => some z
        | some a => if a.veroeffentlicht.lt z.veroeffentlicht then some z else some a) acc = some r) :
    r ∈ l ∨ acc = some r := by
  induction l generalizing acc with
  | nil => right; simpa using h
  | cons z t ih =>
    simp only [List.foldl_cons] at h
    rcases ih _ h with hr | hr
    · exact Or.inl (List.mem_cons_of_mem _ hr)
    · cases acc with
      | none =>
        simp at hr
        subst hr
        exact Or.inl (List.mem_cons_self ..)
      | some a =>
        simp only at hr
        split at hr
        · simp at hr; subst hr; exact Or.inl (List.mem_cons_self ..)
        · exact Or.inr hr

/-- **Nur vor dem Jahresbeginn veröffentlicht:** Die maßgebliche Einwohnerzahl stammt aus einer Volkszählung der Liste, die vor dem 1. Jänner des Jahres der ersten Absetzung für Abnutzung
    veröffentlicht wurde (§ 2 Abs 3). -/
theorem massgebliche_veroeffentlicht_vor_jahr (zs : List Volkszaehlung) (j n : Nat) (h : massgebliche zs j = .zahl n) :
    ∃ z ∈ zs, z.einwohner = n ∧ z.veroeffentlicht.lt ⟨j, 1, 1⟩ = true := by
  unfold massgebliche at h
  split at h
  · simp at h
  · rename_i z hz
    simp only [Einwohner.zahl.injEq] at h
    rcases foldl_mem _ _ z hz with hm | hm
    · rw [List.mem_filter] at hm
      have h2 := hm.2
      simp only [Bool.and_eq_true] at h2
      exact ⟨z, hm.1, h, h2.2⟩
    · simp at hm

private def beispielV (zs : List Volkszaehlung) (jahr : Nat) (vermietet : Bool) (preis w : Nat) : Verhaeltnisse :=
  ⟨zs, jahr, vermietet, preis, w, 0, 0⟩

private def beispielZ : List Volkszaehlung :=
  [⟨⟨2011, 12, 31⟩, 90000⟩, ⟨⟨2015, 12, 31⟩, 99999⟩, ⟨⟨2026, 1, 1⟩, 120000⟩]

example : grundProzent 99999 39999 10 = 20 ∧ grundProzent 100000 39999 11 = 30 ∧
    grundProzent 99999 40000 10 = 40 ∧ grundProzent 99999 40000 11 = 30 ∧ grundProzent 100000 10 10 = 40 := by decide

example : massgebliche beispielZ 2026 = .zahl 99999 ∧ massgebliche beispielZ 2027 = .zahl 120000 ∧
    massgebliche beispielZ 2011 = .keineVolkszaehlung ∧ massgebliche beispielZ 2012 = .zahl 90000 ∧
    stichtagsjahr true 2030 = 2016 ∧ stichtagsjahr false 2030 = 2030 ∧
    massgebliche beispielZ (stichtagsjahr true 2030) = .zahl 99999 ∧
    einheitenZahl 5 0 0 = 5 ∧ einheitenZahl 5 0 1 = 6 ∧ einheitenZahl 5 0 400 = 6 ∧ einheitenZahl 5 0 401 = 7 ∧
    einheitenZahl 5 3 401 = 8 ∧ einheitenZahl 5 3 1 = 8 := by decide

example : pauschale (beispielV beispielZ 2026 false 39999 10) .vomPauschalanteil false .keineOffenkundigkeit = .pauschal 20 ∧
    pauschale (beispielV beispielZ 2027 false 39999 11) .vomPauschalanteil false .keineOffenkundigkeit = .pauschal 30 ∧
    pauschale (beispielV beispielZ 2026 false 40000 10) .vomPauschalanteil false (.offenkundig 2001) = .pauschal 40 ∧
    pauschale (beispielV beispielZ 2026 false 40000 10) .vomPauschalanteil false (.offenkundig 2000) = .abweichung ∧
    pauschale (beispielV beispielZ 2030 true 39999 10) .vomPauschalanteil false .keineOffenkundigkeit = .pauschal 20 ∧
    pauschale (beispielV beispielZ 2030 false 39999 10) .vomPauschalanteil false .keineOffenkundigkeit = .pauschal 40 ∧
    pauschale (beispielV beispielZ 2027 false 40000 10) .vomPauschalanteil false .offen = .offen ∧
    pauschale (beispielV beispielZ 2027 false 40000 0) .vomPauschalanteil false .offen = .keineEinheiten ∧
    pauschale (beispielV [] 2027 false 40000 10) .vomPauschalanteil false .offen = .keineVolkszaehlung ∧
    pauschale (beispielV beispielZ 2027 false 40000 10) .vomPauschalanteil false (.offenkundig 10001) = .anteilUngueltig ∧
    pauschale (beispielV [] 2027 false 40000 0) .vomPauschalanteil true .offen = .nachgewiesen ∧
    pauschale (beispielV beispielZ 2027 false 40000 10) .vomPauschalanteil false (.offenkundig 10000) = .abweichung ∧
    pauschalProzent ⟨beispielZ, 2027, false, 40000, 5, 6, 0⟩ = .prozent 30 := by decide

/-- Die beiden Lesarten der 50 % führen zu verschiedenen Ergebnissen: Bei einem pauschalen Anteil von 40 % und einem tatsächlichen von 26 % beträgt die Abweichung 14 Prozentpunkte: das ist weniger als die Hälfte
    des pauschalen (20 Prozentpunkte), aber mehr als die Hälfte des tatsächlichen Anteils (13 Prozentpunkte). -/
example : erheblich .vomPauschalanteil 4000 2600 = false ∧ erheblich .vomTatsaechlichenAnteil 4000 2600 = true ∧
    erheblich .vomPauschalanteil 4000 2000 = true ∧ erheblich .vomPauschalanteil 4000 2001 = false ∧
    erheblich .vomPauschalanteil 4000 4000 = false ∧ erheblich .vomPauschalanteil 10000 5001 = false ∧
    erheblich .vomPauschalanteil 10000 5000 = true := by decide
end AustrianLawLean.Grundanteil
