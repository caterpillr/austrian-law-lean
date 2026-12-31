import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bgld. IPPC-Anlagengesetz: Strafbestimmung (§ 29)

Burgenländisches IPPC-Anlagen-, SEVESO III-Betriebe- und Umweltinformationsgesetz (Bgld. IAG), Gesetzesnummer 20000607,
RIS, Landesrecht Burgenland, Fassung vom 29. Dezember 2026. Quelle: RIS, CC BY 4.0.

Zitate (wörtlich aus der geltenden Fassung, § 29 `LBG40023575`, seit 27. April 2021):
* § 29 Abs 1: „Eine Verwaltungsübertretung, die mit einer Geldstrafe bis zu 3 500 Euro zu bestrafen ist, begeht, sofern die Tat
  nicht den Tatbestand einer in die Zuständigkeit der ordentlichen Gerichte fallenden strafbaren Handlung bildet, wer“, danach die
  Z 1 bis 15 (Anlage ohne Bewilligung, Abweichung von Bewilligungen, Verstöße gegen Pflichten des Schutzes vor schweren Unfällen
  und der Berichtspflichten, Z 15 zu § 30 Abs 1).
* § 29 Abs 2: „Für den Fall der Uneinbringlichkeit einer verhängten Geldstrafe ist eine Ersatzfreiheitsstrafe von bis zu vier
  Wochen zu verhängen.“
* Die Versionsliste des RIS nennt für die ältesten Fassungen den 1. März 2007; § 33 (Inkrafttreten) ist nicht
  gelesen und nicht modelliert.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Modell hat den Text der Fassung, die seit 27. April 2021 gilt (§ 29 `LBG40023575`). Die Vorfassungen (2007, 2014, 2016, 2020)
sind nicht gelesen. Für Taten vor dem 27. April 2021 antwortet `strafe` mit `vorFassung`, nicht mit einer Strafe nach dieser
Fassung. Annahme: Für Taten vor dem Entfall gilt das Recht der Tatzeit; ein Günstigkeitsvergleich nach § 1 Abs 2 VStG ist nicht modelliert;
bei Z 5a lässt er das Ergebnis offen (siehe Befunde). Die Tatzeit ist eine Eingabe (Tag der Tat). Ob eine fortdauernde Tat (etwa das Betreiben ohne Bewilligung) nach dem Stichtag
noch unter den Text fällt, sagt das Gesetz nicht; das Modell nimmt keine Dauerlesart an und fragt nach dem Tag der Tat.

## Rechtsprechung

Keine Entscheidung zu § 29 Bgld. IAG gefunden (Suche nach dem Titel in Vwgh, Lvwg und Vfgh ohne Treffer).

## Befunde

* Der Strafrahmen ist für alle Ziffern (1 bis 15 samt 5a und 9a) gleich (3 500 Euro). Der Gerichtsvorbehalt des Satzes 1 gilt für alle Ziffern: Steht
  fest, dass die Tat eine gerichtlich strafbare Handlung ist, ist sie keine Verwaltungsübertretung nach diesem Gesetz (`gerichtlichStrafbar`).
* Ein Ergebnis „Geldstrafe bis zu 3 500 Euro“ setzt voraus, dass der Tatbestand einer der Ziffern feststeht und der Gerichtsvorbehalt
  ausscheidet (`bgld_geldstrafe_nur_wenn`).
* Verweis ins Leere (mutmaßlicher Fehler): Z 5a nennt „§ 12a“. Nach § 33 Abs 10 (LGBl. Nr. 105/2025) entfällt § 12a mit dem der
  Kundmachung folgenden Tag; das Datum 30. Dezember 2025 folgt aus der RIS-Angabe zu § 33, die Kundmachung ist nicht gelesen. Für Z 5a
  antwortet `strafeZ5a` bei einem Tatbestand, der nicht ausscheidet, mit `offen`, auch für Taten vor dem Entfall: Entschieden wird dann
  nach dem Entfall, und ob das Unwerturteil aufrecht bleibt (§ 1 Abs 2 VStG), ist eine Wertung.

## Nicht modelliert

