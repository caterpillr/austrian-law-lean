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
* **Ausweis unter 16 läuft zum Jahresende ab (`ausweisNichtAbgelaufen_bis_jahresende`, `ausweisNichtAbgelaufen_nach_jahresende`):**
  Ein Fischerausweis, der für eine Person unter 16 ausgestellt ist (Zusatz nach § 14 Abs 1 Satz 2), verliert nach Satz 3 seine Gültigkeit mit
  Ablauf des Kalenderjahres, in dem das 16. Lebensjahr vollendet wird. Das Modell rechnet das Jahr des 16. Geburtstags (`Datum.geburtstag`,
  § 902 Abs 2 ABGB); `ausweisNichtAbgelaufen` sagt nur, dass Satz 3 den Ausweis noch nicht ablaufen lässt, nicht, dass er gültig ist (Entzug nach
  Abs 4, Antrag und Eignung sind nicht geprüft). **Lesart:** „für eine Person, die das 16. Lebensjahr noch nicht vollendet hat“ ist als der Ausweis
  mit dem Zusatz gelesen, der bei der Ausstellung unter 16 war (`ausweisFuerUnter16`, Tatsache); der Wortlaut nennt den Zeitpunkt nicht. Das
  Kalenderjahr der Vollendung ist das des Geburtstags selbst; die Spannung der Rechtsprechung zum Tag der Vollendung
  (`Grundlagen/Lebensalter.lean`, `vwgh_84_03_0354_ne_95_08_0240`) betrifft den Tag, nicht das Jahr, solange das Lebensjahr am Geburtstag vollendet wird.
  Dass Satz 3 nicht auf den Zeitpunkt der Prüfung abstellen kann, zeigt `pruefungszeitpunkt_liefe_nie_ab`; `satz3LaesstGueltig`
  rechnet aus dem Ausstellungstag und gibt für den am 16. Geburtstag ausgestellten Ausweis `offen`.

## Nicht modelliert

* § 12 Abs 1 und 3 bis 6 (Erlaubnis im Revier, Inhalt und Vermerk der Begleitung, Aufzeichnungen, Mitführen, Verordnung; darunter lit b:
  geringere Anforderungen an die fachliche Eignung unter 16); § 14 Abs 1 Satz 1 und 2 und Abs 2 bis 5 (Ausstellung auf Antrag, Zusatz im Ausweis, Kostenersatz,
  Entzug; nur Satz 3 ist modelliert); § 15 (Schonzeiten, Mindestfangmaße, Verordnung).
-/

-- Modultabelle: Fischereigesetz §§ 12, 14 (Erlaubnis, Ablauf des Fischerausweises unter 16) | `erlaubnisAbs2Erfuellt`, `ausweisNichtAbgelaufen`

namespace AustrianLawLean.VbgFischG

/-- § 12 Abs 2 Satz 1 bis 3: Steht § 12 Abs 2 der Erteilung der Erlaubnis nicht entgegen? `true` heißt nur das; ob eine
Verordnung nach § 12 Abs 6 weitere Voraussetzungen stellt, ist nicht geprüft. An Personen unter sieben Jahren darf keine
Erlaubnis erteilt werden (Satz 3); eine Erlaubnis, die länger als zwei Wochen gilt (`14 < dauerTage`), braucht den
Fischerausweis (Satz 1; `fischerausweis` meint einen Ausweis, der nach § 14 Abs 1 Satz 3 nicht abgelaufen ist, siehe
`ausweisNichtAbgelaufen`), außer bei einer Person mit Behinderung, die die fachliche Eignung nicht durch einen Fischerausweis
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

