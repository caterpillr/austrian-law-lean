import AustrianLawLean.ABGB.Adoption
import AustrianLawLean.ABGB.AdoptionWirkung
import AustrianLawLean.ABGB.AdoptionEnde

/-!
# Fragen: Adoption

Beispielfragen an die Module von AP 83. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Adoption

/-! ## Annahme an Kindesstatt: Voraussetzungen -/

open AustrianLawLean.Grundlagen ABGB.Adoption in
/-- **Frage:** Anna ist am 6. Dezember 2001 geboren und möchte am 5. Dezember 2026 ihren Neffen an
    Kindesstatt annehmen. Darf sie das?
    **Antwort:** Nicht an diesem Tag. Wahleltern müssen das 25. Lebensjahr vollendet haben (§ 193 Abs 1
    ABGB). Anna vollendet es erst mit dem Beginn ihres 25. Geburtstags am 6. Dezember 2026, also einen
    Tag nach dem 5. Dezember. Maßgeblich ist nach der Rechtsprechung der Tag der gerichtlichen
    Beschlussfassung erster Instanz (OGH 2 Ob 201/06g, 6 Ob 297/05b, RS0048768; Modell: `Lage.stichtag`):
    Wird erst ab dem 6. Dezember 2026 bewilligt, wäre sie alt genug. -/
theorem frage_zu_jung :
    Annehmender.mindestalter { geburt := ⟨2001, 12, 6⟩ } ⟨2026, 12, 5⟩ = false ∧
    Annehmender.mindestalter { geburt := ⟨2001, 12, 6⟩ } ⟨2026, 12, 6⟩ = true := by
  decide

open ABGB.Adoption in
/-- **Frage:** Der leibliche Vater meines Stiefsohns will einer Adoption durch mich nicht zustimmen,
    nennt aber keinen Grund. Ist die Adoption damit gescheitert?
    **Antwort:** Nein. Verweigert ein Elternteil die Zustimmung ohne gerechtfertigte Gründe
    (`weigerungGerechtfertigt := Wertung.nein`, Annahme aus dem Sachverhalt), hat das Gericht sie auf Antrag
    eines Vertragsteils zu ersetzen (§ 195 Abs 3 ABGB). Bis dahin ist die Annahme nicht bewilligbar
    (`Stand.genuegt = false`, auch bei offener Rechtfertigung `Stand.ersetzbarkeitOffen`); liegt ein
    gerechtfertigter Grund vor (`Wertung.ja`), ist die Zustimmung nicht ersetzbar (`Stand.fehlt`). -/
theorem frage_vater_verweigert :
    ({ art := .eltern, weigerungGerechtfertigt := .nein } : Zustimmungsberechtigter).stand = .ersetzbar ∧
    ({ art := .eltern } : Zustimmungsberechtigter).stand = .ersetzbarkeitOffen ∧
    ({ art := .eltern } : Zustimmungsberechtigter).stand.genuegt = false ∧
    ({ art := .eltern, weigerungGerechtfertigt := .ja } : Zustimmungsberechtigter).stand = .fehlt := by
  decide

open ABGB.Adoption in
/-- **Frage:** Ich will einen 40-jährigen Mann, den ich seit Jahren pflege, an Kindesstatt annehmen.
    Müssen seine Eltern zustimmen?
    **Antwort:** Nein. Bei einem volljährigen, entscheidungsfähigen Wahlkind haben die Eltern nur ein
    Recht auf Anhörung (§ 196 Abs 1 Z 2 ABGB), kein Zustimmungsrecht (§ 195 Abs 1 Z 1 gilt nur für
    minderjährige Wahlkinder). Nötig ist aber der Nachweis eines engen Verhältnisses (§ 194 Abs 1
    Satz 2), etwa fünf Jahre häusliche Gemeinschaft. **Wertungsannahmen:** `engesVerhaeltnisNachgewiesen := Wertung.ja`,
    `anliegenLeiblichenKindes := Wertung.nein` (ohne diese Festlegungen bleibt `bewilligbar = Wertung.offen`). -/
theorem frage_erwachsener_eltern :
    AnhoerungsArt.elternVolljaehrigesWahlkind ∈
      anhoerungsArten { geburt := ⟨1986, 7, 1⟩ } ⟨2026, 12, 5⟩ ∧
    ({ antrag := { erster := { geburt := ⟨1950, 1, 1⟩ } }
       wahlkind := { geburt := ⟨1986, 7, 1⟩ }
       stichtag := ⟨2026, 12, 5⟩
       engesVerhaeltnisNachgewiesen := .ja
       anliegenLeiblichenKindes := .nein } : Lage).bewilligbar = .ja ∧
    ({ antrag := { erster := { geburt := ⟨1950, 1, 1⟩ } }
       wahlkind := { geburt := ⟨1986, 7, 1⟩ }
       stichtag := ⟨2026, 12, 5⟩ } : Lage).bewilligbar = .offen := by
  decide

