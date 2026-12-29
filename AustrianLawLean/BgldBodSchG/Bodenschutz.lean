import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenländisches Bodenschutzgesetz (Ausschnitt: Befristung, Klärschlamm-Verbote, Strafrahmen)

Quelle: RIS, Gesamttext in Kraft am 29. Dezember 2026, Lizenz CC BY 4.0. Dokumentnummern der
zitierten Bestimmungen: § 5 `LBG40021512` (seit 25. 10. 2019; die frühere Fassung bis 24. 10. 2019 ist nicht gelesen), § 7
`LBG40001078` (seit 16. 12. 2000; die Fassung bis 15. 12. 2000 ist nicht gelesen), § 15 `LBG40021513`
(seit 25. 10. 2019; ältere Fassungen nicht gelesen).
Die Funktionen geben die Rechtslage ab diesen Daten wieder; sie nehmen den maßgeblichen Tag als Datum und geben davor
`none`.

## Geltungsbeginn

§ 16 (`LBG40021514`) Abs 1: das Gesetz tritt, ausgenommen §§ 6, 8 und 9, „nach Ablauf des Tages der Verlautbarung im Landesgesetzblatt“ in Kraft; §§ 6, 8 und 9 am 1. 1. 1991 (Abs 2). Die Änderungen in §§ 5 und 15 traten mit
dem der Kundmachung folgenden Tag in Kraft (Abs 5), die Fassung ab 25. 10. 2019 ist hier maßgeblich.
Übergangsregeln für Altbescheide enthält das Gesetz für diese Stellen nicht; für Bescheide vor dem Stichtag
gibt das Modell bei der Befristung kein Ergebnis.

§ 5 Abs 3: „Die Bezirksverwaltungsbehörde hat von Amts wegen oder auf Grund einer ausreichend bestimmten
Mitteilung der Gemeinde unverzüglich für durch Bodenabtrag besonders gefährdete Lagen […] Bewirtschaftungsweisen
und Maßnahmen gemäß der Verordnung nach Abs. 2 mit Bescheid zeitlich auf maximal drei Jahre befristet
vorzuschreiben.“

§ 7 Abs 1: „Das Aufbringen von Klärschlämmen und Müllkomposten ist jedenfalls verboten a) auf Gemüse-,
Heilkräuter- und Beerenobstkulturen; b) auf Wiesen und Weiden mindestens vier Wochen vor der ersten Mahd
bzw. ihrer Beschickung mit Weidevieh bis vor der letzten Nutzung im Herbst; c) auf wassergesättigten und
mit Schnee bedeckten Böden; d) auf Böden, auf denen Feldfutter steht; e) in Naturschutzgebieten und
Feuchtgebieten; f) auf Flächen, auf denen sich Holzgewächse, ausgenommen Energiewald, befinden.“

§ 7 Abs 2: „Das Aufbringen von Klärschlämmen ist weiters verboten auf durchgefrorenen Böden und auf Böden in
Hanglage mit Abschwemmgefahr.“

§ 7 Abs 3: „Für das Aufbringen auf Wiesen und Weiden darf unbeschadet der Bestimmung des Abs. 1 lit. b nur
hygienisierter Klärschlamm und Müllkompost (§ 10 Abs. 1 lit. d) aufgebracht werden.“

§ 15 Abs 1: „Eine Verwaltungsübertretung begeht und ist mit einer Geldstrafe von 145 Euro bis 7.300 Euro,
im Falle ihrer Uneinbringlichkeit mit Freiheitsstrafe von vier Tagen bis sechs Wochen zu bestrafen, wer […]
c) gegen ein Verbot gemäß § 7 verstößt; […]“

§ 15 Abs 2: „Eine Verwaltungsübertretung begeht und ist mit einer Geldstrafe von 36 Euro bis 2.200 Euro zu
bestrafen, wer […]“

## Rechtsprechung

Wortsuche im RIS am 29. Dezember 2026 (‚Bodenschutzgesetz‘; VwGH, VfGH, OGH; Landesverwaltungsgericht nicht abgefragt). Unter den
gesichteten neueren Treffern ist keine Entscheidung zu §§ 5, 7 oder 15 des burgenländischen Gesetzes; ältere Treffer sind nicht
gelesen. Das Modell stützt sich auf keine Entscheidung.

## Befunde

* `befristung_drei_jahre`: Nach der Fassung ab 25. 10. 2019 darf der Bescheid nach § 5 Abs 3 höchstens drei
  Jahre gelten (3 Jahre ja, 4 Jahre nein). Vor diesem Tag gibt das Modell kein Ergebnis (`none`).
