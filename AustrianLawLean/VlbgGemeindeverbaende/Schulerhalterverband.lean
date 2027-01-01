import AustrianLawLean.VlbgGemeindeverbaende.Beschluesse
import AustrianLawLean.Grundlagen.Datum

/-!
# Schulerhalterverband Hauptschule Sulz-Röthis: Kostenschlüssel, Organe, Vergabe (Verordnung 20000780)

Gesetzesnummer `20000780` (Vorarlberg, „Verordnung der Landesregierung über die Bildung des Gemeindeverbandes
‚Schulerhalterverband Hauptschule Sulz-Röthis‘“). Die Verordnung bildet den Verband aus Sulz und Röthis.
Quelle: RIS, Gesamtfassung (Abruf 1. Jänner 2027, Geltung 2. Jänner 2027), Dokumentnummern: `LVB40010175` (§ 2),
`LVB40010176` (§ 4), `LVB40010178` (§ 9), `LVB40010184` (§ 3), `LVB40010185` (§ 6, seit 2002-01-01), `LVB40010186` (§ 7, seit 2002-01-01),
`LVB40010187` (§ 8, seit 2002-01-01). § 2 stammt in dieser Fassung von 1983.

Wörtlich (Auszüge):

§ 2 Abs 1: „Den nicht durch eigene Einnahmen des Gemeindeverbandes und den Beitrag gemäß Abs. 2 gedeckten Investitionsaufwand und Aufwand für den Kapitaldienst für die Hauptschule Sulz-Röthis in Sulz haben die verbandsangehörigen Gemeinden nach folgendem Aufteilungsschlüssel zu tragen:“ (Tabelle: Sulz 53,24 v.H., Röthis 46,76 v.H.)

§ 2 Abs 2: „Die nach dem 1. Jänner 1980 getätigten und künftig vorzunehmenden Investitionen haben die Gemeinden Sulz und Röthis
im Verhältnis ihrer Einwohner mit österreichischer Staatsbürgerschaft zu tragen.“

§ 3: „die sich ergebende Kopfquote mit der Zahl jener Schüler vervielfacht wird, die in den verbandsangehörigen Gemeinden den ordentlichen Wohnsitz haben. Für die Ermittlung der Schülerzahl ist der Stand der Schüler am 1. Februar des Abrechnungsjahres maßgebend.“

§ 4 Abs 2: „Der Bauschbetrag wird mit 3 v.H. des Betriebsaufwandes der Schule festgesetzt.“

§ 6 Abs 1: „Dem Verwaltungsausschuss gehören 9 Mitglieder an …“ (Sulz 5, Röthis 4). Abs 5: „Der Verwaltungsausschuss ist
beschlussfähig, wenn sämtliche Mitglieder ordnungsgemäß zur Sitzung eingeladen wurden und wenigstens die Hälfte der Mitglieder
anwesend ist. Zu einem gültigen Beschluss ist die einfache Stimmenmehrheit erforderlich.“ Abs 6 e: Vergabe über 14.530 Euro im Einzelfall
(Planung, Lieferungen und Leistungen für Erweiterungsbauten, Einrichtung und Erhaltung der Schule).

§ 7 Abs 2 e: „die Vergabe von Lieferungen und Leistungen mit einem Kostenaufwand zwischen 725 Euro und 14.530 Euro im Einzelfall“.
§ 7 Abs 7: „Der Vorstand ist beschlussfähig, wenn mindestens zwei Drittel seiner Mitglieder anwesend sind. Er entscheidet mit einfacher
Stimmenmehrheit.“

§ 8 Abs 3 e: „die Vergabe von Lieferungen und Leistungen bis zu einem Kostenaufwand von 725 Euro im Einzelfall“.

## Rechtsprechung

Nicht abgefragt für die einzelnen Bestimmungen. Die Suche nach dem Titel der Verordnung (Vwgh, Lvwg, Vfgh) ergab keinen Rechtssatz
(Abruf 1. Jänner 2027).

## Spannungen