/-! ## Wirkungen: Erbrecht und Familie -/

open AustrianLawLean.ABGB.Erbrecht ABGB.AdoptionWirkung in
/-- **Frage:** Mein Stiefvater hat mich adoptiert. Erbe ich nach meinem leiblichen Vater weiter, wenn
    er stirbt und noch ein leibliches Kind hinterlässt?
    **Antwort:** Ja. Die im Erbrecht begründeten Rechte zwischen dem Wahlkind und den leiblichen
    Eltern bleiben aufrecht (§ 199 Abs 1 ABGB); im Modell teilen Sie sich mit Ihrem Geschwister die
    Verlassenschaft je zur Hälfte, und nach Ihrem Stiefvater erben Sie wie ein leibliches Kind. -/
theorem frage_erbe_vater :
    (erbquoteVon (.verwandter 10) (gesetzlicheErbfolge (erbfallNachElternteil 10 12))).gleich Quote.halb ∧
    (erbquoteVon (.verwandter 10) (gesetzlicheErbfolge (erbfallNachElternteil 10 11))).gleich Quote.halb := by
  decide

open ABGB.AdoptionWirkung in
/-- **Frage:** Wenn mein Stiefvater mich adoptiert, ist dann auch meine Mutter nicht mehr meine
    rechtliche Mutter?
    **Antwort:** Nein. Nimmt ein Ehegatte das Kind seines Ehegatten an, erlöschen die familienrechtlichen
    Beziehungen nur zum anderen Elternteil und dessen Verwandten (§ 197 Abs 4 ABGB); die Beziehung zur
    Mutter bleibt. Ihr leiblicher Vater schuldet Unterhalt weiter, aber im Nachrang hinter dem
    Wahlvater (§ 198 Abs 3). -/
theorem frage_mutter_bleibt :
    (erloschen (.partnerKind .vater)).mutter = false ∧ (erloschen (.partnerKind .vater)).vater = true ∧
    rang .wahleltern < rang .leiblicheEltern := by
  decide

open ABGB.Adoption in
/-- **Frage:** Wir sind Lebensgefährten, nicht verheiratet und nicht verpartnert, und wollen gemeinsam ein
    Kind annehmen. Schließt § 191 Abs 2 ABGB das aus?
    **Antwort:** Nein. Nach dem VfGH (G247/2021, Pkt 2.5.4 und 2.6) enthält § 191 Abs 2 keine Beschränkung
    der gemeinsamen Annahme auf Ehegatten; das Gericht prüft im Einzelfall das Kindeswohl (§ 194 Abs 1).
    Zwei Annehmende ganz ohne Paarbeziehung meldet das Modell dagegen als Hindernis (Lesart). -/
theorem frage_lebensgefaehrten :
    lageLebensgefaehrten.hindernisse = [] ∧
    lageUnverheiratetZu2.hindernisse = [.mehrereOhnePaarbeziehung] := by
  decide

/-! ## Widerruf -/

open ABGB.AdoptionEnde in
/-- **Frage:** Wir haben den Adoptionsvertrag nur mündlich geschlossen, das Gericht hat bewilligt, der Beschluss ist seit 10. Juni 2020
    rechtskräftig. Kann die Bewilligung noch widerrufen werden, weil der Vertrag nicht schriftlich war?
    **Antwort:** Nicht mehr, wenn der Antrag erst 2026 gestellt wird: Ein Widerruf wegen fehlender Schriftform ist nur auf Antrag möglich und nur,
    solange nicht mehr als fünf Jahre seit der Rechtskraft verstrichen sind (§ 200 Abs 1 Z 5 ABGB), hier bis 10. Juni 2025. Wurde
    der Antrag 2024 gestellt und noch 2024 entschieden, gibt es den Grund. Wurde der Antrag im Mai 2025 gestellt und erst im
    September 2025 entschieden, ist es offen, weil das Gesetz nicht sagt, ob der Antrag oder die Entscheidung zählt. -/
theorem frage_muendlich_widerruf :
    let k := Grundlagen.Fristende.argKalender .offen
    let lage := fun w => ({ schriftlich := false, nichtMehrAlsFuenfJahre := w } : WiderrufLage)
    (fuenfJahreEingehalten k ⟨2020, 6, 10⟩ ⟨2026, 6, 10⟩ none false = .nein ∧ widerrufsgruende (lage .nein) = []) ∧
    (fuenfJahreEingehalten k ⟨2020, 6, 10⟩ ⟨2024, 6, 10⟩ (some ⟨2024, 12, 2⟩) false = .ja ∧
      widerrufsgruende (lage .ja) = [.nichtSchriftlich]) ∧
    (fuenfJahreEingehalten k ⟨2020, 6, 10⟩ ⟨2025, 5, 12⟩ (some ⟨2025, 9, 1⟩) false = .offen ∧
      .nichtSchriftlich ∈ offeneWiderrufsgruende (lage .offen)) := by
  decide +kernel

end AustrianLawLean.Fragen.Adoption