* `wiese_ohne_hygienisierung_verboten`: Auf Wiesen und Weiden ist nicht hygienisierter Klärschlamm und
  Müllkompost in jedem Fall verboten (§ 7 Abs 3). Lesart: ‚hygienisierter‘ gilt für beide Stoffe; die
  Gegenlesart bezieht das Wort nur auf den Klärschlamm.
* `energiewald_nicht_verboten` und `kompost_frost_nicht_verboten`: Die Ausnahme für Energiewald gilt nur
  für lit f; das Verbot bei durchgefrorenen Böden in Abs 2 gilt nur für Klärschlamm, nicht für Müllkompost.
* `bgldbodschg_strafe_grenzen`, `strafe_grenzen_abs2`: Der Strafrahmen reicht nach § 15 Abs 1 von 145 bis
  7.300 Euro, nach Abs 2 von 36 bis 2.200 Euro. Die Behörde kann die Mindeststrafe unter den Voraussetzungen
  des § 20 VStG bis zur Hälfte unterschreiten; das rechnet das Modell nicht.

## Nicht modelliert

* Wann die Frist des § 7 Abs 1 lit b genau beginnt und endet: „mindestens vier Wochen vor der ersten
  Mahd“ und „bis vor der letzten Nutzung im Herbst“ lassen zwei Lesarten zu (Verbot ab 28 Tagen vor der Mahd
  oder ab 27 Tagen), und die letzte Nutzung ist eine Tatfrage. Das Modell nimmt deshalb nur den Stand der
  Frist als Eingabe (`mahdFensterAktiv`, ohne eigene Berechnung); die Frist selbst ist offen.
* § 5 Abs 1, 2 (Bewirtschaftungspflicht, Verordnungsermächtigung) und die Mitteilung der Gemeinde nach
  Abs 4.
* § 6 (Voraussetzungen des Aufbringens: Eignung des Bodens, Grenzwerte, Zeugnis und Gutachten, Kosten):
  Wortlaut, aber ohne Zahlen im Gesetz selbst; die Grenzwerte stehen in der Verordnung nach § 10.
* § 7 Abs 4 (gemeinsame Lagerung mit Gülle) und Abs 5 (Räumgut aus Senkgruben, Ausnahme für Fäkalien).
* § 8 und § 9 (Lieferschein, Abnehmerverzeichnis, Aufbewahrungsfrist von zehn Jahren nach § 15 Abs 1 lit e).
* § 3 und § 4 (Düngung, Gülle und Jauche, Düngeverordnung): Wortlaut, nicht gerechnet; vom § 15 Abs 2 ist nur
  der Strafrahmen gerechnet, nicht die Einzeltatbestände.
* § 10 (Verordnung zu Abs 1 lit a bis g), § 11 (Befehls- und Zwangsgewalt), § 12 (Kontrolle des Belastungsgrades,
  Bodenschutzprogramm), § 13 (Versuche und Beratung), § 14 (Behörden),
  § 16 (Inkrafttreten: §§ 6, 8, 9 am 1. 1. 1991; § 14 nach Fassung LGBl. Nr. 63/2018 am Tag nach Kundmachung).
* §§ 1 und 2 (Ziele, Begriffe) und § 15 Abs 3.
* Die Ersatzfreiheitsstrafe nach § 15 Abs 1 (vier Tage bis sechs Wochen): nicht modelliert.
* Die Befristung nach § 5 Abs 3 ist in ganzen Monaten eingegeben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 7, 15 Burgenländisches Bodenschutzgesetz | `befristung_drei_jahre`, `wiese_ohne_hygienisierung_verboten`, `kompost_frost_nicht_verboten`, `bgldbodschg_strafe_grenzen`

namespace AustrianLawLean.BgldBodSchG.Bodenschutz

open AustrianLawLean.Grundlagen (Datum)

/-- Ab diesem Tag gilt die gelesene Fassung des § 5. -/
def beginn5 : Datum := ⟨2019, 10, 25⟩

/-- Ab diesem Tag gilt die gelesene Fassung des § 7. -/
def beginn7 : Datum := ⟨2000, 12, 16⟩

/-! ## Befristung der Bewirtschaftungsauflage (§ 5 Abs 3) -/

/-- § 5 Abs 3: die Befristung ist höchstens drei Jahre (in Monaten). 36 Monate sind erlaubt, 37 nicht. -/
def befristungZulaessig (monate : Nat) : Bool := decide (monate ≤ 36)