Keine belegte Spannung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 2 Abs 1 und Abs 2 (`investitionsGrundlage`): Für Investitionen nach dem 1. Jänner 1980 nennen beide Absätze einen Schlüssel. Abs 1 kennt keine zeitliche Grenze, Abs 2 nennt die Zeit ausdrücklich. Das Modell gibt dort `offen`.
* § 6 Abs 5 und § 7 Abs 7 („einfache Stimmenmehrheit“): ob Stimmenthaltungen zählen, sagt der Text nicht. Das Modell vergleicht beide Lesarten und gibt `none`, wenn sie auseinandergehen.
* Vergabegrenzen 725 Euro und 14.530 Euro: § 7 Abs 2 („zwischen“) und § 8 Abs 3 („bis zu“) treffen bei 725 Euro zusammen (`offen`). Bei 14.530 Euro ist „zwischen“ die einzige Vorschrift (Lesart: einschließlich); der Ausschuss (§ 6 Abs 6 lit e, „übersteigt“) beginnt erst darüber.

## Befunde

* **Der Verwaltungsausschuss hat eine absolute Mehrheit bei Sulz (`sulzAbsolutMehrheit`):** Sulz stellt fünf von neun Mitgliedern. Sind alle neun anwesend und stimmen die fünf Sulzer Mitglieder gleich, entscheidet Sulz allein, gleich wie Röthis stimmt.
* **Vergabe über 725 Euro und 14.530 Euro (`vergabeZustaendigkeit`):** Bis 724,99 Euro entscheidet der Obmann, über 725 Euro und unter 14.530 Euro der Vorstand, über 14.530 Euro der Verwaltungsausschuss bei Planung, Erweiterung, Einrichtung und Erhaltung der Schule, sonst der Vorstand als Auffang (§ 7 Abs 2 Eingang). Bei 725 Euro ist es `offen`.
* **Amounts since 2002 (`vergabeZustaendigkeit`):** Die Eurobeträge stehen seit 2002-01-01 im Text (RIS-Geltung der §§ 6 bis 8). Für davor gibt die Funktion `nichtGeregelt`.

## Annahmen

* Der Aufteilungsschlüssel in § 2 Abs 1 steht im RIS-Text als Tabelle, in der die Werte hinter „Gemeinde Sulz“ stehen. Das Modell liest Sulz 53,24 v.H. und Röthis 46,76 v.H.; der Text ist an dieser Stelle verzerrt, die Reihenfolge ist die des Satzes.
* Beträge in Cent (72 500 Cent für 725 Euro, 1 453 000 Cent für 14.530 Euro), ganzzahlig.
* Einladungsfristen in Tagen: zwei Wochen sind 14 Tage, acht Tage sind 8.
* Die Verhältnisanteile (§ 2 Abs 2, § 3, § 4 Abs 2) gehen nur auf, wenn sie ohne Rest sind. Das Gesetz nennt keine Rundung.

## Geltungsbeginn

Die Beträge der §§ 6 bis 8 in Euro gelten seit 2002-01-01 (Fassung LGBl. Nr. 60/2001 im RIS). Der Kostenschlüssel (§ 2) und die Organe (§ 5) stammen aus 1983, § 2 Abs 2 gilt für Investitionen nach dem 1. Jänner 1980.

## Nicht modelliert

