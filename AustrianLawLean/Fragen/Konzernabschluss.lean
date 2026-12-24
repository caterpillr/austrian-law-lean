import AustrianLawLean.UGB.KonzernabschlussPflichtAllaussagen
import AustrianLawLean.UGB.UebergangNachhaltigkeitsbericht

/-!
# Fragen: Konzernabschluss (Minderheitsschwellen, Größenschwellen, Stufe der Befreiung)

Beispielfragen an die Module `UGB.KonzernabschlussPflicht` und `UGB.KonzernabschlussPflichtAllaussagen` (§§ 244 bis 246 UGB).
Die Antworten gelten im Modell (siehe Dateikopf der Module); was dem Modell als Wertung oder Tatsache zugrunde liegt, steht im Sachverhalt der Frage. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Konzernabschluss

open AustrianLawLean.UGB.KonzernabschlussPflicht AustrianLawLean.UGB.KonzernabschlussPflichtAllaussagen in
/-- **Frage:** Die Tochtergesellschaft hat ein Nennkapital von 100 Millionen Euro. Eine Minderheit hält Anteile mit einem anteiligen Betrag am Nennkapital von 1,4 Millionen Euro (1,4 %). Erreicht sie bei Sitz der Mutter in der EU die Schwelle, ab der sie die Aufstellung eines
    Teilkonzernabschlusses verlangen kann (§ 245 Abs 1 Z 1 lit c UGB; die Rechtzeitigkeit bleibt außer Betracht)? Und wie viel braucht sie, wenn das Nennkapital nur 5 Millionen Euro beträgt?
    **Antwort:** Ja bei 100 Millionen Euro; bei 5 Millionen Euro braucht sie 500 000 Euro (10 %). Nach dem Wortlaut genügt „10% des Nennkapitals oder den anteiligen Betrag von 1 400 000 Euro“ (Lesart: „oder“ lässt jede der
    beiden Größen genügen). Ab einem Nennkapital von 14 Millionen Euro entscheidet allein der Betrag, bis dahin allein der Hundertsatz (`schwelle_eu_ab_14_mio`, `schwelle_eu_bis_14_mio`). -/
theorem frage_minderheit_verlangen :
    qualifizierteMinderheit .euOderEwr 140000000 10000000000 = true ∧ qualifizierteMinderheit .euOderEwr 50000000 500000000 = true ∧
    qualifizierteMinderheit .euOderEwr 49999999 500000000 = false := by
  decide

open AustrianLawLean.UGB.KonzernabschlussPflicht AustrianLawLean.UGB.KonzernabschlussPflichtAllaussagen in
/-- **Frage:** Bei einem Mutterunternehmen mit seinen Tochterunternehmen betragen die Summen der Bilanzsummen 28 Millionen Euro und der Umsatzerlöse 55 Millionen Euro, im Konzernabschluss 27 und 54 Millionen Euro, bei 100 Arbeitnehmern (an beiden Stichtagen). Das Mutterunternehmen ist nach den
    Schwellen ab 2024 (30 und 60 Millionen Euro, Anm. 1 und 2 zu § 246 Abs 1 Z 1) befreit, nach denen bis 2023 nicht. Und war, wer nach den Schwellen bis 2023 befreit war, bei denselben Kennzahlen auch nach denen ab 2024 befreit?
    **Antwort:** Ja, bei denselben Kennzahlen (`befreit_alt_impl_neu`); das Beispiel der Frage zeigt, dass die Gegenrichtung nicht gilt: Nach den Schwellen ab 2024 ist das Mutterunternehmen befreit, nach denen bis 2023 nicht
    (`befreit_neu_nicht_impl_alt`). Die Stufe nach § 246 Abs 2 ist hier nicht geprüft. Welcher Schwellensatz für ein Geschäftsjahr gilt, sagt das Modell nicht; das wählt der Aufrufer (Annahme: Kein verbundenes Unternehmen ist von öffentlichem Interesse, § 246 Abs 3). -/