/-- Die Obergrenze gilt nur für Bescheide nach der Fassung ab 25. 10. 2019; für frühere Bescheide gibt das
Modell kein Ergebnis (`none`), weil die frühere Fassung nicht gelesen ist. -/
def befristungErgebnis (bescheidtag : Datum) (monate : Nat) : Option Bool :=
  if Datum.lt bescheidtag beginn5 then none else some (befristungZulaessig monate)

theorem befristung_drei_jahre :
    befristungErgebnis ⟨2019, 10, 25⟩ 36 = some true ∧ befristungErgebnis ⟨2019, 10, 25⟩ 37 = some false ∧
      befristungErgebnis ⟨2019, 10, 24⟩ 48 = none := by
  decide

/-! ## Aufbringen von Klärschlamm und Müllkompost (§ 7) -/

/-- Die Stoffe nach § 2 Z 5 bis 7 und § 7; Klärschlamm und Müllkompost unterscheiden sich in den Verboten. -/
inductive Stoff where
  | klaerschlamm
  | muellkompost
  deriving DecidableEq

/-- Sachverhalt einer Fläche. Alle Felder sind Pflichtangaben; die Voreinstellung steht nur im Muster. -/
structure Flaeche where
  /-- § 7 Abs 1 lit a: Gemüse-, Heilkräuter- und Beerenobstkultur. -/
  gemuese : Bool
  /-- Wiese oder Weide (für lit b und Abs 3). -/
  wiese : Bool
  /-- § 7 Abs 1 lit b: die Frist „mindestens vier Wochen vor der ersten Mahd … bis vor der letzten Nutzung“
  ist für diese Fläche erfüllt. Lesart und Tatfrage: offen (siehe „Nicht modelliert“). -/
  mahdFensterAktiv : Bool
  /-- § 7 Abs 1 lit c: wassergesättigt oder mit Schnee bedeckt. Lesart: „oder“, jeder der beiden Umstände
  verbietet allein (der Wortlaut „und“ ließe auch die Lesart beider Umstände zu; offen). -/
  wassergesaettigtOderSchnee : Bool
  /-- § 7 Abs 1 lit d: Feldfutter steht auf dem Boden. -/
  feldfutter : Bool
  /-- § 7 Abs 1 lit e: Naturschutzgebiet oder Feuchtgebiet. -/
  naturschutzOderFeucht : Bool
  /-- § 7 Abs 1 lit f: Holzgewächse stehen auf der Fläche. -/
  holzgewaechs : Bool
  /-- § 7 Abs 1 lit f, Schlussteil: Energiewald. -/
  energiewald : Bool
  /-- § 7 Abs 2: durchgefrorener Boden. -/
  durchgefroren : Bool
  /-- § 7 Abs 2: Hanglage mit Abschwemmgefahr. -/
  hanglageAbschwemmung : Bool

/-- Muster: eine Fläche ohne Auffälligkeit. Alle Verbote sind aus. -/
def musterFlaeche : Flaeche :=
  { gemuese := false
    wiese := false
    mahdFensterAktiv := false
    wassergesaettigtOderSchnee := false
    feldfutter := false
    naturschutzOderFeucht := false
    holzgewaechs := false
    energiewald := false
    durchgefroren := false
    hanglageAbschwemmung := false }

/-- § 7 Abs 1 (für beide Stoffe) oder Abs 2 (nur Klärschlamm) oder Abs 3 (Wiesen nur hygienisiert). `false` heißt nur,
dass § 7 nicht entgegensteht, nicht dass das Aufbringen erlaubt ist (§ 6 ist nicht gerechnet). `none` vor dem
16. Dezember 2000. -/
def aufbringungVerboten (stichtag : Datum) (s : Stoff) (hygienisiert : Bool) (f : Flaeche) : Option Bool :=
  if Datum.lt stichtag beginn7 then none else some (f.gemuese ||
  (f.wiese && f.mahdFensterAktiv) ||
  f.wassergesaettigtOderSchnee ||
  f.feldfutter ||
  f.naturschutzOderFeucht ||
  (f.holzgewaechs && !f.energiewald) ||
  (decide (s = Stoff.klaerschlamm) && (f.durchgefroren || f.hanglageAbschwemmung)) ||
  (f.wiese && !hygienisiert))

theorem energiewald_nicht_verboten :
    aufbringungVerboten ⟨2026, 1, 1⟩ .klaerschlamm true { musterFlaeche with holzgewaechs := true, energiewald := true }
      = some false := by
  decide

theorem holz_ohne_energiewald_verboten :
    aufbringungVerboten ⟨2026, 1, 1⟩ .muellkompost true { musterFlaeche with holzgewaechs := true } = some true := by
  decide