* @nicht-modelliert 20000780/p1: Name und Sitz des Verbandes; Bezeichnung, kein Rechenwert.
* @nicht-modelliert 20000780/p2/abs3: Unentgeltliche Grundüberlassung und Wasseranschlussgebühr der Gemeinde Sulz; Leistung ohne Betrag im Modell.
* @nicht-modelliert 20000780/p4/abs1: Verwaltungsaufwand nach dem Maßstab des § 3 (Schülerzahl); derselbe Baustein `betriebsbeitrag` wird nicht gesondert auf den Verwaltungsaufwand angewendet.
* @nicht-modelliert 20000780/p5: Liste der Organe, ohne Rechnung.
* @nicht-modelliert 20000780/p6/abs2-4: Bestellung, Ersatzmitglieder, Einberufung; die Einladungsfrist von zwei Wochen ist als `einladungFrist` in `Beschluesse` modelliert, die Verlangensregel (drei Mitglieder, vier Wochen) nicht.
* @nicht-modelliert 20000780/p6/abs3: Nicht verbandsangehörige Sprengelgemeinden mit beratender Stimme; eine Entscheidung des Ausschusses, keine Rechnung.
* @nicht-modelliert 20000780/p7/abs1: Wahl des Vorstands, zwei Wahlgänge und Losentscheid; Verfahren, kein Rechenwert außer dem Los.
* @nicht-modelliert 20000780/p7/abs3: Fristen für Voranschlag (15. Oktober) und Rechnungsabschluss (31. März, 15. Mai); Fristen stehen im Fristenbestand, hier nicht gerechnet.
* @nicht-modelliert 20000780/p8/abs2-5: Stimmrecht des Obmannes und Dringlichkeitsrecht; Verfahrensregeln.
* @nicht-modelliert 20000780/p9/abs1: Rechnungsprüfer aus den Gemeindevertretungen von Sulz, Röthis und Viktorsberg; der Text nennt Viktorsberg, das nicht verbandsangehörig ist. Dazu eine offene Frage im PR.
* @nicht-modelliert 20000780/p10: Kanzlei- und Sitzungsräume; keine Rechnung.
* @nicht-modelliert 20000780/p11: Sachverständige; Verfahren.
* @nicht-modelliert 20000780/p12: Urkunden mit Unterschrift des Obmannes und eines weiteren Mitglieds; Form, keine Rechnung.
* @nicht-modelliert 20000780/p7/abs4: Dringlichkeitsrecht des Vorstandes und Mitteilung an den Ausschuss; Verfahren, keine Rechnung.
* @nicht-modelliert 20000780/p7/abs5: Mitteilung der Dringlichkeitsverfügungen; Verfahren.
* @nicht-modelliert 20000780/p7/abs6: Einberufung des Vorstandes binnen zwei Wochen und Einladung mit acht Tagen Frist (`einladungFrist` im Baustein Beschluesse); die Rechtsfolge einer verspäteten Einladung ist nicht geregelt und nicht gerechnet.
* @nicht-modelliert 20000780/p7/abs2/litc: Personal des Gemeindeverbandes; Zuständigkeit ohne Rechnung.
* @nicht-modelliert 20000780/p7/abs2/litd: Überwachung der Schulerhaltung; Aufgabe ohne Rechnung.
* @nicht-modelliert 20000780/p7/abs2/litf: Vorbereitung einer Schulerweiterung; Aufgabe ohne Rechnung.
* @nicht-modelliert 20000780/p7/abs2/litg: Benützung der Schulräume für schulfremde Zwecke; Aufgabe ohne Rechnung.
* @nicht-modelliert 20000780/p8/abs1: Wahl des Obmannes für die Funktionsperiode; Verfahren.
* @nicht-modelliert 20000780/p9/abs2: Prüfung der Gebarung und schriftlicher Bericht; Verfahren, keine Rechnung.
* @nicht-modelliert 20000780/p13: Vermögensaufteilung bei Auflösung nach dem Kostenschlüssel von § 2; Verweis, keine Rechnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 4, 6, 7, 8 Schulerhalterverband Sulz-Röthis (Kostenschlüssel, Ausschuss, Vergabe) | `sulzAbsolutMehrheit`, `vergabeZustaendigkeit`

set_option autoImplicit false

namespace AustrianLawLean.VlbgGemeindeverbaende.Schulerhalterverband

open AustrianLawLean.VlbgGemeindeverbaende.Beschluesse
open AustrianLawLean.Grundlagen (Datum)

/-- Anteil Sulz am Investitionsaufwand (§ 2 Abs 1), in Hundertstel Prozent: 53,24 v.H. ergibt 5324. -/
def anteilSulz : Nat := 5324

/-- Anteil Röthis am Investitionsaufwand (§ 2 Abs 1), in Hundertstel Prozent: 46,76 v.H. ergibt 4676.
    @key 20000780/p2/abs1 -/
def anteilRoethis : Nat := 4676

