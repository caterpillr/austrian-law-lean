import AustrianLawLean.StWG.Gesetze
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Starkstromwege: Enteignung (§§ 18 bis 20 Bund; Wien §§ 10 und 11)

FASSUNGEN

**Wortlaut** (Bund § 18): „Wenn der dauernde Bestand der elektrischen Leitungsanlage an einem bestimmten Ort aus
zwingenden technischen Gründen oder mit Rücksicht auf die unverhältnismäßigen Kosten ihrer Verlegung die Enteignung
erfordert, sodaß mit den Leitungsrechten nach §§ 11 ff. das Auslangen nicht gefunden werden kann“. § 19 Abs 2: „Von
Abs. 1 lit. b darf nur Gebrauch gemacht werden, wenn die übrigen in Abs. 1 angeführten Maßnahmen nicht ausreichen.“
§ 20 lit c: „binnen drei Monaten ab Erlassung des die Entschädigung bestimmenden Bescheides (lit. b) die Feststellung des
Entschädigungsbetrages bei jenem Landesgericht begehren“. lit h: „binnen einem Jahr ab Abtragung der elektrischen
Leitungsanlage gestellten Antrag des früheren Eigentümers“. Art. 32 § 15 (BGBl. I Nr. 112/2003): „Diese Änderung ist nur
auf Verfahren anzuwenden, bei denen der Antrag auf Enteignung nach dem 31. Dezember 2004 bei der Behörde einlangt.“

Burgenland § 20 lit c: „die Feststellung des Entschädigungsbetrages beim Landesverwaltungsgericht begehren.“ Vorarlberg
§ 17: „und der Bestand der Leitungsanlage im öffentlichen Interesse liegt,“; § 19 lit c: „beim Landesgericht Feldkirch
begehren.“ Oberösterreich § 19 lit c: „in diesem Falle haben, sofern keine andere Vereinbarung getroffen wurde, die im
Bescheid der Verwaltungsbehörde enthaltenen Entschädigungsbeträge als vereinbart zu gelten.“

## Rechtsprechung

FALLRECHT

## Befunde

* Wien, ohne Leitungsrechte, verlangt nicht, dass Leitungsrechte nicht ausreichen; Vorarlberg verlangt zusätzlich ein
  öffentliches Interesse am Bestand (`wien_ohne_leitungsrechtsvorbehalt`, `vbg_oeffentliches_interesse`).
* Im Burgenland entscheidet über die Höhe der Entschädigung das Landesverwaltungsgericht, sonst ein Landesgericht
  (`gericht_nur_burgenland_lvwg`).
* Burgenland kennt die Einlösung eines durch Dienstbarkeiten wertlos werdenden Grundstücks nicht; nur die
  Teilenteignung gibt ein Verlangen auf das ganze Grundstück (`einloesung_bgld_ohne_dienstbarkeit`).
* Das Eigentum wird in allen Gesetzen erst abgetreten, wenn die milderen Maßnahmen nicht reichen (`eigentum_nur_ultima_ratio`).

## Lesarten

Die Fristen (drei Monate, ein Jahr) sind gegen die Verschiebung offen (`fristOffen`). Lief eine davon über das Frühjahr 2020
(22. März bis 30. April), ist ein sonst verspätetes Begehren bis zum verlängerten Ende (COVID-19-Gesetze) `offen`
(`mit2020`). Wien nennt die Vollstreckbarkeit
erst nach Zahlung nicht: `offen`.

## Geltungsbeginn

Vor dem Beginn der modellierten Fassung (`fassungAb`) antwortet jede Funktion mit `none`.

## Nicht modelliert

Die Höhe der Entschädigung, die Sachverständigen und Kosten (§ 20a), die Naturalleistung (lit e), das Grundbuch (lit f),
die Verständigungen und das Verfahren nach dem Eisenbahn-Enteignungsentschädigungsgesetz; Übergang nach Bgld § 20 lit i.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 18 bis 20 Starkstromwegegesetze (Enteignung, Entschädigungsgericht, Fristen) | `eigentum_nur_ultima_ratio`, `gericht_nur_burgenland_lvwg`, `vbg_oeffentliches_interesse`, `wien_ohne_leitungsrechtsvorbehalt`, `einloesung_bgld_ohne_dienstbarkeit`

namespace AustrianLawLean.StWG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (offenBis beruehrt2020 endeAvgOderArt5 verlaengertAntrag)

