import AustrianLawLean.KlGG.Kuendigung
import AustrianLawLean.KlGG.Pachtzins

/-!
# Kleingartengesetz: Allaussagen zu den Rückstands- und Rückforderungsfristen

Keine Rechtsauskunft. Siehe README.

Quelle: die Module `KlGG/Kuendigung.lean` (§ 6 Abs 2 lit d, § 12 Abs 2 lit a; NOR12146551, NOR12146557) und `KlGG/Pachtzins.lean`
(§ 5 Abs 4, § 11 Abs 5 und 6; NOR12146550, NOR12146556). Der Gesetzestext steht dort wörtlich; dieses
Modul ändert keine Definition und fügt nur Sätze hinzu.

Die Module `Kuendigung` und `Pachtzins` zeigen ihre Fristen an Einzelwerten. Hier steht, was **für jedes gültige Datum ab 2000**
gilt (die Datumsrechnung `Datum.plusMonate_mono` verlangt ein gültiges Datum ab 2000; für Zeiträume davor sagt das Modul nichts):

* Die Frist ist monoton in der Zahl der Monate (`rueckstand_ja_mono_monate`): Dauert der Rückstand nach einer Mahnung länger als drei Monate, dann bei gleicher Mahnung und gleichem Stichtag auch länger als einen Monat (`generalpaechter_ja_dann_unterpaechter_ja`); die Umkehrung gilt nicht (Beispiel dort).
* Die Frist ist monoton im Beginn (`rueckstand_ja_mono_mahnung`): Eine frühere Mahnung lässt den Rückstand nie später „länger als“ werden.
* Sie ist monoton im Stichtag (`rueckstand_ja_mono_stichtag`): Was am Stichtag „länger als“ dauert, tut es danach weiter.
* Bei gleichem Leistungstag endet die Jahresfrist der Ablöse nie nach der Dreijahresfrist des Unterpachtzinses (`abloese_ja_dann_pachtzins_ja`); beides sind getrennte Ansprüche.
* Die Lesart § 902 ABGB (gleicher Kalendertag, Klemmregel) für `plusJahre` und `plusMonate` übernehmen die Ausgangsmodule.

Alle Sätze gelten für jede Verschiebungsregel `r` und jeden Kalender `k`, auch bei offener Notifikation des Karfreitags:
Die Aussagen über `ja` und `nein` sind dort die sicheren Enden (`Fristende.Ende.rechtzeitig`), `offen` bleibt dazwischen.

## Befunde
* Für jedes gültige Datum ab 2000 und jede Verschiebungsregel: `ja` der Dreimonatsfrist (Generalpächter) folgt `ja` der Einmonatsfrist
  (Unterpächter), `nein` der Einmonatsfrist folgt `nein` der Dreimonatsfrist; ebenso Ablöse (ein Jahr) gegen Pachtzins (drei Jahre).
* Gegenbeispiel zur Umkehrung: `rueckstand_umkehrung_gilt_nicht`.

## Nicht modelliert
Der Fristbeginn ab Fälligkeit (`rueckstandUeberFristW`) bleibt wie dort offene Lesart; die Sätze unten betreffen die Lesart ab Mahnung
(`rueckstandUeberFrist`), die Lesart ab Fälligkeit ergibt sich durch Einsetzen der Fälligkeit als `mahnung`.
Ein Satz über die Hemmung der Rückforderungsfrist fehlt, weil das Modell keine Hemmung kennt (siehe `KlGG/Pachtzins.lean`).
-/

-- Modultabelle: §§ 5, 6, 11, 12 KlGG, Allaussagen zu Rückstands- und Rückforderungsfristen | `generalpaechter_ja_dann_unterpaechter_ja`, `abloese_ja_dann_pachtzins_ja`

namespace AustrianLawLean.KlGG.FristenAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KlGG.Kuendigung
open AustrianLawLean.KlGG.Pachtzins

/-- Hilfssatz (ausgewiesen, folgt aus `Fristende.ende_mono`): Rückt das Ende nicht früher (frühestes und spätestes), so bleibt jedes `ja` von
    `Ende.rechtzeitig` ein `ja`. -/