/-- Welche Grundlage gilt für einen Investitionsaufwand (§ 2 Abs 1 und Abs 2): vor dem 1. Jänner 1980 der Aufteilungsschlüssel;
    danach nennt Abs 2 die speziellere Regel (Einwohner); Abs 1 bleibt für frühere Investitionen. Das ist eine Lesart. -/
inductive Investitionsgrundlage where
  | schluessel
  | einwohner
  | offen
  deriving DecidableEq, Repr

/-- Grundlage eines Investitionsaufwandes. Eingabe: ob die Investition nach dem 1. Jänner 1980 getätigt wurde.
    @key 20000780/p2/abs2 -/
def investitionsGrundlage (nachDem1Jaenner1980 : Bool) : Investitionsgrundlage :=
  if nachDem1Jaenner1980 then .einwohner else .schluessel

/-- Anteil einer Gemeinde am Betriebsaufwand (§ 3): Betriebsaufwand mal Schülerzahl der Gemeinde, geteilt durch die
    Gesamtzahl der Schüler (Kopfquote mal Schüler). Eingabe: Stand am 1. Februar. Ohne Rest, sonst `none`.
    @key 20000780/p3/t1 -/
def betriebsbeitrag (aufwandCent schuelerGesamt schuelerGemeinde : Nat) : Option Nat :=
  verhaeltnisAnteil aufwandCent schuelerGemeinde schuelerGesamt

/-- Bauschbetrag der Geschäftsstelle in Cent (§ 4 Abs 2): 3 v.H. des Betriebsaufwandes der Schule. Ohne Rest, sonst `none`.
    @key 20000780/p4/abs2 -/
def bauschbetrag (betriebsaufwandCent : Nat) : Option Nat :=
  if (betriebsaufwandCent * 3) % 100 = 0 then some (betriebsaufwandCent * 3 / 100) else none

/-- Sitze des Verwaltungsausschusses (§ 6 Abs 1): Sulz 5, Röthis 4; zusammen 9. -/
def sitzeSulz : Nat := 5
def sitzeRoethis : Nat := 4
def ausschussGroesse : Nat := 9

/-- Sulz hat mehr als die Hälfte der Sitze des Verwaltungsausschusses: fünf von neun.
    @key 20000780/p6/abs1
    Sind alle Mitglieder anwesend und stimmen die Sulzer Mitglieder gleich, entscheidet Sulz allein nach der einfachen
    Mehrheit der anwesenden Mitglieder (Befund, nicht als Rechtsfolge geprüft). -/
def sulzAbsolutMehrheit : Bool := decide (ausschussGroesse < 2 * sitzeSulz)

/-- Beschlussfähigkeit des Verwaltungsausschusses (§ 6 Abs 5): alle Mitglieder ordnungsgemäß eingeladen und mindestens die
    Hälfte anwesend. Das Einladen ist eine Eingabe.
    @key 20000780/p6/abs5 -/
def ausschussBeschlussfaehig (alleEingeladen : Bool) (anwesend : Nat) : Bool :=
  alleEingeladen && halbeAnwesend ausschussGroesse anwesend

/-- Beschlussfähigkeit des Vorstandes (§ 7 Abs 7): mindestens zwei Drittel der vier Mitglieder (Obmann, Obmannstellvertreter
    und zwei weitere). Bei vier Mitgliedern genügen drei.
    @key 20000780/p7/abs7 -/
def vorstandBeschlussfaehig (anwesend : Nat) : Bool := zweiDrittelAnwesend 4 anwesend

/-- Vergabe-Organ nach dem Auftragswert (§ 7 Abs 2 e, § 8 Abs 3 e, § 6 Abs 6 e). -/
inductive Vergabeorgan where
  | obmann
  | vorstand
  | ausschuss
  | offen
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Wer eine Vergabe entscheidet, nach dem Betrag in Cent und dem Jahr der Fassung. Vor 2002 steht dort `nichtGeregelt`.
    Für Beträge über 14.530 Euro (1 453 000 Cent) entscheidet der Verwaltungsausschuss bei Planung, Erweiterung,
    Einrichtung oder Erhaltung der Schule (Eingabe `schulbezogen`); sonst ist es der Vorstand nach der Auffangzuständigkeit des
    § 7 Abs 2. Bei 725 Euro überschneiden sich Obmann und Vorstand (`offen`); bei genau 14.530 Euro entscheidet der Vorstand,
    weil „zwischen … und 14.530 Euro“ diesen Betrag einschließt (Lesart).
    @key 20000780/p6/abs6/lite
    @key 20000780/p7/abs2/lite
    @key 20000780/p8/abs3/lite -/
