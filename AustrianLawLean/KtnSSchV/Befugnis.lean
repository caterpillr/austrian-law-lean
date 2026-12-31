import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Schischulenverordnung (K-SSchV): Befugnis zum Unterricht nach Gelände und Stufe (§ 22)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Verordnung K-SSchV, Gesetzesnummer 20000696, Gesamtfassung am 31. Dezember 2026.
Fassung: § 22 (`LKT40018496`), Gesetzesnummer 20000696.

## Geltungsbeginn

Modelliert ist die Fassung des § 22, die das RIS seit 7. Dezember 2023 ausweist (Dokumentnummer `LKT40018496`). Vor diesem
Tag ist die Befugnis nicht gerechnet: `fassungGiltAm` gibt dafür `offen` aus. Die Verordnung ersetzt die frühere LGBl Nr 147/1992
(§ 25 Abs 2); für diese Zeit gilt das Modell nicht.

## Rechtsprechung

Abfrage im RIS am 31. Dezember 2026 (Vwgh, LVwG, VfGH, OGH; Stichworte Schilehrer, Schischulenverordnung, Wintersportarten, Landessportgesetz, Helmpflicht, Sportförderung): keine Entscheidung zu dieser Vorschrift gefunden. Zitiert wird nur VwGH 84/03/0354 (Lebensjahr, Strafmündigkeit), ein Entscheidungstext, der die Regel des Geburtstags stützt.

## Befunde

* Schiunterricht nach der Verordnung darf nur unselbständig im Rahmen einer Schischule erteilt werden (§ 22 Abs 1). Ohne dieses
  Merkmal ist die Befugnis `nein`, auch wenn das Gelände passt.
* Der Anwärter und der Landesschilehrer erster Teil dürfen nur auf geöffneten Pisten unterrichten (§ 22 Abs 2). Die Befugnis
  endet also dort, wo Schirouten und Varianten beginnen.
* Der freie Schiraum, alpine Abfahrten und Touren sind nur dem Schiführer und dem Snowboardführer vorbehalten (§ 22 Abs 4).

## Annahmen

* Die Stufen des § 22 sind die Schilauf-Stufen. § 22 Abs 3 nennt Landesschilehrer und Landessnowboardlehrer gemeinsam; die Stufe
  `landesschilehrer` gilt für beide (Annahme). Die Stufe des Snowboardlehrer-Anwärters (Abs 2) ist nicht geführt.
* „Varianten im Nahbereich von Aufstiegshilfen“ und „Schirouten“ sind je eine Gelände-Art. Der Text nennt sie in Abs 3 mit
  „auf Pisten“ in einer Reihe; die Einteilung ist die des Modells.

## Nicht modelliert

* § 22 Abs 1 als Ganzes (Verbot selbständigen Unterrichts): nur als Eingabe `unselbstaendig`.
* Gelände: „Pisten“ (Abs 3) und „geöffnete Pisten“ (Abs 2) sind getrennte Arten; ob eine Piste geöffnet ist, ist Tatsache.
* § 23 (Persönliche Voraussetzungen des Schischulbetreibers) und § 24 (Sachliche Voraussetzungen): Eignung der Räume,
  Abstand zum Schigebiet. Keine Rechnung, Wertung des Schischulbüros.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 22 K-SSchV | `darf`, `unterrichtErlaubt`, `anwaerter_nur_geoeffnete_piste`, `freier_schiraum_nur_fuehrer`, `selbstaendig_nein`

namespace AustrianLawLean.KtnSSchV.Befugnis

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Gelände, auf dem Unterricht erteilt werden kann (§ 22 Abs 2 bis 4). -/
inductive Gelaende where
  | geoeffnetePiste
  | piste
  | variante
  | schiroute
  | freierSchiraum
  deriving DecidableEq, Repr

/-- Stufe der Lehrkraft: Anwärter, Landesschilehrer erster Teil, Landesschilehrer (Abs 3) und Schiführer (Abs 4). -/
inductive Stufe where
  | anwaerter
  | landesErsterTeil
  | landesschilehrer
  | fuehrer
  deriving DecidableEq, Repr

/-- Darf eine Lehrkraft dieser Stufe auf diesem Gelände unterrichten? Anwärter und Landesschilehrer erster Teil nur auf
    geöffneten Pisten (Abs 2); Landesschilehrer auf Pisten, Varianten im Nahbereich von Aufstiegshilfen und Schirouten
    (Abs 3); der Schiführer zusätzlich im freien Schiraum (Abs 4). -/
