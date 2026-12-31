import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Landes-Wacheorganegesetz: Vertrauenswürdigkeit, Bestellung, Enthebung (§§ 2, 8, 10)

Keine Rechtsauskunft. Siehe README.

Fassung: Salzburger Landes-Wacheorganegesetz, Gesetzesnummer `10000277`, RIS, geltende Fassung am 31. Dezember 2026:
§ 2 (`LSB40002327`, seit 1. Jänner 2002), § 8 (`LSB40002333`, seit 1. Jänner 2002), § 10 (seit 1. Jänner 2002).
Die Vorfassung vor 2002 ist nicht gelesen; die Funktionen liefern für Stichtage davor `offen`.

Wortlaut (Auszug, Fassung vom 31. Dezember 2026):
* § 2 Abs 2 erster Satz: „ist jedenfalls nicht gegeben, wenn die betreffende Person wegen einer vorsätzlich begangenen gerichtlich strafbaren Handlung, die mit sechs Monaten oder höherer Freiheitsstrafe bedroht ist und nicht nur auf Verlangen des Verletzten verfolgt wird, rechtskräftig verurteilt worden ist, solange die Strafe nicht getilgt ist.“
* § 2 Abs 2 zweiter Satz: „Im übrigen ist die Vertrauenswürdigkeit auch danach zu beurteilen, ob sonstige und insbesondere mehrere Verurteilungen oder Bestrafungen vor allem wegen Übertretung der in den Aufgabenbereich des Wacheorgans fallenden Vorschriften vorliegen, die nicht getilgt sind bzw. noch nicht länger als fünf Jahre zurückliegen.“
* § 2 Abs 1 Schlussteil: „Die Bestellung liegt, soweit in dem die Einrichtung des Wacheorganes vorsehenden Gesetz nichts anderes bestimmt ist, im freien Ermessen der Behörde.“
* § 8 Abs 2: „Ein Wacheorgan ist seines Amtes zu entheben, wenn eine zur Bestellung des Wacheorganes geforderte Voraussetzung bei diesem weggefallen ist oder das Wacheorgan schwer oder wiederholt gegen eine ordnungsgemäße Ausübung der öffentlichen Aufsicht verstoßen hat.“
* § 8 Abs 3: „Für die Dauer eines Verfahrens wegen einer gerichtlich strafbaren Handlung im Sinne des § 2 Abs. 2 kann die zur Bestellung zuständige Behörde die Ausübung des Amtes vorläufig untersagen, wenn dies für eine ordnungsgemäße Ausübung der öffentlichen Aufsicht notwendig ist.“

## Rechtsprechung

Suche im RIS nach dem Titel des Gesetzes (Vwgh, Lvwg, Vfgh; Abfrage des Lesers vom 30. Dezember 2026): kein Rechtssatz zu diesem Gesetz. Das Modell stützt sich deshalb nur auf den Wortlaut.

## Annahmen (Lesarten)

* § 2 Abs 2 erster Satz nennt die Fälle, in denen die Vertrauenswürdigkeit „jedenfalls nicht gegeben“ ist. Das Modell liest sie als hinreichenden Grund für `nein`; die übrige Beurteilung nach dem zweiten Satz bleibt eine Wertung.
* „Mit sechs Monaten oder höherer Freiheitsstrafe bedroht“ heißt: die Höchststrafe beträgt mindestens sechs Monate. Die Höchststrafe ist eine Eingabe in ganzen Monaten.
* Die Ausnahme nach § 2 Abs 4 (Salinenkonvention, Falleck) ist eine Tatsache-Eingabe `ausnahmeAbs4`. Ohne Staatsbürgerschaft und ohne Ausnahme ist die Bestellung `nein`; mit Ausnahme bleibt es bei den übrigen Voraussetzungen.
* Die Verurteilung ist eine Tatsache, die die Eingabe trägt; das Modell prüft den Gerichtsbeschluss nicht.
* Die Aufzählung des § 8 Abs 2 zweiter Halbsatz (schwer oder wiederholt) ist eine Wertung; das Modell nimmt sie als Eingabe.
* Die Eingabe `verfahrenNach2Abs2` meint eine gerichtlich strafbare Handlung von der Art des ersten Satzes des § 2 Abs 2 (vorsätzlich, mit mindestens sechs Monaten bedroht, nicht nur auf Verlangen verfolgt).

## Geltungsbeginn

Die Fassung von § 2 und § 8 gilt seit dem 1. Jänner 2002. Für Stichtage davor liefern alle Funktionen `offen`, auch wenn der Ausschluss feststeht. Die Vorfassung ist nicht gelesen.

## Nicht modelliert

