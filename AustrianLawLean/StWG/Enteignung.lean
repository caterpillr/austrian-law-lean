import AustrianLawLean.StWG.Gesetze
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Starkstromwege: Enteignung (§§ 18 bis 20 Bund; Wien §§ 10 und 11)

**Fassungen** (RIS, abgerufen am 28. und 29. Dezember 2026; wo keine Dokumentnummer steht, nach der Gesamtfassung):

* Bund: § 18 `NOR12069369`, § 19 `NOR12069370`, § 20 `NOR40048277` (ab 1. Jänner 2005).
* Wien: § 10 `LWI40001648`, § 11 `LWI40012966` (ab 1. Dezember 2018). Oö: § 19 `LOO40023506` (ab 20. April 2022).
* Stmk: § 17 `LST40005898`, § 18 `LST40005899`, § 19 `LST40005900` (ab 21. April 2007).
* Bgld: § 18 `LBG12001611`, § 19 `LBG12001612`, § 20 `LBG40015488` (ab 2014).
* Vbg: § 17 `LVB40044983` (ab 1. April 2025; ab 2027 gleichlautend `LVB40045944`), § 19 `LVB40008767` (ab 13. Juli 2007).

**Wortlaut** (Bund § 18): „Wenn der dauernde Bestand der elektrischen Leitungsanlage an einem bestimmten Ort aus
zwingenden technischen Gründen oder mit Rücksicht auf die unverhältnismäßigen Kosten ihrer Verlegung die Enteignung
erfordert, sodaß mit den Leitungsrechten nach §§ 11 ff. das Auslangen nicht gefunden werden kann“. § 19 Abs 2: „Von
Abs. 1 lit. b darf nur Gebrauch gemacht werden, wenn die übrigen in Abs. 1 angeführten Maßnahmen nicht ausreichen.“
§ 20 lit c: „binnen drei Monaten ab Erlassung des die Entschädigung bestimmenden Bescheides (lit. b) die Feststellung des
Entschädigungsbetrages bei jenem Landesgericht begehren“. lit h: „binnen einem Jahr ab Abtragung der elektrischen
Leitungsanlage gestellten Antrag des früheren Eigentümers“. Nach Art. 32 § 15 (BGBl. I Nr. 112/2003, nur in der Gesamtfassung gelesen) gilt diese Änderung nur für
Verfahren, in denen der Antrag auf Enteignung nach dem 31. Dezember 2004 bei der Behörde einlangt.

Burgenland § 20 lit c: „die Feststellung des Entschädigungsbetrages beim Landesverwaltungsgericht begehren.“ Vorarlberg
§ 17: „und der Bestand der Leitungsanlage im öffentlichen Interesse liegt,“; § 19 lit c: „beim Landesgericht Feldkirch
begehren.“ Oberösterreich § 19 lit c: „in diesem Falle haben, sofern keine andere Vereinbarung getroffen wurde, die im
Bescheid der Verwaltungsbehörde enthaltenen Entschädigungsbeträge als vereinbart zu gelten.“

## Rechtsprechung

* OGH 21. 4. 2021, 1 Ob 62/21f, ECLI:AT:OGH0002:2021:0010OB00062.21F.0421.000, zum Bundesgesetz: »Die Frist nach § 20
  lit c StarkstromwegeG von drei Monaten wird nicht bereits mit der (erstinstanzlichen) Erlassung des die Entschädigung
  bestimmenden Bescheids ausgelöst« (`ogh_gegen_wortlaut`).
* OGH RS0108421 (5 Ob 2242/96h, zum Tiroler Gesetz; in 2 Ob 10/00k auf das steiermärkische angewendet): Wird beim
  Umbau einer Leitung, für die schon eine vertragliche Servitut verbüchert ist, zwangsweise eine Dienstbarkeit
  eingeräumt, zählt für die Höhe nur die Wertminderung durch die Erweiterung. Die Höhe ist nicht modelliert.
