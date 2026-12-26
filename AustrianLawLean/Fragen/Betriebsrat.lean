import AustrianLawLean.ArbVG.Betriebsrat
import AustrianLawLean.ArbVG.BetriebsratAllaussagen
import AustrianLawLean.ArbVG.Kuendigungsverfahren
import AustrianLawLean.ArbVG.Kuendigungsanfechtung
import AustrianLawLean.ArbVG.Betriebsratsschutz

/-!
# Fragen: Betriebsrat, Kündigung und Kündigungsschutz

Beispielfragen an die Module `ArbVG.Betriebsrat`, `ArbVG.Kuendigungsverfahren`, `ArbVG.Kuendigungsanfechtung` und `ArbVG.Betriebsratsschutz` (§§ 40, 50, 105, 107, 120 bis 122 ArbVG).
Die Antworten gelten im Modell (siehe Dateikopf der Module); was dem Modell als Wertung oder Tatsache zugrunde liegt, steht im Sachverhalt der Frage. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Betriebsrat

open AustrianLawLean.ArbVG.Betriebsrat AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** In unserer Firma arbeiten vier Leute, alle über 16 und dauernd beschäftigt. Müssen wir einen Betriebsrat wählen? Und wie ist es mit fünf?
    **Antwort:** Mit vier nicht, mit fünf schon: Organe der Arbeitnehmerschaft sind in Betrieben zu bilden, in denen dauernd mindestens fünf stimmberechtigte Arbeitnehmer
    beschäftigt werden (§ 40 Abs 1 ArbVG), und der Betriebsrat besteht dann aus einem Mitglied (§ 50 Abs 1). Die Pflicht, ihn zu bilden, trifft nach OGH RS0051100 die Arbeitnehmerschaft,
    nicht den Betriebsinhaber. Heimarbeiter und ausgeschlossene Familienangehörige des Betriebsinhabers zählen nicht mit, und wer das 16. Lebensjahr noch nicht vollendet hat, auch nicht. -/
theorem frage_betriebsrat_kleine_firma :
    organeZuBilden (List.replicate 4 (gewoehnlicherArbeitnehmer .arbeiter)) = nein ∧ organeZuBilden (List.replicate 5 (gewoehnlicherArbeitnehmer .arbeiter)) = ja ∧
    mitgliederzahl 5 = 1 := by
  decide

open AustrianLawLean.ArbVG.Betriebsrat in
/-- **Frage:** Wir sind 130 Beschäftigte. Wie groß ist der Betriebsrat, und wie viele Mitglieder können wir freistellen lassen?
    **Antwort:** Der Betriebsrat hat 5 Mitglieder: vier Mitglieder bis hundert Arbeitnehmer, und für je weitere hundert Arbeitnehmer ein weiteres Mitglied, Bruchteile voll gerechnet (§ 50 Abs 1 ArbVG).
    Eine Freistellung auf Antrag gibt es erst in Betrieben mit mehr als 150 Arbeitnehmern (§ 117 Abs 1), bei 130 also noch keine. Maßgeblich ist die Zahl am Tag der Betriebsversammlung
    zur Wahl des Wahlvorstandes (§ 50 Abs 2). -/
theorem frage_mitglieder_und_freistellung_130 :
    mitgliederzahl 130 = 5 ∧ freistellungMindestens 130 = 0 ∧ freistellungMindestens 151 = 1 := by
  decide

open AustrianLawLean.ArbVG.Kuendigungsverfahren AustrianLawLean.AVG.Fristen AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Mein Chef hat mich gekündigt, ohne vorher den Betriebsrat zu informieren. Ist die Kündigung gültig?
    **Antwort:** Im Modell nein: Der Betriebsinhaber muss den Betriebsrat vor jeder Kündigung verständigen, der innerhalb einer Woche Stellung nehmen kann; eine vor Ablauf dieser Frist
    ausgesprochene Kündigung ist rechtsunwirksam (§ 105 Abs 1 und 2 ArbVG). Wurde der Betriebsrat gar nicht verständigt, ist das nach dem Modell erst recht so (**Lesart** des Wortlauts; ein
    Rechtssatz, der es ausdrücklich sagt, wurde nicht gefunden). Eine bloße Gleichschrift des Kündigungsschreibens am selben Tag ist keine Verständigung von der beabsichtigten Kündigung
    (OGH RS0051587). Ob die Kündigung auch aus anderen Gründen unwirksam ist, sagt das Modell nicht. -/