* § 2 Abs 1: die drei Voraussetzungen Z 2 bis Z 4 (Kenntnisse, Rechte und Pflichten, sonstige Vorschriften) sind als Wertungen Eingaben. Das Modell prüft die Befragung nach Abs 3 nicht.
* @nicht-modelliert 10000277/p2/abs3: Befragung, Verzicht auf die Befragung bei gleichem Verwaltungszweig und die Gleichbehandlung im Verfahren (Verfahren, kein Rechenschritt).
* @nicht-modelliert 10000277/p2/abs4: die Ausnahme für die Salinenkonvention und den Jagdrevier Falleck, nach der auch Nicht-Staatsbürger bestellt werden können. Die Ausnahme geht als Eingabe `ausnahmeAbs4` ein; ob die übrigen Voraussetzungen des Abs 4 erfüllt sind, prüft das Modell nicht.
* @nicht-modelliert 10000277/p8/abs1: Verzicht und Enthebung im freien Ermessen (keine Frist, kein Wirksamkeitszeitpunkt im Text).
* § 8 Abs 3: die Untersagung selbst prüft `untersagungMoeglich` nur als Befugnis: ohne Verfahren nach § 2 Abs 2 ist sie `nein`, sonst die Wertung der Notwendigkeit.
* § 10: Verwaltungsübertretungen mit Geldstrafe bis 2.200 Euro (Abs 1) und bis 220 Euro (Abs 3) sind noch nicht als Funktion modelliert; die Beträge stehen im Gesetz und sind in der Fassung seit 2002 unverändert (§ 13 Abs 1).
* § 11: Inkrafttreten für Forst-, Jagd-, Fischerei- und Tierschutzorgane erst mit dem Gesetz, das deren Stellung neu regelt (Abs 2 und 3). Das Modell nimmt diese Organe nicht auf.
* § 12: Übergangsbestimmungen für bisher bestätigte Organe; durch Zeitablauf erledigt.
* § 4: Dienstausweis und Dienstabzeichen (Verfahren, Ausstellung).
* § 5: Strafrechtlicher Schutz (Beamtenschutz; keine Rechtsfolge im Modell).
* § 6: Ausübung des Amtes und Weisungen.
* § 7: Anzeigepflicht und Stillschweigen.
* § 9: Register der Behörde.
* § 13: Inkrafttreten der Änderung 2025 für den Anhang; keine Rechtsfolge im Modell.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2, 8 Sbg. Landes-Wacheorganegesetz | `voraussetzungen`, `enthebungPflicht`, `untersagungMoeglich`

namespace AustrianLawLean.SbgWacheorganeG

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Die Fassung von § 2 und § 8 gilt seit dem 1. Jänner 2002 (Vorfassung nicht gelesen). -/
def geltungsbeginn : Datum := ⟨2002, 1, 1⟩

/-- Liegt der Stichtag in der gelesenen Fassung? -/
def inFassung (stichtag : Datum) : Bool := Datum.le geltungsbeginn stichtag

/-- Eine rechtskräftige Verurteilung nach § 2 Abs 2 erster Satz. Alle Felder sind Tatsachen ohne Voreinstellung. -/
structure Verurteilung where
  /-- Rechtskräftig verurteilt. -/
  rechtskraeftig : Bool
  /-- Die Tat ist vorsätzlich begangen worden. -/
  vorsaetzlich : Bool
  /-- Höchststrafe der Tat in ganzen Monaten. -/
  hoechstStrafeMonate : Nat
  /-- Die Tat wird nur auf Verlangen des Verletzten verfolgt. -/
  nurAufVerlangen : Bool
  /-- Die Strafe ist getilgt. -/
  getilgt : Bool

/-- § 2 Abs 2 erster Satz: steht fest, dass die Vertrauenswürdigkeit „jedenfalls nicht gegeben“ ist? Das ist der Fall, solange die
    Strafe nicht getilgt ist. Die Grenze: sechs Monate sind noch erfasst, fünf nicht.
    @key 10000277/p2/abs2 -/
def ausschlussFestgestellt (v : Verurteilung) : Bool :=
  v.rechtskraeftig && v.vorsaetzlich && decide (6 ≤ v.hoechstStrafeMonate) && !v.nurAufVerlangen && !v.getilgt

