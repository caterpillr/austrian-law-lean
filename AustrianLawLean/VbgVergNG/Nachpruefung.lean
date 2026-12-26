import AustrianLawLean.LandesVergabe.Nachpruefung

/-!
# Vorarlberger Vergabenachprüfungsgesetz: Fristen der Nichtigerklärung nach Mitteilungsart, Ausschreibung, Entscheidungsfrist (§§ 7, 21)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer 20000369, Gesamtfassung vom 23. Dezember 2026 (Fassung LGBl. Nr. 17/2010,
42/2012, 44/2013, 41/2018). Dokumentnummern: § 7 `LVB40036008`, § 21 `LVB40036015`, § 4 `LVB40036005`, § 8 `LVB40036009`.
Die übrigen Zitate stehen im Modul `LandesVergabe.Nachpruefung` (Kopf).

**§ 7 Abs 1 lit a Vergabenachprüfungsgesetz** (Auszug): „bei Entscheidungen, die dem Unternehmer persönlich mitgeteilt werden:
binnen 15 Tagen, bei elektronischer Mitteilung der Entscheidung oder Mitteilung per Telefax binnen zehn Tagen; die Frist beginnt an
dem Tag, an dem die Mitteilung übermittelt bzw. bereitgestellt wird;“

**§ 7 Abs 1 lit b**: „bei Entscheidungen, die dem Unternehmer durch Veröffentlichung bekanntgemacht werden: binnen zehn Tagen; die
Frist beginnt am Tag der Veröffentlichung;“

**§ 7 Abs 1 lit c** (Auszug): „bei der Wahl eines Vergabeverfahrens ohne Bekanntmachung: bis zur Zuschlagserteilung; … bis zehn
Tage nach der Veröffentlichung.“

**§ 7 Abs 2** (Auszug): „Anträge auf Nichtigerklärung der Ausschreibungs- oder Wettbewerbsunterlage, der sonstigen Entscheidungen
während der Angebotsfrist, der Aufforderung zur Angebotsabgabe und der Aufforderung zur Abgabe von Teilnahmeanträgen können
jedenfalls bis zum siebten Tag vor Ablauf der Angebotsfrist, der Frist zur Vorlage von Wettbewerbsarbeiten oder der Frist für den
Eingang von Teilnahmeanträgen eingebracht werden.“

**§ 21 Abs 2**: „Über Anträge auf Nichtigerklärung von Entscheidungen eines Auftraggebers ist spätestens zwei Monate, bei
Vergabeverfahren im Unterschwellenbereich spätestens einen Monat nach Einlangen des Antrages zu entscheiden.“

## Geltungsbeginn

Das Gesetz trat am 1. Jänner 2003 in Kraft (§ 25 Abs 1). Die §§ 7 und 21 stehen in der Fassung LGBl. Nr. 41/2018, laut RIS seit dem
21. August 2018 (`inkraft`); davor galt im Unterschwellenbereich eine Frist von sieben Tagen. Bereits eingeleitete Vergabeverfahren sind
nach der Rechtslage bei ihrer Einleitung zu Ende zu führen (§ 25 Abs 11). Für ein vor dem 21. August 2018 eingeleitetes Verfahren gibt
das Modell kein Ergebnis (`none`).

## Lesarten

* **Beginntag (§ 7 Abs 1 lit a und b):** „Die Frist beginnt an dem Tag, an dem die Mitteilung übermittelt bzw. bereitgestellt wird“
  (lit a) und „Die Frist beginnt am Tag der Veröffentlichung“ (lit b). Wird dieser Tag mitgezählt, endet die Frist einen Tag früher
  als nach § 32 Abs 1 AVG, wonach er nicht zählt. Das Modell führt beide Lesarten und gibt das Ende als Spanne (`ende`).
* **Ausschreibung ohne Schwelle (§ 7 Abs 2):** Anders als in Kärnten, Salzburg, Burgenland und der Steiermark nennt Vorarlberg keine
  Schwelle von 17 oder 22 Tagen. Der Wortlaut nennt den Tag selbst („bis zum siebten Tag vor Ablauf“); das Modell zählt ihn mit
  (Lesart). Der VwGH hat die verwandte Wendung „sieben Tage vor“ einen Tag strenger gelesen (sieben volle Tage, VwGH 2007/04/0148,
  zu Oberösterreich); im Zweifel ist deshalb der Tag davor zu wählen. Fällt der Tag auf einen freien Tag, ist der vorangehende Werktag
  sicher und bis zum nächsten offen (VwGH 2008/04/0140, Ro 2023/04/0002; siehe gemeinsamer Rahmen). Ob die Frist des Abs 1 als
  Untergrenze daneben steht, sagt der Wortlaut („jedenfalls“) nicht: Bis zum Ende der Frist des Abs 1 ist es dann offen
  (`ausschreibungEnde`). Für eine Angebotsfrist unter sieben Tagen gibt es kein Ergebnis.
