import AustrianLawLean.Fischerei.Altersgrenze
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Vorarlberger Fischereigesetz: Erlaubnis zum Fischen und Ablauf des Fischerausweises unter 16

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 17. Dezember 2026, § 12 (`LVB40045593`), § 14 (`LVB40045594`), § 15 (`LVB40038847`); Gesetzesnummer
20000571, ‚Gesetz über die Fischerei in Binnengewässern‘, LGBl Nr 47/2000; § 12 in der Fassung LGBl Nr 80/2016
und 12/2026, § 14 in der Fassung LGBl Nr 44/2013, 80/2016 und 12/2026 (Fußnoten im RIS).

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 12 Abs 1:** „Der Fischfang in einem Fischereirevier darf, soweit er nicht vom Bewirtschafter des
  Fischereireviers selbst ausgeübt wird, nur aufgrund einer vom Bewirtschafter des Fischereireviers erteilten
  privatrechtlichen Erlaubnis ausgeübt werden.“
* **§ 12 Abs 2 Satz 1:** „Eine Erlaubnis, die länger als zwei Wochen gilt, darf nur an Personen erteilt werden, die
  zur Ausübung des Fischfangs fachlich geeignet sind und dies durch einen Fischerausweis nach § 14 nachweisen.“
* **§ 12 Abs 2 Satz 3:** „An Personen, die das siebte Lebensjahr noch nicht vollendet haben, darf keine Erlaubnis
  erteilt werden.“
* **§ 12 Abs 3:** Die Erlaubnis hat „den Zeitraum, für den sie gilt (bestimmte Tage, Wochen oder ein bestimmtes Kalenderjahr)“ zu enthalten.
* **§ 12 Abs 6 lit b:** Die Landesregierung hat durch Verordnung insbesondere festzulegen, „dass für Personen, die das 16.
  Lebensjahr noch nicht vollendet haben, sowie für Personen mit Behinderung geringere Anforderungen gelten“.
  Das ist nicht modelliert.
* **§ 14 Abs 1 Satz 1:** Die Interessenvertretung der Fischer stellt den Fischerausweis „auf Antrag“ an Personen aus, die
  die fachliche Eignung nach § 12 Abs 6 zweiter Satz nachweisen können (nicht modelliert).
* **§ 14 Abs 1 Satz 3:** „Der Fischerausweis für eine Person, die das 16. Lebensjahr noch nicht vollendet hat, verliert seine
  Gültigkeit mit Ablauf jenes Kalenderjahres, in dem das 16. Lebensjahr vollendet wird.“
* **§ 15 Abs 3 lit d und f:** Die Landesregierung kann durch Verordnung insbesondere nähere Vorschriften über die Schonzeiten und die
  Mindestfangmaße erlassen; die Maße stehen nicht im Gesetz und sind hier nicht modelliert.

## Rechtsprechung

Kein Rechtssatz des VwGH oder eines Landesverwaltungsgerichts zum Vorarlberger Fischereigesetz gefunden (RIS-Abfragen am 17. 12. 2026: Volltext „Fischerkarte“, ‚Fischereiberechtigter‘, ‚Schonzeit‘).

## Befunde

* **Unter sieben keine Erlaubnis (`erlaubnisAbs2Erfuellt_unter_sieben`):** Nach § 12 Abs 2 Satz 3 darf an Personen unter
  sieben Jahren keine Erlaubnis erteilt werden, unabhängig von Dauer, Ausweis und Behinderung.
* **Lange Erlaubnis nur mit Ausweis oder nach Satz 2 (`erlaubnisAbs2Erfuellt_lang_ohne_ausweis`,
  `erlaubnisAbs2Erfuellt_behinderung`):** Eine Erlaubnis für mehr als zwei Wochen verlangt nach § 12 Abs 2 Satz 1 den Nachweis
  der fachlichen Eignung durch den Fischerausweis; einer Person mit Behinderung, die diesen Nachweis nicht erbringen kann, darf
  sie nach Satz 2 erteilt werden, wenn sie nur in Begleitung einer fachlich geeigneten Person fischen darf. Kurze Erlaubnisse
  (nicht länger als zwei Wochen) verlangen nach dem Wortlaut von Satz 1 keinen Ausweis (`erlaubnisAbs2Erfuellt_kurz`).
