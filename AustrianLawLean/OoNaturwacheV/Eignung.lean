import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oberösterreich: Naturwacheorgane (Verordnung, Gesetzesnummer 20000207), Voraussetzungen der Bestellung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer 20000207, Stand 2. Januar 2027 (abgerufen am 1. Januar 2027).
Dokumentnummern: § 1 (`LOO40004168`), § 2 (`LOO40004169`), § 3 (`LOO40004170`), § 4 (`LOO40004171`). Die Anlagen 1 und 2
(Muster) sind nicht modelliert. Die Verordnung tritt „mit Ablauf des Tages ihrer Kundmachung im Landesgesetzblatt für Oberösterreich“
in Kraft (§ 4 Abs 1). Der Kundmachungstag steht nicht im Volltext; das RIS führt den Geltungsbeginn 29. November 2002.
Die frühere Verordnung LGBl. Nr. 95/1983 tritt damit außer Kraft (§ 4 Abs 2); sie ist nicht gelesen.

Die Verordnung beruht auf § 54 Abs 6 des Oö. Natur- und Landschaftsschutzgesetzes 2001 (LGBl. Nr. 129, i.d.F. LGBl. Nr. 160/2001 und
LGBl. Nr. 84/2002). Wer bestellt werden darf, regelt auch dieses Gesetz (§ 54 Abs 3 und 4, `LOO40002292`, gelesen am 2. Januar 2027);
davon rechnet das Modul den Ausschluss nach Abs 4 mit.

* **§ 54 Abs 4 Oö. NSchG 2001:** „Von der Bestellung als Naturwacheorgan ist ausgeschlossen, wer wegen eines Verbrechens oder wegen eines aus Gewinnsucht begangenen oder gegen die öffentliche Sittlichkeit verstoßenden Vergehens rechtskräftig verurteilt wurde.“

Zitate (wörtlich):
* **§ 1 Abs 1:** „Als Naturwacheorgane dürfen nur Personen bestellt werden, die 1. die österreichische Staatsbürgerschaft besitzen,
  2. das 21. Lebensjahr vollendet haben, 3. die erforderliche körperliche und geistige Eignung für die mit der Ausübung des Dienstes
  verbundenen Aufgaben besitzen und die über die hiefür erforderlichen fachlichen und rechtlichen Kenntnisse verfügen und 4. die für
  die Ausübung erforderliche Verlässlichkeit besitzen.“
* **§ 1 Abs 2:** „Die erforderlichen fachlichen und rechtlichen Kenntnisse gemäß Abs. 1 Z. 3 sind von der zuständigen Behörde durch eine
  schriftliche und eine mündliche Prüfung festzustellen.“

## Geltungsbeginn

Inkrafttreten mit Ablauf des Tages der Kundmachung im Landesgesetzblatt (§ 4 Abs 1); das RIS führt den 29. November 2002. Die frühere
Verordnung LGBl. Nr. 95/1983 gilt vor diesem Tag, sie ist nicht gelesen. Vor dem 29. November 2002 gibt das Modell kein Ergebnis (`none`).
Übergangsregeln gibt es im Text nicht; § 4 Abs 2 hebt nur die Vorgängerverordnung auf.

## Annahmen

* Die Voraussetzungen des Abs 1 gelten kumulativ („und“ in Z 3, Aufzählung in Z 1 bis 4).
* Die Prüfung nach Abs 2 besteht aus zwei Teilen (schriftlich und mündlich); beide müssen festgestellt sein (Lesart: „eine schriftliche
  und eine mündliche Prüfung“ ist die Form des Nachweises, nicht eine Wahl).
* Das Alter: „das 21. Lebensjahr vollendet haben“ ist am Tag, an dem die Person 21 wird, erfüllt
  (`Datum.plusJahre`; Lesart: am 29. Februar endet der Geburtstag am 28. Februar). Das entspricht der Zählweise für Vollendung in `Grundlagen/Vollendung`.
* Die Eingabe `ausgeschlossen` ist der Stand nach § 54 Abs 4 NSchG am Tag; ob eine Verurteilung getilgt ist, prüft das Modell nicht.
* Staatsbürgerschaft, Alter und der Ausschluss sind Tatsachen: Sie sind Eingaben ohne Voreinstellung. Eignung, Verlässlichkeit und die beiden Prüfungsteile
  sind Wertungen (`ja`, `nein`, `offen`).

## Befunde

* **Ein Fehlen einer Tatsache entscheidet vor einem offenen Urteil (`oonaturwachev_ohne_staatsbuergerschaft_nein`, `fakt_schlaegt_offen`).** Wer nicht
  Österreicher ist oder 21 noch nicht vollendet hat, kann nicht bestellt werden, auch wenn Eignung und Prüfung noch offen sind.