* **Verfahren ohne Bekanntmachung (§ 7 Abs 1 lit c):** bis zur Zuschlagserteilung; wurde die Zuschlagsentscheidung veröffentlicht, bis
  zehn Tage danach (`ohneBekanntmachungEnde`). Für die Entscheidungen des § 7 Abs 2 in einem solchen Verfahren sagt der Wortlaut nicht,
  ob lit c oder Abs 2 gilt: Der Tag des Abs 2 ist sicher, danach ist es bis zur Zuschlagserteilung offen (`Ausgang.mindestensBis`).
* **Entscheidungsfrist (§ 21 Abs 2):** Das Modell stellt nur fest, ob die Entscheidung innerhalb liegt; die Fundstelle nennt keine
  Rechtsfolge. Ob der Auftrag im Unterschwellenbereich liegt, ist die Eingabe `unterschwelle`.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Lvwg, Suchworte ‚Vergabenachprüfungsgesetz Vorarlberg‘, zehn Treffer): Die Treffer betreffen die
Zuständigkeit und die Antragslegitimation (§§ 3, 5) oder das BVergG 2018; keiner betrifft § 7 Abs 1 oder Abs 2 oder § 21 Abs 2.
Analogie (nicht Rechtsprechung zu diesem Gesetz): VwGH Ro 2021/04/0035, ECLI:AT:VWGH:2023:RO2021040035.J04, sagt zum Salzburger Gesetz:
»Für die Anfechtung von Ausschreibungsunterlagen sollte in der Regel ein längerer Zeitraum eingeräumt werden«. Ob das auf § 7 Abs 2 Vorarlberg
übertragbar ist, entscheidet das Modell nicht.

## Befunde

* **Der Beginntag bleibt offen (`vbg_veroeffentlichung_zwei_lesarten`):** Bei Veröffentlichung am Montag, 2. März 2026, endet die Frist
  nach der einen Lesart am 11., nach der anderen am 12. März 2026.
* **Keine Schwelle bei der Ausschreibung (`vbg_ausschreibung_untergrenze`):** Schon bei zehn Tagen Angebotsfrist wird der Tag
  zurückgerechnet; die anderen vier Länder rechnen erst ab mehr als 17 oder 22 Tagen zurück.

## Nicht modelliert

* Feststellungsverfahren (§§ 8, 13 bis 16, 19) und einstweilige Verfügung (§ 20) stehen in `LandesVergabe.Verfuegung`, `LandesVergabe.Feststellung` und `LandesVergabe.Rechtsfolgen`.
* Die Antragslegitimation (§ 3), die Arten der Verfahren (§ 4) und der Inhalt der Anträge (§ 5).
* Mutwillensstrafen, Gebühren und Gebührenersatz (§§ 22 bis 24): `VbgVergNG.Gebuehren`.
* Die Widerrufsentscheidung und ihre Frist nach der Anlage (§ 25 Abs 6).
* Die Frist zur Vorlage von Wettbewerbsarbeiten und für Teilnahmeanträge als eigener Bezug: Sie ist als `angebotsfristEnde` einzugeben.
* Der Fristsetzungsantrag (§ 38 VwGG, siehe gemeinsamer Rahmen).
-/

-- Modultabelle: § 7 Abs 1 lit a, b und Abs 2, § 21 Abs 2 Vergabenachprüfungsgesetz: Fristen nach Mitteilungsart, Ausschreibung ohne Schwelle, Entscheidungsfrist | `vbg_veroeffentlichung_zwei_lesarten`, `vbg_ausschreibung_untergrenze`

namespace AustrianLawLean.VbgVergNG.Nachpruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Nachpruefung

/-- Die §§ 7 und 21 in der Fassung LGBl. Nr. 41/2018, laut RIS seit dem 21. August 2018. -/
def inkraft : Datum := ⟨2018, 8, 21⟩