* Die Tatbestände der Z 1 bis 15 (samt 5a und 9a) im Einzelnen: die Frage, welche Ziffer erfüllt ist, ist eine Eingabe (`tatbestand`).
* Die Ersatzfreiheitsstrafe nach Abs 2 (bis zu vier Wochen) ist im Ergebnis nicht ausgewiesen.
* Der Versuch (hier nicht geregelt), die Verfolgungsverjährung nach § 31 VStG und § 22 VStG (Zuständigkeit im Übrigen).
* Die Ziffern 3, 4 und 9a hängen an Entscheidungen und Inspektionen, die nicht modelliert sind; Z 15 an der Übergangsbestimmung § 30 Abs 1.
* § 30 und § 31 (Übergangsbestimmungen für bestehende Anlagen und Betriebe): Fristen 2007 und 2013, nicht modelliert.
* § 33 Abs 3, 4 und 5 setzen Fassungen des § 29 Abs 1 in Kraft, Abs 7 die Z 5a (LGBl. Nr. 28/2020), Abs 8 die Z 11 bis 14
  (LGBl. Nr. 26/2021, Tag nach der Kundmachung).
* Tilgung von Vorstrafen (VStG) und Günstigkeitsvergleich (§ 1 Abs 2 VStG): nicht geprüft, nicht im RIS gelesen.
* Die Vorfassungen der Strafnorm (vor dem 27. April 2021).
* Die Fassungsgrenze 27. April 2021 stammt aus der RIS-Versionsliste; die Kundmachung ist nicht gelesen.

Keine Rechtsauskunft. Siehe README.

Stellen ohne Modell:

@nicht-modelliert 20000607/p29/abs2: Ersatzfreiheitsstrafe bis zu vier Wochen: im Ergebnis nicht ausgewiesen.
@nicht-modelliert 20000607/p33/abs1, 20000607/p33/abs2, 20000607/p33/abs3, 20000607/p33/abs4, 20000607/p33/abs5, 20000607/p33/abs6, 20000607/p33/abs7, 20000607/p33/abs9: Inkrafttreten und Außerkrafttreten früherer Fassungen und Gesetze; die Vorfassungen der Strafnorm sind nicht modelliert.
@nicht-modelliert 20000607/p33/abs10: Der Entfall des § 12a mit dem der Kundmachung folgenden Tag ist in `strafeZ5a` nur als offenes Ergebnis berücksichtigt; der Kundmachungstag ist nicht gelesen.

-/
-- Modultabelle: § 29 Bgld. IPPC-Anlagengesetz (Strafrahmen 3 500 Euro, Gerichtsvorbehalt, Geltung ab 27. April 2021) | `BgldIPPC.Strafen.bgld_geldstrafe_nur_wenn`

namespace AustrianLawLean.BgldIPPC.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Tag, ab dem die Fassung mit § 29 gilt (RIS: `LBG40023575`, seit 27. April 2021).

    @key 20000607/p33/abs8 -/
def fassungSeit : Datum := ⟨2021, 4, 27⟩

/-- Höchstbetrag der Geldstrafe nach § 29 Abs 1 in Euro. -/
def hoechstbetrag : Nat := 3500

/-- Ergebnis für eine Tat nach § 29 Bgld. IAG. -/
inductive Ergebnis where
  /-- Verwaltungsübertretung nach § 29 Abs 1, Geldstrafe bis zu dem Betrag. -/
  | geldstrafeBis (euro : Nat)
  /-- Die Tat erfüllt den Tatbestand einer gerichtlich strafbaren Handlung: keine Verwaltungsübertretung nach diesem Gesetz. -/
  | gerichtlichStrafbar
  /-- Die Tat erfüllt keine der Ziffern (1 bis 15 samt 5a und 9a; feststehend). -/
  | keinTatbestand
  /-- Die Tat liegt vor dem 27. April 2021: die Vorfassung ist nicht gelesen. -/
  | vorFassung
  /-- Eine Eingabe ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Strafe für eine Tat nach § 29 Abs 1 Bgld. IAG. Feststehender Tatbestandsausschluss schlägt offene Eingaben,