open AustrianLawLean.Grundlagen in
/-- § 14 Abs 1 Satz 3: Läuft der Fischerausweis nach dieser Regel noch nicht ab? Gilt nur für einen Fischerausweis, der für eine Person
unter 16 ausgestellt ist (`ausweisFuerUnter16`, Tatsache: Zusatz nach Satz 2); er verliert seine Gültigkeit mit Ablauf des Kalenderjahres, in
dem das 16. Lebensjahr vollendet wird, also des Jahres des 16. Geburtstags (`Datum.geburtstag`, § 902 Abs 2 ABGB). `true` heißt nur: Satz 3
lässt den Ausweis (noch) nicht ablaufen; ob er gültig ist, sagt die Funktion nicht (Entzug nach Abs 4, Antrag und Eignung sind nicht
geprüft). Für einen Ausweis ohne den Zusatz regelt Satz 3 nichts; die Funktion gibt dann `true` zurück, das heißt hier nur „Satz 3 trifft nicht
zu“. **Lesart:** Satz 3 meint den Ausweis, der bei der Ausstellung für eine Person unter 16 war; der Wortlaut nennt den Zeitpunkt nicht. -/
def ausweisNichtAbgelaufen (geb stichtag : Datum) (ausweisFuerUnter16 : Bool) : Bool :=
  !ausweisFuerUnter16 || decide (stichtag.jahr ≤ (Datum.geburtstag geb 16).jahr)

open AustrianLawLean.Grundlagen in
/-- § 14 Abs 1 Satz 3: bis zum Ende des Kalenderjahres, in dem das 16. Lebensjahr vollendet wird, läuft der Ausweis nach dieser Regel
nicht ab (ausgewiesen: entfaltet die Definition). -/
theorem ausweisNichtAbgelaufen_bis_jahresende (geb stichtag : Datum) (h : stichtag.jahr ≤ geb.jahr + 16) :
    ausweisNichtAbgelaufen geb stichtag true = true := by
  simp [ausweisNichtAbgelaufen, Datum.geburtstag, h]

open AustrianLawLean.Grundlagen in
/-- § 14 Abs 1 Satz 3: ab dem folgenden Kalenderjahr ist der für eine Person unter 16 ausgestellte Ausweis abgelaufen (ausgewiesen: entfaltet
die Definition). -/
theorem ausweisNichtAbgelaufen_nach_jahresende (geb stichtag : Datum) (h : geb.jahr + 16 < stichtag.jahr) :
    ausweisNichtAbgelaufen geb stichtag true = false := by
  have h3 : ¬ stichtag.jahr ≤ geb.jahr + 16 := by omega
  simp [ausweisNichtAbgelaufen, Datum.geburtstag, h3]

open AustrianLawLean.Grundlagen in
/-- Zusammenspiel mit § 12 Abs 2: Wer am 15. Mai 2012 geboren ist, vollendet das 16. Lebensjahr 2028. Der für ihn unter 16 ausgestellte Ausweis
trägt noch am 31. Dezember 2028 (mit 16 Jahren) eine lange Erlaubnis, am 1. Jänner 2029 nicht mehr; ein Ausweis ohne den Zusatz läuft nach
Satz 3 nicht ab. Die Erlaubnis ist hier 21 Tage lang. -/
theorem ausweis_unter_sechzehn_laeuft_zum_jahresende :
    ausweisNichtAbgelaufen ⟨2012, 5, 15⟩ ⟨2028, 12, 31⟩ true = true ∧
    ausweisNichtAbgelaufen ⟨2012, 5, 15⟩ ⟨2029, 1, 1⟩ true = false ∧
    ausweisNichtAbgelaufen ⟨2012, 5, 15⟩ ⟨2029, 1, 1⟩ false = true ∧
    erlaubnisAbs2Erfuellt 16 21 (ausweisNichtAbgelaufen ⟨2012, 5, 15⟩ ⟨2028, 12, 31⟩ true) false = true ∧
    erlaubnisAbs2Erfuellt 16 21 (ausweisNichtAbgelaufen ⟨2012, 5, 15⟩ ⟨2029, 1, 1⟩ true) false = false := by
  decide

/-! ## § 14 Abs 1 Satz 3: auf welchen Zeitpunkt „unter 16“ abstellt -/

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Fischerei