theorem frage_schwellen_alt_neu :
    befreitNachKennzahlen bruttoAb2024 nettoAb2024 ⟨2800000000, 5500000000, 100⟩ ⟨2800000000, 5500000000, 100⟩ ⟨2700000000, 5400000000, 100⟩ ⟨2700000000, 5400000000, 100⟩ = true ∧
    befreitNachKennzahlen bruttoBis2023 nettoBis2023 ⟨2800000000, 5500000000, 100⟩ ⟨2800000000, 5500000000, 100⟩ ⟨2700000000, 5400000000, 100⟩ ⟨2700000000, 5400000000, 100⟩ = false := by
  decide

open AustrianLawLean.UGB.KonzernabschlussPflicht AustrianLawLean.UGB.KonzernabschlussPflichtAllaussagen in
/-- **Frage:** Ein Mutterunternehmen war von der Pflicht zum Konzernabschluss befreit. Die Größenmerkmale trafen am Abschlussstichtag 2024 zu, am Stichtag 2025 trafen sie nicht zu, am Stichtag 2026 treffen sie wieder zu. Ist es nach dem Stichtag 2025 (also ab 2026)
    und nach dem Stichtag 2026 (ab 2027) noch befreit (§ 246 Abs 2 UGB)?
    **Antwort:** Ja (nach dem Modell von Abs 2 mit RS0125598). Nach dem Wortlaut des § 246 Abs 2 treten die Rechtsfolgen ein, wenn die Merkmale an den Abschlussstichtagen von zwei aufeinanderfolgenden Geschäftsjahren zutreffen;
    dass ebenso ihr Wegfall erst nach zwei Jahren wirkt, folgt nicht aus diesem Wortlaut, sondern aus RS0125598. Danach gilt: ein einzelnes abweichendes Jahr ändert den Stand in dieser Reihe nicht (`wirksam_einzelnes_abweichendes_jahr`; der erste Teil des Satzes gilt für 2026, der zweite für 2027). Annahme: Kein verbundenes Unternehmen ist von öffentlichem Interesse (§ 246 Abs 3). -/
theorem frage_ausreisserjahr :
    wirksamBefreit true true false = true ∧ wirksamBefreit (wirksamBefreit true true false) false true = true := by
  decide

/-! ## Müssen wir einen Nachhaltigkeitsbericht erstellen? -/

open UGB.UebergangNachhaltigkeitsbericht in
/-- **Frage:** Unser österreichisches Unternehmen (Kapitalgesellschaft) hat 600 Millionen Euro Umsatz und 800 Arbeitnehmer. Müssen wir für das Geschäftsjahr 2026 (Abschlussstichtag 31. Dezember 2026) einen Nachhaltigkeitsbericht nach neuem Recht erstellen?
    **Antwort:** Nein, nach neuem Recht nicht: Sie beschäftigen nicht mehr als 1000 Arbeitnehmer, Sie können die neuen Regeln aber freiwillig anwenden. Die neue Pflicht zum eigenen Bericht trifft nur große Unternehmen von öffentlichem Interesse (im Kern börsenotierte Unternehmen, Banken und Versicherungen), und auch sie erst, wenn der Umsatz über 450 Millionen Euro liegt und mehr als 1000 Arbeitnehmer beschäftigt sind. Für einen Konzern gelten dieselben Schwellen für die Gruppe, eine Tochter kann durch den Bericht der Mutter befreit sein, und für Banken und Versicherungen gelten zusätzlich eigene Gesetze. Ob Sie nach dem bisherigen Recht berichten müssen, ist gesondert zu prüfen. -/
theorem frage_nachhaltigkeitsbericht :
    einzelberichtPflichtNeu ⟨true, false, false, false, false⟩ { bilanzsumme := 400000000, umsatz := 600000000, arbeitnehmer := 800 } ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ .nein = .nein ∧
    einzelberichtPflichtNeu ⟨true, false, false, false, false⟩ { bilanzsumme := 400000000, umsatz := 600000000, arbeitnehmer := 1001 } ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ .nein = .ja ∧
    einzelberichtPflichtNeu ⟨false, false, false, false, false⟩ { bilanzsumme := 400000000, umsatz := 600000000, arbeitnehmer := 1001 } ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ .nein = .nein ∧
    einzelberichtPflichtNeu ⟨true, false, false, false, false⟩ { bilanzsumme := 400000000, umsatz := 600000000, arbeitnehmer := 1001 } ⟨2026, 1, 1⟩ ⟨2026, 12, 31⟩ .ja = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.Konzernabschluss