* **Dauer in Tagen:** Das Modell nimmt die Geltungsdauer der Erlaubnis als Zahl der Tage (`dauerTage`); zwei Wochen sind 14 Tage
  (Annahme, § 12 Abs 3 nennt Tage, Wochen oder ein Kalenderjahr). „Länger als zwei Wochen“ ist `14 < dauerTage`: 14 Tage verlangen keinen
  Ausweis, 15 Tage schon (`erlaubnisAbs2Erfuellt_vierzehn_tage`, `erlaubnisAbs2Erfuellt_fuenfzehn_tage`).
* **Fachliche Eignung als Tatsache:** Das Modell übernimmt, ob der Ausweis vorliegt, als Parameter; ob er rechtmäßig
  ausgestellt wurde, wird nicht geprüft. Ob eine Verordnung nach § 12 Abs 6 weitere Voraussetzungen stellt, ist nicht
  geprüft; `true` heißt nur, dass § 12 Abs 2 nicht entgegensteht.
* **Ausweis unter 16 läuft zum Jahresende ab (`satz3LaesstGueltig_bis_jahresende`, `satz3LaesstGueltig_nach_jahresende`):**
  Ein Fischerausweis, der für eine Person unter 16 ausgestellt ist (Zusatz nach § 14 Abs 1 Satz 2), verliert nach Satz 3 seine Gültigkeit mit
  Ablauf des Kalenderjahres, in dem das 16. Lebensjahr vollendet wird. Das Modell rechnet das Jahr des 16. Geburtstags (`Datum.geburtstag`,
  § 902 Abs 2 ABGB); `satz3LaesstGueltig` sagt nur, dass Satz 3 den Ausweis noch nicht ablaufen lässt, nicht, dass er gültig ist (Entzug nach
  Abs 4, Antrag und Eignung sind nicht geprüft). **Lesart:** „für eine Person, die das 16. Lebensjahr noch nicht vollendet hat“ ist als der
  Ausweis gelesen, der bei der Ausstellung unter 16 war; der Wortlaut nennt den Zeitpunkt nicht. Dass Satz 3 nicht auf den Zeitpunkt der
  Prüfung abstellen kann, zeigt `pruefungszeitpunkt_liefe_nie_ab`. Ein am 16. Geburtstag ausgestellter Ausweis ist `offen`.
  **1. Jänner:** Wer am 1. Jänner geboren ist, vollendet das 16. Lebensjahr nach der Vortagsregel (VwGH 95/08/0240) schon im Jahr davor, nach
  der Geburtstagsregel erst im Jahr des 16. Geburtstags; im Jahr dazwischen ist das Ergebnis `offen`. Sonst ist das Kalenderjahr das des
  16. Geburtstags.
* **Stand ab 1. Jänner 2017 (`vbgVorStand`):** Satz 3 kam mit LGBl Nr 80/2016, in Kraft am 1. Jänner 2017 (§ 32 Abs 7). Für Stichtage davor
  und für Ausweise, die davor ausgestellt wurden, ist das Ergebnis `offen`: Eine Übergangsregel für ältere Ausweise ist nicht gefunden. Ein
  Ausstellungstag vor der Geburt oder ein Stichtag vor der Ausstellung ist widersprüchlich und ebenfalls `offen`.

## Nicht modelliert

* § 12 Abs 1 und 3 bis 5 (Erlaubnis im Revier, Inhalt, Aufzeichnungen, Mitführen) und § 14 Abs 1 Satz 1 und 2, Abs 2 und 4:
  `VbgFischG.Erlaubnis`. § 12 Abs 6 (darunter lit b: geringere Anforderungen an die fachliche Eignung unter 16) und § 14 Abs 3
  und 5 (Verordnung, Bodenseefischerei) sind nicht modelliert.
* § 15 Abs 3 bis 5 (Verordnung: Schonzeiten, Mindestfangmaße, Ausnahmen); Abs 1 und 2: `VbgFischG.Bewirtschaftung`.
-/