* **Das 21. Lebensjahr ist am Geburtstag erreicht, nicht schon am Vortag (`oonaturwachev_alter_21_grenze`).**

## Nicht modelliert

* § 1 Abs 2 letzter Satz mit den Prüfungsgebieten („insbesondere“: Oö. Natur- und Landschaftsschutzgesetz und Verordnungen; biologische
  Grundkenntnisse): Der Text nennt Prüfungsgebiete, keine Rechtsfolge. Die Prüfung selbst ist als Wertung eingegeben.
* § 2 (Dienstausweis nach Anlage 1, 105 × 75 mm, einmal gefaltet) und § 3 (Naturwacheabzeichen nach Anlage 2): Muster und Vordruck
  (Abmessungen, Inhalt). Die Pflichten, den Ausweis mitzuführen und vorzuweisen und das Abzeichen sichtbar zu tragen (auch § 54 Abs 2
  NSchG), werden nicht gerechnet; die Bestellbarkeit hängt nicht an ihnen.
* § 4 Abs 2 (Außerkrafttreten der Verordnung LGBl. Nr. 95/1983): Übergangsfrage, nicht gelesen. Für Zeitpunkte vor dem 29. November 2002
  gibt das Modell kein Ergebnis (`none`).
* Die Voraussetzung „Verlässlichkeit“ (Z 4) ist nicht näher umschrieben; sie bleibt eine Wertung des Einzelfalls.

## Fragen: siehe `AustrianLawLean/Fragen/AufsichtsorganeKurse.lean`.
-/

namespace AustrianLawLean.OoNaturwacheV.Eignung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

-- Modultabelle: § 1 Abs 1 und 2, Oberösterreich Naturwacheorgane (Gesetzesnummer 20000207) | `oonaturwachev_ohne_staatsbuergerschaft_nein`, `oonaturwachev_alter_21_grenze`

/-- Geltungsbeginn der Verordnung nach dem RIS (29. November 2002); der Kundmachungstag steht nicht im Volltext.
    @nicht-modelliert 20000207/p1/t1: Überschrift „§ 1“, der Wortlaut steht in Abs 1 und 2.
    @nicht-modelliert 20000207/p4/t1: Überschrift „§ 4“, der Wortlaut steht in Abs 1 und 2. -/
def giltAb : Datum := ⟨2002, 11, 29⟩

/-- § 1 Abs 1 Z 2: „das 21. Lebensjahr vollendet haben“ ist am Tag, an dem die Person 21 wird, erfüllt.
    @key 20000207/p1/abs1 -/
def alterVollendet (geburt tag : Datum) : Bool :=
  Datum.le (Datum.plusJahre geburt 21) tag

/-- § 1 Abs 1 und 2: Ist die Person am Tag `tag` als Naturwacheorgan bestellbar? Tatsachen (Staatsbürgerschaft, Alter) sind Eingaben.
    Fehlt eine davon oder ist die Person nach § 54 Abs 4 NSchG ausgeschlossen, ist das Ergebnis `nein`, auch wenn Eignung, Verlässlichkeit oder Prüfung offen sind. Sonst gilt die
    Konjunktion der Wertungen (Z 3 „und“; Abs 2 beide Prüfungsteile). Ein `ja` heißt: die Voraussetzungen des § 1 Abs 1 sind erfüllt, nicht: die Behörde bestellt. `none`, wenn die Verordnung an dem Tag noch nicht gilt.
    @key 20000207/p1/abs1
    @key 20000207/p1/abs2
    @key 20000207/p4/abs1
    @nicht-modelliert 20000207/p2: Dienstausweis nach Anlage 1 und Pflicht, ihn mitzuführen und vorzuweisen: nicht gerechnet.
    @nicht-modelliert 20000207/p3: Naturwacheabzeichen nach Anlage 2 und Pflicht, es sichtbar zu tragen: nicht gerechnet.
    @nicht-modelliert 20000207/p4/abs2: Außerkrafttreten der Verordnung LGBl. Nr. 95/1983, Übergangsfrage nicht gelesen. -/
def bestellbar (staatsbuerger ausgeschlossen : Bool) (geburt tag : Datum) (eignung verlaesslich pruefungSchriftlich pruefungMuendlich : Wertung) :
    Option Wertung :=
  if Datum.lt tag giltAb then none
  else if !staatsbuerger || ausgeschlossen || !alterVollendet geburt tag then some nein
  else some (und (und eignung verlaesslich) (und pruefungSchriftlich pruefungMuendlich))