/-- Die Frost-Regel des Abs 2 trifft Klärschlamm, nicht Müllkompost: derselbe Boden, andere Auskunft. -/
theorem kompost_frost_nicht_verboten :
    aufbringungVerboten ⟨2026, 1, 1⟩ .muellkompost true { musterFlaeche with durchgefroren := true } = some false ∧
      aufbringungVerboten ⟨2026, 1, 1⟩ .klaerschlamm true { musterFlaeche with durchgefroren := true } = some true := by
  decide

/-- Abs 3: auf Wiesen und Weiden nur hygienisiert, gleich ob die Frist aus lit b läuft. -/
theorem wiese_ohne_hygienisierung_verboten (stichtag : Datum) (hs : Datum.lt stichtag beginn7 = false) (s : Stoff)
    (f : Flaeche) (h : f.wiese = true) : aufbringungVerboten stichtag s false f = some true := by
  simp [aufbringungVerboten, h, hs]

example : aufbringungVerboten ⟨2000, 12, 15⟩ .klaerschlamm false { musterFlaeche with wiese := true } = none ∧
    aufbringungVerboten ⟨2000, 12, 16⟩ .klaerschlamm false { musterFlaeche with wiese := true } = some true := by decide

example : aufbringungVerboten ⟨2026, 1, 1⟩ .klaerschlamm false { musterFlaeche with wiese := true } = some true ∧
    aufbringungVerboten ⟨2026, 1, 1⟩ .klaerschlamm true { musterFlaeche with wiese := true } = some false := by decide

/-- § 7 Abs 1 lit a bis e und Abs 2: jeder Umstand verbietet für sich. -/
example : aufbringungVerboten ⟨2026, 1, 1⟩ .muellkompost true { musterFlaeche with gemuese := true } = some true ∧
    aufbringungVerboten ⟨2026, 1, 1⟩ .muellkompost true { musterFlaeche with wiese := true, mahdFensterAktiv := true } = some true ∧
    aufbringungVerboten ⟨2026, 1, 1⟩ .muellkompost true { musterFlaeche with wassergesaettigtOderSchnee := true } = some true ∧
    aufbringungVerboten ⟨2026, 1, 1⟩ .muellkompost true { musterFlaeche with feldfutter := true } = some true ∧
    aufbringungVerboten ⟨2026, 1, 1⟩ .muellkompost true { musterFlaeche with naturschutzOderFeucht := true } = some true ∧
    aufbringungVerboten ⟨2026, 1, 1⟩ .klaerschlamm true { musterFlaeche with hanglageAbschwemmung := true } = some true ∧
    aufbringungVerboten ⟨2026, 1, 1⟩ .muellkompost true { musterFlaeche with hanglageAbschwemmung := true } = some false := by decide

/-- Die Ausnahme für Energiewald hilft nicht gegen lit d. -/
example : aufbringungVerboten ⟨2026, 1, 1⟩ .muellkompost true
    { musterFlaeche with holzgewaechs := true, energiewald := true, feldfutter := true } = some true := by decide

/-! ## Strafrahmen (§ 15) -/

/-- Strafrahmen in Cent: Mindest- und Höchstbetrag der Geldstrafe. -/
structure Rahmen where
  minCent : Nat
  maxCent : Nat

/-- § 15 Abs 1: 145 Euro bis 7.300 Euro. -/
def rahmenAbs1 : Rahmen := { minCent := 14500, maxCent := 730000 }

/-- § 15 Abs 2: 36 Euro bis 2.200 Euro. -/
def rahmenAbs2 : Rahmen := { minCent := 3600, maxCent := 220000 }

/-- Eine Geldstrafe in Cent liegt im Rahmen, wenn beide Grenzen gelten. -/
def strafeImRahmen (r : Rahmen) (cent : Nat) : Bool :=
  decide (r.minCent ≤ cent) && decide (cent ≤ r.maxCent)

theorem strafe_grenzen_abs2 :
    strafeImRahmen rahmenAbs2 3600 = true ∧ strafeImRahmen rahmenAbs2 3599 = false ∧
      strafeImRahmen rahmenAbs2 220000 = true ∧ strafeImRahmen rahmenAbs2 220001 = false := by
  decide

theorem bgldbodschg_strafe_grenzen :
    strafeImRahmen rahmenAbs1 14500 = true ∧ strafeImRahmen rahmenAbs1 14499 = false ∧
      strafeImRahmen rahmenAbs1 730000 = true ∧ strafeImRahmen rahmenAbs1 730001 = false := by
  decide

end AustrianLawLean.BgldBodSchG.Bodenschutz
