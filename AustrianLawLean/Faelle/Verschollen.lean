import AustrianLawLean.TEG.Verschollenheit
import AustrianLawLean.TEG.Todeszeitpunkt
import AustrianLawLean.TEG.Verfahren
import AustrianLawLean.EheG.Wiederverheiratung

/-!
# Fall 1.15: Verschollen auf der Skitour (fiktiver Fall)

## Sachverhalt

Die Bergsteigerin (geboren am 12. April 1971, letzter gewöhnlicher Aufenthalt im Sprengel des Bezirksgerichts
Innsbruck) bricht am Samstag, 14. Februar 2026, allein zu einer Skitour im lawinengefährdeten Hochgebirge auf. Am
15. Februar soll sie zurück sein; sie kommt nicht, eine wochenlange Suche bleibt ohne Ergebnis. Ihre Mutter stirbt am
1. März 2026; die Bergsteigerin wäre eine ihrer gesetzlichen Erbinnen. Der Ehemann der Bergsteigerin beantragt am
1. März 2027 die Todeserklärung. Das Gericht nimmt das Edikt am 8. März 2027 in die Ediktsdatei auf und bestimmt den
26. April 2027 als Ende der Ediktalfrist; es entscheidet am 27. April 2027. Ein wahrscheinlichster Todeszeitpunkt lässt
sich nicht ermitteln. Am 1. Juni 2028 heiratet der Ehemann wieder; im Jahr 2029 taucht die Bergsteigerin lebend auf,
was weder er noch seine neue Ehefrau bei der Heirat wussten.

Ist die Todeserklärung zulässig, welcher Tag ist als Todestag festzustellen, erbt die Bergsteigerin nach ihrer Mutter,
und was gilt für die beiden Ehen?

## Was der Fall zeigt

* **Die Wertung „Lebensgefahr“ entscheidet über zehn Jahre (`fall_zulaessigkeit`).** Bejaht das Gericht, dass die
  Bergsteigerin in eine Lebensgefahr gekommen ist (§ 7 TEG; nach RS0075717 muss sie nachgewiesen, nicht nur möglich
  sein), und ernstliche Zweifel an ihrem Fortleben (§ 1 Abs 1), ist die Todeserklärung am 27. April 2027 zulässig: Die
  Jahresfrist begann nach RS0123934 mit Ablauf des 15. Februar 2026, des Tages der erwarteten Rückkehr (Anwendung), und
  war ab dem 16. Februar 2027 abgelaufen. Verneint es die Lebensgefahr, gilt nur § 3: zulässig erst ab dem 1. Jänner
  2037. Solange die Wertung offen ist, ist das Ergebnis offen.
* **Das Verfahren passt (`fall_verfahren`).** Zuständig ist das Bezirksgericht Innsbruck (§ 13); die Ediktalfrist von
  sieben Wochen hält die sechs Wochen und das Jahr des § 18 Abs 4 ein. Für eine Beweisführung des Todes (§ 21 Abs 3)
  wäre sie zu kurz.
* **Der Todestag entscheidet über das Erbe nach der Mutter (`fall_erbe_haengt_an_wertung`).** Nach § 7 ist als Todestag
  der Beginn der Lebensgefahr festzustellen (§ 9 Abs 3 lit d): der 14. Februar 2026, vor dem Tod der Mutter. Die
  Bergsteigerin hat die Mutter dann nicht überlebt und erwirbt kein Erbrecht (§ 536 Abs 2 ABGB). Wäre sie dagegen nach
  § 3 am 1. Jänner 2037 für tot erklärt worden, wäre das Ende des Jahres 2031 festzustellen (§ 9 Abs 3 lit a): Dann hätte
  sie die Mutter überlebt und geerbt. Dieselbe Wertung, die über die Frist entscheidet, entscheidet so auch über den
  Erbgang.
* **Die neue Ehe bleibt, die alte ist aufgelöst (`fall_ehen`).** Da weder der Ehemann noch seine neue Ehefrau wussten,
  dass die Bergsteigerin lebt, ist die neue Ehe nicht deshalb nichtig (§ 43 Abs 1 EheG); die frühere Ehe bleibt
  aufgelöst, auch wenn die Todeserklärung aufgehoben wird (§ 43 Abs 2). Der Ehemann kann die Aufhebung der neuen Ehe
  begehren (§ 44 Abs 1).

## Verwendete Normen

