import AustrianLawLean.ASGG.Sozialklage67

/-!
# Sozialrechtssachen: Was die Klage bewirkt, was beim Zurücknehmen geschieht (§§ 71, 72, 78 ASGG)

Verlieren Sie mit der Klage die schon zuerkannte Leistung? Nein: Was der Bescheid zuerkannt hat, gilt in den wichtigsten Fällen als
unwiderruflich anerkannt und wird während des Verfahrens weiter gezahlt.

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASGG (Gesetzesnummer `10000813`): § 71 (`NOR12015049`), § 72
(`NOR40111618`), § 78 (`NOR12015053`).

Übergang: § 72 Z 3 gilt seit 1. Jänner 2010 (§ 98 Abs 23, RIS `NOR40279873`).

Zitate:
* **§ 71 Abs 1 ASGG** (`NOR12015049`): „so tritt der Bescheid des Versicherungsträgers im Umfang des Klagebegehrens außer Kraft“.
* **§ 71 Abs 2 ASGG** (`NOR12015049`): „als vom Versicherungsträger unwiderruflich anerkannt anzusehen“ … „bis zur rechtskräftigen Beendigung des Verfahrens vorläufig weiter zu erfüllen.“
* **§ 71 Abs 3 ASGG** (`NOR12015049`): „so gilt insoweit der Abs. 2 erster Satz nicht.“
* **§ 72 Z 1 ASGG** (`NOR40111618`): „Der durch die Klage außer Kraft getretene Bescheid tritt durch die Zurücknahme der Klage nicht wieder in Kraft“.
* **§ 72 Z 2 ASGG** (`NOR40111618`): „bedarf er hiezu in keinem Fall der Zustimmung des Versicherungsträgers“.
* **§ 78 ASGG** (`NOR12015053`): „werden auf die von ihm in diesem Zusammenhang zu erbringenden Versicherungsleistungen angerechnet“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (`ris.py judikatur "ASGG §71" --gericht Justiz`, 32 Treffer; `"ASGG §72"`, 13 Treffer).

* **RS0089217** (`ECLI:AT:OGH0002:1995:RS0089217`; 2019-05-07): »Soweit § 71 Abs 2 Satz 1 ASGG idF der ASGG-Novelle 1994 vorsieht, dass die Leistungsverpflichtung, die dem durch die Klage außer Kraft getretenen Bescheid entspricht, als vom Versicherungsträger unwiderruflich anerkannt anzusehen ist, ist im (nach Aufhebung der Urteile der Vorinstanzen durch den Obersten Gerichtshof) fortzusetzenden Verfahren auf dieses Verschlechterungsverbot (Verbot der reformatio in peius) Bedacht zu nehmen und der Klägerin zumindest die im außer Kraft getretenen Bescheid zuerkannte Leistung zuzusprechen.«
* **RS0086568** (`ECLI:AT:OGH0002:1987:RS0086568`; 2013-02-26): »Bei Erhebung der Klage wird nur jener Teil des Bescheides rechtskräftig, der sich inhaltlich vom angefochtenen Teil trennen lässt.«
* **RS0106400** (`ECLI:AT:OGH0002:1996:RS0106400`): Entziehung und Rückforderung sind trennbare Ansprüche.
* **RS0085776** (`ECLI:AT:OGH0002:1992:RS0085776`; 1992-04-28): »Auch nach der Regelung des § 72 ASGG hindert die Zurücknahme der Klage eine neue Klagseinbringung dann nicht, wenn der Versicherungsträger nicht innerhalb von vier Wochen ab Kenntnis der Klagsrücknahme mit Bescheid jene Leistung festgestellt hat, die dem außer Kraft getretenen Bescheid entspricht.«

## Befunde

* **Die Klage kostet die zuerkannte Leistung nicht (`asgg_klage_behaelt_leistung`)**, außer der Versicherungsträger erlässt wegen einer
  Änderung der Verhältnisse während des Verfahrens einen neuen Bescheid, oder es geht um die Wiederaufnahme der Heilbehandlung.
* **Der alte Bescheid lebt beim Zurücknehmen der Klage nicht auf**, der Antrag gilt insoweit als zurückgezogen.

## Annahmen

