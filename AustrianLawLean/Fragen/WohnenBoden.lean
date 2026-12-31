import AustrianLawLean.LPachtG.Kern
import AustrianLawLean.StartWG.Kern

/-!
# Fragen: Landpacht (Landpachtgesetz) und Startwohnung (Startwohnungsgesetz § 5 Abs 4, § 13 Abs 2)

Beispielfragen an das Modul `AustrianLawLean.LPachtG.Kern`. Die Antworten gelten im Modell (Richtpachtzeiten, Sperren, Antragsfristen,
Pachtzins; siehe Dateikopf des Moduls) und an `AustrianLawLean.StartWG.Kern`. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WohnenBoden

/-! ## Verlängerung eines Landpachtvertrags -/

open AustrianLawLean.LPachtG in
/-- **Frage:** Sie haben in Österreich ein einzelnes Grundstück als Weingarten gepachtet, ausdrücklich auf zehn Jahre befristet. Kann das Gericht den Vertrag auf Ihren Antrag verlängern?
    **Antwort:** Nein. Ein einzelnes Grundstück mit Weinbau hat eine Richtpachtzeit von zehn Jahren, und eine Befristung auf diese Zeit sperrt die Verlängerung (§§ 5, 6 Landpachtgesetz). -/
theorem frage_weingarten_gesperrt :
    verlaengerungZulaessig ⟨richtpacht .grundstueck .sonderkultur, some 120, false, false, 0⟩ .offen = .nein := by
  decide

open AustrianLawLean.LPachtG in
/-- **Frage:** Sie haben in Österreich einen Acker auf vier Jahre gepachtet und wollen verlängern. Geht das?
    **Antwort:** Das ist offen. Die vier Jahre liegen unter der Richtpachtzeit von fünf Jahren, deshalb ist die Verlängerung nicht schon gesperrt. Ob das Gericht verlängert, entscheidet es nach einer Abwägung der Interessen (§ 6 Landpachtgesetz). -/
theorem frage_acker_offen :
    verlaengerungZulaessig ⟨richtpacht .grundstueck .andere, some 48, false, false, 0⟩ .offen = .offen := by
  decide

open AustrianLawLean.LPachtG in
/-- **Frage:** Ihre Pacht in Österreich endet am 31. März 2027. Bis wann müssen Sie beim Gericht die Verlängerung beantragen?
    **Antwort:** Spätestens zwei Monate vor dem Ende, also bis 31. Jänner 2027 (§ 10 Abs 1 Z 1 Landpachtgesetz). Das ist ein Sonntag: Bringen Sie den Antrag am Samstag, dem 30. Jänner, ein, sind Sie sicher rechtzeitig. Am Sonntag selbst ist es offen. -/
theorem frage_antrag_frist :
    antragZ1 ⟨2027, 3, 31⟩ ⟨2027, 1, 30⟩ = .ja ∧ antragZ1 ⟨2027, 3, 31⟩ ⟨2027, 1, 31⟩ = .offen := by
  decide

/-! ## Pachtzins -/

open AustrianLawLean.LPachtG in
/-- **Frage:** Sie zahlen in Österreich 12 000 Euro Pacht im Jahr für eine Fläche, die bei ordentlicher Bewirtschaftung nur 9 000 Euro Ertrag bringt. Können Sie eine Senkung verlangen?
    **Antwort:** Ja, wenn Sie es beantragen, weil die Pacht den erzielbaren Ertrag übersteigt (§ 11 Abs 1 Landpachtgesetz). Ohne Antrag gibt es keine Senkung. -/
theorem frage_pacht_zu_hoch :
    anpassungVoraussetzung ⟨1200000, 900000, 1000000, true⟩ = .ja ∧
    anpassungVoraussetzung ⟨1200000, 900000, 1000000, false⟩ = .nein := by
  decide

/-! ## Startwohnung: vorzeitige Kündigung und Gerichtsgebühren -/

open AustrianLawLean.StartWG in
/-- **Frage:** Sie wohnen in Österreich in einer Startwohnung und ziehen im Mai 2027 wegen eines neuen Arbeitsplatzes in eine andere Stadt. Wann können Sie kündigen?
    **Antwort:** Mit einem wichtigen Grund können Sie schriftlich kündigen, etwa wenn die Arbeit einen Wohnsitzwechsel erfordert (§ 5 Abs 4 Startwohnungsgesetz). Geht die Kündigung am 31. Mai 2027 zu, endet der Vertrag am 31. August 2027. Ohne wichtigen Grund geht diese vorzeitige Kündigung nicht. -/
theorem frage_startwohnung_kuendigung :
    kuendigungsende ⟨2027, 5, 31⟩ = ⟨2027, 8, 31⟩ := by
  decide

open AustrianLawLean.StartWG in
/-- **Frage:** Ihre Startwohnung in Österreich hat 90 Quadratmeter Nutzfläche. Sind Sie bei einer durch die Finanzierung veranlassten Eingabe von den Gerichtsgebühren befreit?
    **Antwort:** Das ist offen. Das Startwohnungsgesetz sieht die Befreiung bis 90 Quadratmeter vor, das Gerichtsgebührengesetz erklärt aber Befreiungen in anderen Gesetzen für unwirksam. Über 90 Quadratmeter gibt es sie sicher nicht. -/
theorem frage_startwohnung_gebuehr :
    befreitNachAbs2 .ja .offen 9000 = .offen ∧ befreitNachAbs2 .ja .offen 9001 = .nein := by
  decide

end AustrianLawLean.Fragen.WohnenBoden