/-- Ein Antrag auf Enteignung. -/
structure Enteignungsantrag where
  /-- Erfordert der dauernde Bestand die Enteignung (zwingende technische Gründe oder unverhältnismäßige Verlegungskosten)? -/
  bestandErfordertSie : Wertung
  /-- Reichen Leitungsrechte nicht aus? -/
  leitungsrechteReichenNicht : Wertung
  /-- Liegt der Bestand der Anlage im öffentlichen Interesse? -/
  imOeffentlichenInteresse : Wertung

/-- § 18 (Stmk § 17, Vbg § 17, Wien § 10): Liegen die Voraussetzungen der Enteignung vor? -/
def enteignungVoraussetzungen (g : Gesetz) (stichtag : Datum) (a : Enteignungsantrag) : Option Wertung :=
  if giltAm .enteignung g stichtag = false then none
  else some (match g with
    | .wien => a.bestandErfordertSie
    | .vbg => Wertung.und a.bestandErfordertSie a.imOeffentlichenInteresse
    | _ => Wertung.und a.bestandErfordertSie a.leitungsrechteReichenNicht)

/-- § 19 Abs 2 (Wien § 10 Abs 2, Stmk § 18 Abs 2): Die Abtretung des Eigentums ist nur zulässig, wenn die übrigen Maßnahmen
    nicht ausreichen. -/
def eigentumsabtretungZulaessig (g : Gesetz) (stichtag : Datum) (uebrigeReichenNicht : Wertung) : Option Wertung :=
  if giltAm .enteignung g stichtag = false then none
  else some uebrigeReichenNicht

/-- § 19 Abs 3 Satz 1: Kann der Enteignete die Einlösung eines mit Dienstbarkeiten belasteten unverbauten Grundstücks
    verlangen? Im Burgenland gibt es diesen Satz nicht. -/
def einloesungBeiBelastung (g : Gesetz) (stichtag : Datum) (unverbaut verlierteBenuetzbarkeit : Wertung) : Option Wertung :=
  if giltAm .enteignung g stichtag = false then none
  else some (if g = .bgld then .nein else Wertung.und unverbaut verlierteBenuetzbarkeit)

/-- § 19 Abs 3 Satz 2: Verlangt der Eigentümer das ganze Grundstück, wenn die Teilenteignung es unbrauchbar macht. -/
def ganzesGrundstueckEinzuloesen (g : Gesetz) (stichtag : Datum) (verlierteBenuetzbarkeit : Wertung)
    (verlangt : Bool) : Option Wertung :=
  if giltAm .enteignung g stichtag = false then none
  else some (Wertung.und verlierteBenuetzbarkeit (Wertung.ofBool verlangt))

/-- Das Gericht, bei dem die Feststellung der Entschädigung zu begehren ist. -/
inductive Gericht where
  | landesgerichtSprengel
  | landesgerichtFeldkirch
  | landesverwaltungsgericht
  /-- Bund, Antrag auf Enteignung bis 31. Dezember 2004: die früheren Zuständigkeitsvorschriften (Art. 32 § 15). -/
  | bisherigesRecht
  deriving DecidableEq, Repr

/-- § 20 lit c (Wien § 11 Abs 1 lit c, Stmk § 19 lit c, Vbg § 19 lit c): das zuständige Gericht. `antragAm` ist das
    Einlangen des Enteignungsantrags bei der Behörde (nur beim Bund maßgeblich). -/
def entschaedigungsgericht (g : Gesetz) (stichtag antragAm : Datum) : Option Gericht :=
  if giltAm .enteignung g stichtag = false then none
  else some (match g with
    | .bgld => .landesverwaltungsgericht
    | .vbg => .landesgerichtFeldkirch
    | .bund => if Datum.lt ⟨2004, 12, 31⟩ antragAm then .landesgerichtSprengel else .bisherigesRecht
    | _ => .landesgerichtSprengel)

/-- Ergänzt die Rechtzeitigkeit um die Unterbrechung im Frühjahr 2020. -/
def mit2020 (ereignis ende tag : Datum) : Wertung :=
  offenBis (fristOffen ende tag) (beruehrt2020 ereignis ende)
    (endeAvgOderArt5 (verlaengertAntrag ereignis ende)) tag

/-- § 20 lit c: Wird das Gericht innerhalb von drei Monaten ab Erlassung des Entschädigungsbescheides angerufen? -/
def anrufungRechtzeitig (g : Gesetz) (stichtag bescheidErlassen angerufen : Datum) : Option Wertung :=
  if giltAm .enteignung g stichtag = false then none
  else some (mit2020 bescheidErlassen (bescheidErlassen.plusMonate 3) angerufen)

/-- § 20 lit c Satz 3: Darf der Antrag an das Gericht zurückgezogen werden? Nur mit Zustimmung des Antragsgegners. -/
def rueckziehungZulaessig (g : Gesetz) (stichtag : Datum) (zustimmungGegner : Bool) : Option Bool :=
  if giltAm .enteignung g stichtag = false then none else some zustimmungGegner

