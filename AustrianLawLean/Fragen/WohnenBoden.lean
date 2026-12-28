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
/-- **Frage:** Ich habe ein einzelnes Grundstück als Weingarten gepachtet, ausdrücklich auf zehn Jahre befristet. Kann das Gericht den
    Vertrag auf meinen Antrag verlängern?
    **Antwort:** Nein. Ein einzelnes Grundstück mit Sonderkultur hat eine Richtpachtzeit von zehn Jahren (§ 5 Abs 1 Z 2), und eine Befristung
    auf diese Zeit sperrt die Verlängerung (§ 6 Abs 3 LPachtG). -/
theorem frage_weingarten_gesperrt :
    verlaengerungZulaessig ⟨richtpacht .grundstueck .sonderkultur, some 120, false, false, 0⟩ .offen = .nein := by
  decide

open AustrianLawLean.LPachtG in
/-- **Frage:** Mein Pachtvertrag für einen Acker läuft aus, er ist auf vier Jahre befristet. Die Richtpachtzeit für ein Grundstück ohne
    Sonderkultur ist fünf Jahre. Ich will verlängern. **Antwort:** Offen: Die Befristung (vier Jahre) liegt unter der Richtpachtzeit, also
    sperrt § 6 Abs 3 nicht. Ob das Gericht verlängert, entscheidet die Interessenabwägung nach § 6 Abs 1 und 2; das Modell rechnet sie nicht. -/
theorem frage_acker_offen :
    verlaengerungZulaessig ⟨richtpacht .grundstueck .andere, some 48, false, false, 0⟩ .offen = .offen := by
  decide

open AustrianLawLean.LPachtG in
/-- **Frage:** Der Vertrag endet am 31. März 2027 (Mittwoch). Bis wann muss ich den Antrag auf Verlängerung stellen? **Antwort:** Spätestens
    zwei Monate vor dem Ablauf (§ 10 Abs 1 Z 1), also bis zum 31. Jänner 2027. Der 31. Jänner 2027 ist ein Sonntag: Wer am Samstag, dem 30. Jänner,
    einbringt, ist sicher rechtzeitig; am Sonntag selbst ist es offen, weil der Text nicht sagt, ob das Ende auf den Samstag rückt. -/
theorem frage_antrag_frist :
    antragZ1 ⟨2027, 3, 31⟩ ⟨2027, 1, 30⟩ = .ja ∧ antragZ1 ⟨2027, 3, 31⟩ ⟨2027, 1, 31⟩ = .offen := by
  decide

/-! ## Pachtzins -/

open AustrianLawLean.LPachtG in
/-- **Frage:** Ich zahle 12 000 Euro Pacht im Jahr für eine Fläche, die bei ordentlicher Bewirtschaftung nur 9 000 Euro Ertrag bringt.
    Kann ich eine Senkung verlangen? **Antwort:** Ja, auf Antrag: Der Pachtzins übersteigt den erzielbaren Ertrag (§ 11 Abs 1). Ab welchem
    Zinstermin die Senkung wirkt, regelt § 11 Abs 1 (nach der Antragstellung) und ist im Modell nicht berechnet. Ohne Antrag wäre es `nein`. -/
theorem frage_pacht_zu_hoch :
    anpassungVoraussetzung ⟨1200000, 900000, 1000000, true⟩ = .ja ∧
    anpassungVoraussetzung ⟨1200000, 900000, 1000000, false⟩ = .nein := by
  decide

/-! ## Startwohnung: vorzeitige Kündigung und Gerichtsgebühren -/

open AustrianLawLean.StartWG in
/-- **Frage:** Ich wohne in einer Startwohnung. Im Mai 2027 ziehe ich wegen eines neuen Arbeitsplatzes in eine andere Stadt. Wann kann ich
    kündigen? **Antwort:** Offen ohne den Grund; liegt ein wichtiger Grund vor, zum 31. August 2027 (§ 5 Abs 4; berufliche Gründe, die einen Wohnsitzwechsel erfordern, nennt der Text als Beispiel).
    Die Kündigung ist dann schriftlich und wirkt zum Monatsletzten nach drei Monaten: Zugang am 31. Mai 2027 bedeutet das Ende am 31. August 2027.
    Ohne wichtigen Grund ist die vorzeitige Kündigung nach dieser Vorschrift nicht möglich. -/
theorem frage_startwohnung_kuendigung :
    kuendigungsende ⟨2027, 5, 31⟩ = ⟨2027, 8, 31⟩ := by
  decide

open AustrianLawLean.StartWG in
/-- **Frage:** Meine Startwohnung hat 90 m² Nutzfläche. Bin ich bei einer durch die Finanzierung veranlassten Eingabe von den
    Gerichtsgebühren befreit?
    **Antwort:** Offen. § 13 Abs 2 StartWG sieht die Befreiung bis 90 m² vor; § 13 Abs 1 GGG erklärt aber sachliche Befreiungen in anderen
    Gesetzen für unwirksam, und ob das StartWG vorgeht, ist nicht geprüft. Über 90 m² gibt es die Befreiung sicher nicht. -/
theorem frage_startwohnung_gebuehr :
    befreitNachAbs2 .ja .offen 9000 = .offen ∧ befreitNachAbs2 .ja .offen 9001 = .nein := by
  decide

end AustrianLawLean.Fragen.WohnenBoden