/-- Die Eingaben für eine Bewerberin oder einen Bewerber. Tatsachen sind Pflichtfelder; Wertungen haben die Voreinstellung `offen`. -/
structure Bewerber where
  /-- § 2 Abs 1: eigenberechtigt. -/
  eigenberechtigt : Bool
  /-- § 2 Abs 1: österreichische Staatsbürgerschaft. -/
  staatsbuerger : Bool
  /-- § 2 Abs 4: Ausnahme von der Staatsbürgerschaft für Personen, die zu Forst-, Fischerei- oder Jagdschutzorganen im Gebiet
      der Salinenkonvention (Falleck) bestellt sind und die übrigen Voraussetzungen erfüllen. Eingabe; die übrigen Voraussetzungen des Abs 4 werden nicht geprüft. -/
  ausnahmeAbs4 : Bool
  /-- Verurteilungen nach § 2 Abs 2 erster Satz. -/
  verurteilungen : List Verurteilung
  /-- § 2 Abs 1 Z 1 ohne die Vertrauenswürdigkeit: geistige, charakterliche und körperliche Eignung. -/
  eignung : Wertung := offen
  /-- `ja`: im Übrigen vertrauenswürdig, auch nach Würdigung der sonstigen Verurteilungen und Bestrafungen (§ 2 Abs 2 zweiter Satz). -/
  vertrauenswuerdigImUebrigen : Wertung := offen
  /-- § 2 Abs 1 Z 2: die für die Tätigkeit notwendigen Kenntnisse (Befragung nach Abs 3). -/
  kenntnisse : Wertung := offen
  /-- § 2 Abs 1 Z 3: die Rechte und Pflichten des öffentlichen Amtes. -/
  rechteUndPflichten : Wertung := offen
  /-- § 2 Abs 1 Z 4: die besonderen Voraussetzungen der sonstigen Vorschriften. -/
  sonstige : Wertung := offen

/-- Ist eine Verurteilung nach § 2 Abs 2 erster Satz gegen die Person gegeben, die den Ausschluss feststellt? -/
def ausgeschlossen (b : Bewerber) : Bool := b.verurteilungen.any ausschlussFestgestellt

/-- § 2 Abs 1 und 2: Ist die Person als Wacheorgan bestellbar? `nein`, wenn eine Tatsache fehlt oder der Ausschluss feststeht; sonst
    die Verknüpfung der Wertungen (Kleene: `ja` nur, wenn alle `ja` sind). `ja` heißt nur, dass diesem Satz nichts entgegensteht: die
    Bestellung liegt nach dem Schlussteil des Abs 1 im freien Ermessen der Behörde.
    @key 10000277/p2/abs1 -/
def voraussetzungen (stichtag : Datum) (b : Bewerber) : Wertung :=
  if !inFassung stichtag then offen
  else if !b.eigenberechtigt || (!b.staatsbuerger && !b.ausnahmeAbs4) || ausgeschlossen b then nein
  else AustrianLawLean.Grundlagen.Wertung.Wertung.und b.eignung
    (AustrianLawLean.Grundlagen.Wertung.Wertung.und b.vertrauenswuerdigImUebrigen
      (AustrianLawLean.Grundlagen.Wertung.Wertung.und b.kenntnisse (AustrianLawLean.Grundlagen.Wertung.Wertung.und b.rechteUndPflichten b.sonstige)))

/-- § 8 Abs 2: Ist ein Wacheorgan seines Amtes zu entheben? Ist eine Voraussetzung weggefallen, muss es (`ja`); sonst entscheidet
    das schwere oder wiederholte Verstoßen (Wertung).
    @key 10000277/p8/abs2 -/
def enthebungPflicht (stichtag : Datum) (weggefallen : Bool) (verstoss : Wertung) : Wertung :=
  if !inFassung stichtag then offen
  else if weggefallen then ja
  else verstoss

/-- § 8 Abs 3: Kann die Ausübung des Amtes während eines Verfahrens vorläufig untersagt werden? Ohne ein Verfahren wegen einer Tat
    nach § 2 Abs 2 erster Satz ist es `nein`, sonst entscheidet die Notwendigkeit (Wertung der Behörde).
    @key 10000277/p8/abs3 -/
def untersagungMoeglich (stichtag : Datum) (verfahrenNach2Abs2 : Bool) (notwendig : Wertung) : Wertung :=
  if !inFassung stichtag then offen
  else if verfahrenNach2Abs2 then notwendig
  else nein

/-! ## Beispiele und Sätze -/

/-- Muster: eine rechtskräftige, vorsätzliche Tat mit zwölf Monaten Höchststrafe, nicht getilgt. -/
def musterVerurteilt : Verurteilung :=
  { rechtskraeftig := true, vorsaetzlich := true, hoechstStrafeMonate := 12, nurAufVerlangen := false, getilgt := false }

/-- Muster: eine Bewerberin ohne Verurteilung; alle Wertungen bleiben `offen`. -/
def musterBewerber : Bewerber :=
  { eigenberechtigt := true, staatsbuerger := true, ausnahmeAbs4 := false, verurteilungen := [] }