/-- Oö § 19 lit c: Gelten nach der Rückziehung die Beträge des Bescheides als vereinbart? Nur Oberösterreich ordnet es an. -/
def bescheidbetraegeGeltenAlsVereinbart (g : Gesetz) (stichtag : Datum) (andereVereinbarung : Bool) : Option Wertung :=
  if giltAm .enteignung g stichtag = false then none
  else some (if g = .ooe then Wertung.ofBool (!andereVereinbarung) else .offen)

/-- § 20 lit d: Ist der Enteignungsbescheid vollstreckbar? Erst wenn Betrag oder Sicherstellung ausbezahlt oder gerichtlich
    hinterlegt ist. Wien sagt es nicht. -/
def enteignungVollstreckbar (g : Gesetz) (stichtag : Datum) (bezahltOderHinterlegt : Bool) : Option Wertung :=
  if giltAm .enteignung g stichtag = false then none
  else some (if g = .wien then .offen else Wertung.ofBool bezahltOderHinterlegt)

/-- § 20 lit h (Wien § 11 Abs 1 lit f): Ist der Antrag auf Rückübereignung binnen einem Jahr ab der Abtragung gestellt? -/
def rueckuebereignungRechtzeitig (g : Gesetz) (stichtag abtragung antrag : Datum) : Option Wertung :=
  if giltAm .enteignung g stichtag = false then none
  else some (mit2020 abtragung (abtragung.plusJahre 1) antrag)

/-- § 20 lit g: Aufhebung der Dienstbarkeiten auf Antrag nach dem Erlöschen der Bewilligung. -/
def dienstbarkeitenAufzuheben (g : Gesetz) (stichtag : Datum) (bewilligungErloschen : Wertung)
    (antragDesEigentuemers : Bool) : Option Wertung :=
  if giltAm .enteignung g stichtag = false then none
  else some (Wertung.und bewilligungErloschen (Wertung.ofBool antragDesEigentuemers))

/-- Außer in Wien und Vorarlberg hängt die Enteignung davon ab, dass Leitungsrechte nicht reichen. -/
theorem leitungsrechte_vorrang (g : Gesetz) (stichtag : Datum) (a : Enteignungsantrag) (hg : g ≠ .wien) (hv : g ≠ .vbg)
    (hs : giltAm .enteignung g stichtag = true) (h : a.leitungsrechteReichenNicht = .nein) :
    enteignungVoraussetzungen g stichtag a = some .nein := by
  cases g <;> simp_all [enteignungVoraussetzungen] <;> cases a.bestandErfordertSie <;> rfl

/-- In Wien ändert die Frage der Leitungsrechte nichts. -/
theorem wien_ohne_leitungsrechtsvorbehalt (stichtag : Datum) (a : Enteignungsantrag) (w : Wertung) :
    enteignungVoraussetzungen .wien stichtag { a with leitungsrechteReichenNicht := w } =
      enteignungVoraussetzungen .wien stichtag a := rfl

/-- Vorarlberg: Ohne öffentliches Interesse am Bestand keine Enteignung. -/
theorem vbg_oeffentliches_interesse (stichtag : Datum) (a : Enteignungsantrag)
    (hs : giltAm .enteignung .vbg stichtag = true) (h : a.imOeffentlichenInteresse = .nein) :
    enteignungVoraussetzungen .vbg stichtag a = some .nein := by
  cases hb : a.bestandErfordertSie <;> simp [enteignungVoraussetzungen, hs, h, hb, Wertung.und]

/-- Ohne nachgewiesene Unzulänglichkeit der milderen Maßnahmen ist die Eigentumsabtretung nie zulässig. -/
theorem eigentum_nur_ultima_ratio (g : Gesetz) (stichtag : Datum) (w : Wertung) (h : w ≠ .ja) :
    eigentumsabtretungZulaessig g stichtag w ≠ some .ja := by
  unfold eigentumsabtretungZulaessig
  split <;> simp [h]

/-- Nur im Burgenland entscheidet das Landesverwaltungsgericht. -/
theorem gericht_nur_burgenland_lvwg (g : Gesetz) (stichtag antragAm : Datum)
    (h : entschaedigungsgericht g stichtag antragAm = some .landesverwaltungsgericht) : g = .bgld := by
  unfold entschaedigungsgericht at h
  split at h
  · simp at h
  · cases g <;> simp at h ⊢
    split at h <;> simp at h

