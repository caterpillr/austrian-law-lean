import AustrianLawLean.FSVG.BeitragAllaussagen

/-!
# Fragen: Pensionsversicherungsbeitrag nach dem FSVG ab 2027

Beispielfragen an `FSVG.BeitragAllaussagen` (§ 8 FSVG ab 1. Jänner 2027 mit § 27 Abs 6 GSVG). Beträge in Cent; jeder Beitragsteil ist auf Cent abgerundet
(Lesart von `FSVG.Beitrag`, der Normtext regelt die Rundung nicht). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FsvgBeitragAllaussagen

open AustrianLawLean.FSVG.Beitrag AustrianLawLean.FSVG.BeitragAllaussagen

/-- **Frage:** Eine Ärztin arbeitet nach dem Regelpensionsalter weiter (Fälle des § 27 Abs 6 GSVG) und hat 8 085,00 Euro Beitragsgrundlage im Monat. Wird
    ihr Pensionsversicherungsbeitrag nach dem FSVG ab 2027 insgesamt um mehr als zwei Cent gegenüber dem abgerundeten Gesamtbeitrag von 22,8 % gekürzt, weil
    Versicherte, Pensionsversicherung und Bund je für sich abrunden?
    **Antwort:** Nein. Auf 8 085,00 Euro ergeben die drei Teile 1 843,37 Euro, der Gesamtbeitrag 1 843,38 Euro (das Beispiel); für jede Beitragsgrundlage fehlen höchstens zwei Cent
    (`dreiteilung_hoechstens_zwei_cent`), mehr als der Gesamtbeitrag kommt nie heraus (`dreiteilung_nie_mehr`). -/
theorem frage_abrundung :
    beitrag GSVG.Beitragsgrundlage.hbgMonat2026 pvGesamt = 184338 ∧
    (teile2027 false true GSVG.Beitragsgrundlage.hbgMonat2026).versicherte +
      (teile2027 false true GSVG.Beitragsgrundlage.hbgMonat2026).pensionsversicherung +
      (teile2027 false true GSVG.Beitragsgrundlage.hbgMonat2026).bund = 184337 :=
  ⟨by decide, by decide⟩

/-- **Frage:** Zahlt eine nach dem FSVG pflichtversicherte Person in den Fällen des § 27 Abs 6 GSVG ab 2027 auf jede Beitragsgrundlage mindestens 0,83 Prozentpunkte
    (abgerundet) mehr selbst als eine nach dem GSVG versicherte Person?
    **Antwort:** Ja, im Modell. Das Beispiel bei 4 000,00 Euro zeigt 33,20 Euro mehr; für jede Beitragsgrundlage `bgl` ist der Mehrbetrag mindestens `bgl · 83 / 10000` und höchstens ein Cent mehr als dieser Wert
    (`abs6_abstand_person`); im Beispiel 440,40 gegenüber 407,20 Euro. -/
theorem frage_mehrbetrag :
    (teile2027 false true 400000).versicherte - (GSVG.Beitrag.pvPerson2027 true 400000).selbst = 3320 := by decide

/-- **Frage:** Ändert sich der Beitrag, den der Bund trägt, wenn die Person in den Fällen des § 27 Abs 6 GSVG ab 2027 nur 11,01 % selbst zahlt?
    **Antwort:** Nein, im Modell (das Beispiel zeigt es bei 4 000,00 Euro, allgemein `abs6_bund_unveraendert`). Der Anteil des Bundes (2,8 %) ist derselbe (Lesart: die Maßgabe in § 8 Satz 4 FSVG
    betrifft nur den Anteil der Person). Im Pflegefall nach § 33 Abs 9 GSVG trägt der Bund im Modell den ganzen Beitrag, ob die Fälle des § 27 Abs 6 GSVG
    vorliegen oder nicht (`pflege_abs6_unerheblich`, Lesart: der Pflegefall geht vor). -/
theorem frage_bund :
    (teile2027 false true 400000).bund = (teile2027 false false 400000).bund ∧
    teile2027 true true 400000 = teile2027 true false 400000 := by decide

end AustrianLawLean.Fragen.FsvgBeitragAllaussagen
