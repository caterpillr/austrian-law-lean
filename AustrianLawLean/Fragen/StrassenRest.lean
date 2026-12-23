import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NOeStrG.Bauabstand
import AustrianLawLean.VbgStrG.Bauabstand
import AustrianLawLean.SbgStrG.Bauabstand
import AustrianLawLean.BgldStrG.Bauabstand

/-!
# Fragen: Bauen neben Landesstraßen in Niederösterreich, Vorarlberg, Salzburg und Burgenland

Beispielfragen an die Module `NOeStrG.Bauabstand`, `VbgStrG.Bauabstand`, `SbgStrG.Bauabstand` und `BgldStrG.Bauabstand`. Die Antworten
gelten im Modell (siehe Dateikopf der Module): Abstände nach dem Wortlaut der Landesgesetze, Tatsachen und Wertungen gibt der Aufrufer an.
Bebauungspläne, Fristen, Behördenentscheidungen und Entschädigung bleiben außen vor. Die Ergänzung zu den Landesstraßengesetzen Oberösterreich,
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
    dass keiner beeinträchtigt ist (Annahme, nicht geprüft). -/
theorem frage_noe_carport_acht_meter :
    pruefe ⟨800, true, false⟩ ⟨nein, nein, nein, nein, nein⟩ = .zustimmungZuErteilen := by
  decide

open AustrianLawLean.NOeStrG.Bauabstand in
/-- **Frage:** Ich baue einen Schuppen 12 m neben einer Landesstraße außerhalb eines Ortsbereichs, nicht über oder unter der Straße.
    Gilt das Verbot des § 13b?
    **Antwort:** Nein, 12 m liegen außerhalb der Zone von 10 m, und die Anlage liegt nicht über oder unter der Straße; das Verbot erfasst sie nicht.
    Wäre der Schuppen 10,01 m von der Straße entfernt, gälte dasselbe. -/
theorem frage_noe_schuppen_zwoelf_meter :
    pruefe ⟨1200, true, false⟩ ⟨nein, nein, nein, nein, nein⟩ = .nichtVerboten := by
  decide

/-! ## Vorarlberg -/

open AustrianLawLean.VbgStrG.Bauabstand in
/-- **Frage:** In Vorarlberg möchte ich eine Mauer 5 m neben einer Gemeindestraße errichten; der Bebauungsplan regelt die Stelle nicht.
    Brauche ich eine Zustimmung?
    **Antwort:** Nein. Der Abstand für übrige öffentliche Straßen ist 4 m (§ 43 Abs 1); 5 m liegen außerhalb. Die Messung ab der
    Grundstücksgrenze ist hier angenommen. Unter 4 m bedürfte es der Zustimmung; genau bei 4 m lässt der Text beide Lesarten zu. -/
theorem frage_vbg_mauer_fuenf_meter :
    pruefe ⟨.uebrige, 500⟩ nein nein = .nichtErfasst := by
  decide

open AustrianLawLean.VbgStrG.Bauabstand in
/-- **Frage:** In Vorarlberg möchte ich einen Zaun mit Stacheldraht 1 m über dem Bankett einer Landesstraße errichten, 1,50 m vom Bankett
    entfernt. Ist das in Ordnung?
    **Antwort:** Nein, die Höhenregel des § 44 Abs 2 ist verletzt: Stacheldraht darf im Abstand bis 2 m vom Bankett nur in mehr als 2 m Höhe über der Straße angebracht
    werden. Ob der Zaun die Benützung der Straße beeinträchtigt, prüft das Modell nicht. -/
theorem frage_vbg_stacheldraht :
    einfriedungStacheldraht 150 100 = .hoehenregelVerletzt := by
  decide

/-! ## Salzburg -/

open AustrianLawLean.SbgStrG.Bauabstand in
/-- **Frage:** In Salzburg möchte ich eine Garage 10 m vom Fahrbahnrand einer Landesstraße außerhalb eines Ortes bauen. Brauche ich die
    Zustimmung der Landesstraßenverwaltung?
    **Antwort:** Ja, die Garage liegt innerhalb der 12 m ab dem Fahrbahnrand (§ 25 Abs 2), und die Stelle liegt außerhalb der geschlossenen
    Ortschaft (§ 1 Abs 3; angenommen, keine Ortsumfahrung). Ohne Zustimmung darf nicht gebaut werden; ob die Landesstraßenverwaltung
    versagen müsste, hängt an den Interessen des Straßenbaues und der Sicherheit (hier angenommen: es steht fest, dass kein Widerspruch besteht). -/
theorem frage_sbg_garage_zehn_meter :
    pruefe ⟨true, 1000, false, false, nein, false⟩ nein = .zustimmungNoetig := by
  decide

open AustrianLawLean.SbgStrG.Bauabstand in
/-- **Frage:** Mein Weidezaun steht 3 m vom Fahrbahnrand einer Landesstraße außerhalb eines Ortes. Brauche ich die Zustimmung?
    **Antwort:** Nein, ein in der üblichen Weise gestalteter Weidezaun ist ausgenommen (§ 25 Abs 2 Satz 2). Ob der Zaun üblich gestaltet ist,
    gibt der Aufrufer an (hier angenommen: ja). -/
theorem frage_sbg_weidezaun :
    pruefe ⟨true, 300, false, false, ja, false⟩ ja = .weidezaunAusgenommen := by
  decide

/-! ## Burgenland -/

open AustrianLawLean.BgldStrG.Bauabstand in
/-- **Frage:** Im Burgenland möchte ich an einer Landesstraße außerhalb des Ortsgebiets einen neuen Schuppen 12 m vom Straßengraben errichten.
    Die Straßenverwaltung sagt, eine geplante Verbreiterung sei betroffen. Darf ich bauen?
    **Antwort:** Nein, nicht ohne Ausnahme: Die Planung für Straßenausbaumaßnahmen ist beeinträchtigt, deshalb entfällt die Pflicht der
    Straßenverwaltung zur Zustimmung, und das Bauverbot des § 32 Abs 1 gilt. Ob die Behörde nach sechs Wochen eine Ausnahme bewilligt, ist
    nicht modelliert. Angenommen: Der Ortsgebietsbegriff trifft zu. -/
theorem frage_bgld_schuppen_planung :
    pruefe ⟨true, true, 1200, true, false⟩ ⟨nein, nein, ja, nein, nein⟩ = .bauverbot := by
  decide

open AustrianLawLean.BgldStrG.Bauabstand in
/-- **Frage:** Ich möchte an meiner Halle an einer burgenländischen Landesstraße außerhalb des Ortsgebiets einen Umbau machen, der die Halle
    nicht näher an die Straße rückt. Gilt das Bauverbot?
    **Antwort:** Nein, das Verbot des § 32 Abs 1 erfasst Zu- und Umbauten nur, wenn sie den Abstand zur Landesstraße verringern. Das Modell
    sagt damit nichts über andere Vorschriften zum Umbau. -/
theorem frage_bgld_umbau_ohne_annaeherung :
    pruefe ⟨true, true, 800, false, false⟩ ⟨nein, nein, nein, nein, nein⟩ = .nichtErfasst := by
  decide

end AustrianLawLean.Fragen.StrassenRest