/-- Beispiele zum Alter: Wer am 2. Januar 2005 geboren ist, ist am 1. Januar 2026 noch 20 und am 2. Januar 2026 21 Jahre alt. -/
theorem oonaturwachev_alter_21_grenze :
    alterVollendet ⟨2005, 1, 2⟩ ⟨2026, 1, 1⟩ = false ∧ alterVollendet ⟨2005, 1, 2⟩ ⟨2026, 1, 2⟩ = true := by
  decide +kernel

/-- Fehlt die Staatsbürgerschaft, ist das Ergebnis `nein`, auch wenn alle Wertungen `offen` sind (ab dem Geltungsbeginn). -/
theorem oonaturwachev_ohne_staatsbuergerschaft_nein (geburt tag : Datum) (eignung verlaesslich s m : Wertung)
    (ausgeschlossen : Bool) (h : Datum.lt tag giltAb = false) :
    bestellbar false ausgeschlossen geburt tag eignung verlaesslich s m = some nein := by
  simp [bestellbar, h]

example : bestellbar false false ⟨1990, 1, 1⟩ ⟨2027, 1, 2⟩ .offen .offen .offen .offen = some nein :=
  oonaturwachev_ohne_staatsbuergerschaft_nein _ _ _ _ _ _ _ (by decide)

/-- Wer das 21. Lebensjahr noch nicht vollendet hat, ist nicht bestellbar, auch wenn alle Wertungen offen sind (ab dem Geltungsbeginn). -/
theorem oonaturwachev_unter_21_nein (staatsbuerger ausgeschlossen : Bool) (geburt tag : Datum) (eignung verlaesslich s m : Wertung)
    (h : Datum.lt tag giltAb = false) (ha : alterVollendet geburt tag = false) :
    bestellbar staatsbuerger ausgeschlossen geburt tag eignung verlaesslich s m = some nein := by
  simp [bestellbar, h, ha]

example : bestellbar true false ⟨2007, 1, 1⟩ ⟨2027, 1, 2⟩ .ja .ja .ja .ja = some nein :=
  oonaturwachev_unter_21_nein _ _ _ _ _ _ _ _ (by decide) (by decide)

/-- Wer nach § 54 Abs 4 NSchG ausgeschlossen ist, ist nicht bestellbar (ab dem Geltungsbeginn). -/
theorem oonaturwachev_verurteilt_nein (staatsbuerger : Bool) (geburt tag : Datum) (eignung verlaesslich s m : Wertung)
    (h : Datum.lt tag giltAb = false) :
    bestellbar staatsbuerger true geburt tag eignung verlaesslich s m = some nein := by
  simp [bestellbar, h]

example : bestellbar true true ⟨1990, 1, 1⟩ ⟨2027, 1, 2⟩ .ja .ja .ja .ja = some nein :=
  oonaturwachev_verurteilt_nein _ _ _ _ _ _ _ (by decide)

example : bestellbar true true ⟨1990, 1, 1⟩ ⟨2026, 1, 1⟩ ja ja ja ja = some nein := by decide +kernel
example : bestellbar true false ⟨2006, 1, 3⟩ ⟨2027, 1, 2⟩ offen offen offen offen = some nein := by decide +kernel

/-- Ein Fehlen aus den Tatsachen schlägt jedes Urteil: auch eine ausdrückliche Zustimmung ändert nichts an `nein`. -/
theorem fakt_schlaegt_offen :
    bestellbar false false ⟨1990, 1, 1⟩ ⟨2026, 1, 1⟩ ja ja ja ja = some nein ∧
    bestellbar false false ⟨1990, 1, 1⟩ ⟨2026, 1, 1⟩ offen offen offen offen = some nein := by
  decide +kernel

/-- Beispiele zur Bestellung: Volljährig mit Staatsbürgerschaft und allen Urteilen „ja“ ist bestellbar; ein offenes Urteil bleibt offen;
    ein „nein“ bei der Verlässlichkeit ergibt „nein“; vor dem Geltungsbeginn gibt es kein Ergebnis. -/
theorem oonaturwachev_bestellbar_beispiele :
    bestellbar true false ⟨1990, 1, 1⟩ ⟨2026, 1, 1⟩ ja ja ja ja = some ja ∧
    bestellbar true false ⟨1990, 1, 1⟩ ⟨2026, 1, 1⟩ ja ja ja offen = some offen ∧
    bestellbar true false ⟨1990, 1, 1⟩ ⟨2026, 1, 1⟩ ja nein ja ja = some nein ∧
    bestellbar true false ⟨2006, 1, 3⟩ ⟨2027, 1, 2⟩ ja ja ja ja = some nein ∧
    bestellbar true false ⟨1990, 1, 1⟩ ⟨2002, 11, 28⟩ ja ja ja ja = none := by
  decide +kernel

end AustrianLawLean.OoNaturwacheV.Eignung