* „§ 65 Abs. 1 Z 8 2. und 3. Fall“ sind das Kinderbetreuungsgeld und die Beihilfe dazu (Reihenfolge der Z 8).
* Die Frist des § 72 Z 2 lit c wird ab Kenntnis gerechnet, ohne Verschiebung auf einen Werktag.

## Nicht modelliert

* Die Rückzahlung zu viel erbrachter Leistungen (§ 91, nicht Teil dieses Moduls); Folgen für Bescheide, die durch den außer Kraft getretenen
  abgeändert worden sind.
* Ob eine Leistung teilbar ist (RS0086568).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 71, 72, 78 ASGG, OGH RS0089217, RS0085776 | `asgg_klage_behaelt_leistung`, `asgg_zuruecknahme`

namespace AustrianLawLean.ASGG.Klagewirkung71

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ASGG.Sozialklage67 (Gegenstand ziffer)

/-- Die Ziffern 1, 2 und 4 bis 8 des § 65 Abs 1. -/
def leistungssacheAusser3 (g : Gegenstand) : Bool :=
  match ziffer g with
  | some 3 | none => false
  | some _ => true

/-- § 71 Abs 1: Tritt der Bescheid durch die rechtzeitige Klage außer Kraft? Im Umfang des Klagebegehrens, in den Leistungssachen der
    Z 1, 2 und 4 bis 8. Durch ihn abgeänderte frühere Bescheide werden nicht wieder wirksam.
    * @key 10000813/p71/abs1 -/
def bescheidTrittAusserKraft (g : Gegenstand) (imUmfangDesBegehrens : Bool) (klageRechtzeitig : Wertung) : Wertung :=
  if !leistungssacheAusser3 g then .offen
  else (Wertung.ofBool imUmfangDesBegehrens).und klageRechtzeitig

/-- Die Ziffern, in denen die Leistung als unwiderruflich anerkannt gilt (§ 71 Abs 2 Satz 1: Z 1, 6, 8). -/
def anerkennungsfall (g : Gegenstand) : Bool :=
  match ziffer g with
  | some 1 | some 6 | some 8 => true
  | _ => false

/-- § 71 Abs 2 bis 4: Muss der Versicherungsträger die im Bescheid zuerkannte Leistung während des Verfahrens weiter erbringen? Nur in
    Z 1, 6 und 8 und nur, soweit sie dem Bescheid entspricht; nicht bei neuem Bescheid wegen Änderung der Verhältnisse (Abs 3) und nicht
    für die Heilbehandlung im Streit um ihre Wiederaufnahme (Abs 4).
    * @key 10000813/p71/abs2/satz1
    * @key 10000813/p71/abs3
    * @key 10000813/p71/abs4 -/
def vorlaeufigWeiterZahlen (g : Gegenstand) (imBescheidZuerkannt neuerBescheidWegenAenderung streitUmWiederaufnahmeHeilbehandlung : Bool) : Ausgang :=
  if !anerkennungsfall g || !imBescheidZuerkannt then .nichtGeregelt
  else if neuerBescheidWegenAenderung || streitUmWiederaufnahmeHeilbehandlung then .ausgeschlossen
  else .besteht

/-- § 71 Abs 2 Satz 2: Gilt auch der Arbeitsunfall oder die Berufskrankheit als anerkannt? Soweit es dem Bescheid entspricht.
    * @key 10000813/p71/abs2/satz2 -/
def unfallAlsAnerkannt (g : Gegenstand) (entsprichtBescheid : Bool) : Ausgang :=
  if !anerkennungsfall g then .nichtGeregelt
  else if entsprichtBescheid then .besteht else .nichtGeregelt

/-- § 71 Abs 5: Bleibt die Rechtskraft eines früheren Urteils über denselben Anspruch unbeachtet? Wenn die Klage einen Bescheid außer
    Kraft setzt, der die Leistung wegen wesentlicher Änderung neu festgestellt hat.
    * @key 10000813/p71/abs5 -/
def fruehereRechtskraftUnbeachtet (neufeststellungWegenWesentlicherAenderung bescheidAusserKraft : Bool) : Bool :=
  neufeststellungWegenWesentlicherAenderung && bescheidAusserKraft

