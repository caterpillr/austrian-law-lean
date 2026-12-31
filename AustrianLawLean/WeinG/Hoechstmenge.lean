import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Weingesetz 2009: Hektarhöchstmenge (§ 23 Abs 1 bis 3)

RIS, Weingesetz 2009 (Gesetzesnummer `20006524`), geltende Fassung am 30. Dezember 2026.
Fassung: § 23 (`NOR40181271`), Weingesetz 2009 (Gesetzesnummer `20006524`), Fassung ab 14. Juni 2016. Frühere Fassungen (vom 7. August 2013 bis 13. Juni 2016 und vom 18. November 2009 bis 6. August 2013): Sie kennen nur 9 000 kg und 6 750 l, nicht die höhere
Grenze nach der Umstellung; das Modell rechnet sie nicht, und jeder Stichtag davor gibt `nichtGeprueft`.

Die Umstellung nach § 24 ist eine Tatsache, die als Eingabe kommt. Bis zur Umstellung kann eine Verordnung die Grenze für
die Ernte eines Jahres um bis zu 20 % senken oder erhöhen (§ 23 Abs 2 Satz 3); ob es eine gibt, ist die Eingabe
`keineVerordnung`. Ohne ein feststehendes „keine“ entscheidet das Modell nur, was für jede Grenze zwischen 80 % und 120 %
gleich ausfällt.

## Geltungsbeginn

Die Mengenbegrenzung gilt in dieser Fassung ab 14. Juni 2016. Für ältere Stichtage liefert `pruefen` `nichtGeprueft`
(Satz `vor_fassungsbeginn_nicht_geprueft`), auch wenn der Text früher gleich lautete: das ist ungelesen.

## Was der Text sagt

§ 23 Abs 1: Weinbautreibende dürfen je Ernte eines Jahrgangs nicht mehr als die Hektarhöchstmenge an Wein gemäß § 8,
an Land-, Qualitäts- oder Prädikatswein oder an für deren Erzeugung bestimmte Weintrauben in Verkehr bringen.

§ 23 Abs 2 Satz 1: Die Hektarhöchstmenge beträgt 9000 kg Weintrauben oder 6750l Wein je Hektar im
Rebflächenverzeichnis eingetragener und bepflanzter Weingartenfläche. Satz 2: Nach Umstellung des
Rebflächenverzeichnisses auf die Anforderungen des integrierten Verwaltungs- und Kontrollsystems (§ 24) beträgt sie
10000 kg Weintrauben oder 7500 l Wein.

§ 23 Abs 3: Wird die Hektarhöchstmenge überschritten, so darf die gesamte Menge der Ernte eines Jahrgangs nur als Wein
ohne Rebsorten- und Jahrgangsbezeichnung in Verkehr gebracht werden.

## Annahmen (Lesarten)

* **Umstellung:** Eingabe (Tatsache). `vor` und `nach` sind die beiden Grenzen aus Satz 1 und 2; `ungeklaert` gibt
  `nichtGeprueft`, denn eine Grenze ohne Umstellungsnachweis nennt der Text nicht.
* **Menge und Fläche:** Eingabe. Die Fläche ist in Quadratmetern (1 Hektar = 10 000 m²), damit der Vergleich ganzzahlig
  bleibt: `menge * 10000 > h * flaecheM2` heißt überschritten.
* **Erfasste Menge:** Eingabe. Ob ein Produkt zu Wein gemäß § 8 oder zu Land-, Qualitäts- oder Prädikatswein gehört,
  prüft das Modell nicht; wer es nicht weiß, gibt die Menge nicht ein.
* **Maßgeblicher Tag:** Eingabe (`stichtag`). Der Text sagt nicht, ob die Ernte des Jahrgangs oder das Inverkehrbringen
  zählt; das Modell rechnet mit dem Tag der Prüfung, den der Aufrufer wählt.
* **Verordnung:** `keineVerordnung = .ja` heißt: Für die Ernte dieses Jahres hat keine Verordnung die Grenze geändert.
  Sonst (offen oder es gibt eine, deren Prozentsatz die Eingabe nicht trägt): bis 80 % der Grenze `eingehalten`, über
  120 % `ueberschritten`, dazwischen `nichtGeprueft`. Nach der Umstellung ist die Eingabe unerheblich.
* **Trauben und Wein zusammen:** Die Menge ist eine Art. Trauben und Wein von derselben Fläche zusammenzurechnen, sagt der Text nicht (nicht geregelt).
* **Abs 3 und die Mengenregel:** Die Folge gilt für „die gesamte Menge der Ernte eines Jahrgangs“, nicht nur für den
  Überschuss. Ob die Folge auch Weine trifft, die nicht unter § 8 oder Land-, Qualitäts- oder Prädikatswein fallen,
  bleibt offen (nicht modelliert).