def darf : Stufe → Gelaende → Bool
  | .anwaerter, g => g == Gelaende.geoeffnetePiste
  | .landesErsterTeil, g => g == Gelaende.geoeffnetePiste
  | .landesschilehrer, g => g != Gelaende.freierSchiraum
  | .fuehrer, _ => true

/-- Befugnis mit Voraussetzung der unselbständigen Tätigkeit in einer Schischule (§ 22 Abs 1). `nein` bleibt `nein`. -/
def unterrichtErlaubt (s : Stufe) (g : Gelaende) (unselbstaendig : Wertung) : Wertung :=
  und unselbstaendig (if darf s g = true then ja else nein)

/-- Die modellierte Fassung des § 22 gilt am Stichtag (seit 7. Dezember 2023, RIS; davor `offen`, nicht gerechnet). -/
def fassungGiltAm (stichtag : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  if AustrianLawLean.Grundlagen.Datum.le ⟨2023, 12, 7⟩ stichtag then ja else offen

/-- Befugnis am Stichtag: vor dem Geltungsbeginn der Fassung `offen` (nicht gerechnet), sonst entscheidet die Regel. -/
def unterrichtErlaubtAm (stichtag : AustrianLawLean.Grundlagen.Datum) (s : Stufe) (g : Gelaende)
    (unselbstaendig : Wertung) : Wertung :=
  if fassungGiltAm stichtag = ja then unterrichtErlaubt s g unselbstaendig else offen

/-- Vor dem 7. Dezember 2023 ist die Befugnis nicht gerechnet: `offen`, auch wenn die Regel `ja` ergäbe. -/
example : unterrichtErlaubtAm ⟨2023, 12, 6⟩ Stufe.anwaerter Gelaende.geoeffnetePiste ja = offen := by decide

/-- Grenztag Fassung: am 7. Dezember 2023 gilt die Fassung des § 22 (`ja`). -/
example : unterrichtErlaubtAm ⟨2023, 12, 7⟩ Stufe.anwaerter Gelaende.geoeffnetePiste ja = ja := by decide

/-- Der Anwärter unterrichtet nur auf geöffneten Pisten (§ 22 Abs 2). -/
theorem anwaerter_nur_geoeffnete_piste (g : Gelaende) (h : darf Stufe.anwaerter g = true) :
    g = Gelaende.geoeffnetePiste := by
  cases g <;> simp_all [darf]

/-- Der freie Schiraum ist nur dem Schiführer vorbehalten (§ 22 Abs 4). -/
theorem freier_schiraum_nur_fuehrer (s : Stufe) (h : darf s Gelaende.freierSchiraum = true) :
    s = Stufe.fuehrer := by
  cases s <;> simp_all [darf]

/-- Ohne unselbständige Tätigkeit in einer Schischule gibt es keine Befugnis, egal welches Gelände (§ 22 Abs 1). -/
theorem selbstaendig_nein (s : Stufe) (g : Gelaende) : unterrichtErlaubt s g nein = nein := by
  unfold unterrichtErlaubt
  cases darf s g <;> rfl

/-- Beispiel: der Anwärter darf auf einer geöffneten Piste unterrichten, auf einer Schiroute nicht. -/
example : darf Stufe.anwaerter Gelaende.geoeffnetePiste = true ∧ darf Stufe.anwaerter Gelaende.schiroute = false := by
  decide

/-- Beispiel: der Schiführer darf im freien Schiraum unterrichten, der Landesschilehrer nicht. -/
example : darf Stufe.fuehrer Gelaende.freierSchiraum = true ∧ darf Stufe.landesschilehrer Gelaende.freierSchiraum = false := by
  decide

/-- Beispiel (Ja): unselbständig und auf geöffneter Piste erlaubt. -/
example : unterrichtErlaubt Stufe.anwaerter Gelaende.geoeffnetePiste ja = ja := by decide

/-- Beispiel (Offen): die Schule ist offen, das Gelände nicht erlaubt: `nein` (feststehend schlägt offen). -/
example : unterrichtErlaubt Stufe.anwaerter Gelaende.schiroute offen = nein := by decide

end AustrianLawLean.KtnSSchV.Befugnis