/-- Gegenlesart: Stellte Satz 3 darauf ab, ob die Person **zur Zeit der Prüfung** das 16. Lebensjahr noch nicht vollendet
hat, liefe nie ein Ausweis ab: Solange sie es nicht vollendet hat, ist das Kalenderjahr des 16. Geburtstags nicht vorbei. Die
Lesart ließe Satz 3 ohne Anwendungsfall; das Modell stellt daher auf die Ausstellung ab (systematische Lesart). -/
theorem pruefungszeitpunkt_liefe_nie_ab (geb stichtag : Datum) :
    ausweisNichtAbgelaufen geb stichtag (!Datum.vollendetAmAnfang geb stichtag 16) = true := by
  cases h : Datum.vollendetAmAnfang geb stichtag 16
  · have hj : stichtag.jahr ≤ (Datum.geburtstag geb 16).jahr := by
      simp only [Datum.vollendetAmAnfang, Datum.le, Bool.or_eq_false_iff, decide_eq_false_iff_not] at h
      omega
    simp [ausweisNichtAbgelaufen, hj]
  · simp [ausweisNichtAbgelaufen]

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
ist er, wo die Vollendungsregeln auseinandergehen (Ausstellung am 16. Geburtstag; Geburtstag am 1. Jänner). `ja` heißt nicht,
dass der Ausweis gültig ist. -/
def satz3LaesstGueltig (geb ausstellung stichtag : Datum) : Wertung :=
  oder (jahrNochOffen geb stichtag) (nicht (unterBisVollendet geb ausstellung 16))

/-- Für alle, die nicht am 1. Jänner geboren sind, ist nur ein am 16. Geburtstag ausgestellter Ausweis nach dem Ende dieses
Kalenderjahres offen. -/
theorem satz3LaesstGueltig_offen_gdw (geb ausstellung stichtag : Datum) (h1 : ¬ (geb.monat = 1 ∧ geb.tag = 1)) :
    satz3LaesstGueltig geb ausstellung stichtag = offen ↔
      geb.jahr + 16 < stichtag.jahr ∧ ausstellung = Datum.geburtstag geb 16 := by
  rw [← unterBisVollendet_offen_gdw]
  unfold satz3LaesstGueltig jahrNochOffen fruehestesVollendungsjahr
  rw [ite_eq_right h1]
  by_cases h : stichtag.jahr ≤ geb.jahr + 16
  · have h2 : ¬ geb.jahr + 16 < stichtag.jahr := by omega
    cases unterBisVollendet geb ausstellung 16 <;> simp [h, h2, oder, nicht]
  · have h2 : geb.jahr + 16 < stichtag.jahr := by omega
    cases unterBisVollendet geb ausstellung 16 <;> simp [h, h2, oder, nicht]

example : satz3LaesstGueltig ⟨2012, 1, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 12, 31⟩ = ja := by decide
example : satz3LaesstGueltig ⟨2012, 1, 1⟩ ⟨2027, 6, 1⟩ ⟨2028, 6, 1⟩ = offen := by decide
example : satz3LaesstGueltig ⟨2012, 1, 1⟩ ⟨2027, 6, 1⟩ ⟨2029, 1, 1⟩ = nein := by decide
example : satz3LaesstGueltig ⟨2012, 1, 2⟩ ⟨2027, 6, 1⟩ ⟨2028, 6, 1⟩ = ja := by decide
example : satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2027, 6, 1⟩ ⟨2028, 12, 31⟩ = ja := by decide
example : satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2027, 6, 1⟩ ⟨2029, 1, 1⟩ = nein := by decide
example : satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2028, 5, 14⟩ ⟨2029, 1, 1⟩ = nein := by decide
example : satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2028, 5, 15⟩ ⟨2029, 1, 1⟩ = offen := by decide
example : satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2028, 5, 16⟩ ⟨2029, 1, 1⟩ = ja := by decide

end AustrianLawLean.VbgFischG