## Rechtsprechung

Abgefragt am 30. Dezember 2026 über den Reader (Justiz, Vwgh, Vfgh, Lvwg; Norm „WeinG 2009 § 23“ und Wort „Hektarhöchstmenge“). Keine Entscheidung wendet § 23 Abs 1 bis 3 an. Die Norm-Suche liefert in keinem der vier Gerichte Treffer. Zwei Entscheidungen nennen die Vorschrift nur am Rande:

* VfGH G 161/2026, 25. 9. 2026: prüft § 34 Abs 1 WeinG 2009 und nennt § 23 Abs 2 als Befugnis des Komitees (nicht ausgelegt).
* VfGH V 56/2024, 5. 10. 2026: prüft § 1a WeinBVO (nicht § 23).

Ein VwGH-Erkenntnis von 17. 10. 2002, 2002/17/0178, betrifft das Weingesetz 1999 und ist für § 23 nicht maßgeblich.

## Befunde

* An der Grenze heißt Gleichheit „eingehalten“: 9 000 kg Trauben auf einem Hektar sind nicht mehr als 9 000 kg, 9 001 kg
  sind mehr (Sätze `grenze_vor_umstellung_scharf`, `grenze_nach_umstellung_scharf`).
* Abs 1 ist ein Verbot des Inverkehrbringens über der Grenze; seine Strafe (§ 61) ist hier nicht modelliert. Die Modellfolge ist die des Abs 3: „Wein ohne Rebsorten- und Jahrgangsbezeichnung“ (Satz `ueberschritten_folge_abs3`).
* Solange eine Verordnung nach § 23 Abs 2 Satz 3 nicht ausgeschlossen ist, steht vor der Umstellung nur bis 80 % der
  Hektarhöchstmenge „eingehalten“ und über 120 % „überschritten“ fest (Satz `verordnung_moeglich_grenzen`).
* Ohne Umstellungsnachweis oder vor 14. Juni 2016 entscheidet das Modell nicht (für den 13. Juni 2016:
  `vor_fassungsbeginn_nicht_geprueft`).

## Nicht modelliert

* § 23 Abs 2 Satz 3: der Inhalt der Verordnung (der Prozentsatz) und ihre Voraussetzungen (Antrag des Nationalen
  Weinkomitees, klimatische oder weinwirtschaftliche Rahmenbedingungen). Gerechnet ist nur der Spielraum von 20 %.
* Frühere Fassungen von § 23 (vor 14. Juni 2016): nicht modelliert; Stichtag davor `nichtGeprueft`.
* § 24 (Rebflächenverzeichnis), § 26 (Genehmigung von Rebpflanzungen): nicht Gegenstand dieses Moduls.
* Die Verwaltungsstrafen nach § 61 bei Verstoß: nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 23 Abs 1 bis 3 WeinG 2009 | `verordnung_moeglich_grenzen`, `grenze_vor_umstellung_scharf`, `grenze_nach_umstellung_scharf`, `ueberschritten_folge_abs3`, `vor_fassungsbeginn_nicht_geprueft`

namespace AustrianLawLean.WeinG.Hoechstmenge

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der geltenden Fassung von § 23 (`NOR40181271`). -/
def fassungBeginn : Datum := ⟨2016, 6, 14⟩

/-- Umstellung des Rebflächenverzeichnisses auf das integrierte Verwaltungs- und Kontrollsystem (§ 23 Abs 2 Satz 2
und § 24). Eine Tatsache, keine Voreinstellung: der Aufrufer sagt, welcher Fall vorliegt. -/
inductive Umstellung where
  /-- Vor der Umstellung: 9 000 kg Weintrauben oder 6 750 l Wein je Hektar (§ 23 Abs 2 Satz 1). -/
  | vor
  /-- Nach der Umstellung: 10 000 kg Weintrauben oder 7 500 l Wein je Hektar (§ 23 Abs 2 Satz 2). -/
  | nach
  /-- Nicht festgestellt: keine Grenze angegeben. -/
  | ungeklaert
  deriving DecidableEq, Repr

/-- Einheit der Menge: Weintrauben in Kilogramm oder Wein in Litern (§ 23 Abs 2). -/
inductive Einheit where
  /-- Kilogramm Weintrauben. -/
  | trauben
  /-- Liter Wein. -/
  | wein
  deriving DecidableEq, Repr

