import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärnten: Beschlagnahme, Einziehung und Herausgabe von Spielautomaten (§§ 25 bis 27 K-SGAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 20000248, geltende Fassung am 29. Dezember 2026. Dokumentnummern:
§ 25 `LKT40008406` (seit 6. Dezember 2012), § 26 `LKT40009899` (seit 25. Juni 2014), § 27 `LKT40008404` (seit 6. Dezember 2012).

Zitate (wörtlich, gekürzt mit …):
* **§ 25 Abs 1** (LKT40008406): „Die Behörde darf die Beschlagnahme von Spielautomaten anordnen, sofern der begründete Verdacht besteht, dass fortgesetzt oder wiederholt gegen eine oder mehrere Bestimmungen des §34 Abs. 1 verstoßen wird.“
* **§ 25 Abs 3** (LKT40008406): „Soweit nach der vorläufigen Beschlagnahme der Aufsteller und der Betreiber des Spielautomaten binnen vier Wochen nicht ermittelt werden kann oder sich dieser nicht binnen vier Wochen meldet oder der Aufsteller und Betreiber des Spielautomaten zwar bekannt, aber unbekannten Aufenthaltes ist, kann auf die Beschlagnahme selbständig erkannt werden, wenn im Übrigen die Voraussetzungen dafür vorliegen.“
* **§ 26 Abs 1** (LKT40009899): „Spielautomaten, mit denen gegen eine oder mehrere Bestimmungen des § 34 Abs. 1 verstoßen wird, sind zur Verhinderung weiterer Verwaltungsübertretungen gemäß einer oder mehrerer Bestimmungen des § 34 Abs. 1 einzuziehen, es sei denn, der Verstoß war geringfügig.“
* **§ 26 Abs 3** (LKT40009899): „Eingezogene Spielautomaten sind nach Rechtskraft der Einziehung binnen Jahresfrist von der Behörde nachweislich zu vernichten.“
* **§ 27 Abs 1** (LKT40008404): „Beschlagnahmte Spielautomaten, die nicht eingezogen werden und die auch nicht gemäß § 17 Abs. 1 oder Abs. 2 des Verwaltungsstrafgesetzes 1991 – VStG, BGBl. Nr. 52/1991, für verfallen erklärt werden können, sind dem Aufsteller und Betreiber eines Spielautomaten dann herauszugeben, sofern dieser nicht wegen einer Verwaltungsübertretung gemäß einer oder mehreren Bestimmungen des § 34 Abs. 1 innerhalb der letzten fünf Jahre bestraft worden ist.“
* **§ 27 Abs 2** (LKT40008404): „Sind beschlagnahmte Spielautomaten gemäß Abs. 1 innerhalb eines Zeitraumes von drei Jahren nach Rechtskraft der Bestrafung niemandem herauszugeben, so gehen sie in das Eigentum des Landes über.“
* **§ 27 Abs 3** (LKT40008404): „Geld, das sich in beschlagnahmten Spielautomaten befindet, ist zunächst zur Tilgung von fälligen Abgabenforderungen des Landes und sodann von offenen Geldstrafen des Aufstellers und Betreibers des Spielautomaten zu verwenden, ansonsten auszufolgen.“

## Geltungsbeginn

Jede Funktion mit einem Tag antwortet `none` für Tage, an denen die modellierte Fassung noch nicht galt: § 25 und § 27 bis
5. Dezember 2012, § 26 bis 24. Juni 2014. Die frühere Fassung des § 26 ist nicht modelliert.

## Lesarten

* **„darf“ (§ 25 Abs 1) und „kann“ (Abs 3):** Ermessen; `ja` heißt, dass die Voraussetzung erfüllt ist und die Behörde darf.
* **Vier Wochen** (§ 25 Abs 3): ab der vorläufigen Beschlagnahme, Ende am gleichen Wochentag (§ 32 Abs 2 AVG), bei Samstag,
  Sonntag, Feiertag, Karfreitag oder 24. Dezember am nächsten Werktag (§ 33 Abs 2 AVG). Selbständig erkannt werden kann erst
  danach. Berührt der Zeitraum den 22. März bis 30. April 2020 (COVID-19-VwBG), antwortet das Modell `none`.
* **„geringfügig“** (§ 26 Abs 1) ist eine Wertung.
* **„binnen Jahresfrist“** (§ 26 Abs 3): bis zum Jahrestag der Rechtskraft; ob er sich von einem freien Tag auf den nächsten
  Werktag verschiebt, ist offen. Die Pflicht zum Vernichten besteht danach fort.
* **„innerhalb der letzten fünf Jahre“** (§ 27 Abs 1): vom Tag der Entscheidung über die Herausgabe zurück; eine Bestrafung
  am Tag genau fünf Jahre davor zählt noch mit.
* **„nicht … für verfallen erklärt werden können“** (§ 27 Abs 1): Eingabe.
* **§ 27 Abs 2:** Das Eigentum geht über, wenn drei Jahre nach Rechtskraft der Bestrafung abgelaufen sind und in dieser Zeit
  niemandem herauszugeben war (Eingabe).

## Befunde

* **Wer in den letzten fünf Jahren bestraft wurde, bekommt den Automaten nach § 27 Abs 1 nicht heraus**
  (`krnt_keine_herausgabe_nach_strafe`).
* **Vom Geld im Automaten werden zuerst Abgaben, dann Strafen getilgt; der Rest ist auszufolgen, nichts geht verloren**
  (`krnt_geld_aufteilung_vollstaendig`).

## Rechtsprechung

Abgefragt am 30. Dezember 2026: RIS-Normsuche „K-SGAG“ bei OGH, VwGH und VfGH (je kein Treffer), Wortsuche nach dem Gesetzestitel
bei VwGH (14 Treffer, die zehn neuesten gelesen oder durchsucht) und nach „K-SGAG“ beim LVwG (5 Treffer).
Zu §§ 25 bis 27 wurde dabei keine Entscheidung gefunden; die Lesarten sind Lesarten des Wortlauts.

## Nicht modelliert

* § 25 Abs 2 (vorläufige Beschlagnahme aus eigener Macht, Bescheinigung, Anzeige, Hinweise), Abs 3 Satz 1 und 3 (Verfahren, öffentliche Bekanntmachung),
  Abs 4 (amtliche Verwahrung).
* § 26 Abs 2 (selbständiger Bescheid, Zustellung, Berufung).
* § 27 Abs 1 Satz 2 (Hinweis bei der Herausgabe).
* § 17 VStG (Verfall) selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25 bis 27 K-SGAG: Beschlagnahme, Einziehung, Herausgabe, Geld im Automaten | `krnt_keine_herausgabe_nach_strafe`, `krnt_geld_aufteilung_vollstaendig`

namespace AustrianLawLean.KrntSpAG.Massnahmen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- § 25 und § 27 gelten seit diesem Tag unverändert. -/
def giltAb25 : Datum := ⟨2012, 12, 6⟩

/-- § 26 gilt in der modellierten Fassung seit diesem Tag. -/
def giltAb26 : Datum := ⟨2014, 6, 25⟩

/-! ## § 25: Beschlagnahme -/

/-- § 25 Abs 1: Darf die Behörde die Beschlagnahme anordnen? `verdacht`: begründeter Verdacht fortgesetzten oder wiederholten
Verstoßes gegen § 34 Abs 1. -/
def beschlagnahmeZulaessig (tag : Datum) (verdacht : Wertung) : Option Wertung :=
  if Datum.le giltAb25 tag then some verdacht else none

/-- Ohne begründeten Verdacht darf sie nicht. -/
example : beschlagnahmeZulaessig ⟨2025, 1, 1⟩ .nein = some .nein ∧ beschlagnahmeZulaessig ⟨2012, 12, 5⟩ .ja = none := by
  decide +kernel

/-- Berührt die vierwöchige Frist den Zeitraum des COVID-19-VwBG (22. März bis 30. April 2020)? -/
def beruehrt2020 (beschlagnahme : Datum) : Bool :=
  Datum.le beschlagnahme ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (fristendeAvg33 (Datum.plusTage beschlagnahme 28))

/-- Letzter Tag der vier Wochen nach der vorläufigen Beschlagnahme. -/
def meldefristEnde (beschlagnahme : Datum) : Datum :=
  fristendeAvg33 (Datum.plusTage beschlagnahme 28)

/-- Stand nach der vorläufigen Beschlagnahme. -/
structure Lage where
  beschlagnahme : Datum
  /-- Aufsteller und Betreiber sind binnen vier Wochen ermittelt. -/
  ermittelt : Bool
  /-- Aufsteller und Betreiber haben sich binnen vier Wochen gemeldet. -/
  gemeldet : Bool
  /-- Bekannt, aber unbekannten Aufenthalts. -/
  unbekannterAufenthalt : Bool
  /-- Die übrigen Voraussetzungen der Beschlagnahme liegen vor. -/
  uebrigeVoraussetzungen : Wertung

/-- § 25 Abs 3: Kann am Tag `tag` selbständig auf die Beschlagnahme erkannt werden? Nicht ermittelbar oder nicht gemeldet gilt
erst, wenn die vier Wochen abgelaufen sind; der unbekannte Aufenthalt braucht keine Frist. -/
def Lage.selbstaendigErkennbar (l : Lage) (tag : Datum) : Option Wertung :=
  if ¬ Datum.le giltAb25 l.beschlagnahme ∨ beruehrt2020 l.beschlagnahme ∨ Datum.lt tag l.beschlagnahme then none
  else
    let abgelaufen := Datum.lt (meldefristEnde l.beschlagnahme) tag
    let grund := l.unbekannterAufenthalt || (abgelaufen && (!l.ermittelt || !l.gemeldet))
    some (Wertung.und (Wertung.ofBool grund) l.uebrigeVoraussetzungen)

/-- Beschlagnahme am 2. März 2026 (Montag): Die vier Wochen enden am 30. März; am 30. kann noch nicht, am 31. kann erkannt
werden. Ist der Betreiber bekannt, aber unbekannten Aufenthalts, sofort. -/
example :
    let l : Lage := ⟨⟨2026, 3, 2⟩, true, false, false, .ja⟩
    l.selbstaendigErkennbar ⟨2026, 3, 30⟩ = some .nein ∧ l.selbstaendigErkennbar ⟨2026, 3, 31⟩ = some .ja ∧
    { l with unbekannterAufenthalt := true }.selbstaendigErkennbar ⟨2026, 3, 3⟩ = some .ja ∧
    { l with gemeldet := true }.selbstaendigErkennbar ⟨2026, 5, 1⟩ = some .nein := by
  decide +kernel

/-- Fällt der letzte Tag auf einen Samstag (Beschlagnahme am 7. März 2026), endet die Frist erst am Montag, 6. April, der der
Ostermontag ist, also am Dienstag, 7. April. -/
example : meldefristEnde ⟨2026, 3, 7⟩ = ⟨2026, 4, 7⟩ := by decide +kernel

/-- Im Frühjahr 2020 rechnet das Modell nicht, auch nicht, wenn der 28. Tag (Samstag, 21. März 2020) erst durch die Verschiebung
in die Zeit ab 22. März fällt. Ein Tag vor der Beschlagnahme ist keine Lage. -/
example : (Lage.mk ⟨2020, 3, 10⟩ false false false .ja).selbstaendigErkennbar ⟨2020, 8, 1⟩ = none ∧
    (Lage.mk ⟨2020, 2, 22⟩ false false false .ja).selbstaendigErkennbar ⟨2020, 3, 24⟩ = none ∧
    (Lage.mk ⟨2020, 5, 4⟩ false false false .ja).selbstaendigErkennbar ⟨2020, 8, 1⟩ = some .ja ∧
    (Lage.mk ⟨2020, 5, 4⟩ false false true .ja).selbstaendigErkennbar ⟨2020, 5, 3⟩ = none := by
  decide +kernel

/-! ## § 26: Einziehung -/

/-- § 26 Abs 1: Ist ein Automat einzuziehen? `verstoss`: mit ihm wird gegen § 34 Abs 1 verstoßen. -/
def einzuziehen (tag : Datum) (verstoss geringfuegig : Wertung) : Option Wertung :=
  if Datum.le giltAb26 tag then some (Wertung.und verstoss (Wertung.nicht geringfuegig)) else none

/-- Ein geringfügiger Verstoß führt nicht zur Einziehung. -/
theorem krnt_geringfuegig_nicht_einziehen (tag : Datum) (ht : Datum.le giltAb26 tag = true) (verstoss : Wertung) :
    einzuziehen tag verstoss .ja = some .nein := by
  cases verstoss <;> simp [einzuziehen, ht, Wertung.und, Wertung.nicht]

example : einzuziehen ⟨2025, 1, 1⟩ .ja .ja = some .nein :=
  krnt_geringfuegig_nicht_einziehen _ (by decide +kernel) _

example : einzuziehen ⟨2025, 1, 1⟩ .ja .nein = some .ja ∧ einzuziehen ⟨2025, 1, 1⟩ .ja .offen = some .offen ∧
    einzuziehen ⟨2014, 6, 24⟩ .ja .nein = none := by
  decide +kernel

/-- § 26 Abs 3: Ist eine Vernichtung am Tag `tag` noch innerhalb der Jahresfrist nach Rechtskraft der Einziehung? Fällt der
Jahrestag auf einen freien Tag, ist bis zum nächsten Werktag `offen`. -/
def vernichtungInFrist (k : Fristkalender) (rechtskraft tag : Datum) : Option Wertung :=
  if Datum.le giltAb26 rechtskraft then
    let rechnerisch := (Datum.plusJahre rechtskraft 1).toTag
    some ((Ende.aus rechnerisch (Regel.avg33.ende k rechnerisch).spaet).rechtzeitig tag.toTag)
  else none

/-- Rechtskraft 10. März 2025: Der 10. März 2026 (Dienstag) ist der letzte Tag. Rechtskraft 14. März 2025: Der Jahrestag ist ein
Samstag, am Montag ist es `offen`. -/
example : vernichtungInFrist (argKalender .offen) ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ = some .ja ∧
    vernichtungInFrist (argKalender .offen) ⟨2025, 3, 10⟩ ⟨2026, 3, 11⟩ = some .nein ∧
    vernichtungInFrist (argKalender .offen) ⟨2025, 3, 14⟩ ⟨2026, 3, 16⟩ = some .offen ∧
    vernichtungInFrist (argKalender .offen) ⟨2014, 6, 24⟩ ⟨2015, 1, 1⟩ = none := by
  decide +kernel

/-! ## § 27: Herausgabe -/

/-- Ein beschlagnahmter Automat. -/
structure Automat where
  /-- Wird oder ist der Automat eingezogen (§ 27 Abs 1: herauszugeben sind nur Automaten, ‚die nicht eingezogen werden‘)? -/
  eingezogen : Wertung
  /-- Kann nach § 17 Abs 1 oder 2 VStG für verfallen erklärt werden. -/
  verfallMoeglich : Wertung
  /-- Letzte Bestrafung des Aufstellers und Betreibers nach § 34 Abs 1, sonst `none`. -/
  letzteBestrafung : Option Datum

/-- Wurde in den letzten fünf Jahren bis zum Tag `tag` bestraft? -/
def bestraftInDenLetztenFuenfJahren (a : Automat) (tag : Datum) : Bool :=
  match a.letzteBestrafung with
  | none => false
  | some b => Datum.le tag (Datum.plusJahre b 5)

/-- § 27 Abs 1: Ist der Automat am Tag `tag` dem Aufsteller und Betreiber herauszugeben? -/
def Automat.herauszugeben (a : Automat) (tag : Datum) : Option Wertung :=
  if Datum.le giltAb25 tag then
    some (Wertung.und (Wertung.nicht a.eingezogen) (Wertung.und (Wertung.nicht a.verfallMoeglich)
      (Wertung.ofBool (!bestraftInDenLetztenFuenfJahren a tag))))
  else none

/-- Bei einer Bestrafung in den letzten fünf Jahren wird nie herausgegeben. -/
theorem krnt_keine_herausgabe_nach_strafe (a : Automat) (tag : Datum) (ht : Datum.le giltAb25 tag = true)
    (h : bestraftInDenLetztenFuenfJahren a tag = true) : a.herauszugeben tag = some .nein := by
  cases he : a.eingezogen <;> cases hv : a.verfallMoeglich <;>
    simp [Automat.herauszugeben, ht, h, he, hv, Wertung.und, Wertung.nicht, Wertung.ofBool]

example : (Automat.mk .nein .nein (some ⟨2022, 1, 1⟩)).herauszugeben ⟨2026, 1, 1⟩ = some .nein :=
  krnt_keine_herausgabe_nach_strafe _ _ (by decide +kernel) (by decide +kernel)

/-- Bestraft am 3. Mai 2021: am 3. Mai 2026 noch nicht, am 4. Mai 2026 wieder herauszugeben. -/
example :
    let a : Automat := ⟨.nein, .nein, some ⟨2021, 5, 3⟩⟩
    a.herauszugeben ⟨2026, 5, 3⟩ = some .nein ∧ a.herauszugeben ⟨2026, 5, 4⟩ = some .ja ∧
    (Automat.mk .ja .nein none).herauszugeben ⟨2026, 5, 4⟩ = some .nein ∧
    (Automat.mk .nein .offen none).herauszugeben ⟨2026, 5, 4⟩ = some .offen ∧
    a.herauszugeben ⟨2012, 1, 1⟩ = none := by
  decide +kernel

/-- § 27 Abs 2: Ist der Automat am Tag `tag` in das Eigentum des Landes übergegangen? `niemandemHerauszugeben`: in den drei
Jahren nach Rechtskraft der Bestrafung war er niemandem herauszugeben. -/
def eigentumDesLandes (rechtskraft tag : Datum) (niemandemHerauszugeben : Wertung) : Option Wertung :=
  if Datum.le giltAb25 rechtskraft then
    some (Wertung.und (Wertung.ofBool (Datum.lt (Datum.plusJahre rechtskraft 3) tag)) niemandemHerauszugeben)
  else none

example : eigentumDesLandes ⟨2022, 6, 1⟩ ⟨2025, 6, 1⟩ .ja = some .nein ∧
    eigentumDesLandes ⟨2022, 6, 1⟩ ⟨2025, 6, 2⟩ .ja = some .ja ∧
    eigentumDesLandes ⟨2022, 6, 1⟩ ⟨2025, 6, 2⟩ .nein = some .nein ∧
    eigentumDesLandes ⟨2010, 6, 1⟩ ⟨2025, 6, 2⟩ .ja = none := by
  decide +kernel

/-- Aufteilung des Geldes im Automaten in Cent. -/
structure Aufteilung where
  abgaben : Nat
  strafen : Nat
  ausfolgen : Nat
  deriving DecidableEq, Repr

/-- § 27 Abs 3: zuerst fällige Abgabenforderungen des Landes, dann offene Geldstrafen, der Rest wird ausgefolgt. -/
def geldVerwenden (geld faelligeAbgaben offeneStrafen : Nat) : Aufteilung :=
  let a := min geld faelligeAbgaben
  let s := min (geld - a) offeneStrafen
  ⟨a, s, geld - a - s⟩

/-- Die drei Teile ergeben zusammen das Geld. -/
theorem krnt_geld_aufteilung_vollstaendig (geld abgaben strafen : Nat) :
    let t := geldVerwenden geld abgaben strafen
    t.abgaben + t.strafen + t.ausfolgen = geld := by
  simp [geldVerwenden]
  omega

/-- Strafen erhalten nur, wenn die Abgaben voll getilgt sind. -/
theorem krnt_abgaben_vor_strafen (geld abgaben strafen : Nat) (h : 0 < (geldVerwenden geld abgaben strafen).strafen) :
    (geldVerwenden geld abgaben strafen).abgaben = abgaben := by
  simp [geldVerwenden] at h ⊢
  omega

example : geldVerwenden 50000 30000 40000 = ⟨30000, 20000, 0⟩ ∧ geldVerwenden 50000 60000 40000 = ⟨50000, 0, 0⟩ ∧
    geldVerwenden 90000 30000 40000 = ⟨30000, 40000, 20000⟩ := by
  decide

example : (geldVerwenden 50000 30000 40000).abgaben = 30000 := krnt_abgaben_vor_strafen _ _ _ (by decide)

end AustrianLawLean.KrntSpAG.Massnahmen