-- Modultabelle: Fischereigesetz §§ 12, 14 (Erlaubnis, Ablauf des Fischerausweises unter 16) | `erlaubnisAbs2Erfuellt`, `satz3LaesstGueltig`

namespace AustrianLawLean.VbgFischG

/-- § 12 Abs 2 Satz 1 bis 3: Steht § 12 Abs 2 der Erteilung der Erlaubnis nicht entgegen? `true` heißt nur das; ob eine
Verordnung nach § 12 Abs 6 weitere Voraussetzungen stellt, ist nicht geprüft. An Personen unter sieben Jahren darf keine
Erlaubnis erteilt werden (Satz 3); eine Erlaubnis, die länger als zwei Wochen gilt (`14 < dauerTage`), braucht den
Fischerausweis (Satz 1; `fischerausweis` meint einen Ausweis, der nach § 14 Abs 1 Satz 3 nicht abgelaufen ist, siehe
`satz3LaesstGueltig`), außer bei einer Person mit Behinderung, die die fachliche Eignung nicht durch einen Fischerausweis
nachweisen kann und deren Erlaubnis das Fischen nur in Begleitung einer fachlich geeigneten Person zulässt
(`behinderungMitBegleitung`, Satz 2). `alter` in vollendeten Jahren; `dauerTage`: Geltungsdauer der Erlaubnis in Tagen (zwei Wochen
sind 14 Tage, Annahme); alle Eingaben sind Tatsachen ohne Voreinstellung. -/
def erlaubnisAbs2Erfuellt (alter dauerTage : Nat) (fischerausweis behinderungMitBegleitung : Bool) : Bool :=
  decide (7 ≤ alter) && (!decide (14 < dauerTage) || fischerausweis || behinderungMitBegleitung)

/-- § 12 Abs 2 Satz 3: unter sieben Jahren keine Erlaubnis, auch nicht nach Satz 2 (ausgewiesen: entfaltet die Definition). -/
theorem erlaubnisAbs2Erfuellt_unter_sieben (alter d : Nat) (f b : Bool) (h : alter < 7) :
    erlaubnisAbs2Erfuellt alter d f b = false := by
  have h3 : ¬ 7 ≤ alter := by omega
  simp [erlaubnisAbs2Erfuellt, h3]

/-- § 12 Abs 2 Satz 1: eine Erlaubnis für länger als zwei Wochen (mehr als 14 Tage) ohne Ausweis ist ab sieben ausgeschlossen, wenn nicht
Satz 2 greift (ausgewiesen: entfaltet die Definition). -/
theorem erlaubnisAbs2Erfuellt_lang_ohne_ausweis (alter d : Nat) (h : 7 ≤ alter) (hd : 14 < d) :
    erlaubnisAbs2Erfuellt alter d false false = false := by
  simp [erlaubnisAbs2Erfuellt, h, hd]

/-- § 12 Abs 2 Satz 2: einer Person mit Behinderung darf ab sieben auch eine lange Erlaubnis ohne Ausweis erteilt werden, wenn
sie nur in Begleitung fischen darf (ausgewiesen: entfaltet die Definition). -/
theorem erlaubnisAbs2Erfuellt_behinderung (alter d : Nat) (h : 7 ≤ alter) :
    erlaubnisAbs2Erfuellt alter d false true = true := by
  simp [erlaubnisAbs2Erfuellt, h]

/-- Kurze Erlaubnisse (nicht länger als zwei Wochen, höchstens 14 Tage) verlangen nach § 12 Abs 2 Satz 1 keinen Ausweis; ab sieben
(ausgewiesen: entfaltet die Definition). -/
theorem erlaubnisAbs2Erfuellt_kurz (alter d : Nat) (f b : Bool) (h : 7 ≤ alter) (hd : d ≤ 14) :
    erlaubnisAbs2Erfuellt alter d f b = true := by
  have h3 : ¬ 14 < d := by omega
  simp [erlaubnisAbs2Erfuellt, h, h3]

/-- Grenzfall: Genau zwei Wochen (14 Tage) sind nicht „länger als zwei Wochen“, es braucht keinen Ausweis (Annahme: zwei Wochen sind 14 Tage). -/
theorem erlaubnisAbs2Erfuellt_vierzehn_tage (alter : Nat) (h : 7 ≤ alter) :
    erlaubnisAbs2Erfuellt alter 14 false false = true := by
  simp [erlaubnisAbs2Erfuellt, h]

