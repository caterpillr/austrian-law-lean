import AustrianLawLean.LandesAbg.VerwaltungsabgabenAllaussagen

/-!
# Fragen: Verwaltungsabgaben der Länder (Befreiung bei Geburt, mehrere Ansätze)

Beispielfragen zu `LandesAbg/VerwaltungsabgabenAllaussagen.lean` und `LandesAbg/Verwaltungsabgaben.lean`. Die Antworten gelten im Modell
(Stand 7. 12. 2026, siehe Dateikopf der Module). Wo der gelesene Wortlaut keine Regel nennt, steht das Modell auf „nicht geregelt“
oder „nicht gefunden“, nicht auf „nicht befreit“. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Verwaltungsabgaben

open LandesAbg.Verwaltungsabgaben LandesAbg.VerwaltungsabgabenAllaussagen

/-- **Frage:** Ist der Staatsbürgerschaftsnachweis für ein Kind in Kärnten (Landesverwaltungsabgabe) noch befreit, wenn er 24 Monate nach der Geburt ausgestellt
    wird, und wenn er 25 Monate nach der Geburt ausgestellt wird?
    **Antwort:** Ja bei 24 Monaten, Nein bei 25 Monaten (im Modell: „innerhalb von zwei Jahren ab der Geburt“ als bis einschließlich 24 ganze Monate, die Tagesgrenze ist nicht modelliert;
    Annahme 5 in `Verwaltungsabgaben`). Für jedes Land, in dem das Modell eine Befreiung kennt, endet sie bei 24 Monaten
    (`geburt_grenze_scharf`). -/
theorem frage_kaernten_nachweis_zwei_jahre :
    geburtBefreit .kaernten .land .nachweis 24 = .befreit ∧
    geburtBefreit .kaernten .land .nachweis 25 = .nichtBefreit := by
  decide

/-- **Frage:** Ist in Tirol die Ausstellung einer Bestätigung, die durch die Geburt eines Kindes veranlasst ist, von der Verwaltungsabgabe befreit?
    **Antwort:** Offen: Im gelesenen Wortlaut des Tiroler Verwaltungsabgabengesetzes 2019 wurde keine Befreiung gefunden; das heißt nicht, dass es
    keine gibt (der Tarif könnte sie enthalten). Das Modell antwortet für Tirol, Niederösterreich, Vorarlberg und Wien bei jeder Eingabe
    „nicht gefunden“ (`geburt_nicht_gefunden_genau_vier_laender`). -/
theorem frage_tirol_geburt_offen :
    geburtBefreit .tirol .land .bestaetigung 6 = .nichtGefunden ∧
    geburtBefreit .tirol .gemeinde .nachweis 1 = .nichtGefunden := by
  decide

/-- **Frage:** Ist die Verleihung der Staatsbürgerschaft an ein Kind innerhalb von zwei Jahren nach der Geburt in irgendeinem Land von der
    Verwaltungsabgabe befreit?
    **Antwort:** Im Modell in keinem Land `befreit` (`verleihung_nie_befreit`): Kärnten und Oberösterreich nehmen sie ausdrücklich aus; in Burgenland,
    Salzburg und Steiermark nennt der gelesene Wortlaut sie nicht (`nichtGeregelt`, das ist kein „nicht befreit“); in den übrigen
    Ländern wurde keine Befreiung gefunden. -/
theorem frage_verleihung_nie_befreit :
    geburtBefreit .kaernten .land .verleihung 6 = .nichtBefreit ∧
    geburtBefreit .burgenland .land .verleihung 6 = .nichtGeregelt ∧
    geburtBefreit .steiermark .land .verleihung 6 = .nichtGeregelt ∧
    geburtBefreit .salzburg .land .verleihung 6 = .nichtGeregelt := by
  decide

/-- **Frage:** Ist der Staatsbürgerschaftsnachweis, der nach der Verleihung der Staatsbürgerschaft an ein sechs Monate altes Kind
    ausgestellt wird, in Kärnten und in Oberösterreich von der Verwaltungsabgabe befreit?
    **Antwort:** Nein: Beide Gesetze nehmen „eine damit im Zusammenhang stehende Ausstellung eines Staatsbürgerschaftsnachweises“
    ausdrücklich aus. Angenommen ist, dass der Zusammenhang besteht. -/
theorem frage_nachweis_nach_verleihung :
    geburtBefreit .kaernten .land .nachweisZurVerleihung 6 = .nichtBefreit ∧
    geburtBefreit .oberoesterreich .land .nachweisZurVerleihung 6 = .nichtBefreit := by
  decide

/-- **Frage:** Ist in der Steiermark eine Amtshandlung, die mit der Ausstellung des Staatsbürgerschaftsnachweises für ein drei Monate
    altes Kind zusammenhängt, von der Verwaltungsabgabe befreit?
    **Antwort:** Ja bei den Landesverwaltungsabgaben (§ 1 Abs 5a Z 1: „und alle damit im Zusammenhang stehenden Amtshandlungen“);
    bei den Gemeindeverwaltungsabgaben Offen, denn die Bestimmung nennt sie nicht. Angenommen ist, dass der Zusammenhang besteht. -/
theorem frage_stmk_zusammenhang :
    geburtBefreit .steiermark .land .amtshandlungZumNachweis 3 = .befreit ∧
    geburtBefreit .steiermark .gemeinde .amtshandlungZumNachweis 3 = .nichtGeregelt := by
  decide

/-- **Frage:** Zahlt man im Burgenland für eine Amtshandlung, bei der mehrere Ansätze des Tarifs zutreffen (hier 4,40 und 8,90 Euro),
    beide Beträge?
    **Antwort:** Nein: Nur der höchste Satz wird einmal eingehoben (8,90 Euro; Verordnung § 1 Abs 3; die zwei Beträge sind ein Rechenbeispiel,
    keine Tarifposten desselben Falls). Für **jede** Liste von Ansätzen ist
    der eingehobene Satz null oder einer der Ansätze (`bgldHoechsterSatz_null_oder_ansatz`). In Salzburg gilt das bei **mehreren
    Amtshandlungen** eines Geschäftsfalls nicht: dort werden alle Abgaben nebeneinander entrichtet (§ 5 Abs 2); das sind verschiedene Fälle. -/
theorem frage_burgenland_hoechster_satz :
    bgldHoechsterSatz [440, 890] = 890 := by
  decide

end AustrianLawLean.Fragen.Verwaltungsabgaben