def vergabeZustaendigkeit (stichtag : Datum) (wertCent : Nat) (schulbezogen : Bool) : Vergabeorgan :=
  if Datum.lt stichtag ⟨2002, 1, 1⟩ then .nichtGeregelt
  else if wertCent < 72500 then .obmann
  else if wertCent = 72500 then .offen
  else if wertCent < 1453000 then .vorstand
  else if wertCent = 1453000 then .vorstand
  else if schulbezogen then .ausschuss
  else .vorstand

/-! ## Sätze -/

/-- Sulz hat eine Mehrheit der Sitze im Verwaltungsausschuss: fünf von neun. -/
theorem vlbgSulzMehrheitSitze : sulzAbsolutMehrheit = true := by decide

/-- Die Sitze sind vollständig verteilt: 5 + 4 = 9. -/
theorem vlbgAusschussSitzeSumme : sitzeSulz + sitzeRoethis = ausschussGroesse := by decide

/-- Der Aufteilungsschlüssel ergibt hundert Prozent: 53,24 + 46,76 = 100 (in Hundertstel Prozent 10 000). -/
theorem vlbgSchluesselSumme : anteilSulz + anteilRoethis = 10000 := by decide

/-- Zwischen 725 Euro und 14.530 Euro ist der Vorstand zuständig, bei jedem Betrag dazwischen. -/
theorem vlbgVorstandZwischen (st : Datum) (w : Nat) (e : Bool) (hj : Datum.lt st ⟨2002, 1, 1⟩ = false)
    (h1 : 72500 < w) (h2 : w < 1453000) :
    vergabeZustaendigkeit st w e = .vorstand := by
  unfold vergabeZustaendigkeit
  have hw1 : ¬ w < 72500 := by omega
  have hw2 : ¬ w = 72500 := by omega
  simp [hj, hw1, hw2, h2]

/-- Beispiele für die Grenzen: 724,99 Euro beim Obmann, 725 Euro offen, 14.530 Euro beim Vorstand, 14.530,01 Euro beim Ausschuss nur bei Schulbezug, sonst beim Vorstand. -/
example : vergabeZustaendigkeit ⟨2024, 1, 1⟩ 72499 false = .obmann := by decide
example : vergabeZustaendigkeit ⟨2024, 1, 1⟩ 72500 false = .offen := by decide
example : vergabeZustaendigkeit ⟨2024, 1, 1⟩ 1453000 false = .vorstand := by decide
example : vergabeZustaendigkeit ⟨2024, 1, 1⟩ 1453001 true = .ausschuss := by decide
example : vergabeZustaendigkeit ⟨2024, 1, 1⟩ 1453001 false = .vorstand := by decide

/-- Beispiel vor 2002: kein Betrag nach diesem Text. -/
example : vergabeZustaendigkeit ⟨2001, 12, 31⟩ 10000 true = .nichtGeregelt := by decide
example : vergabeZustaendigkeit ⟨2002, 1, 1⟩ 10000 true = .obmann := by decide

/-- Beispiel Kostenanteil: 90 000 Cent im Verhältnis 1 zu 3 ergibt 30 000; bei 2 von 5 Schülern: 40 % von 100 000 = 40 000. -/
example : betriebsbeitrag 100000 5 2 = some 40000 := by decide
example : bauschbetrag 10000 = some 300 := by decide

/-- Beispiele Ausschuss: sechs von neun anwesend beschlussfähig, vier nicht. -/
example : ausschussBeschlussfaehig true 4 = false := by decide
example : ausschussBeschlussfaehig true 5 = true := by decide
example : ausschussBeschlussfaehig false 9 = false := by decide

end AustrianLawLean.VlbgGemeindeverbaende.Schulerhalterverband
