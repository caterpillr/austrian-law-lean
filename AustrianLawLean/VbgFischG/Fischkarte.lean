/-!
# Vorarlberger Fischereigesetz: Erlaubnis zum Fischen und Fischerausweis

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 15. Dezember 2026 (Abruf über den Leser, `RIS-WEB.md`), Gesetzesnummer
20000571, „Gesetz über die Fischerei in Binnengewässern“, LGBl Nr 47/2000; Fassung der Paragraphen 12 und 14
laut Fußnote LGBl Nr 80/2016 bzw. 12/2026.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 12 Abs 1:** „Der Fischfang in einem Fischereirevier darf, soweit er nicht vom Bewirtschafter des
  Fischereireviers selbst ausgeübt wird, nur aufgrund einer vom Bewirtschafter des Fischereireviers erteilten
  privatrechtlichen Erlaubnis ausgeübt werden.“
* **§ 12 Abs 2 Satz 1:** „Eine Erlaubnis, die länger als zwei Wochen gilt, darf nur an Personen erteilt werden, die
  zur Ausübung des Fischfangs fachlich geeignet sind und dies durch einen Fischerausweis nach § 14 nachweisen.“
* **§ 12 Abs 2 Satz 3:** „An Personen, die das siebte Lebensjahr noch nicht vollendet haben, darf keine Erlaubnis
  erteilt werden.“
* **§ 12 Abs 6 lit b:** Die Landesregierung kann durch Verordnung regeln, dass „für Personen, die das 16.
  Lebensjahr noch nicht vollendet haben, sowie für Personen mit Behinderung geringere Anforderungen gelten“.
  Das ist nicht modelliert.
* **§ 14 Abs 1:** Die Interessenvertretung der Fischer stellt den Fischerausweis „auf Antrag“ an Personen aus, die
  die fachliche Eignung nach § 12 Abs 6 zweiter Satz nachweisen können.
* **§ 15:** Schonzeiten, Mindestfangmaße und Schutz der Laichplätze regelt die Landesregierung durch Verordnung
  (§ 15 lit d und f); die Maße stehen nicht im Gesetz und sind hier nicht modelliert.

## Befunde

* **Unter sieben keine Erlaubnis (`erlaubnisZulaessig_unter_sieben`):** Nach § 12 Abs 2 Satz 3 darf an Personen unter
  sieben Jahren keine Erlaubnis erteilt werden, unabhängig von Dauer und Ausweis.
* **Lange Erlaubnis nur mit Ausweis (`erlaubnisZulaessig_lang_ohne_ausweis`):** Eine Erlaubnis für mehr als zwei
  Wochen verlangt nach § 12 Abs 2 Satz 1 den Nachweis der fachlichen Eignung durch den Fischerausweis. Kurze
  Erlaubnisse (nicht länger als zwei Wochen) verlangen nach dem Wortlaut dieses Satzes keinen Ausweis.
* **Fachliche Eignung als Tatsache:** Das Modell übernimmt, ob der Ausweis vorliegt, als Parameter; ob er
  rechtmäßig ausgestellt wurde, wird nicht geprüft. Die Ausnahme für Personen mit Behinderung (§ 12 Abs 2 Satz 2)
  ist nicht modelliert.
-/

namespace AustrianLawLean.VbgFischG

/-- § 12 Abs 2 Satz 1 und 3: eine Erlaubnis ist an Personen unter sieben Jahren nie zulässig (Satz 3); eine Erlaubnis
für mehr als zwei Wochen (`laengerAlsZweiWochen`) braucht den Fischerausweis (Satz 1). `alter` in vollendeten Jahren,
`fischerausweis` ist eine Tatsache ohne Voreinstellung. -/
def erlaubnisZulaessig (alter : Nat) (laengerAlsZweiWochen fischerausweis : Bool) : Bool :=
  decide (7 ≤ alter) && (!laengerAlsZweiWochen || fischerausweis)

/-- § 12 Abs 2 Satz 3: unter sieben Jahren keine Erlaubnis. -/
theorem erlaubnisZulaessig_unter_sieben (alter : Nat) (l f : Bool) (h : alter < 7) :
    erlaubnisZulaessig alter l f = false := by
  have h3 : ¬ 7 ≤ alter := by omega
  simp [erlaubnisZulaessig, h3]

/-- § 12 Abs 2 Satz 1: eine Erlaubnis für länger als zwei Wochen ohne Ausweis ist unzulässig (ab sieben). -/
theorem erlaubnisZulaessig_lang_ohne_ausweis (alter : Nat) (h : 7 ≤ alter) :
    erlaubnisZulaessig alter true false = false := by
  simp [erlaubnisZulaessig, h]

/-- Kurze Erlaubnisse (nicht länger als zwei Wochen) verlangen nach § 12 Abs 2 Satz 1 keinen Ausweis; ab sieben. -/
theorem erlaubnisZulaessig_kurz (alter : Nat) (f : Bool) (h : 7 ≤ alter) :
    erlaubnisZulaessig alter false f = true := by
  simp [erlaubnisZulaessig, h]

example : erlaubnisZulaessig 30 true true = true := by decide
example : erlaubnisZulaessig 30 true false = false := by decide
example : erlaubnisZulaessig 30 false false = true := by decide
example : erlaubnisZulaessig 6 false false = false := by decide

end AustrianLawLean.VbgFischG
