import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NOeStrG.Bauabstand
import AustrianLawLean.VbgStrG.Bauabstand
import AustrianLawLean.SbgStrG.Bauabstand
import AustrianLawLean.BgldStrG.Bauabstand

/-!
# Fragen: Bauen neben Landesstraßen in Niederösterreich, Vorarlberg, Salzburg und Burgenland

Beispielfragen an die Module `NOeStrG.Bauabstand`, `VbgStrG.Bauabstand`, `SbgStrG.Bauabstand` und `BgldStrG.Bauabstand`. Die Antworten
gelten im Modell (siehe Dateikopf der Module): Abstände nach dem Wortlaut der Landesgesetze, Tatsachen und Wertungen gibt der Aufrufer an.
Stand: Landesgesetze laut RIS am 23. 12. 2026. Bundesstraßen (BStG 1971) sind in allen vier Gesetzen ausgenommen und hier nicht behandelt.
Bebauungspläne, Behördenentscheidungen und Entschädigung bleiben außen vor; von den Fristen ist nur die niederösterreichische Sechs-Wochen-Fiktion
gerechnet. Die Ergänzung zu den Landesstraßengesetzen Oberösterreich,
Kärnten, Steiermark und Tirol steht in `Fragen/Strassen.lean`. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrassenRest

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Niederösterreich -/

open AustrianLawLean.NOeStrG.Bauabstand in
/-- **Frage:** Ich möchte in Niederösterreich einen Carport 8 m neben einer Landesstraße außerhalb eines Ortsbereichs errichten. Brauche ich
    dafür die Zustimmung des Straßenerhalters?
    **Antwort:** Ja, das Verbot des § 13b Abs 1 gilt, weil 8 m innerhalb der 10 m liegen (Grenze gehört dazu). Ob der Straßenerhalter
    zustimmen muss, hängt an den fünf Gesichtspunkten des Abs 2; sind sie alle nicht beeinträchtigt, muss er zustimmen. Angenommen ist hier,
    dass keiner beeinträchtigt ist (Annahme, nicht geprüft). Weg: Ersuchen an den Straßenerhalter; wird nicht binnen sechs Wochen nachweislich
    versagt, gilt die Zustimmung als erteilt; bei Versagung entscheidet auf Antrag die Behörde (bei Landesstraßen die
    Bezirksverwaltungsbehörde). Stand: RIS am 23. 12. 2026. -/
theorem frage_noe_carport_acht_meter :
    pruefe ⟨800, true, false⟩ ⟨nein, nein, nein, nein, nein⟩ = .zustimmungZuErteilen := by
  decide

open AustrianLawLean.NOeStrG.Bauabstand in
/-- **Frage:** Ich baue einen Schuppen 12 m neben einer Landesstraße außerhalb eines Ortsbereichs, nicht über oder unter der Straße.
    Gilt das Verbot des § 13b?
    **Antwort:** Nein, 12 m liegen außerhalb der Zone von 10 m, und die Anlage liegt nicht über oder unter der Straße; das Verbot erfasst sie nicht.
    Wäre der Schuppen 10,01 m von der Straße entfernt, gälte dasselbe. Für Bauordnung und Widmung sagt das nichts. Stand: RIS am 23. 12. 2026. -/
theorem frage_noe_schuppen_zwoelf_meter :
    pruefe ⟨1200, true, false⟩ ⟨nein, nein, nein, nein, nein⟩ = .nichtVerboten := by
  decide

open AustrianLawLean.NOeStrG.Bauabstand in
/-- **Frage:** In Niederösterreich habe ich am 2. März 2026 beim Straßenerhalter um die Zustimmung ersucht und bis zum 1. Juni 2026 keine Antwort
    bekommen. Gilt die Zustimmung als erteilt?
    **Antwort:** Ja. Sie wurde nicht binnen sechs Wochen nach dem Einlangen (bis 13. April) nachweislich versagt (§ 13b Abs 2). Angenommen ist, dass das
    Ersuchen an diesem Tag eingelangt ist und dass das Verbot des § 13b Abs 1 die Anlage erfasst. Das gilt auch, wenn ein Gesichtspunkt
    beeinträchtigt wäre. Stand: RIS am 23. 12. 2026. -/
theorem frage_noe_schweigen :
    zustimmungsFiktion .avg33 AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ .keine = .erteiltDurchFiktion := by
  decide

/-! ## Vorarlberg -/

open AustrianLawLean.VbgStrG.Bauabstand in
/-- **Frage:** In Vorarlberg möchte ich eine Mauer 5 m neben einer Gemeindestraße errichten; der Bebauungsplan regelt die Stelle nicht.
    Brauche ich dafür nach § 43 Abs 1 und 3 des Straßengesetzes eine Zustimmung?
    **Antwort:** Nein. Der Abstand für übrige öffentliche Straßen ist 4 m (§ 43 Abs 1); 5 m liegen außerhalb. Die Messung ab der
    Grundstücksgrenze ist hier angenommen. Zwei Vorbehalte: Die Behörde kann mit Bescheid größere Abstände vorschreiben (§ 43 Abs 2), und
    Einfriedungen, die die Benützung der Straße beeinträchtigen, sind unabhängig vom Abstand zu beurteilen (§ 44 Abs 1). Unter 4 m bedürfte es der
    Zustimmung; genau bei 4 m lässt der Text beide Lesarten zu. Die Baubewilligung ist ein eigenes Verfahren: Die Zustimmung nach dem
    Straßengesetz ist nach LVwG-318-105/2024-R13 keine Voraussetzung dafür. Stand: RIS am 23. 12. 2026. -/