* VwGH 26. 5. 1977, 1623/75, zum niederösterreichischen Gesetz (hier nicht modelliert): Die Enteignung zugunsten des
  Projektes setzt ein bewilligtes Projekt voraus. Das Modell verlangt die Bewilligung als Tatsache nicht eigens.

## Befunde

* Wien, ohne Leitungsrechte, verlangt nicht, dass Leitungsrechte nicht ausreichen; Vorarlberg verlangt das ebenfalls nicht,
  dafür ein öffentliches Interesse am Bestand (`wien_ohne_leitungsrechtsvorbehalt`, `vbg_oeffentliches_interesse`).
* Nur im Burgenland entscheidet über die Höhe der Entschädigung das Landesverwaltungsgericht; sonst ein Landesgericht
  (beim Bund nur für Enteignungsanträge ab 2005)
  (`gericht_nur_burgenland_lvwg`).
* Dem Burgenländischen Gesetz fehlt der Satz über die Einlösung eines durch Dienstbarkeiten wertlos werdenden
  Grundstücks; ob sich das Verlangen aus dem EisbEG ergibt, ist offen (`einloesung_bgld_offen`).
* Das Eigentum wird in allen Gesetzen erst abgetreten, wenn die milderen Maßnahmen nicht reichen (`eigentum_nur_ultima_ratio`).

## Spannungen

### Die Frist zur Anrufung des Gerichts beginnt nicht schon mit der Erlassung des Bescheides
**Art:** Höchstgericht

**Wortlaut:** § 20 lit c StWG 1968: „binnen drei Monaten ab Erlassung des die Entschädigung bestimmenden Bescheides“

**Rechtsprechung:** OGH 1 Ob 62/21f, 21. 4. 2021: »Die Frist nach § 20 lit c StarkstromwegeG von drei Monaten wird nicht
bereits mit der (erstinstanzlichen) Erlassung des die Entschädigung bestimmenden Bescheids ausgelöst«

**Modell:** folgt für den Bund dem OGH, wenn das Verwaltungsgericht über die Enteignung erkannt hat; ohne Erkenntnis und
für die Länder nur, wo beide Lesarten übereinstimmen (`ogh_gegen_wortlaut`, `ohne_erkenntnis_offen`).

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
-- Modultabelle: §§ 18 bis 20 Starkstromwegegesetze (Enteignung, Entschädigungsgericht, Fristen) | `eigentum_nur_ultima_ratio`, `gericht_nur_burgenland_lvwg`, `vbg_oeffentliches_interesse`, `wien_ohne_leitungsrechtsvorbehalt`, `einloesung_bgld_offen`, `ogh_gegen_wortlaut`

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

/-- § 19 Abs 2 (Wien § 10 Abs 2, Oö § 18 Abs 2, Stmk § 18 Abs 2, Vbg § 18 Abs 2): Die Abtretung des Eigentums ist nur
    zulässig, wenn die übrigen Maßnahmen nicht ausreichen. Notwendige Bedingung: sonst `nein`, erfüllt nur `offen` (die
    Voraussetzungen der Enteignung kommen hinzu). -/
def eigentumsabtretungZulaessig (g : Gesetz) (stichtag : Datum) (uebrigeReichenNicht : Wertung) : Option Wertung :=
  if giltAm .enteignung g stichtag = false then none
  else some (Wertung.und uebrigeReichenNicht .offen)

/-- § 19 Abs 3 Satz 1: Kann der Enteignete die Einlösung eines mit Dienstbarkeiten belasteten unverbauten Grundstücks
    verlangen? Im Burgenland fehlt dieser Satz; ob
    sich das Verlangen aus dem sinngemäß anzuwendenden EisbEG ergibt, ist nicht geprüft (`offen`). -/
def einloesungBeiBelastung (g : Gesetz) (stichtag : Datum) (unverbaut verlierteBenuetzbarkeit : Wertung) : Option Wertung :=
  if giltAm .enteignung g stichtag = false then none
  else some (if g = .bgld then .offen else Wertung.und unverbaut verlierteBenuetzbarkeit)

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

