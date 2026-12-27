import AustrianLawLean.KtnWBFG.Mietwohnbau
import AustrianLawLean.KtnWBFG.Vergabe
import AustrianLawLean.KtnWBFG.Ersterwerb
import AustrianLawLean.KtnWBFG.Eigenmittelersatz
import AustrianLawLean.KtnWBFG.Sanierung

/-!
# Fragen: Wohnbauförderung in Kärnten

Alltagsfragen an die Module zum Kärntner Wohnbauförderungsgesetz 2017 (Mietwohnungen, Vergabe, Ersterwerb, Eigenmittelersatzkredit,
Sanierung). Die Antworten gelten im Modell (siehe die Dateiköpfe): Die Richtlinien des Landes mit ihren Zahlen sind nicht eingerechnet.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WohnbaufoerderungKaernten

open AustrianLawLean.KtnWBFG

/-! ## Mieten und Kaufen -/

/-- **Frage:** Sie leben in Kärnten allein und verdienen 53 000,01 Euro im Jahr, einen Cent über der Grenze. Dürfen Sie eine geförderte
    Mietwohnung bekommen?
    **Antwort:** Nein. In Kärnten zählt bei der Miete die Einkommensgrenze genau. Nur in Ausnahmefällen, etwa nach drei Monaten ohne Mieter in
    einer schrumpfenden Gemeinde, wenn auch in absehbarer Zeit keine Vermietung zu erwarten ist, oder bei einer Ersatzwohnung, kann davon
    abgesehen werden. -/
theorem frage_miete_einen_cent_darueber :
    Vergabe.vermietungZulaessig 2026 Foerderungswerber.geltend Foerderungswerber.beispielPersonCentUeber Vergabe.beispielKeine = some .nein ∧
    Vergabe.vermietungZulaessig 2026 Foerderungswerber.geltend Foerderungswerber.beispielPersonCentUeber Vergabe.beispielLeerstand = some .offen := by
  decide

/-- **Frage:** Sie verdienen in Kärnten allein 53 000,01 Euro, kaufen eine neue Eigentumswohnung vom Bauträger und wollen dafür eine Förderung.
    Ist das möglich?
    **Antwort:** Ja. In Kärnten wird beim Kauf eine kleine Überschreitung geduldet; die Förderung wird dann um 25 % gekürzt. Alle anderen
    Voraussetzungen müssen erfüllt sein. -/
theorem frage_kauf_einen_cent_darueber :
    Ersterwerb.ersterwerb Foerderungswerber.geltend Foerderungswerber.beispielPersonCentUeber Ersterwerb.beispielKauf =
      some (.gefoerdert 25) := by decide +kernel

/-- **Frage:** Sie wollen in Kärnten ein Eigenheim vom Bauträger kaufen, dessen Baubewilligung vor sechs Jahren erteilt wurde. Gibt es dafür die
    Ersterwerbsförderung?
    **Antwort:** Nein. Bei Eigenheimen darf die Baubewilligung in Kärnten höchstens fünf Jahre zurückliegen. Bei Eigentumswohnungen gibt es diese
    Grenze nicht. -/
theorem frage_alte_bewilligung :
    Ersterwerb.ersterwerb Foerderungswerber.geltend Foerderungswerber.beispielPerson
        { Ersterwerb.beispielKauf with objekt := .eigenheim, wohnungen := 1, baubewilligung := ⟨2020, 5, 4⟩ } = some .versagt ∧
    Ersterwerb.ersterwerb Foerderungswerber.geltend Foerderungswerber.beispielPerson
        { Ersterwerb.beispielKauf with baubewilligung := ⟨2020, 5, 4⟩ } = some (.gefoerdert 0) := by decide +kernel