/-- Grenzfall: 15 Tage sind länger als zwei Wochen, ohne Ausweis (und ohne Satz 2) steht Abs 2 der Erlaubnis entgegen. -/
theorem erlaubnisAbs2Erfuellt_fuenfzehn_tage (alter : Nat) (h : 7 ≤ alter) :
    erlaubnisAbs2Erfuellt alter 15 false false = false := by
  simp [erlaubnisAbs2Erfuellt, h]

example : erlaubnisAbs2Erfuellt 30 21 true false = true := by decide
example : erlaubnisAbs2Erfuellt 30 21 false false = false := by decide
example : erlaubnisAbs2Erfuellt 30 21 false true = true := by decide
example : erlaubnisAbs2Erfuellt 30 7 false false = true := by decide
example : erlaubnisAbs2Erfuellt 30 14 false false = true := by decide
example : erlaubnisAbs2Erfuellt 30 15 false false = false := by decide
example : erlaubnisAbs2Erfuellt 7 7 false false = true := by decide
example : erlaubnisAbs2Erfuellt 6 7 false false = false := by decide
example : erlaubnisAbs2Erfuellt 6 21 true true = false := by decide

/-! ## § 14 Abs 1 Satz 3: Ablauf des Ausweises unter 16 -/

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Fischerei

/-- Liegt der Tag vor dem Inkrafttreten von § 14 Abs 1 Satz 3 (1. Jänner 2017, § 32 Abs 7)? -/
def vbgVorStand (d : Datum) : Bool := decide (d.jahr < 2017)

/-- Gegenlesart: Stellte Satz 3 darauf ab, ob die Person **zur Zeit der Prüfung** das 16. Lebensjahr noch nicht vollendet
hat, liefe nie ein Ausweis ab: Solange sie es nicht vollendet hat, ist das Kalenderjahr des 16. Geburtstags nicht vorbei. Die
Lesart ließe Satz 3 ohne Anwendungsfall; das Modell stellt daher auf die Ausstellung ab (systematische Lesart). -/
theorem pruefungszeitpunkt_liefe_nie_ab (geb stichtag : Datum) (h : Datum.vollendetAmAnfang geb stichtag 16 = false) :
    stichtag.jahr ≤ (Datum.geburtstag geb 16).jahr := by
  simp only [Datum.vollendetAmAnfang, Datum.le, Bool.or_eq_false_iff, decide_eq_false_iff_not] at h
  omega

/-- Das frühere der beiden Kalenderjahre, in denen das 16. Lebensjahr vollendet sein kann: Wer am 1. Jänner geboren ist,
vollendet es nach der Vortagsregel (VwGH 95/08/0240) schon mit Ablauf des 31. Dezember davor. -/
def fruehestesVollendungsjahr (geb : Datum) : Nat :=
  if geb.monat = 1 ∧ geb.tag = 1 then geb.jahr + 15 else geb.jahr + 16

/-- Liegt der Stichtag sicher noch nicht nach dem Kalenderjahr der Vollendung? -/
def jahrNochOffen (geb stichtag : Datum) : Wertung :=
  if stichtag.jahr ≤ fruehestesVollendungsjahr geb then ja
  else if stichtag.jahr ≤ geb.jahr + 16 then offen
  else nein

/-- § 14 Abs 1 Satz 3 aus Geburtsdatum, Ausstellungstag und Stichtag: Lässt Satz 3 den Ausweis noch nicht ablaufen? `offen`
ist er, wo die Vollendungsregeln auseinandergehen (Ausstellung am 16. Geburtstag; Geburtstag am 1. Jänner), für Ausstellung
oder Stichtag vor dem 1. Jänner 2017 und bei widersprüchlichen Daten (Ausstellung vor der Geburt, Stichtag vor der
Ausstellung). Ein bei der Ausstellung 16 Jahre alter Mensch bekommt keinen Ausweis, den Satz 3 ablaufen lässt. `ja` heißt
nicht, dass der Ausweis gültig ist. -/
def satz3LaesstGueltig (geb ausstellung stichtag : Datum) : Wertung :=
  if vbgVorStand stichtag || vbgVorStand ausstellung || Datum.lt ausstellung geb || Datum.lt stichtag ausstellung then offen
  else oder (jahrNochOffen geb stichtag) (nicht (unterBisVollendet geb ausstellung 16))