/-- § 20 lit c nach dem Wortlaut: drei Monate ab Erlassung des Entschädigungsbescheides. -/
def anrufungNachWortlaut (bescheidErlassen angerufen : Datum) : Wertung :=
  mit2020 bescheidErlassen (bescheidErlassen.plusMonate 3) angerufen

/-- § 20 lit c nach OGH 1 Ob 62/21f: Die Frist beginnt erst, wenn der Entschädigungsbescheid erlassen und das
    Enteignungsverfahren auch vor den Höchstgerichten beendet ist (`beendet`), also am späteren der beiden Tage (lit b: die
    Entschädigung kann auch in einem gesonderten Bescheid stehen). Eine frühere Anrufung ist unzulässig, kann aber heilen:
    `offen`. -/
def anrufungNachBeendigung (bescheidErlassen beendet angerufen : Datum) : Wertung :=
  let beginn := if Datum.lt beendet bescheidErlassen then bescheidErlassen else beendet
  if Datum.lt angerufen beginn then .offen else mit2020 beginn (beginn.plusMonate 3) angerufen

/-- § 20 lit c (Wien § 11 Abs 1 lit c, Stmk § 19 lit c, Vbg § 19 lit c): Ist die Anrufung des Gerichts rechtzeitig?
    `beendet` ist der Tag des ungenützten Ablaufs der Frist für Revision oder Beschwerde gegen das Erkenntnis des
    Verwaltungsgerichts über die Enteignung oder der Wirksamkeit der höchstgerichtlichen Entscheidung (`none`: unbekannt);
    wird der Enteignungsbescheid nicht bekämpft, der Tag, an dem er unanfechtbar wird (Lesart
    in Analogie: 1 Ob 62/21f spricht nur vom Erkenntnis des Verwaltungsgerichts).
    `mitErkenntnis`: Wurde das Verwaltungsgericht über die Enteignung angerufen, sodass es darüber erkannt hat?
    Zum Bund folgt das Modell mit Erkenntnis dem OGH. Ohne Erkenntnis (keine Entscheidung trägt die Analogie) und für die
    Länder, zu denen keine Entscheidung vorliegt, gilt nur, worin Wortlaut und diese Auslegung übereinstimmen. -/
def anrufungRechtzeitig (g : Gesetz) (stichtag bescheidErlassen : Datum) (mitErkenntnis : Bool)
    (beendet : Option Datum) (angerufen : Datum) : Option Wertung :=
  if giltAm .enteignung g stichtag = false then none
  else some (match beendet with
    | none => .offen
    | some e =>
      let spaet := anrufungNachBeendigung bescheidErlassen e angerufen
      if g = .bund && mitErkenntnis then spaet
      else if anrufungNachWortlaut bescheidErlassen angerufen = spaet then spaet else .offen)

/-- § 20 lit b und c: Ergeht der Entschädigungsbescheid gesondert erst nach dem Ende des Enteignungsverfahrens, läuft die
    Frist ab dem Bescheid. -/
theorem spaeter_bescheid :
    anrufungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 9, 1⟩ true (some ⟨2026, 3, 2⟩) ⟨2026, 10, 1⟩ = some .ja ∧
      anrufungRechtzeitig .ooe ⟨2026, 3, 2⟩ ⟨2026, 9, 1⟩ true (some ⟨2026, 3, 2⟩) ⟨2026, 10, 1⟩ = some .ja ∧
      anrufungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 9, 1⟩ true (some ⟨2026, 3, 2⟩) ⟨2026, 6, 1⟩ = some .offen ∧
      anrufungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 9, 1⟩ true (some ⟨2026, 3, 2⟩) ⟨2026, 12, 2⟩ = some .nein := by
  decide

/-- § 20 lit c Satz 3: Darf der Antrag an das Gericht zurückgezogen werden? Nur mit Zustimmung des Antragsgegners. -/
def rueckziehungZulaessig (g : Gesetz) (stichtag : Datum) (zustimmungGegner : Bool) : Option Bool :=
  if giltAm .enteignung g stichtag = false then none else some zustimmungGegner