/-! ## § 72: die Zurücknahme der Klage -/

/-- § 72 Z 3: Kann die Klage nicht zurückgenommen werden? Rückersatz (Z 2), Kostenersatz des Versicherten (Z 5) und Rückersatz beim
    Kinderbetreuungsgeld und der Beihilfe (Z 8, 2. und 3. Fall). Seit 1. Jänner 2010.
    * @key 10000813/p72/z3/satz1
    * @key 10000813/p72/z3/satz2 -/
def zuruecknahmeAusgeschlossen (stichtag : Datum) (g : Gegenstand) (rueckersatzZ8 : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2010, 1, 1⟩ then .offen
  else Wertung.ofBool (g == .rueckersatz || g == .kostenersatzVersicherter ||
    (rueckersatzZ8 && (g == .kinderbetreuungsgeld || g == .beihilfeKbg)))

/-- § 72 Z 1: Tritt der durch die Klage außer Kraft getretene Bescheid durch die Zurücknahme wieder in Kraft? Nein.
    * @key 10000813/p72/t1/satz1
    * @key 10000813/p72/z1 -/
def alterBescheidLebtAuf : Ausgang := .ausgeschlossen

/-- § 72 Z 2 lit a und b: Braucht der Versicherte die Zustimmung des Versicherungsträgers (nein), und gilt der Antrag als zurückgezogen,
    soweit der Bescheid außer Kraft getreten ist?
    * @key 10000813/p72/z2/satz1
    * @key 10000813/p72/z2/lita
    * @key 10000813/p72/z2/litb -/
def antragGiltZurueckgezogen (bescheidAusserKraftSoweit : Bool) : Bool := bescheidAusserKraftSoweit

/-- § 72 Z 2 lit c: Ist der neue Bescheid innerhalb von vier Wochen ab Kenntnis von der Klagsrücknahme ergangen (Tagesnummern)?
    * @key 10000813/p72/z2/litc -/
def neuerBescheidRechtzeitig (kenntnisTag bescheidTag : Nat) : Bool := decide (bescheidTag ≤ kenntnisTag + 28)

/-- § 72 Z 2 lit d: Darf der Versicherte neu klagen? In Z 1, 6 oder 8, wenn der Versicherungsträger den Bescheid nach lit c nicht
    rechtzeitig erlassen hat (RS0085776).
    * @key 10000813/p72/z2/litd -/
def neueKlageNachRuecknahme (g : Gegenstand) (kenntnisTag : Nat) (bescheidTag : Option Nat) : Ausgang :=
  if !anerkennungsfall g then .nichtGeregelt
  else match bescheidTag with
    | none => .besteht
    | some b => if neuerBescheidRechtzeitig kenntnisTag b then .nichtGeregelt else .besteht

/-! ## § 78: Anrechnung -/

/-- Die Zahlungen, die § 78 nennt. -/
inductive Zahlung where
  /-- § 71 Abs 2 oder 3: vorläufig weiter gezahlt. -/
  | vorlaeufig71
  /-- § 74 Abs 2: vorläufige Leistung während der Unterbrechung. -/
  | vorlaeufig74
  /-- § 89 Abs 2: vorläufige Zahlung aus dem Grundurteil. -/
  | grundurteil89
  /-- § 91 Abs 1. -/
  | zahlung91
  /-- Eine andere. -/
  | andere
  deriving DecidableEq, Repr

/-- § 78: Wird die Zahlung auf die später endgültig festgesetzte Leistung angerechnet? Erst wenn die Höhe feststeht; die Vorbehalte
    (§ 89 Abs 2 letzter Satz, § 91 Abs 2 bis 5) prüft die Aufruferin.
    * @key 10000813/p78/t1 -/
def wirdAngerechnet (z : Zahlung) (hoeheEndgueltig : Bool) : Ausgang :=
  if z == .andere then .nichtGeregelt
  else if hoeheEndgueltig then .besteht else .nichtGeregelt

/-! ## Sätze und Beispiele -/

/-- **Satz (die Klage nimmt nichts weg):** Wer um eine höhere Pflegegeldstufe klagt, bekommt die zuerkannte Stufe weiter; bei neuem
    Bescheid wegen Änderung nicht; bei Rückersatz regelt § 71 Abs 2 das nicht. -/
theorem asgg_klage_behaelt_leistung :
    vorlaeufigWeiterZahlen .leistungsanspruch true false false = .besteht ∧
    vorlaeufigWeiterZahlen .kinderbetreuungsgeld true false false = .besteht ∧
    vorlaeufigWeiterZahlen .leistungsanspruch true true false = .ausgeschlossen ∧
    vorlaeufigWeiterZahlen .rueckersatz true false false = .nichtGeregelt ∧
    bescheidTrittAusserKraft .leistungsanspruch true .ja = .ja ∧
    bescheidTrittAusserKraft .leistungsanspruch true .nein = .nein := by
  decide +kernel

/-- **Satz (Zurücknahme):** Rückersatzstreit kann nicht zurückgenommen werden; ohne neuen Bescheid binnen vier Wochen darf neu geklagt
    werden. -/
theorem asgg_zuruecknahme :
    zuruecknahmeAusgeschlossen ⟨2027, 1, 1⟩ .rueckersatz false = .ja ∧
    zuruecknahmeAusgeschlossen ⟨2027, 1, 1⟩ .leistungsanspruch false = .nein ∧
    zuruecknahmeAusgeschlossen ⟨2027, 1, 1⟩ .kinderbetreuungsgeld true = .ja ∧
    neueKlageNachRuecknahme .leistungsanspruch 100 none = .besteht ∧
    neueKlageNachRuecknahme .leistungsanspruch 100 (some 120) = .nichtGeregelt ∧
    neueKlageNachRuecknahme .leistungsanspruch 100 (some 129) = .besteht := by
  decide +kernel

/-- **Satz (Tabellen):** welche Gegenstände Leistungssachen sind, die Anerkennung, die Stichtage und die Fristen des § 72. -/
theorem asgg_tabellen71 :
    Sozialklage67.musterAlleGegenstaende.map leistungssacheAusser3 =
      [true, true, true, false, true, true, true, true, true, true, true, true, true, true, false, false] ∧
    bescheidTrittAusserKraft .sozialhilfeErsatz true .ja = .offen ∧ bescheidTrittAusserKraft .leistungsanspruch false .ja = .nein ∧
    [(Gegenstand.leistungsanspruch, true), (.leistungsanspruch, false), (.insolvenzEntgelt, true)].map
      (fun p => unfallAlsAnerkannt p.1 p.2) = [.besteht, .nichtGeregelt, .nichtGeregelt] ∧
    [(true, true), (true, false), (false, true), (false, false)].map (fun p => fruehereRechtskraftUnbeachtet p.1 p.2) =
      [true, false, false, false] ∧
    zuruecknahmeAusgeschlossen ⟨2009, 12, 31⟩ .rueckersatz false = .offen ∧
    zuruecknahmeAusgeschlossen ⟨2010, 1, 1⟩ .rueckersatz false = .ja ∧
    zuruecknahmeAusgeschlossen ⟨2027, 1, 1⟩ .beihilfeKbg true = .ja ∧
    zuruecknahmeAusgeschlossen ⟨2027, 1, 1⟩ .beihilfeKbg false = .nein ∧
    zuruecknahmeAusgeschlossen ⟨2027, 1, 1⟩ .kostenersatzVersicherter false = .ja ∧
    zuruecknahmeAusgeschlossen ⟨2027, 1, 1⟩ .familienzeitbonus true = .nein ∧
    antragGiltZurueckgezogen true = true ∧ antragGiltZurueckgezogen false = false ∧
    neuerBescheidRechtzeitig 100 128 = true ∧ neuerBescheidRechtzeitig 100 129 = false ∧
    neueKlageNachRuecknahme .insolvenzEntgelt 100 none = .nichtGeregelt ∧
    [Zahlung.vorlaeufig71, .vorlaeufig74, .grundurteil89, .zahlung91, .andere].map (wirdAngerechnet · true) =
      [.besteht, .besteht, .besteht, .besteht, .nichtGeregelt] ∧
    wirdAngerechnet .vorlaeufig71 false = .nichtGeregelt := by
  decide +kernel

end AustrianLawLean.ASGG.Klagewirkung71
