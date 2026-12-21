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
**Antwort:** Nein (§ 107 Abs 1: Die Anmeldungen sind von sämtlichen Gesellschaftern zu bewirken). Im Modell ersetzt kein Fremder einen fehlenden Gesellschafter, gleich wie viele
Fremde mitwirken; umgekehrt schaden weitere Anmelder nie, wenn alle Gesellschafter dabei sind (Annahme: die Liste der Gesellschafter steht fest). -/
theorem frage_anmeldung_alle_gesellschafter :
    (∀ (gesellschafter anmelder : List Nat) (g : Nat), g ∈ gesellschafter → g ∉ anmelder →
      alleHabenAngemeldet gesellschafter anmelder = false) ∧
    alleHabenAngemeldet [1, 2, 3] [1, 2, 7] = false ∧ alleHabenAngemeldet [1, 2, 3] [1, 2, 3, 7] = true :=
  ⟨fun gs an g h1 h2 => alle_angemeldet_fremde_unerheblich gs an g h1 h2, by decide, by decide⟩

/-- **Frage:** Wir sind zwei Gesellschafter einer offenen Gesellschaft; einer bringt 300 Euro ein, der andere arbeitet nur mit und hat im Vertrag keinen Kapitalanteil
bekommen. Wie sind wir beteiligt?
**Antwort:** Offen. § 109 Abs 1 sagt nicht, ob dann der Wert null (Satz 1) oder ‚im Zweifel gleiche Teile‘ (Satz 2) gilt; das Modell entscheidet das nicht, sondern gibt `offen`, sobald ein
Beitrag keinen bestimmten Wert hat. Haben dagegen alle Beiträge einen bestimmten Wert, ist die Beteiligung nie offen. -/
theorem frage_beteiligung_arbeitsgesellschafter :
    beteiligung [.einlage 30000, .dienste none] = .offen ∧
    (∀ ws : List Nat, beteiligung (ws.map Beitrag.einlage) ≠ .offen) :=
  ⟨by decide, fun ws => beteiligung_nie_offen_nur_einlagen ws⟩

/-- **Frage:** Der Gesellschaftsvertrag schweigt zu Nachschüssen. Die Mehrheit hat sie beschlossen, ob die Fortführung sonst unmöglich wäre, ist aber streitig. Besteht die Pflicht, einen
Nachschuss zu leisten?
**Antwort:** Offen, solange beides unentschieden ist. Steht dagegen fest, dass die Fortführung auch ohne Nachschuss möglich ist (oder fehlt die Mehrheit), gibt es sicher keine Pflicht (§ 109 Abs 3
und Abs 4 Satz 1), selbst wenn das andere Merkmal offen bleibt. Im Modell verteilt ein beschlossener Betrag auf die Kapitalanteile nie mehr als den Betrag: 1001 Cent bei 60 : 40 ergeben 600 und 400 Cent. -/
theorem frage_nachschuss_offen_oder_keine :
    nachschusspflicht false .ja .offen = .offen ∧ nachschusspflicht false .ja .nein = .keine ∧
    nachschusspflicht false .offen .nein = .keine ∧
    (∀ (betrag : Nat) (kap : List Nat), (nachschussVerteilung betrag kap).sum ≤ betrag) :=
  ⟨by decide, by decide, by decide, fun b k => nachschuss_verteilung_summe_le b k⟩

end AustrianLawLean.Fragen.OGAnmeldungBeteiligung