/-- Oö § 19 lit c: Gelten nach der Rückziehung die Beträge des Bescheides als vereinbart? Nur Oberösterreich ordnet es an. -/
def bescheidbetraegeGeltenAlsVereinbart (g : Gesetz) (stichtag : Datum) (andereVereinbarung : Bool) : Option Wertung :=
  if giltAm .enteignung g stichtag = false then none
  else some (if g = .ooe then Wertung.ofBool (!andereVereinbarung) else .offen)

/-- § 20 lit d (notwendige Bedingung der Vollstreckung; Annahme: der Bescheid ist erlassen): Steht die Zahlungsbedingung der Vollstreckung nicht entgegen? Erst wenn Betrag oder Sicherstellung ausbezahlt oder gerichtlich
    hinterlegt ist. Wien sagt es nicht. -/
def enteignungZahlungErfuellt (g : Gesetz) (stichtag : Datum) (bezahltOderHinterlegt : Bool) : Option Wertung :=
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

/-- Reichen die milderen Maßnahmen aus, ist die Eigentumsabtretung unzulässig. -/
theorem eigentum_nur_ultima_ratio (g : Gesetz) (stichtag : Datum) (hs : giltAm .enteignung g stichtag = true) :
    eigentumsabtretungZulaessig g stichtag .nein = some .nein := by
  simp [eigentumsabtretungZulaessig, hs, Wertung.und]

/-- Nur im Burgenland entscheidet das Landesverwaltungsgericht. -/
theorem gericht_nur_burgenland_lvwg (g : Gesetz) (stichtag antragAm : Datum)
    (h : entschaedigungsgericht g stichtag antragAm = some .landesverwaltungsgericht) : g = .bgld := by
  unfold entschaedigungsgericht at h
  split at h
  · simp at h
  · cases g <;> simp at h ⊢
    split at h <;> simp at h

/-- Im Burgenland lässt das Gesetz offen, ob die Belastung durch Dienstbarkeiten ein Verlangen auf Einlösung gibt. -/
theorem einloesung_bgld_offen (stichtag : Datum) (u v : Wertung)
    (hs : giltAm .enteignung .bgld stichtag = true) : einloesungBeiBelastung .bgld stichtag u v = some .offen := by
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
example : eigentumsabtretungZulaessig .ooe ⟨2026, 3, 2⟩ .ja = some .offen := by decide
example : eigentumsabtretungZulaessig .ooe ⟨2026, 3, 2⟩ .offen = some .offen := by decide
example : einloesungBeiBelastung .bund ⟨2026, 3, 2⟩ .ja .ja = some .ja := by decide
example : einloesungBeiBelastung .bund ⟨2026, 3, 2⟩ .nein .ja = some .nein := by decide
example : ganzesGrundstueckEinzuloesen .bgld ⟨2026, 3, 2⟩ .ja true = some .ja := by decide
example : ganzesGrundstueckEinzuloesen .bgld ⟨2026, 3, 2⟩ .ja false = some .nein := by decide
example : entschaedigungsgericht .bund ⟨2026, 3, 2⟩ ⟨2005, 1, 1⟩ = some .landesgerichtSprengel := by decide
example : entschaedigungsgericht .bund ⟨2026, 3, 2⟩ ⟨2004, 12, 31⟩ = some .bisherigesRecht := by decide
example : entschaedigungsgericht .vbg ⟨2026, 3, 2⟩ ⟨2025, 1, 1⟩ = some .landesgerichtFeldkirch := by decide
example : entschaedigungsgericht .bgld ⟨2026, 3, 2⟩ ⟨2025, 1, 1⟩ = some .landesverwaltungsgericht := by decide
/-- Bescheid am 2. März 2026, Enteignungsverfahren beendet am 1. Juli 2026: Nach dem Wortlaut endete die Frist am
    2. Juni, nach dem OGH läuft sie bis 1. Oktober, einem Donnerstag. -/
