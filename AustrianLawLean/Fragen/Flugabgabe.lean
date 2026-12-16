import AustrianLawLean.FlugAbgG.AbgabeAllaussagen

/-!
# Fragen: Flugabgabe (§§ 4, 5, 16 Abs 7 FlugAbgG)

Beispielfragen an das Modul `FlugAbgG.AbgabeAllaussagen`. Die Antworten gelten im Modell (Fassung und Quellen siehe Dateikopf von `FlugAbgG.Abgabe`,
geltende Fassung 7. Dezember 2026). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Flugabgabe

open FlugAbgG.Abgabe

/-- **Frage:** Ein Flug von Wien nach Salzburg ist 250 km lang, einer von Wien nach Lissabon mehr als 350 km. Kann der kürzere Flug mehr Flugabgabe je Passagier kosten, wenn ich mein Ticket nach dem 31. August 2020 gekauft habe?
**Antwort:** Ja. Für Abflüge nach dem 31. August 2020 sind es im Modell (§ 5 Abs 1 und 2 FlugAbgG) 30 Euro unter 350 km und 12 Euro ab 350 km, für jeden Zielflugplatz; der Tarif
steigt mit der Entfernung nie. Annahmen: Rechtsgeschäft (Ticket) nicht vor dem 1. September 2020, gewöhnlicher Passagier, abgabepflichtiger Abflug, Entfernung als Großkreisentfernung gegeben. -/
theorem frage_kurzer_flug_teurer :
    betrag .ab2020 .kurz 250000 = some 3000 ∧ betrag .ab2020 .lang 2000000 = some 1200 ∧
    (∀ z (e e' : Nat), e ≤ e' → ∀ b b', betrag .ab2020 z e = some b → betrag .ab2020 z e' = some b' → b' ≤ b) :=
  ⟨by decide, by decide, fun z e e' h => betrag_neu_fallend_in_entfernung z e e' h⟩

/-- **Frage:** Ich habe im August 2020 ein Ticket gekauft und fliege im Juni 2030. Gilt für mich noch die alte Staffel von 3,50, 7,50 und 17,50 Euro?
**Antwort:** Ja, im Modell: Nach § 16 Abs 7 FlugAbgG gilt die frühere Fassung auch für Abflüge nach dem 31. August 2020, wenn ihnen ein Rechtsgeschäft zugrunde liegt, das vor dem 1. September 2020
abgeschlossen wurde. Annahmen: der Ticketkauf ist das „Rechtsgeschäft“ des Satzes 4 (Lesart, das Gesetz sagt es nicht; Umbuchungen nach dem 31. August 2020 sind offen), es liegt dem Abflug zugrunde (das Modell prüft das nicht), der Abflug ist abgabepflichtig. Mit Ticket vom 1. September 2020 gilt der geltende Tarif. -/
theorem frage_ticket_august_2020 :
    fassungFuer (datum 2030 6 1) (some (datum 2020 8 15)) = .bis2020 ∧ fassungFuer (datum 2030 6 1) (some (datum 2020 9 1)) = .ab2020 := by decide

/-- **Frage:** Ich fliege von einem Flughafen mit 100 Personen an Bord, davon ein Säugling ohne Sitzplatz. Zahlt für ihn jemand die Flugabgabe, und kann die Abgabe sinken, wenn Personen dazukommen?
**Antwort:** Nein für den Säugling ohne Sitzplatz (unter zwei Jahren, § 3 Z 1 FlugAbgG, bewiesen für ein Beispiel); nein zur zweiten Frage: Die Abgabe ist die Summe der Abgaben der Teile (`abgabe_append`), also nie niedriger, wenn Personen dazukommen
(nicht streng: befreite Personen ändern sie nicht; der Satz beweist die Summe, nicht diesen Zusatz). Annahmen: dieselbe Fassung und Entfernung, Abflug abgabepflichtig. -/
theorem frage_saeugling_und_summe :
    personBefreit ⟨10, false, false, none⟩ = true ∧
    ∀ f z e a (ps qs : List Person) x y, abgabe f z e a ps = some x → abgabe f z e a qs = some y → abgabe f z e a (ps ++ qs) = some (x + y) :=
  ⟨by decide, fun f z e a ps qs x y hx hy => abgabe_append f z e a ps qs x y hx hy⟩

end AustrianLawLean.Fragen.Flugabgabe