der Gerichtsvorbehalt steht vor dem Strafrahmen. Für Z 5a gilt `strafeZ5a`. Lesart: `stichtag` ist der Tag der Tat (nicht der Beendigung).

    @key 20000607/p29/abs1/z1, 20000607/p29/abs1/z2, 20000607/p29/abs1/z3, 20000607/p29/abs1/z4, 20000607/p29/abs1/z5, 20000607/p29/abs1/z6, 20000607/p29/abs1/z7, 20000607/p29/abs1/z8, 20000607/p29/abs1/z9, 20000607/p29/abs1/z9a, 20000607/p29/abs1/z10, 20000607/p29/abs1/z11, 20000607/p29/abs1/z12, 20000607/p29/abs1/z13, 20000607/p29/abs1/z14, 20000607/p29/abs1/z15, 20000607/p29/abs1/satz1 -/
def strafe (stichtag : Datum) (tatbestand gerichtlich : Wertung) : Ergebnis :=
  if Datum.lt stichtag fassungSeit then .vorFassung
  else match tatbestand, gerichtlich with
    | .nein, _ => .keinTatbestand
    | _, .ja => .gerichtlichStrafbar
    | .ja, .nein => .geldstrafeBis hoechstbetrag
    | _, _ => .offen

/-- Strafe für Z 5a, die auf § 12a verweist. § 12a entfällt nach § 33 Abs 10 mit dem der Kundmachung folgenden Tag (30. Dezember
2025 nach der RIS-Angabe). Wird danach über eine frühere Tat entschieden, verlangt § 1 Abs 2 VStG den Günstigkeitsvergleich; ob das
Unwerturteil aufrecht bleibt, ist offen. Feststehender Tatbestandsausschluss und gerichtliche Strafbarkeit gelten wie bei `strafe`.

    @key 20000607/p29/abs1/z5a -/
def strafeZ5a (stichtag : Datum) (tatbestand gerichtlich : Wertung) : Ergebnis :=
  if Datum.lt stichtag fassungSeit then .vorFassung
  else match tatbestand, gerichtlich with
    | .nein, _ => .keinTatbestand
    | _, .ja => .gerichtlichStrafbar
    | _, _ => .offen

/-- Steht der Tatbestand der Z 5a fest und ist die Tat nicht gerichtlich strafbar, bleibt das Ergebnis für jede Tat in der Fassung offen. -/
theorem bgld_z5a_offen (t : Datum) (h : Datum.lt t fassungSeit = false) : strafeZ5a t .ja .nein = .offen := by
  unfold strafeZ5a
  simp [h]

theorem bgld_geldstrafe_nur_wenn (t : Datum) (tb g : Wertung) (e : Nat)
    (h : strafe t tb g = .geldstrafeBis e) : tb = .ja ∧ g = .nein ∧ e = hoechstbetrag := by
  unfold strafe at h
  split at h
  · simp at h
  · split at h <;> simp_all

theorem bgld_vor_fassung_keine_strafe (t : Datum) (h : Datum.lt t fassungSeit = true) (tb g : Wertung) :
    strafe t tb g = .vorFassung := by
  unfold strafe
  simp [h]

theorem bgld_gerichtlich_ja_keine_geldstrafe (t : Datum) (tb : Wertung) (e : Nat) :
    strafe t tb .ja ≠ .geldstrafeBis e := by
  unfold strafe
  split
  · simp
  · cases tb <;> simp

example : strafe ⟨2021, 4, 26⟩ .ja .nein = .vorFassung := by decide
example : strafe ⟨2021, 4, 27⟩ .ja .nein = .geldstrafeBis 3500 := by decide
example : strafe ⟨2026, 6, 1⟩ .ja .ja = .gerichtlichStrafbar := by decide
example : strafe ⟨2026, 6, 1⟩ .nein .offen = .keinTatbestand := by decide
example : strafe ⟨2026, 6, 1⟩ .offen .nein = .offen := by decide
example : strafe ⟨2026, 6, 1⟩ .ja .offen = .offen := by decide

example : strafeZ5a ⟨2026, 6, 1⟩ .ja .nein = .offen := by decide
example : strafeZ5a ⟨2026, 6, 1⟩ .nein .offen = .keinTatbestand := by decide
example : strafeZ5a ⟨2026, 6, 1⟩ .offen .ja = .gerichtlichStrafbar := by decide
example : strafeZ5a ⟨2025, 12, 29⟩ .ja .nein = .offen := by decide

end AustrianLawLean.BgldIPPC.Strafen