theorem frage_kuendigung_ohne_verstaendigung :
    kuendigungAusgesprochen kalender2026 .betriebsratBesteht .keine false ⟨2026, 3, 20⟩ = .unwirksamOhneVerstaendigung ∧
    kuendigungAusgesprochen kalender2026 .betriebsratBesteht (.am ⟨2026, 3, 2⟩) false ⟨2026, 3, 9⟩ = .unwirksamVorAblaufDerFrist ∧
    kuendigungAusgesprochen kalender2026 .betriebsratBesteht (.am ⟨2026, 3, 2⟩) false ⟨2026, 3, 10⟩ = .ohneMangelDesVorverfahrens := by
  decide +kernel

open AustrianLawLean.ArbVG.Kuendigungsverfahren AustrianLawLean.AVG.Fristen AustrianLawLean.ArbVG.Kuendigungsanfechtung in
/-- **Frage:** Ich wurde am 2. März 2026 gekündigt, der Betriebsrat hat nicht widersprochen. Bis wann kann ich die Kündigung bei Gericht anfechten?
    **Antwort:** Zwei Wochen nach Zugang, also bis einschließlich 16. März 2026 (§ 105 Abs 4 ArbVG); am 17. März wäre es nach dem Fristende. Die Fristen des ArbVG rechnen sich nach §§ 32 und 33 AVG (§ 169 ArbVG): Fällt das Ende auf einen Samstag, Sonntag, Feiertag, Karfreitag oder den 24. Dezember,
    gilt der nächste andere Tag als letzter Tag (der 16. März 2026 ist ein Montag, die Frist verschiebt sich hier nicht). Hätte der Betriebsrat ausdrücklich widersprochen, ficht zuerst er an (eine Woche), und ich selbst nur auf mein Verlangen
    an ihn und danach zwei Wochen länger (OGH RS0133000). Es genügt, die Klage am letzten Tag zur Post zu geben (§ 33 Abs 3 AVG, RS0052030). -/
theorem frage_anfechtungsfrist :
    anfechtungsfrist kalender2026 .betriebsratBesteht .arbeitnehmer .keineStellungnahme false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .bis ⟨2026, 3, 16⟩ ∧
    rechtzeitigAm (.bis ⟨2026, 3, 16⟩) ⟨2026, 3, 16⟩ = .innerhalbDerFrist ∧
    rechtzeitigAm (.bis ⟨2026, 3, 16⟩) ⟨2026, 3, 17⟩ = .nachFristende ∧
    anfechtungRechtzeitig (.bis ⟨2026, 3, 16⟩) ⟨2026, 3, 20⟩ (some ⟨2026, 3, 16⟩) = .innerhalbDerFrist := by
  decide +kernel

open AustrianLawLean.ArbVG.Kuendigungsanfechtung in
/-- **Frage:** Ich bin seit drei Monaten im Betrieb und wurde gekündigt, weil ich in der Gewerkschaft aktiv bin. Kann ich anfechten, obwohl ich noch keine sechs Monate da bin?
    **Antwort:** Ja. Die Wartezeit von sechs Monaten gilt nur für die Anfechtung wegen Sozialwidrigkeit (§ 105 Abs 3 Z 2 ArbVG); die Anfechtung wegen eines verpönten Motivs (Z 1) hat sie nicht.
    Ich muss das Motiv glaubhaft machen, und die Klage wird abgewiesen, wenn ein anderes, vom Arbeitgeber glaubhaft gemachtes Motiv wahrscheinlicher ist (Abs 5). Das Modell nimmt an, dass das
    Motiv glaubhaft gemacht ist und kein anderes überwiegt (`anderesMotivWahrscheinlicher := nein`; ohne Angabe wäre es offen). -/
theorem frage_gewerkschaftsmotiv :
    ausgang { monateImBetrieb := 3, brStellung := .keineStellungnahme, motiv := some .gewerkschaftTaetigkeit, anderesMotivWahrscheinlicher := .nein } = .unwirksamWegenMotiv .gewerkschaftTaetigkeit ∧
    sozial { monateImBetrieb := 3, brStellung := .keineStellungnahme, wesentlicheInteressenBeeintraechtigt := .ja } = .wartezeitNichtErfuellt := by
  decide