/-- § 14 Abs 1 Satz 3: bis zum Ende des früheren Kalenderjahres der Vollendung läuft der Ausweis nach dieser Regel nicht ab
(für Daten im gelesenen Stand; ausgewiesen: entfaltet die Definition). -/
theorem satz3LaesstGueltig_bis_jahresende (geb ausstellung stichtag : Datum)
    (h0 : (vbgVorStand stichtag || vbgVorStand ausstellung || Datum.lt ausstellung geb || Datum.lt stichtag ausstellung) = false)
    (h : stichtag.jahr ≤ fruehestesVollendungsjahr geb) : satz3LaesstGueltig geb ausstellung stichtag = ja := by
  unfold satz3LaesstGueltig jahrNochOffen
  rw [h0]
  simp only [Bool.false_eq_true, ↓reduceIte, ite_eq_left h]
  cases unterBisVollendet geb ausstellung 16 <;> rfl

/-- § 14 Abs 1 Satz 3: Der sicher unter 16 ausgestellte Ausweis ist ab dem Kalenderjahr nach dem 16. Geburtstag abgelaufen,
für jeden Ausstellungstag (Daten im gelesenen Stand). -/
theorem satz3LaesstGueltig_nach_jahresende (geb ausstellung stichtag : Datum)
    (h0 : (vbgVorStand stichtag || vbgVorStand ausstellung || Datum.lt ausstellung geb || Datum.lt stichtag ausstellung) = false)
    (hu : unterBisVollendet geb ausstellung 16 = ja) (h : geb.jahr + 16 < stichtag.jahr) :
    satz3LaesstGueltig geb ausstellung stichtag = nein := by
  have h1 : ¬ stichtag.jahr ≤ fruehestesVollendungsjahr geb := by
    unfold fruehestesVollendungsjahr; split <;> omega
  have h2 : ¬ stichtag.jahr ≤ geb.jahr + 16 := by omega
  unfold satz3LaesstGueltig jahrNochOffen
  rw [h0, hu]
  simp only [Bool.false_eq_true, ↓reduceIte, ite_eq_right h1, ite_eq_right h2]
  rfl

/-- Für alle, die nicht am 1. Jänner geboren sind, ist im gelesenen Stand nur ein am 16. Geburtstag ausgestellter Ausweis
nach dem Ende dieses Kalenderjahres offen. -/
theorem satz3LaesstGueltig_offen_gdw (geb ausstellung stichtag : Datum) (h1 : ¬ (geb.monat = 1 ∧ geb.tag = 1))
    (h0 : (vbgVorStand stichtag || vbgVorStand ausstellung || Datum.lt ausstellung geb || Datum.lt stichtag ausstellung) = false) :
    satz3LaesstGueltig geb ausstellung stichtag = offen ↔
      geb.jahr + 16 < stichtag.jahr ∧ ausstellung = Datum.geburtstag geb 16 := by
  rw [← unterBisVollendet_offen_gdw]
  unfold satz3LaesstGueltig jahrNochOffen fruehestesVollendungsjahr
  rw [h0]
  simp only [Bool.false_eq_true, ↓reduceIte, ite_eq_right h1]
  by_cases h : stichtag.jahr ≤ geb.jahr + 16
  · have h2 : ¬ geb.jahr + 16 < stichtag.jahr := by omega
    cases unterBisVollendet geb ausstellung 16 <;> simp [h, h2, oder, nicht]
  · have h2 : geb.jahr + 16 < stichtag.jahr := by omega
    cases unterBisVollendet geb ausstellung 16 <;> simp [h, h2, oder, nicht]