theorem frage_vbg_mauer_fuenf_meter :
    pruefe ⟨.uebrige, 500⟩ nein nein = .nichtErfasst := by
  decide

open AustrianLawLean.VbgStrG.Bauabstand in
/-- **Frage:** In Vorarlberg möchte ich einen Zaun mit Stacheldraht 1 m über dem Bankett einer Landesstraße errichten, 1,50 m vom Bankett
    entfernt. Ist das in Ordnung?
    **Antwort:** Nein, die Höhenregel des § 44 Abs 2 ist verletzt: Stacheldraht darf im Abstand bis 2 m vom Bankett nur in mehr als 2 m Höhe über der Straße angebracht
    werden. Ob der Zaun die Benützung der Straße beeinträchtigt, prüft das Modell nicht. Praktisch: Stacheldraht entfernen oder höher anbringen.
    Stand: RIS am 23. 12. 2026. -/
theorem frage_vbg_stacheldraht :
    einfriedungStacheldraht 150 100 = .hoehenregelVerletzt := by
  decide

/-! ## Salzburg -/

open AustrianLawLean.SbgStrG.Bauabstand in
/-- **Frage:** In Salzburg möchte ich eine Garage 8 m neben dem Straßengraben einer Landesstraße außerhalb eines Ortes bauen. Geht das?
    **Antwort:** Nur mit Ausnahme: Bis 10 m ab dem äußeren Rand des Straßengrabens gilt ein Bauverbot (§ 25 Abs 1 und 4 in der
    Fassung seit 23. Dezember 2026). Das Land hat auf Antrag zuzustimmen, soweit Straßenbau und Verkehr nicht beeinträchtigt werden
    (hier angenommen: nicht). Kommt binnen sechs Wochen keine Zustimmung, entscheidet auf Antrag die Straßenrechtsbehörde. Näher als
    5 m darf ein Gebäude nicht stehen. Stand: RIS am 1. 1. 2027. -/
theorem frage_sbg_garage_acht_meter :
    pruefeNeu ⟨true, 800, false, false, nein, false, true⟩ nein = .ausnahmeZuErteilen ∧
      pruefeNeu ⟨true, 400, false, false, nein, false, true⟩ nein = .gebaeudeUnter5m := by
  decide

open AustrianLawLean.SbgStrG.Bauabstand in
/-- **Frage:** Ich stelle in Salzburg für den Sommer einen Weidezaun 3 m neben dem Straßengraben einer Landesstraße außerhalb eines
    Ortes auf. Brauche ich eine Ausnahme?
    **Antwort:** Nein, temporär errichtete und in der üblichen Weise gestaltete Weidezäune sind vom Bauverbot ausgenommen (§ 25
    Abs 1 Satz 2 in der Fassung seit 23. Dezember 2026). Ob der Zaun temporär und üblich ist, ist hier angenommen. Stand: RIS am
    1. 1. 2027. -/
theorem frage_sbg_weidezaun :
    pruefeNeu ⟨true, 300, false, false, ja, false, false⟩ ja = .weidezaunAusgenommen := by
  decide

/-! ## Burgenland -/

open AustrianLawLean.BgldStrG.Bauabstand in
/-- **Frage:** Im Burgenland möchte ich an einer Landesstraße außerhalb des Ortsgebiets einen neuen Schuppen 12 m vom Straßengraben errichten.
    Die Straßenverwaltung sagt, eine geplante Verbreiterung sei betroffen. Darf ich bauen?
    **Antwort:** Nein, nicht ohne Ausnahme. Angenommen ist, dass die Planung wirklich beeinträchtigt ist (die bloße Behauptung genügt nicht); dann
    entfällt die Pflicht der Straßenverwaltung zur Zustimmung, und das Bauverbot des § 32 Abs 1 gilt. Weg: Antrag an die Landesstraßenverwaltung;
    wird die Zustimmung nicht binnen sechs Wochen ab Einlangen erteilt, entscheidet auf Antrag die Behörde über die Ausnahmebewilligung (ihre
    Entscheidung rechnet das Modell nicht). Angenommen ist auch: Der Ortsgebietsbegriff trifft zu. Stand: RIS am 23. 12. 2026. -/
theorem frage_bgld_schuppen_planung :
    pruefe ⟨true, true, 1200, true, false⟩ ⟨nein, nein, ja, nein, nein⟩ = .bauverbot := by
  decide

open AustrianLawLean.BgldStrG.Bauabstand in
/-- **Frage:** Ich möchte an meiner Halle an einer burgenländischen Landesstraße außerhalb des Ortsgebiets einen Umbau machen, der die Halle
    nicht näher an die Straße rückt. Gilt das Bauverbot?
    **Antwort:** Nein, das Verbot des § 32 Abs 1 erfasst Zu- und Umbauten nur, wenn sie den Abstand zur Landesstraße verringern. Das Modell
    sagt damit nichts über andere Vorschriften zum Umbau. Stand: RIS am 23. 12. 2026. -/
theorem frage_bgld_umbau_ohne_annaeherung :
    pruefe ⟨true, true, 800, false, false⟩ ⟨nein, nein, nein, nein, nein⟩ = .nichtErfasst := by
  decide

end AustrianLawLean.Fragen.StrassenRest