/-- Wie die Entscheidung bekannt wird (§ 7 Abs 1 lit a und b). -/
inductive Mitteilungsart where
  /-- persönlich mitgeteilt, nicht elektronisch und nicht per Telefax (lit a) -/
  | persoenlich
  /-- elektronisch oder per Telefax mitgeteilt (lit a) -/
  | elektronischOderTelefax
  /-- durch Veröffentlichung bekanntgemacht (lit b) -/
  | veroeffentlichung
  deriving DecidableEq, Repr

/-- § 7 Abs 1 lit a und b: die Frist in Tagen. -/
def fristTage : Mitteilungsart → Nat
  | .persoenlich => 15
  | .elektronischOderTelefax => 10
  | .veroeffentlichung => 10

/-- § 7 Abs 1 lit a und b als Ende ohne Grenze Zuschlag: zwischen der Lesart, dass der Tag `tag` mitzählt, und der Lesart, dass er
nicht mitzählt. -/
def spanne (tag : Datum) (art : Mitteilungsart) : Fristende.Ende :=
  Fristende.Ende.aus (fristende tag (fristTage art - 1)).frueh (fristende tag (fristTage art)).spaet

/-- § 7 Abs 1 lit a und b: das Ende der Frist ab dem Tag `tag` (Übermittlung, Bereitstellung oder Veröffentlichung), begrenzt durch
Zuschlag oder Widerruf (§ 12 Abs 1; `mitZuschlagsgrenze`). -/
def ende (eingeleitet tag : Datum) (art : Mitteilungsart) (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) :
    Option Ausgang :=
  covidFreiAntrag tag (fristTage art) <|
    if tag.jahr < inkraft.jahr then none else
    abInkraft inkraft eingeleitet (mitZuschlagsgrenze zuschlagOderWiderruf antragstag (.bis (spanne tag art)))

/-- § 7 Abs 1 lit c, Verfahren ohne Bekanntmachung: bis zur Zuschlagserteilung; wurde die Zuschlagsentscheidung am Tag
`veroeffentlicht` veröffentlicht, bis zehn Tage danach. -/
def ohneBekanntmachungEnde (eingeleitet : Datum) (veroeffentlicht : Option Datum) (zuschlagOderWiderruf : Option Datum)
    (antragstag : Datum) : Option Ausgang :=
  match veroeffentlicht with
  | none => abInkraft inkraft eingeleitet (mitZuschlagsgrenze zuschlagOderWiderruf antragstag .bisZurZuschlagserteilung)
  | some d =>
    covidFreiAntrag d 10 <|
      if d.jahr < inkraft.jahr then none else
      abInkraft inkraft eingeleitet (mitZuschlagsgrenze zuschlagOderWiderruf antragstag (.bis (fristende d 10)))

/-- § 7 Abs 2 und § 33 AVG: die Anfechtung der Ausschreibung und der anderen Entscheidungen während der Angebotsfrist als
Kalenderdatum. Sicher ist der Werktag an oder vor dem siebten Tag vor `angebotsfristEnde`, offen bis zum Werktag an oder nach ihm. Die
Frist des Abs 1 ab der `bekanntmachung` (Mitteilungsart `art`) kann das offene Ende weiter hinausschieben (Lesart, siehe Kopf); in einem
Verfahren `ohneBekanntmachung` (lit c) ist darüber hinaus bis zur Zuschlagserteilung offen. Kein Ergebnis bei weniger als sieben Tagen
zwischen beiden Tagen. -/
def ausschreibungEnde (eingeleitet bekanntmachung angebotsfristEnde : Datum) (art : Mitteilungsart) (ohneBekanntmachung : Bool)
    (zuschlagOderWiderruf : Option Datum) (antragstag : Datum) : Option Ausgang :=
  covidFreiAntrag bekanntmachung (max (fristTage art) (angebotsfristEnde.toTag - bekanntmachung.toTag - 7)) <|
    if bekanntmachung.jahr < inkraft.jahr || angebotsfristEnde.toTag - bekanntmachung.toTag < 7 then none else
    let siebter := Fristende.Ende.aus
      (Fristende.vorangehenderTagAvg (Fristende.argKalender .offen) (angebotsfristEnde.toTag - 7))
      (Fristende.fristendeAvg33 (Datum.ofTag (angebotsfristEnde.toTag - 7))).toTag
    let ergebnis : Ausgang :=
      if ohneBekanntmachung then .mindestensBis siebter
      else .bis (Fristende.Ende.aus siebter.frueh (max siebter.spaet (spanne bekanntmachung art).spaet))
    abInkraft inkraft eingeleitet (mitZuschlagsgrenze zuschlagOderWiderruf antragstag ergebnis)