/-- **Frage:** Sie mieten in Kärnten eine geförderte Wohnung, die eine gemeinnützige Bauvereinigung ohne den vorgeschriebenen Eigenanteil
    gebaut hat. Ab wann können Sie die Wohnung kaufen?
    **Antwort:** Offen. Steht das Haus in einem Wohnbauprogramm ab 2018 und wurde die Förderung in Kärnten ab 2023 beantragt, sind es fünf
    Jahre Mietdauer. Bei einem Antrag davor sagt das Gesetz
    nicht, ob noch die alten zehn Jahre gelten oder schon die fünf. -/
theorem frage_kaufoption :
    Mietwohnbau.kaufoption 2024 ⟨2024, 1, 1⟩ 0 10000000 = .nachJahren 5 ∧
    Mietwohnbau.kaufoption 2020 ⟨2020, 1, 1⟩ 0 10000000 = .fuenfOderZehn := by
  decide

/-! ## Eigenmittel und Sanierung -/

/-- **Frage:** Sie leben in Kärnten allein, verdienen 35 000 Euro im Jahr und sollen für eine geförderte Mietwohnung einen Baukostenanteil zahlen.
    Kann es dafür einen Kredit geben?
    **Antwort:** Ja. Bis zu zwei Dritteln der Einkommensgrenze (rund 35 300 Euro für eine Person) gilt der Anteil für die angemessene Fläche als
    nicht zumutbar; dafür darf das Land dem Bauträger einen Eigenmittelersatzkredit gewähren. -/
theorem frage_baukostenanteil :
    Eigenmittelersatz.aufbringungZumutbar ⟨2026, 1, 1⟩ Foerderungswerber.geltend 1 3500000 = some .nein ∧
    Eigenmittelersatz.sicherUnzumutbarCent ⟨2026, 1, 1⟩ Foerderungswerber.geltend 1 3500000 1000000 100 = some 500000 := by decide

/-- **Frage:** Sie haben in Kärnten ein Haus, das vor zehn Jahren bewilligt wurde, und wollen die Außenwände dämmen. Gibt es eine
    Sanierungsförderung?
    **Antwort:** Nein, außer die Dämmung dient den Wohnbedürfnissen eines Menschen mit Behinderung oder eines pflegebedürftigen Menschen. Sonst
    muss die Baubewilligung für Wärmedämmung in Kärnten mindestens 20 Jahre alt sein. Für Barrierefreiheit oder einen Fernwärmeanschluss gilt
    diese Grenze nicht, ebenso nicht bei außergewöhnlichen Unwetter- und Katastrophenschäden (ohne Schneedruck und
    Hagel). -/
theorem frage_junges_haus :
    Sanierung.foerderfaehig { Sanierung.beispielVorhaben with baubewilligung := ⟨2016, 5, 4⟩ } = some .nein ∧
    Sanierung.foerderfaehig { Sanierung.beispielVorhaben with baubewilligung := ⟨2016, 5, 4⟩, bereich := .barrierefrei } = some .ja ∧
    Sanierung.foerderfaehig { Sanierung.beispielVorhaben with baubewilligung := ⟨2016, 5, 4⟩, fernwaerme := true } = some .ja ∧
    Sanierung.foerderfaehig { Sanierung.beispielVorhaben with baubewilligung := ⟨2016, 5, 4⟩, behinderungOderPflege := true } = some .ja := by
  decide +kernel

/-- **Frage:** Sie sind in Kärnten Mieterin und wollen in Ihrer Wohnung barrierefrei umbauen. Können Sie selbst den Antrag stellen?
    **Antwort:** Ja. In Kärnten darf der Mieter für Maßnahmen innerhalb der Wohnung ansuchen, nicht für Maßnahmen am Haus. -/
theorem frage_mieterin_antrag :
    Sanierung.werberErlaubt .wohnungsinhaber .barrierefrei true = true ∧
    Sanierung.werberErlaubt .wohnungsinhaber .barrierefrei false = false := by decide

end AustrianLawLean.Fragen.WohnbaufoerderungKaernten