/-- Hektarhöchstmenge in der Einheit der Menge (§ 23 Abs 2); `none`, wenn die Umstellung ungeklärt ist.

@key 20006524/p23/abs2/satz1
@key 20006524/p23/abs2/satz2
-/
def hoechstProHektar : Umstellung → Einheit → Option Nat
  | .vor, .trauben => some 9000
  | .vor, .wein => some 6750
  | .nach, .trauben => some 10000
  | .nach, .wein => some 7500
  | .ungeklaert, _ => none

/-- Ergebnis der Prüfung nach § 23 Abs 1. -/
inductive Ergebnis where
  /-- Die Menge liegt nicht über der Hektarhöchstmenge der Fläche. -/
  | eingehalten
  /-- Die Menge liegt über der Hektarhöchstmenge der Fläche (§ 23 Abs 1 steht entgegen). -/
  | ueberschritten
  /-- Nicht geprüft: vor dem Beginn der Fassung oder ohne Angabe der Umstellung. -/
  | nichtGeprueft
  deriving DecidableEq, Repr

/-- Prüfung nach § 23 Abs 1 und 2 für eine Fläche von `flaecheM2` Quadratmetern (eingetragen und bepflanzt) und eine
    Menge `menge` (kg bzw. Liter). Die Grenze `h` je Hektar gilt für `flaecheM2 / 10000` Hektar; ganzzahlig als
    Kreuzmultiplikation `menge * 10000 > h * flaecheM2`. Vor der Umstellung ist `keineVerordnung` zu prüfen: Ohne ein
    `.ja` kann die Grenze für das Jahr zwischen 80 % und 120 % liegen (Satz 3), dann steht nur fest, was für beide Enden
    gilt.

@key 20006524/p23/abs1
@key 20006524/p23/abs2/satz3 -/
def pruefen (stichtag : Datum) (umst : Umstellung) (einheit : Einheit) (keineVerordnung : Wertung)
    (flaecheM2 menge : Nat) : Ergebnis :=
  if Datum.lt stichtag fassungBeginn then .nichtGeprueft
  else match hoechstProHektar umst einheit with
    | none => .nichtGeprueft
    | some h =>
      if umst = .nach ∨ keineVerordnung = .ja then
        if h * flaecheM2 < menge * 10000 then .ueberschritten else .eingehalten
      else if menge * 50000 ≤ 4 * (h * flaecheM2) then .eingehalten
      else if 6 * (h * flaecheM2) < menge * 50000 then .ueberschritten
      else .nichtGeprueft

/-- Folge nach § 23 Abs 3 für die gesamte Ernte eines Jahrgangs. -/
inductive Folge where
  /-- Abs 3 greift nicht. Über die Bezeichnung der Weine entscheidet dieses Modul nicht. -/
  | abs3GreiftNicht
  /-- Abs 3 greift: die gesamte Menge der Ernte eines Jahrgangs nur als Wein ohne Rebsorten- und
      Jahrgangsbezeichnung in Verkehr bringen. -/
  | nurOhneRebsorteUndJahrgang
  /-- Offen, weil nicht geprüft. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Folge aus dem Ergebnis der Prüfung nach Abs 1.

@key 20006524/p23/abs3 -/
def folge : Ergebnis → Folge
  | .eingehalten => .abs3GreiftNicht
  | .ueberschritten => .nurOhneRebsorteUndJahrgang
  | .nichtGeprueft => .offen

/-- Bei einer Fläche von einem Hektar vor der Umstellung und ohne Verordnung sind 9 000 kg Weintrauben eingehalten und
    9 001 kg nicht. -/
theorem grenze_vor_umstellung_scharf :
    pruefen ⟨2026, 8, 1⟩ .vor .trauben .ja 10000 9000 = .eingehalten ∧
    pruefen ⟨2026, 8, 1⟩ .vor .trauben .ja 10000 9001 = .ueberschritten := by
  decide

/-- Ist eine Verordnung nicht ausgeschlossen, steht vor der Umstellung auf einem Hektar nur fest: bis 7 200 kg (80 %)
    eingehalten, über 10 800 kg (120 %) überschritten, dazwischen nicht geprüft; bei Wein 5 400 l und 8 100 l. -/
