import AustrianLawLean.UGB.OGAnmeldungBeteiligungAllaussagen

/-!
# Fragen: Offene Gesellschaft, §§ 106 bis 109 UGB

Beispielfragen an das Modul `UGB.OGAnmeldungBeteiligungAllaussagen`. Die Antworten gelten im Modell (Fassung vom 16. Dezember 2026, siehe Kopf von
`UGB.OGAnmeldungBeteiligung`); Abrunden der Nachschussanteile ist dort eine Lesart. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OGAnmeldungBeteiligung

open UGB.OGAnmeldungBeteiligung

/-- **Frage:** Unsere offene Gesellschaft hat drei Gesellschafter. Reicht es für die Anmeldung zum Firmenbuch, wenn zwei von ihnen anmelden und ein Steuerberater
mitunterschreibt?
**Antwort:** Nein (§ 107 Abs 1: ‚von sämtlichen Gesellschaftern zu bewirken‘). Im Modell ersetzt kein Fremder einen fehlenden Gesellschafter, gleich wie viele
Fremde mitwirken; umgekehrt schaden weitere Anmelder nie, wenn alle Gesellschafter dabei sind (Annahmen: die Liste der Gesellschafter steht fest, und der Steuerberater handelt nicht als Bevollmächtigter des dritten Gesellschafters; Vertretung ist nicht modelliert). -/
theorem frage_anmeldung_alle_gesellschafter :
    (∀ (gesellschafter anmelder : List Nat) (g : Nat), g ∈ gesellschafter → g ∉ anmelder →
      alleHabenAngemeldet gesellschafter anmelder = false) ∧
    (∀ gesellschafter anmelder extra : List Nat, alleHabenAngemeldet gesellschafter anmelder = true →
      alleHabenAngemeldet gesellschafter (anmelder ++ extra) = true) ∧
    alleHabenAngemeldet [1, 2, 3] [1, 2, 7] = false ∧ alleHabenAngemeldet [1, 2, 3] [1, 2, 3, 7] = true :=
  ⟨fun gs an g h1 h2 => alle_angemeldet_fremde_unerheblich gs an g h1 h2,
    fun gs an ex h => alle_angemeldet_mono gs an ex h, by decide, by decide⟩

/-- **Frage:** Wir sind zwei Gesellschafter einer offenen Gesellschaft; einer bringt 300 Euro ein, der andere arbeitet nur mit, und der Vertrag sagt nichts darüber,
welchen Wert seine Dienste haben oder wie wir beteiligt sind. Wie sind wir beteiligt?
**Antwort:** Offen. § 109 Abs 1 sagt nicht, ob dann der Wert null (Satz 1) oder ‚im Zweifel gleiche Teile‘ (Satz 2) gilt; das Modell entscheidet das nicht, sondern gibt `offen`, sobald ein
Beitrag keinen bestimmten Wert hat. Haben dagegen alle Beiträge einen bestimmten Wert, ist die Beteiligung nie offen. Eine Vereinbarung geht vor (§ 109 Abs 1 Satz 1); für den Gewinn eines Arbeitsgesellschafters ohne Kapitalanteil sieht
§ 121 Abs 3 zudem einen angemessenen Betrag vor (hier nicht geprüft). -/
theorem frage_beteiligung_arbeitsgesellschafter :
    beteiligung [.einlage 30000, .dienste none] = .offen ∧
    (∀ bs : List Beitrag, (∀ b ∈ bs, b.kapitalanteil ≠ none) → beteiligung bs ≠ .offen) :=
  ⟨by decide, fun bs h hoff => by
    obtain ⟨b, hb, hn⟩ := (beteiligung_offen_gdw bs).1 hoff
    exact h b hb hn⟩

/-- **Frage:** Der Gesellschaftsvertrag schweigt zu Nachschüssen. Die Mehrheit hat sie beschlossen, ob die Fortführung sonst unmöglich wäre, ist aber streitig. Besteht die Pflicht, einen
Nachschuss zu leisten?
**Antwort:** Offen, solange nicht entschieden ist, ob die Fortführung ohne Nachschuss unmöglich wäre. Steht dagegen fest, dass die Fortführung auch ohne Nachschuss möglich ist, gibt es sicher keine Pflicht (§ 109 Abs 3 und Abs 4 Satz 1),
selbst wenn die Mehrheit offen bleibt; ebenso, wenn feststeht, dass die Mehrheit fehlt. -/
theorem frage_nachschuss_offen_oder_keine :
    nachschusspflicht false .ja .offen = .offen ∧ nachschusspflicht false .ja .nein = .keine ∧
    nachschusspflicht false .offen .nein = .keine ∧ nachschusspflicht false .nein .offen = .keine :=
  ⟨by decide, by decide, by decide, by decide⟩

/-- **Frage:** Die Gesellschafter haben 1001 Cent (10,01 Euro) Nachschuss im Verhältnis 60 : 40 beschlossen. Wird mehr als der Betrag verlangt?
**Antwort:** Nein. Im Modell (Abrunden je Anteil, Lesart; das Gesetz nennt keine Rundung) verteilt die Verteilung nie mehr als den beschlossenen Betrag; bei 1001 Cent sind es 600 und 400 Cent, ein Cent bleibt unverteilt. -/
theorem frage_nachschuss_verteilung :
    (∀ (betrag : Nat) (kap xs : List Nat), nachschussVerteilung betrag kap = .zugewiesen xs → xs.sum ≤ betrag) ∧
    nachschussVerteilung 1001 [60, 40] = .zugewiesen [600, 400] :=
  ⟨fun b k xs h => nachschuss_verteilung_summe_le b k xs h, by decide⟩

end AustrianLawLean.Fragen.OGAnmeldungBeteiligung