open AustrianLawLean.ArbVG.Betriebsratsschutz AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ein Betriebsratsmitglied bei uns stört ständig den Betrieb. Können wir es einfach kündigen?
    **Antwort:** Nein. Ein Betriebsratsmitglied darf bei sonstiger Rechtsunwirksamkeit nur nach vorheriger Zustimmung des Gerichts gekündigt werden (§ 120 Abs 1 ArbVG), und das Gericht darf
    nur aus den Gründen des § 121 zustimmen (Z 1 bis 3; die Gründe sind nach OGH RS0110651 taxativ). Ob das „Stören“ einen dieser Gründe erfüllt, etwa eine beharrliche Pflichtverletzung (Z 3), hängt von den Umständen ab und entscheidet das Gericht: Bei einer beharrlichen Pflichtverletzung ist grundsätzlich eine
    Abmahnung nötig (RS0115138), und das Verhalten in Ausübung des Mandats kann durch die Mandatsschutzklausel entschuldbar sein. Der Beweis rechnet mit dem Fall, dass keiner der Gründe vorliegt (**Annahme dieses
    Beispiels**: alle Wertungen `nein`): Dann darf das Gericht nicht zustimmen. „Erfüllt“ heißt im Modell nur, dass das Gericht zustimmen darf. -/
theorem frage_betriebsrat_kuendigen :
    kuendigungWirkung120 true .keine = .rechtsunwirksam ∧ kuendigungWirkung120 true .vorher = .nichtWegenSchutzUnwirksam ∧
    voraussetzung121 { einstellungOderEinschraenkung := nein, nachweisKeineWeiterbeschaeftigung := nein, arbeitsunfaehig := nein, wiederherstellungAbsehbar := ja,
                       weiterbeschaeftigungZumutbarKrank := ja, beharrlich := nein, unzumutbarDisziplin := nein, mandatsklausel := nein } = .nichtErfuellt := by
  decide

open AustrianLawLean.ArbVG.Betriebsrat in
/-- **Frage:** Bei der Betriebsversammlung zur Wahl des Wahlvorstandes sind 900 Arbeitnehmer beschäftigt. Hat der künftige Betriebsrat ein Mitglied mehr, wenn an diesem Tag ein einziger Arbeitnehmer mehr beschäftigt ist?
    **Antwort:** Ja, für die Zahl an diesem Stichtag: Bei 900 Arbeitnehmern hat er 12 Mitglieder, bei 901 dreizehn, denn für je weitere hundert Arbeitnehmer kommt ein Mitglied dazu und Bruchteile von hundert werden für voll gerechnet
    (§ 50 Abs 1 ArbVG). Das gilt für jede Hunderterstelle von 101 bis 901 (`mitgliederzahl_sprung_gdw`); zwischen 901 und 1 000 Arbeitnehmern bleibt es bei 13. Maßgeblich ist die Zahl am Tag der
    Betriebsversammlung zur Wahl des Wahlvorstandes, spätere Änderungen ändern die Mitgliederzahl nicht (§ 50 Abs 2). -/
theorem frage_betriebsrat_ein_mehr :
    mitgliederzahl 900 = 12 ∧ mitgliederzahl 901 = 13 ∧ mitgliederzahl 1000 = 13 := by
  decide

open AustrianLawLean.ArbVG.Betriebsrat in
/-- **Frage:** Es gibt getrennte Betriebsräte der Arbeiter und der Angestellten mit je 151 Arbeitnehmern. Wie viele Mitglieder können sie auf Antrag freistellen lassen, und wie viele wären es bei einem gemeinsamen Betriebsrat für alle 302?
    **Antwort:** Auf Antrag des Betriebsrates (§ 117 Abs 1) je Gruppe eines, zusammen zwei; bei einem gemeinsamen Betriebsrat für 302 Beschäftigte nur eines (§ 117 Abs 1 und 2 ArbVG, im Modell mit der Lesart, dass Bruchteile der weiteren dreitausend nicht
    gerechnet werden). Umgekehrt können zwei Gruppen mit je 100 Beschäftigten keine Freistellung verlangen, ein gemeinsamer Betrieb mit 200 schon (`freistellung_getrennt_unvergleichbar`). -/
theorem frage_freistellung_getrennt :
    freistellungGetrennt 151 151 = 2 ∧ freistellungMindestens 302 = 1 ∧
    freistellungGetrennt 100 100 = 0 ∧ freistellungMindestens 200 = 1 := by
  decide

end AustrianLawLean.Fragen.Betriebsrat