theorem ogh_gegen_wortlaut :
    anrufungNachWortlaut ⟨2026, 3, 2⟩ ⟨2026, 8, 3⟩ = .nein ∧
      anrufungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ true (some ⟨2026, 7, 1⟩) ⟨2026, 8, 3⟩ = some .ja := by
  decide

example : anrufungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ true (some ⟨2026, 7, 1⟩) ⟨2026, 10, 1⟩ = some .ja := by decide
example : anrufungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ true (some ⟨2026, 7, 1⟩) ⟨2026, 10, 2⟩ = some .nein := by decide
/-- Vor Beendigung des Verfahrens angerufen. -/
example : anrufungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ true (some ⟨2026, 7, 1⟩) ⟨2026, 6, 1⟩ = some .offen := by decide
example : anrufungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ true none ⟨2026, 6, 1⟩ = some .offen := by decide
/-- Ohne Erkenntnis des Verwaltungsgerichts: Bescheid unanfechtbar am 1. Juli 2026, angerufen am 3. August. Nach dem
    Wortlaut verspätet, nach der Analogie rechtzeitig: offen; mit Erkenntnis `ja`. Stimmen beide überein, bleibt es dabei. -/
theorem ohne_erkenntnis_offen :
    anrufungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ false (some ⟨2026, 7, 1⟩) ⟨2026, 8, 3⟩ = some .offen ∧
      anrufungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ true (some ⟨2026, 7, 1⟩) ⟨2026, 8, 3⟩ = some .ja ∧
      anrufungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ false (some ⟨2026, 3, 2⟩) ⟨2026, 6, 2⟩ = some .ja ∧
      anrufungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ false (some ⟨2026, 7, 1⟩) ⟨2026, 10, 2⟩ = some .nein := by
  decide
/-- Länder: Wortlaut und OGH gehen auseinander, daher offen; sie stimmen nach Ablauf beider Fristen überein. -/
example : anrufungRechtzeitig .ooe ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ true (some ⟨2026, 7, 1⟩) ⟨2026, 8, 3⟩ = some .offen := by decide
example : anrufungRechtzeitig .ooe ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ true (some ⟨2026, 7, 1⟩) ⟨2026, 10, 2⟩ = some .nein := by decide
example : anrufungRechtzeitig .bgld ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ true (some ⟨2026, 3, 2⟩) ⟨2026, 6, 2⟩ = some .ja := by decide
example : rueckziehungZulaessig .wien ⟨2026, 3, 2⟩ false = some false := by decide
example : rueckziehungZulaessig .wien ⟨2026, 3, 2⟩ true = some true := by decide
example : bescheidbetraegeGeltenAlsVereinbart .ooe ⟨2026, 3, 2⟩ false = some .ja := by decide
example : bescheidbetraegeGeltenAlsVereinbart .ooe ⟨2026, 3, 2⟩ true = some .nein := by decide
example : bescheidbetraegeGeltenAlsVereinbart .bund ⟨2026, 3, 2⟩ false = some .offen := by decide
example : enteignungZahlungErfuellt .bund ⟨2026, 3, 2⟩ false = some .nein := by decide
example : enteignungZahlungErfuellt .stmk ⟨2026, 3, 2⟩ true = some .ja := by decide
example : enteignungZahlungErfuellt .wien ⟨2026, 3, 2⟩ true = some .offen := by decide
example : rueckuebereignungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = some .ja := by decide
example : rueckuebereignungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 4⟩ = some .nein := by decide
/-- Verfahren am 2. März 2020 beendet: die drei Monate fielen in das Frühjahr 2020, der 3. Juni 2020 ist offen. -/
example : anrufungRechtzeitig .bund ⟨2026, 3, 2⟩ ⟨2019, 9, 2⟩ true (some ⟨2020, 3, 2⟩) ⟨2020, 6, 3⟩ = some .offen := by decide
example : dienstbarkeitenAufzuheben .ooe ⟨2026, 3, 2⟩ .ja true = some .ja := by decide
example : dienstbarkeitenAufzuheben .ooe ⟨2026, 3, 2⟩ .ja false = some .nein := by decide

end AustrianLawLean.StWG