/-- § 21 Abs 2: Liegt die Entscheidung innerhalb von zwei Monaten, im Unterschwellenbereich innerhalb eines Monats? -/
def entscheidungInnerhalb (eingeleitet einlangen entscheidung : Datum) (unterschwelle : Bool) : Option Wertung.Wertung :=
  covidFrei einlangen (if unterschwelle then 31 else 62) <|
    abInkraft inkraft eingeleitet
      (innerhalbMonate einlangen entscheidung (if unterschwelle then 1 else 2))

/-- Übergang (§ 25 Abs 11): Am 21. August 2018 eingeleitet gilt die Fassung, am Tag davor gibt das Modell kein Ergebnis. -/
theorem vbg_vergabe_geltungsbeginn_grenze :
    ohneBekanntmachungEnde ⟨2018, 8, 20⟩ none none ⟨2018, 9, 3⟩ = none ∧
    ohneBekanntmachungEnde ⟨2018, 8, 21⟩ none none ⟨2018, 9, 3⟩ = some .bisZurZuschlagserteilung := by
  decide +kernel

/-- § 7 Abs 1 lit b: Veröffentlichung am Montag, 2. März 2026; das Ende liegt am 11. oder am 12. März 2026. -/
theorem vbg_veroeffentlichung_zwei_lesarten :
    ende ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .veroeffentlichung none ⟨2026, 3, 9⟩ =
      some (.bis (.offen (⟨2026, 3, 11⟩ : Datum).toTag (⟨2026, 3, 12⟩ : Datum).toTag)) := by
  decide +kernel

/-- § 7 Abs 2: Bekanntmachung am Montag, 2. März 2026, Angebotsfrist bis Donnerstag, 12. März. Sicher bis zum siebten Tag davor
(Donnerstag, 5. März); wegen der zehn Tage des Abs 1 offen bis 12. März. Ohne Bekanntmachung: mindestens bis 5. März. -/
theorem vbg_ausschreibung_untergrenze :
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 12⟩ .veroeffentlichung false none ⟨2026, 3, 9⟩ =
      some (.bis (.offen (⟨2026, 3, 5⟩ : Datum).toTag (⟨2026, 3, 12⟩ : Datum).toTag)) ∧
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 12⟩ .veroeffentlichung true none ⟨2026, 3, 9⟩ =
      some (.mindestensBis (.am (⟨2026, 3, 5⟩ : Datum).toTag)) := by
  decide +kernel

/-- § 7 Abs 2 an freien Tagen: Angebotsfrist bis Sonntag, 29. März: Der siebte Tag davor ist Sonntag, 22. März; sicher ist Freitag,
20. März, offen bis Montag, 23. März. Bei sechs Tagen zwischen beiden Tagen gibt es kein Ergebnis. -/
example :
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 29⟩ .veroeffentlichung false none ⟨2026, 3, 9⟩ =
      some (.bis (.offen (⟨2026, 3, 20⟩ : Datum).toTag (⟨2026, 3, 23⟩ : Datum).toTag)) ∧
    ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 8⟩ .veroeffentlichung false none ⟨2026, 3, 3⟩ = none := by
  decide +kernel

/-- § 7 Abs 1 lit a: persönlich mitgeteilt am 2. März 2026; das Ende liegt am 16. oder 17. März 2026. -/
example : ende ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .persoenlich none ⟨2026, 3, 9⟩ =
    some (.bis (.offen (⟨2026, 3, 16⟩ : Datum).toTag (⟨2026, 3, 17⟩ : Datum).toTag)) := by
  decide +kernel

/-- § 7 Abs 1 lit c: Ohne Veröffentlichung bis zur Zuschlagserteilung, mit Veröffentlichung am 2. März bis 12. März; nach dem
Zuschlag nicht mehr. -/
example :
    ohneBekanntmachungEnde ⟨2026, 1, 5⟩ none none ⟨2026, 3, 9⟩ = some .bisZurZuschlagserteilung ∧
    ohneBekanntmachungEnde ⟨2026, 1, 5⟩ (some ⟨2026, 3, 2⟩) none ⟨2026, 3, 9⟩ =
      some (.bis (.am (⟨2026, 3, 12⟩ : Datum).toTag)) ∧
    ohneBekanntmachungEnde ⟨2026, 1, 5⟩ none (some ⟨2026, 3, 8⟩) ⟨2026, 3, 9⟩ = some .nichtMehrZulaessig := by
  decide +kernel

