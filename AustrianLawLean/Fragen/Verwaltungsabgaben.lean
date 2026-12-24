import AustrianLawLean.LandesAbg.VerwaltungsabgabenAllaussagen

/-!
# Fragen: Verwaltungsabgaben der Länder (Befreiung bei Geburt, mehrere Ansätze)

Beispielfragen zu `LandesAbg/VerwaltungsabgabenAllaussagen.lean` und `LandesAbg/Verwaltungsabgaben.lean`. Die Antworten gelten im Modell
(Stand 7. 12. 2026, siehe Dateikopf der Module). Wo der gelesene Wortlaut keine Regel nennt, steht das Modell auf „nicht geregelt“
oder „nicht gefunden“, nicht auf „nicht befreit“. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Verwaltungsabgaben

open LandesAbg.Verwaltungsabgaben LandesAbg.VerwaltungsabgabenAllaussagen

/-- **Frage:** Unser Kind ist am 10. März 2027 geboren. Ist der Staatsbürgerschaftsnachweis in Kärnten noch von der
    Landesverwaltungsabgabe befreit, wenn er am Montag, 12. März 2029, ausgestellt wird?
    **Antwort:** Offen. Sicher befreit ist er, wenn er bis Samstag, 10. März 2029, ausgestellt wird („innerhalb von zwei Jahren ab
    der Geburt“). Weil das ein freier Tag ist, ist für Sonntag und Montag offen, ob die Befreiung noch gilt. Ab Dienstag, 13. März,
    gilt sie nicht mehr. Angenommen ist, dass der Nachweis nicht mit einer Verleihung zusammenhängt. -/
theorem frage_kaernten_nachweis_zwei_jahre :
    geburtBefreit .kaernten .land .nachweis ⟨2027, 3, 10⟩ ⟨2029, 3, 10⟩ = .befreit ∧
    geburtBefreit .kaernten .land .nachweis ⟨2027, 3, 10⟩ ⟨2029, 3, 12⟩ = .offen ∧
    geburtBefreit .kaernten .land .nachweis ⟨2027, 3, 10⟩ ⟨2029, 3, 13⟩ = .nichtBefreit := by
  decide +kernel

/-- **Frage:** Ist in Tirol die Ausstellung einer Bestätigung, die durch die Geburt eines Kindes veranlasst ist, von der Verwaltungsabgabe befreit?
    **Antwort:** Offen: Im gelesenen Wortlaut des Tiroler Verwaltungsabgabengesetzes 2019 wurde keine Befreiung gefunden; das heißt nicht, dass es
    keine gibt (der Tarif könnte sie enthalten). Das Modell antwortet für Tirol, Niederösterreich, Vorarlberg und Wien bei jeder Eingabe
    „nicht gefunden“ (`geburt_nicht_gefunden_genau_vier_laender`). -/
theorem frage_tirol_geburt_offen :
    geburtBefreit .tirol .land .bestaetigung beispielGeburt beispielHalbesJahr = .nichtGefunden ∧
    geburtBefreit .tirol .gemeinde .nachweis beispielGeburt beispielHalbesJahr = .nichtGefunden := by
  decide

/-- **Frage:** Ist die Verleihung der Staatsbürgerschaft an ein Kind innerhalb von zwei Jahren nach der Geburt in irgendeinem Land von der
    Verwaltungsabgabe befreit?
    **Antwort:** Im Modell in keinem Land `befreit` (`verleihung_nie_befreit`): Kärnten und Oberösterreich nehmen sie ausdrücklich aus; in Burgenland,
    Salzburg und Steiermark nennt der gelesene Wortlaut sie nicht (`nichtGeregelt`, das ist kein „nicht befreit“); in den übrigen
    Ländern wurde keine Befreiung gefunden. -/
theorem frage_verleihung_nie_befreit :
    geburtBefreit .kaernten .land .verleihung beispielGeburt beispielHalbesJahr = .nichtBefreit ∧
    geburtBefreit .burgenland .land .verleihung beispielGeburt beispielHalbesJahr = .nichtGeregelt ∧
    geburtBefreit .steiermark .land .verleihung beispielGeburt beispielHalbesJahr = .nichtGeregelt ∧
    geburtBefreit .salzburg .land .verleihung beispielGeburt beispielHalbesJahr = .nichtGeregelt := by
  decide

/-- **Frage:** Unser sechs Monate altes Kind hat die Staatsbürgerschaft verliehen bekommen. Ist der Staatsbürgerschaftsnachweis
    danach in Kärnten oder Oberösterreich von der Verwaltungsabgabe befreit?
    **Antwort:** Nein: Beide Gesetze nehmen „eine damit im Zusammenhang stehende Ausstellung eines Staatsbürgerschaftsnachweises“
    ausdrücklich aus. Angenommen ist, dass der Zusammenhang besteht. Die Antwort betrifft nur die Verwaltungsabgabe nach Landesrecht,
    nicht die Gebühren und Abgaben des Bundes. -/
theorem frage_nachweis_nach_verleihung :
    geburtBefreit .kaernten .land .nachweisZurVerleihung beispielGeburt beispielHalbesJahr = .nichtBefreit ∧
    geburtBefreit .oberoesterreich .land .nachweisZurVerleihung beispielGeburt beispielHalbesJahr = .nichtBefreit := by
  decide +kernel

/-- **Frage:** Für den Staatsbürgerschaftsnachweis unseres drei Monate alten Kindes ist in der Steiermark noch eine weitere
    Amtshandlung nötig. Ist sie von der Verwaltungsabgabe befreit?
    **Antwort:** Ja bei den Abgaben des Landes, denn § 1 Abs 5a Z 1 des steirischen Landes- und Gemeinde-Verwaltungsabgabengesetzes
    1968 befreit „alle damit im Zusammenhang stehenden Amtshandlungen“. Bei den Abgaben der Gemeinde ist das offen, weil die
    Bestimmung sie nicht nennt. Die Antwort betrifft nur die Verwaltungsabgaben nach Landesrecht, nicht die Gebühren und Abgaben
    des Bundes. -/
theorem frage_stmk_zusammenhang :
    geburtBefreit .steiermark .land .amtshandlungZumNachweis beispielGeburt ⟨2027, 9, 15⟩ = .befreit ∧
    geburtBefreit .steiermark .gemeinde .amtshandlungZumNachweis beispielGeburt ⟨2027, 9, 15⟩ = .nichtGeregelt := by
  decide +kernel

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