theorem verordnung_moeglich_grenzen :
    pruefen ⟨2026, 8, 1⟩ .vor .trauben .offen 10000 7200 = .eingehalten ∧
    pruefen ⟨2026, 8, 1⟩ .vor .trauben .offen 10000 7201 = .nichtGeprueft ∧
    pruefen ⟨2026, 8, 1⟩ .vor .trauben .offen 10000 10800 = .nichtGeprueft ∧
    pruefen ⟨2026, 8, 1⟩ .vor .trauben .offen 10000 10801 = .ueberschritten ∧
    pruefen ⟨2026, 8, 1⟩ .vor .trauben .nein 10000 8000 = .nichtGeprueft ∧
    pruefen ⟨2026, 8, 1⟩ .vor .wein .offen 10000 5400 = .eingehalten ∧
    pruefen ⟨2026, 8, 1⟩ .vor .wein .offen 10000 5401 = .nichtGeprueft ∧
    pruefen ⟨2026, 8, 1⟩ .vor .wein .offen 10000 8100 = .nichtGeprueft ∧
    pruefen ⟨2026, 8, 1⟩ .vor .wein .offen 10000 8101 = .ueberschritten ∧
    pruefen ⟨2026, 8, 1⟩ .vor .trauben .offen 100000000 72000001 = .nichtGeprueft ∧
    pruefen ⟨2026, 8, 1⟩ .vor .trauben .offen 100000000 108000001 = .ueberschritten := by
  decide

/-- Nach der Umstellung gibt es die Verordnung nicht mehr: Die Eingabe ist unerheblich. -/
theorem nach_umstellung_verordnung_unerheblich (t : Datum) (e : Einheit) (k1 k2 : Wertung) (f m : Nat) :
    pruefen t .nach e k1 f m = pruefen t .nach e k2 f m := by
  cases e <;> simp [pruefen, hoechstProHektar]

/-- Nach der Umstellung sind 10 000 kg auf einem Hektar eingehalten und 10 001 kg nicht; vor ihr hält eine halbe Fläche
    (5 000 m²) ohne Verordnung 4 500 kg ein, nicht 4 501 kg. -/
theorem grenze_nach_umstellung_scharf :
    pruefen ⟨2026, 8, 1⟩ .nach .trauben .offen 10000 10000 = .eingehalten ∧
    pruefen ⟨2026, 8, 1⟩ .nach .trauben .offen 10000 10001 = .ueberschritten ∧
    pruefen ⟨2026, 8, 1⟩ .vor .trauben .ja 5000 4500 = .eingehalten ∧
    pruefen ⟨2026, 8, 1⟩ .vor .trauben .ja 5000 4501 = .ueberschritten := by
  decide

/-- Eine Überschreitung hat die Folge des Abs 3, und ohne Prüfung gibt es keine Folge. Beispiel: 6 751 l Wein vor der
    Umstellung ohne Verordnung auf einem Hektar führen zu „nur als Wein ohne Rebsorten- und Jahrgangsbezeichnung“. -/
theorem ueberschritten_folge_abs3 :
    folge (pruefen ⟨2026, 8, 1⟩ .vor .wein .ja 10000 6751) = .nurOhneRebsorteUndJahrgang ∧
    folge (pruefen ⟨2026, 8, 1⟩ .vor .wein .ja 10000 6750) = .abs3GreiftNicht ∧
    folge (pruefen ⟨2026, 8, 1⟩ .ungeklaert .wein .ja 10000 6750) = .offen ∧
    folge (pruefen ⟨2026, 8, 1⟩ .vor .wein .offen 10000 6750) = .offen := by
  decide

/-- Am 13. Juni 2016, dem Tag vor dem Beginn der Fassung, wird nicht geprüft, egal was sonst eingegeben ist. -/
theorem vor_fassungsbeginn_nicht_geprueft (umst : Umstellung) (einheit : Einheit) (k : Wertung) (f m : Nat) :
    pruefen ⟨2016, 6, 13⟩ umst einheit k f m = .nichtGeprueft := by
  have h : Datum.lt ⟨2016, 6, 13⟩ fassungBeginn = true := by decide
  simp [pruefen, h]

/-- Jeder Ausgang der Prüfung kommt in einem Beispiel vor: eingehalten (0 kg auf einem Hektar), überschritten
    (1 kg bei 0 m²: die Grenze ist dann 0) und nicht geprüft (Stichtag 1. August 2015). -/
theorem alle_ergebnisse_belegt :
    pruefen ⟨2026, 8, 1⟩ .vor .trauben .ja 10000 0 = .eingehalten ∧
    pruefen ⟨2026, 8, 1⟩ .vor .trauben .ja 0 1 = .ueberschritten ∧
    pruefen ⟨2015, 8, 1⟩ .vor .trauben .ja 10000 0 = .nichtGeprueft := by
  decide

end AustrianLawLean.WeinG.Hoechstmenge