theorem rechtzeitig_ja_mono_ende (e e' : Fristende.Ende) (tag : Nat) (hf : e.frueh ≤ e'.frueh)
    (h : e.rechtzeitig tag = .ja) : e'.rechtzeitig tag = .ja :=
  Fristende.rechtzeitig_ja_wenn_le_frueh e' tag (Nat.le_trans (Fristende.le_frueh_of_rechtzeitig_ja e tag h) hf)

/-- Hilfssatz (ausgewiesen): Rückt das Ende nicht früher, so bleibt jedes `nein` des späteren Endes ein `nein` des früheren. -/
theorem rechtzeitig_nein_mono_ende (e e' : Fristende.Ende) (tag : Nat) (hfs : e.frueh ≤ e.spaet) (hs : e.spaet ≤ e'.spaet)
    (h : e'.rechtzeitig tag = .nein) : e.rechtzeitig tag = .nein :=
  Fristende.rechtzeitig_nein_wenn_spaet_lt e tag hfs (Nat.lt_of_le_of_lt hs (Fristende.spaet_lt_of_rechtzeitig_nein e' tag h))

/-- **Mehr Monate, späteres Ende (für jedes gültige Datum ab 2000):** Das Ende einer Frist von `n'` Monaten ab `beginn` liegt weder
    im frühesten noch im spätesten möglichen Fall vor dem einer Frist von `n ≤ n'` Monaten (`fristEndeAb`). Folgt aus
    `Datum.plusMonate_mono_monate` und `Fristende.ende_mono`. -/
theorem fristEndeAb_mono_monate (r : Fristende.Regel) (k : Fristende.Fristkalender) (beginn : Datum) (n n' : Nat)
    (hd : beginn.gueltig = true) (h2000 : 2000 ≤ beginn.jahr) (h : n ≤ n') :
    (fristEndeAb r k beginn n).frueh ≤ (fristEndeAb r k beginn n').frueh ∧
    (fristEndeAb r k beginn n).spaet ≤ (fristEndeAb r k beginn n').spaet :=
  Fristende.ende_mono r k _ _ (Datum.plusMonate_mono_monate beginn n n' hd h2000 h)

/-- **Je länger die Frist, desto später „länger als“ (für jede Zahl von Monaten):** Dauert der Rückstand nach einer Mahnung länger als
    `n'` Monate (`ja`), dann auch länger als `n ≤ n'` Monate. Das Ende der längeren Frist ist nie früher, und das `ja` bleibt bis dahin. -/
theorem rueckstand_ja_mono_monate (r : Fristende.Regel) (k : Fristende.Fristkalender) (mahnung stichtag : Datum) (n n' : Nat)
    (hd : mahnung.gueltig = true) (h2000 : 2000 ≤ mahnung.jahr) (h : n ≤ n')
    (hja : rueckstandUeberFrist r k mahnung stichtag n' = .ja) :
    rueckstandUeberFrist r k mahnung stichtag n = .ja := by
  have hn : (fristEndeAb r k mahnung n').rechtzeitig stichtag.toTag = .nein := by
    revert hja; unfold rueckstandUeberFrist
    cases (fristEndeAb r k mahnung n').rechtzeitig stichtag.toTag <;> simp [Wertung.nicht]
  have hn' := rechtzeitig_nein_mono_ende (fristEndeAb r k mahnung n) (fristEndeAb r k mahnung n') stichtag.toTag
    (Fristende.ende_frueh_le_spaet _ _ _) (fristEndeAb_mono_monate r k mahnung n n' hd h2000 h).2 hn
  unfold rueckstandUeberFrist; rw [hn']; rfl

/-- Das Gegenstück: Ist der Rückstand nach einer Mahnung noch nicht länger als `n` Monate (`nein`), dann auch nicht länger als
    `n' ≥ n` Monate. -/
theorem rueckstand_nein_mono_monate (r : Fristende.Regel) (k : Fristende.Fristkalender) (mahnung stichtag : Datum) (n n' : Nat)
    (hd : mahnung.gueltig = true) (h2000 : 2000 ≤ mahnung.jahr) (h : n ≤ n')
    (hnein : rueckstandUeberFrist r k mahnung stichtag n = .nein) :
    rueckstandUeberFrist r k mahnung stichtag n' = .nein := by
  have hn : (fristEndeAb r k mahnung n).rechtzeitig stichtag.toTag = .ja := by
    revert hnein; unfold rueckstandUeberFrist
    cases (fristEndeAb r k mahnung n).rechtzeitig stichtag.toTag <;> simp [Wertung.nicht]
  have hn' := rechtzeitig_ja_mono_ende _ _ stichtag.toTag (fristEndeAb_mono_monate r k mahnung n n' hd h2000 h).1 hn
  unfold rueckstandUeberFrist; rw [hn']; rfl

/-- Beispiele zu `fristEndeAb_mono_monate`, `rueckstand_ja_mono_monate` und `rueckstand_nein_mono_monate` mit der Mahnung vom 15. Jänner 2027. -/
example : (fristEndeAb .zivilrecht Pachtzins.beispielKalender ⟨2027, 1, 15⟩ 1).frueh ≤
    (fristEndeAb .zivilrecht Pachtzins.beispielKalender ⟨2027, 1, 15⟩ 3).frueh :=
  (fristEndeAb_mono_monate _ _ _ 1 3 (by decide) (by decide) (by decide)).1
example : rueckstandUeberFrist .zivilrecht Pachtzins.beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ 2 = .ja :=
  rueckstand_ja_mono_monate _ _ _ _ 2 3 (by decide) (by decide) (by decide) (by decide)
example : rueckstandUeberFrist .zivilrecht Pachtzins.beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 2, 15⟩ 3 = .nein :=
  rueckstand_nein_mono_monate _ _ _ _ 1 3 (by decide) (by decide) (by decide) (by decide)

/-- **§ 6 Abs 2 lit d gegen § 12 Abs 2 lit a, für jedes Datum:** Dauert der Rückstand eines Generalpächters nach der Mahnung länger als
    drei Monate (`ja`), dann bei gleicher Mahnung der eines Unterpächters länger als einen Monat. Die Umkehrung gilt nicht
    (`rueckstand_umkehrung_gilt_nicht`). Gilt für jede Verschiebungsregel; die Lesart zum Fristbeginn (ab der Mahnung) ist die von
    `rueckstandUeberFrist`. Ergänzt den Beispielsatz `rueckstandsfrist_beispiele` aus `KlGG/Kuendigung.lean` durch den
    Allsatz. -/
theorem generalpaechter_ja_dann_unterpaechter_ja (r : Fristende.Regel) (k : Fristende.Fristkalender) (mahnung stichtag : Datum)
    (hd : mahnung.gueltig = true) (h2000 : 2000 ≤ mahnung.jahr)
    (h : generalpaechterRueckstandUeberFrist r k mahnung stichtag = .ja) :
    unterpaechterRueckstandUeberFrist r k mahnung stichtag = .ja :=
  rueckstand_ja_mono_monate r k mahnung stichtag 1 3 hd h2000 (by decide) h

/-- Die Gegenrichtung der Allaussage: Ist der Rückstand des Unterpächters noch nicht länger als einen Monat (`nein`), dann ist es der des
    Generalpächters bei gleicher Mahnung auch nicht länger als drei Monate. -/
theorem unterpaechter_nein_dann_generalpaechter_nein (r : Fristende.Regel) (k : Fristende.Fristkalender) (mahnung stichtag : Datum)
    (hd : mahnung.gueltig = true) (h2000 : 2000 ≤ mahnung.jahr)
    (h : unterpaechterRueckstandUeberFrist r k mahnung stichtag = .nein) :
    generalpaechterRueckstandUeberFrist r k mahnung stichtag = .nein :=
  rueckstand_nein_mono_monate r k mahnung stichtag 1 3 hd h2000 (by decide) h

/-- **Die Umkehrung gilt nicht:** Mahnung am 15. Jänner 2027, Stichtag 1. März 2027: Der Rückstand des Unterpächters dauert länger als
    einen Monat, der des Generalpächters noch nicht länger als drei. -/
theorem rueckstand_umkehrung_gilt_nicht :
    unterpaechterRueckstandUeberFrist .zivilrecht Pachtzins.beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 3, 1⟩ = .ja ∧
    generalpaechterRueckstandUeberFrist .zivilrecht Pachtzins.beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 3, 1⟩ = .nein := by
  decide

/-- Beispiel zu `generalpaechter_ja_dann_unterpaechter_ja`: Mahnung am 15. Jänner 2027, Stichtag 16. April 2027 (die drei Monate
    enden am Donnerstag, 15. April). -/
example : unterpaechterRueckstandUeberFrist .zivilrecht Pachtzins.beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = .ja :=
  generalpaechter_ja_dann_unterpaechter_ja _ _ _ _ (by decide) (by decide) (by decide)

/-- Beispiel zu `unterpaechter_nein_dann_generalpaechter_nein`: Mahnung am 15. Jänner 2027, Stichtag 15. Februar 2027 (der Monat
    endet am Montag, 15. Februar). -/
example : generalpaechterRueckstandUeberFrist .zivilrecht Pachtzins.beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 2, 15⟩ = .nein :=
  unterpaechter_nein_dann_generalpaechter_nein _ _ _ _ (by decide) (by decide) (by decide)

/-- **Monotonie im Stichtag:** Dauert der Rückstand am Stichtag länger als `n` Monate (`ja`), dann an jedem späteren Tag auch. Was
    nach dem Ende der Frist feststeht, wird nicht wieder offen. -/
theorem rueckstand_ja_mono_stichtag (r : Fristende.Regel) (k : Fristende.Fristkalender) (mahnung stichtag stichtag' : Datum)
    (n : Nat) (h : stichtag.toTag ≤ stichtag'.toTag)
    (hja : rueckstandUeberFrist r k mahnung stichtag n = .ja) : rueckstandUeberFrist r k mahnung stichtag' n = .ja := by
  have hn : (fristEndeAb r k mahnung n).rechtzeitig stichtag.toTag = .nein := by
    revert hja; unfold rueckstandUeberFrist
    cases (fristEndeAb r k mahnung n).rechtzeitig stichtag.toTag <;> simp [Wertung.nicht]
  have hs := Fristende.spaet_lt_of_rechtzeitig_nein _ _ hn
  have hn' := Fristende.rechtzeitig_nein_wenn_spaet_lt (fristEndeAb r k mahnung n) stichtag'.toTag
    (Fristende.ende_frueh_le_spaet _ _ _) (Nat.lt_of_lt_of_le hs h)
  unfold rueckstandUeberFrist; rw [hn']; rfl

/-- Beispiel zu `rueckstand_ja_mono_stichtag`: Am 16. Februar 2027 dauert der Rückstand nach der Mahnung vom 15. Jänner länger als einen
    Monat, am 20. Februar daher auch. -/
example : unterpaechterRueckstandUeberFrist .zivilrecht Pachtzins.beispielKalender ⟨2027, 1, 15⟩ ⟨2027, 2, 20⟩ = .ja :=
  rueckstand_ja_mono_stichtag _ _ _ ⟨2027, 2, 16⟩ _ 1 (by decide) (by decide)

/-- **Monotonie im Beginn:** Liegt die Mahnung `mahnung` nicht nach `mahnung'` (beide gültig, ab 2000), dann folgt aus „länger als `n`
    Monate“ nach der späteren Mahnung dasselbe nach der früheren. Wer früher gemahnt hat, hat die Frist nie später laufen lassen. -/
theorem rueckstand_ja_mono_mahnung (r : Fristende.Regel) (k : Fristende.Fristkalender) (mahnung mahnung' stichtag : Datum) (n : Nat)
    (ha : mahnung.gueltig = true) (hb : mahnung'.gueltig = true) (h2000 : 2000 ≤ mahnung.jahr)
    (hle : Datum.le mahnung mahnung' = true)
    (hja : rueckstandUeberFrist r k mahnung' stichtag n = .ja) : rueckstandUeberFrist r k mahnung stichtag n = .ja := by
  have hn : (fristEndeAb r k mahnung' n).rechtzeitig stichtag.toTag = .nein := by
    revert hja; unfold rueckstandUeberFrist
    cases (fristEndeAb r k mahnung' n).rechtzeitig stichtag.toTag <;> simp [Wertung.nicht]
  have hm := Fristende.ende_mono r k _ _ (Datum.plusMonate_mono mahnung mahnung' n ha hb h2000 hle)
  have hn' := rechtzeitig_nein_mono_ende (fristEndeAb r k mahnung n) (fristEndeAb r k mahnung' n) stichtag.toTag
    (Fristende.ende_frueh_le_spaet _ _ _) hm.2 hn
  unfold rueckstandUeberFrist; rw [hn']; rfl

/-- Beispiel zu `rueckstand_ja_mono_mahnung`: Nach der Mahnung vom 31. Jänner 2027 endet der Monat rechnerisch am Sonntag, 28. Februar, und rückt
    auf Montag, 1. März; am 2. März dauert der Rückstand länger als einen Monat. Dann gilt es auch für die frühere Mahnung vom 30. Jänner. -/
example : unterpaechterRueckstandUeberFrist .zivilrecht Pachtzins.beispielKalender ⟨2027, 1, 30⟩ ⟨2027, 3, 2⟩ = .ja :=
  rueckstand_ja_mono_mahnung _ _ _ ⟨2027, 1, 31⟩ _ 1 (by decide) (by decide) (by decide) (by decide) (by decide)

/-! ## Rückforderung: Ablöse (ein Jahr) gegen überhöhten Pachtzins (drei Jahre) -/

/-- **Ein Jahr gegen drei Jahre, für jeden Leistungstag ab 2000 und jeden Stichtag:** Ist die überhöhte Ablöse am Stichtag noch rückforderbar
    (`ja`), dann ist es ein überhöhter Unterpachtzins aus einer Leistung am selben Tag auch (zwei getrennte Ansprüche, verglichen werden nur die Fristen) (§ 11 Abs 5 Satz 2 gegen § 5 Abs 4 Satz 1 und § 11 Abs 6 Satz 1). Das
    Modell rechnet beide Fristen von der Leistung an (`plusJahre`), die dreijährige endet also nie früher. -/
theorem abloese_ja_dann_pachtzins_ja (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung stichtag : Datum)
    (hd : leistung.gueltig = true) (h2000 : 2000 ≤ leistung.jahr)
    (h : abloeseRueckforderbar r k leistung stichtag = .ja) : pachtzinsRueckforderbar r k leistung stichtag = .ja := by
  have hm := Fristende.ende_mono r k (Datum.plusJahre leistung 1).toTag (Datum.plusJahre leistung 3).toTag
    (Datum.plusMonate_mono_monate leistung 12 36 hd h2000 (by decide))
  exact rechtzeitig_ja_mono_ende _ _ _ hm.1 h

/-- Die Gegenrichtung im Modell ohne Hemmung (§ 5 Abs 4 Satz 2, § 11 Abs 6 Satz 2 nicht modelliert, in der Wirklichkeit kann ein `nein` des Pachtzinses durch Hemmung ein `ja` sein): Ist der überhöhte Pachtzins am Stichtag nicht mehr rückforderbar (`nein`), dann auch nicht mehr die Ablöse. -/
theorem pachtzins_nein_dann_abloese_nein (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung stichtag : Datum)
    (hd : leistung.gueltig = true) (h2000 : 2000 ≤ leistung.jahr)
    (h : pachtzinsRueckforderbar r k leistung stichtag = .nein) : abloeseRueckforderbar r k leistung stichtag = .nein := by
  have hm := Fristende.ende_mono r k (Datum.plusJahre leistung 1).toTag (Datum.plusJahre leistung 3).toTag
    (Datum.plusMonate_mono_monate leistung 12 36 hd h2000 (by decide))
  exact rechtzeitig_nein_mono_ende _ _ _ (Fristende.ende_frueh_le_spaet _ _ _) hm.2 h

/-- Beispiel zu `abloese_ja_dann_pachtzins_ja`: Leistung am 10. Mai 2027, Stichtag 10. Mai 2028: beides rückforderbar. -/
example : pachtzinsRueckforderbar .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 10⟩ ⟨2028, 5, 10⟩ = .ja :=
  abloese_ja_dann_pachtzins_ja _ _ _ _ (by decide) (by decide) (by decide)

/-- Beispiel zu `pachtzins_nein_dann_abloese_nein`: Leistung am 10. Mai 2027, Stichtag 11. Mai 2030: nichts mehr rückforderbar. -/
example : abloeseRueckforderbar .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 10⟩ ⟨2030, 5, 11⟩ = .nein :=
  pachtzins_nein_dann_abloese_nein _ _ _ _ (by decide) (by decide) (by decide)

end AustrianLawLean.KlGG.FristenAllaussagen