/-- Zusammenspiel mit § 12 Abs 2: Wer am 15. Mai 2012 geboren ist, vollendet das 16. Lebensjahr 2028. Der für ihn am 1. Juni
2027 unter 16 ausgestellte Ausweis trägt noch am 31. Dezember 2028 (mit 16 Jahren) eine lange Erlaubnis, am 1. Jänner 2029
nicht mehr; ein nach dem 16. Geburtstag ausgestellter Ausweis läuft nach Satz 3 nicht ab. Die Erlaubnis ist hier 21 Tage
lang. -/
theorem ausweis_unter_sechzehn_laeuft_zum_jahresende :
    satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2027, 6, 1⟩ ⟨2028, 12, 31⟩ = ja ∧
    satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2027, 6, 1⟩ ⟨2029, 1, 1⟩ = nein ∧
    satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2028, 6, 1⟩ ⟨2029, 1, 1⟩ = ja ∧
    erlaubnisAbs2Erfuellt 16 21 (decide (satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2027, 6, 1⟩ ⟨2028, 12, 31⟩ = ja)) false = true ∧
    erlaubnisAbs2Erfuellt 16 21 (decide (satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2027, 6, 1⟩ ⟨2029, 1, 1⟩ = ja)) false = false := by
  decide

example : satz3LaesstGueltig ⟨2012, 1, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 12, 31⟩ = ja := by decide
example : satz3LaesstGueltig ⟨2012, 1, 1⟩ ⟨2027, 6, 1⟩ ⟨2028, 6, 1⟩ = offen := by decide
example : satz3LaesstGueltig ⟨2012, 1, 1⟩ ⟨2027, 6, 1⟩ ⟨2029, 1, 1⟩ = nein := by decide
example : satz3LaesstGueltig ⟨2012, 1, 2⟩ ⟨2027, 6, 1⟩ ⟨2028, 6, 1⟩ = ja := by decide
example : satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2027, 6, 1⟩ ⟨2028, 12, 31⟩ = ja := by decide
example : satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2027, 6, 1⟩ ⟨2029, 1, 1⟩ = nein := by decide
example : satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2028, 5, 14⟩ ⟨2029, 1, 1⟩ = nein := by decide
example : satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2028, 5, 15⟩ ⟨2029, 1, 1⟩ = offen := by decide
example : satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2028, 5, 16⟩ ⟨2029, 1, 1⟩ = ja := by decide
-- Stand 1. Jänner 2017, beidseitig; ältere Ausweise bleiben offen.
example : satz3LaesstGueltig ⟨2003, 5, 15⟩ ⟨2017, 1, 1⟩ ⟨2017, 1, 1⟩ = ja := by decide
example : satz3LaesstGueltig ⟨2003, 5, 15⟩ ⟨2016, 12, 31⟩ ⟨2017, 1, 1⟩ = offen := by decide
example : satz3LaesstGueltig ⟨1995, 5, 15⟩ ⟨2010, 6, 1⟩ ⟨2015, 1, 1⟩ = offen := by decide
-- Widersprüchliche Daten; Ausstellung am Geburtstag und am Stichtag selbst sind möglich.
example : satz3LaesstGueltig ⟨2020, 5, 15⟩ ⟨2020, 5, 14⟩ ⟨2027, 1, 1⟩ = offen := by decide
example : satz3LaesstGueltig ⟨2020, 5, 15⟩ ⟨2020, 5, 15⟩ ⟨2027, 1, 1⟩ = ja := by decide
example : satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2027, 6, 1⟩ ⟨2027, 5, 31⟩ = offen := by decide
example : satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ = ja := by decide
example : (2027 : Nat) ≤ (Datum.geburtstag ⟨2012, 5, 15⟩ 16).jahr :=
  pruefungszeitpunkt_liefe_nie_ab ⟨2012, 5, 15⟩ ⟨2027, 6, 1⟩ (by decide)
example : satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2027, 6, 1⟩ ⟨2028, 1, 1⟩ = ja :=
  satz3LaesstGueltig_bis_jahresende _ _ _ (by decide) (by decide)
example : satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2027, 6, 1⟩ ⟨2030, 1, 1⟩ = nein :=
  satz3LaesstGueltig_nach_jahresende _ _ _ (by decide) (by decide) (by decide)

end AustrianLawLean.VbgFischG