§§ 1 bis 3, 7, 9, 11, 13, 18, 21 TEG (`TEG/Verschollenheit.lean`, `TEG/Todeszeitpunkt.lean`, `TEG/Verfahren.lean`),
§ 536 ABGB, §§ 43, 44 EheG (`EheG/Wiederverheiratung.lean`); OGH RS0123934, RS0075717, RS0075682, RS0075723.

## Nicht modelliert

* Die Wertungen (Lebensgefahr, Verschollenheit) selbst: Der Fall rechnet alle Ausgänge durch.
* Wer statt der Bergsteigerin nach der Mutter erbt, die Aufhebung der Todeserklärung (§§ 23, 24 TEG) und die
  Rückgabe des Vermögens (§ 24 Abs 2), die Folgen einer Aufhebung der neuen Ehe (§ 42 EheG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Verschollen

open AustrianLawLean.Grundlagen
open AustrianLawLean.TEG.Verschollenheit
open AustrianLawLean.TEG.Todeszeitpunkt
open AustrianLawLean.TEG.Verfahren
open AustrianLawLean.EheG.Wiederverheiratung

/-- Tag der Entscheidung über die Todeserklärung. -/
def entscheidung : Datum := ⟨2027, 4, 27⟩

/-- Todestag der Mutter. -/
def todMutter : Datum := ⟨2026, 3, 1⟩

/-- **Satz (Zulässigkeit, alle Ausgänge):** Am 27. 4. 2027 zulässig mit bejahter Lebensgefahr und Verschollenheit,
    offen bei offener Lebensgefahr, unzulässig bei verneinter Lebensgefahr (dann § 3: am 31. 12. 2036 nicht, am 1. 1.
    2037 zulässig). -/
theorem fall_zulaessigkeit :
    pruefe bergsteigerin entscheidung ((.offen, .ja), .ja) = .zulaessig ∧
    pruefe bergsteigerin entscheidung ((.offen, .offen), .ja) = .offen ∧
    pruefe bergsteigerin entscheidung ((.offen, .nein), .ja) = .unzulaessig ∧
    pruefe bergsteigerin ⟨2036, 12, 31⟩ ((.offen, .nein), .ja) = .unzulaessig ∧
    pruefe bergsteigerin ⟨2037, 1, 1⟩ ((.offen, .nein), .ja) = .zulaessig := by
  decide

/-- **Satz (Verfahren):** Bezirksgericht Innsbruck; Ediktalfrist vom 8. 3. bis 26. 4. 2027 zulässig nach § 18 Abs 4,
    zu kurz nach § 21 Abs 3. -/
theorem fall_verfahren :
    zustaendig ⟨2027, 3, 1⟩ (some "Innsbruck") = .bezirksgericht "Innsbruck" ∧
    ediktalfrist18 ⟨2027, 3, 8⟩ ⟨2027, 4, 26⟩ .offen = .ja ∧
    ediktalfrist21 ⟨2027, 3, 8⟩ ⟨2027, 4, 26⟩ = false := by
  decide

/-- **Satz (das Erbe hängt an der Wertung):** Nach § 7 (Todestag 14. 2. 2026, § 9 Abs 3 lit d) erbt die Bergsteigerin
    nicht nach ihrer Mutter; nach § 3 (Todeserklärung am 1. 1. 2037, Todestag Ende 2031, § 9 Abs 3 lit a) erbt sie. -/
theorem fall_erbe_haengt_an_wertung :
    todeszeitpunkt bergsteigerin entscheidung .gefahr none = some ⟨2026, 2, 14⟩ ∧
    erbtVon (reihenfolge (some ⟨2026, 2, 14⟩) (some todMutter) none) = false ∧
    todeszeitpunkt bergsteigerin ⟨2037, 1, 1⟩ .allgemein none = some ⟨2031, 12, 31⟩ ∧
    erbtVon (reihenfolge (some ⟨2031, 12, 31⟩) (some todMutter) none) = true := by
  decide

/-- **Satz (die Ehen):** Die neue Ehe ist nicht deshalb nichtig, die frühere bleibt aufgelöst (auch nach Aufhebung der
    Todeserklärung), der Ehemann kann die Aufhebung der neuen Ehe begehren. -/
theorem fall_ehen :
    neueEhe ⟨.todeserklaerung, true, false, false⟩ = .nichtNichtigDeshalb ∧
    fruehereEheAufgeloest ⟨.todeserklaerung, true, false, false⟩ true = true ∧
    aufhebungBegehrbar ⟨.todeserklaerung, true, false, false⟩ = true := by
  decide

end AustrianLawLean.Faelle.Verschollen