/-- § 21 Abs 2: Einlangen am 2. März 2026. Der Monat endet am Donnerstag, 2. April, einem Werktag; am 3. April ist die Frist vorbei.
Die zwei Monate enden rechnerisch am Samstag, 2. Mai; ob sie bis Montag, 4. Mai, reichen, ist offen. -/
example : entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ true = some .ja ∧
    entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ true = some .nein ∧
    entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 5, 2⟩ false = some .ja ∧
    entscheidungInnerhalb ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ false = some .offen := by
  decide +kernel

/-- § 7 Abs 1 lit a: elektronisch oder per Telefax zehn Tage (11. oder 12. März). -/
example : ende ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ .elektronischOderTelefax none ⟨2026, 3, 9⟩ =
    some (.bis (.offen (⟨2026, 3, 11⟩ : Datum).toTag (⟨2026, 3, 12⟩ : Datum).toTag)) := by
  decide +kernel

/-- Fristbeginn, Veröffentlichung und Bekanntmachung im Jahr 2018 nach dem Inkrafttreten haben ein Ergebnis; bei genau sieben Tagen
zwischen Bekanntmachung und Ende der Angebotsfrist gibt es eines. -/
example :
    (ende ⟨2018, 8, 21⟩ ⟨2018, 9, 3⟩ .veroeffentlichung none ⟨2018, 9, 4⟩).isSome = true ∧
    (ohneBekanntmachungEnde ⟨2018, 8, 21⟩ (some ⟨2018, 9, 3⟩) none ⟨2018, 9, 4⟩).isSome = true ∧
    (ausschreibungEnde ⟨2018, 8, 21⟩ ⟨2018, 9, 3⟩ ⟨2018, 9, 28⟩ .veroeffentlichung false none ⟨2018, 9, 4⟩).isSome = true ∧
    (ausschreibungEnde ⟨2026, 1, 5⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ .veroeffentlichung false none ⟨2026, 3, 3⟩).isSome = true := by
  decide +kernel

/-- COVID-19: Grenzen der Fenster, je ein Tag davor mit Ergebnis und am ersten Tag des Fensters ohne. -/
example :
    (ohneBekanntmachungEnde ⟨2019, 1, 7⟩ (some ⟨2020, 3, 6⟩) none ⟨2020, 2, 3⟩).isSome = true ∧
    ohneBekanntmachungEnde ⟨2019, 1, 7⟩ (some ⟨2020, 3, 7⟩) none ⟨2020, 2, 3⟩ = none ∧
    (entscheidungInnerhalb ⟨2019, 1, 7⟩ ⟨2020, 2, 14⟩ ⟨2020, 6, 30⟩ true).isSome = true ∧
    entscheidungInnerhalb ⟨2019, 1, 7⟩ ⟨2020, 2, 15⟩ ⟨2020, 6, 30⟩ true = none ∧
    (entscheidungInnerhalb ⟨2019, 1, 7⟩ ⟨2020, 1, 14⟩ ⟨2020, 6, 30⟩ false).isSome = true ∧
    entscheidungInnerhalb ⟨2019, 1, 7⟩ ⟨2020, 1, 15⟩ ⟨2020, 6, 30⟩ false = none ∧
    (ausschreibungEnde ⟨2019, 1, 7⟩ ⟨2020, 3, 6⟩ ⟨2020, 3, 16⟩ .veroeffentlichung false none ⟨2020, 1, 20⟩).isSome = true ∧
    ausschreibungEnde ⟨2019, 1, 7⟩ ⟨2020, 3, 7⟩ ⟨2020, 3, 17⟩ .veroeffentlichung false none ⟨2020, 1, 20⟩ = none ∧
    (ausschreibungEnde ⟨2019, 1, 7⟩ ⟨2020, 2, 12⟩ ⟨2020, 3, 23⟩ .veroeffentlichung false none ⟨2020, 1, 20⟩).isSome = true ∧
    ausschreibungEnde ⟨2019, 1, 7⟩ ⟨2020, 2, 13⟩ ⟨2020, 3, 24⟩ .veroeffentlichung false none ⟨2020, 1, 20⟩ = none := by
  decide +kernel

end AustrianLawLean.VbgVergNG.Nachpruefung