/-- Muster: alle Wertungen `ja`, ohne Verurteilung. -/
def musterBewerberJa : Bewerber :=
  { musterBewerber with eignung := ja, vertrauenswuerdigImUebrigen := ja, kenntnisse := ja, rechteUndPflichten := ja, sonstige := ja }

/-- **Beispiel (Grenze sechs Monate):** Eine Tat mit fünf Monaten Höchststrafe schließt nicht aus. -/
theorem wach_fuenf_monate_kein_ausschluss :
    ausschlussFestgestellt { musterVerurteilt with hoechstStrafeMonate := 5 } = false := by decide

/-- **Beispiel (Grenze sechs Monate):** Eine Tat mit sechs Monaten Höchststrafe schließt aus. -/
theorem wach_sechs_monate_ausschluss :
    ausschlussFestgestellt { musterVerurteilt with hoechstStrafeMonate := 6 } = true := by decide

/-- **Beispiel (Tilgung):** Ist die Strafe getilgt, schließt die Verurteilung nicht aus. -/
theorem wach_getilgt_kein_ausschluss :
    ausschlussFestgestellt { musterVerurteilt with getilgt := true } = false := by decide

/-- **Beispiel (Verlangensdelikt):** Eine nur auf Verlangen verfolgte Tat schließt nicht aus. -/
theorem wach_verlangensdelikt_kein_ausschluss :
    ausschlussFestgestellt { musterVerurteilt with nurAufVerlangen := true } = false := by decide

/-- **Satz (Ausschluss schlägt offen):** Steht ein Ausschluss nach § 2 Abs 2 fest, ist das Ergebnis `nein`, wie offen die
    Wertungen auch sind (in der gelesenen Fassung). -/
theorem wach_ausschluss_schlaegt_offen (d : Datum) (b : Bewerber) (hd : inFassung d = true) (h : ausgeschlossen b = true) :
    voraussetzungen d b = nein := by
  unfold voraussetzungen
  simp [hd, h]

/-- **Beispiel (nicht leer, Ergebnis `nein`):** Die Verurteilung schließt die Bewerberin aus, auch wenn alle Wertungen `ja` sind. -/
theorem wach_beispiel_ausgeschlossen :
    voraussetzungen ⟨2026, 12, 31⟩ { musterBewerberJa with verurteilungen := [musterVerurteilt] } = nein := by decide

/-- **Beispiel (nicht leer, Ergebnis `ja`):** Ohne Ausschluss und mit allen Wertungen `ja` ist dem Satz nichts entgegen. -/
theorem wach_beispiel_ja :
    voraussetzungen ⟨2026, 12, 31⟩ musterBewerberJa = ja := by decide

/-- **Beispiel (Ausnahme nach Abs 4):** Ohne Staatsbürgerschaft, aber mit der Ausnahme, schließt der Satz nicht aus. -/
theorem wach_ausnahme_abs4_kein_nein :
    voraussetzungen ⟨2026, 12, 31⟩ { musterBewerber with staatsbuerger := false, ausnahmeAbs4 := true } = offen := by decide

/-- **Beispiel (Ergebnis `offen`):** Ohne Eingaben zu den Wertungen bleibt das Ergebnis offen. -/
theorem wach_beispiel_offen :
    voraussetzungen ⟨2026, 12, 31⟩ musterBewerber = offen := by decide

/-- **Beispiel (Stichtag):** Vor 2002 ist die Vorfassung nicht gelesen; auch der Ausschluss liefert `offen`. -/
theorem wach_vor_2002_offen :
    voraussetzungen ⟨2001, 12, 31⟩ { musterBewerber with verurteilungen := [musterVerurteilt] } = offen := by decide

/-- **Beispiel (Enthebung):** Ist eine Voraussetzung weggefallen, ist die Enthebung zu verfügen, auch ohne Verstoß. -/
theorem wach_enthebung_weggefallen :
    enthebungPflicht ⟨2026, 12, 31⟩ true offen = ja := by decide

/-- **Beispiel (Enthebung):** Ohne Wegfall entscheidet der Verstoß; ein `nein` bleibt `nein`. -/
theorem wach_enthebung_ohne_verstoss :
    enthebungPflicht ⟨2026, 12, 31⟩ false nein = nein := by decide

/-- **Beispiel (Untersagung):** Ohne Verfahren nach § 2 Abs 2 gibt es keine vorläufige Untersagung. -/
theorem wach_untersagung_ohne_verfahren :
    untersagungMoeglich ⟨2026, 12, 31⟩ false ja = nein := by decide

/-- **Beispiel (Untersagung):** Im Verfahren entscheidet die Notwendigkeit. -/
theorem wach_untersagung_im_verfahren :
    untersagungMoeglich ⟨2026, 12, 31⟩ true offen = offen := by decide

end AustrianLawLean.SbgWacheorganeG