/-- Im Burgenland gibt die Belastung durch Dienstbarkeiten kein Verlangen auf Einlösung. -/
theorem einloesung_bgld_ohne_dienstbarkeit (stichtag : Datum) (u v : Wertung)
    (hs : giltAm .enteignung .bgld stichtag = true) : einloesungBeiBelastung .bgld stichtag u v = some .nein := by
  simp [einloesungBeiBelastung, hs]

def beispielEnteignung : Enteignungsantrag :=
  { bestandErfordertSie := .ja, leitungsrechteReichenNicht := .ja, imOeffentlichenInteresse := .ja }

example : enteignungVoraussetzungen .bund ⟨2026, 3, 2⟩ beispielEnteignung = some .ja := by decide
example : enteignungVoraussetzungen .stmk ⟨2026, 3, 2⟩
    { beispielEnteignung with leitungsrechteReichenNicht := .nein } = some .nein := by decide
example : enteignungVoraussetzungen .wien ⟨2026, 3, 2⟩
    { beispielEnteignung with leitungsrechteReichenNicht := .nein } = some .ja := by decide
example : enteignungVoraussetzungen .vbg ⟨2026, 3, 2⟩
    { beispielEnteignung with imOeffentlichenInteresse := .offen } = some .offen := by decide
example : enteignungVoraussetzungen .bgld ⟨1960, 1, 1⟩ beispielEnteignung = none := by decide
example : eigentumsabtretungZulaessig .ooe ⟨2026, 3, 2⟩ .ja = some .ja := by decide
example : eigentumsabtretungZulaessig .ooe ⟨2026, 3, 2⟩ .offen = some .offen := by decide
example : einloesungBeiBelastung .bund ⟨2026, 3, 2⟩ .ja .ja = some .ja := by decide
example : einloesungBeiBelastung .bund ⟨2026, 3, 2⟩ .nein .ja = some .nein := by decide
example : ganzesGrundstueckEinzuloesen .bgld ⟨2026, 3, 2⟩ .ja true = some .ja := by decide
example : ganzesGrundstueckEinzuloesen .bgld ⟨2026, 3, 2⟩ .ja false = some .nein := by decide
example : entschaedigungsgericht .bund ⟨2026, 3, 2⟩ ⟨2005, 1, 1⟩ = some .landesgerichtSprengel := by decide
example : entschaedigungsgericht .bund ⟨2026, 3, 2⟩ ⟨2004, 12, 31⟩ = some .bisherigesRecht := by decide
example : entschaedigungsgericht .vbg ⟨2026, 3, 2⟩ ⟨2025, 1, 1⟩ = some .landesgerichtFeldkirch := by decide
example : entschaedigungsgericht .bgld ⟨2026, 3, 2⟩ ⟨2025, 1, 1⟩ = some .landesverwaltungsgericht := by decide
/-- Bescheid am 2. März 2026 erlassen: die drei Monate enden am 2. Juni, einem Dienstag. -/
example : anrufungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .ja := by decide
example : anrufungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some .nein := by decide
example : rueckziehungZulaessig .wien ⟨2026, 3, 2⟩ false = some false := by decide
example : rueckziehungZulaessig .wien ⟨2026, 3, 2⟩ true = some true := by decide
example : bescheidbetraegeGeltenAlsVereinbart .ooe ⟨2026, 3, 2⟩ false = some .ja := by decide
example : bescheidbetraegeGeltenAlsVereinbart .ooe ⟨2026, 3, 2⟩ true = some .nein := by decide
example : bescheidbetraegeGeltenAlsVereinbart .bund ⟨2026, 3, 2⟩ false = some .offen := by decide
example : enteignungVollstreckbar .bund ⟨2026, 3, 2⟩ false = some .nein := by decide
example : enteignungVollstreckbar .stmk ⟨2026, 3, 2⟩ true = some .ja := by decide
example : enteignungVollstreckbar .wien ⟨2026, 3, 2⟩ true = some .offen := by decide
example : rueckuebereignungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = some .ja := by decide
example : rueckuebereignungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 4⟩ = some .nein := by decide
/-- Bescheid am 2. März 2020: die drei Monate fielen in das Frühjahr 2020, der 3. Juni 2020 ist offen. -/
example : anrufungRechtzeitig .bgld ⟨2026, 3, 2⟩ ⟨2020, 3, 2⟩ ⟨2020, 6, 3⟩ = some .offen := by decide
example : dienstbarkeitenAufzuheben .ooe ⟨2026, 3, 2⟩ .ja true = some .ja := by decide
example : dienstbarkeitenAufzuheben .ooe ⟨2026, 3, 2⟩ .ja false = some .nein := by decide

end AustrianLawLean.StWG
