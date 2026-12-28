import AustrianLawLean.VbgStrG.Maut
import AustrianLawLean.VbgStrG.Umgebungslaerm
import AustrianLawLean.KtnStrG.Umgebungslaerm

/-!
# Fragen: Straßenlärm in Vorarlberg und Kärnten, Maut auf Vorarlberger Straßen

Beispielfragen an die Module `VbgStrG.Umgebungslaerm`, `VbgStrG.Maut` und `KtnStrG.Umgebungslaerm`. Die Antworten gelten im Modell (siehe
Dateiköpfe); Tatsachen und Wertungen gibt der Aufrufer an. Stand: Landesgesetze laut RIS am 28. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrassenLaermMaut

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (argKalender)

open AustrianLawLean.VbgStrG.Maut in
/-- **Frage:** Ich fahre in Vorarlberg mit einem Kleinbus eine Mautstraße und habe einen Parkausweis für Menschen mit Behinderungen
    (§ 29b StVO). Muss ich zahlen?
    **Antwort:** Ja, nach dem Straßengesetz darf für den Kleinbus trotzdem eine Gebühr verlangt werden: Der Ausweis befreit nur
    Personenkraftwagen (§ 58b Abs 7 Vorarlberger Straßengesetz). Ein Personenkraftwagen wäre befreit. -/
theorem frage_vbg_ausweis_kleinbus :
    befreit ⟨2026, 6, 1⟩ .keiner .kleinbus true = some false ∧ befreit ⟨2026, 6, 1⟩ .keiner .pkw true = some true := by
  decide

open AustrianLawLean.VbgStrG.Maut in
/-- **Frage:** Darf eine Vorarlberger Benützungsgebühr für Autos als Tageskarte 10 Euro kosten, wenn die Jahreskarte 100 Euro kostet?
    **Antwort:** Nein. Der Tagestarif darf höchstens 9 % des Jahrestarifs betragen (§ 58c Abs 3 Vorarlberger Straßengesetz). Angenommen ist,
    dass auch die übrigen Zeiträume angeboten werden. -/
theorem frage_vbg_tageskarte :
    maengel ⟨2026, 6, 1⟩ false ⟨some 1000, some 1100, none, some 1900, none, some 10000⟩ = some [.zuHoch .tag] := by
  decide

open AustrianLawLean.VbgStrG.Maut in
/-- **Frage:** Ich habe in Vorarlberg eine gebührenpflichtige Gemeindestraße ohne zu zahlen befahren. Wie hoch kann die Strafe sein?
    **Antwort:** Offen bleibt die konkrete Strafe; die Höchststrafe beträgt 2 000 Euro (§ 62 Abs 1 lit n und Abs 2 Vorarlberger Straßengesetz),
    wenn die Tat nicht nach der Straßenpolizei strafbar ist. -/
theorem frage_vbg_schwarzfahrt :
    hoechststrafeCent ⟨2026, 6, 1⟩ ⟨.ohneGebuehrBenuetzt, false, false, .landesOderGemeinde, false, false⟩ = some (some 200000) := by
  decide

open AustrianLawLean.VbgStrG.Umgebungslaerm in
/-- **Frage:** In Vorarlberg wurde der Entwurf eines Lärm-Aktionsplans 2023 vom 4. September bis 30. September veröffentlicht. Reicht das?
    **Antwort:** Nein. Er muss mindestens vier Wochen veröffentlicht sein (§ 56 Abs 1 Vorarlberger Straßengesetz). -/
theorem frage_vbg_anhoerung_zu_kurz : anhoerung ⟨2023, 9, 4⟩ ⟨2023, 9, 30⟩ = some nein := by
  decide +kernel

open AustrianLawLean.VbgStrG.Umgebungslaerm in
/-- **Frage:** Kann ich als Privatperson zum Entwurf eines Vorarlberger Lärm-Aktionsplans schriftlich Stellung nehmen?
    **Antwort:** Ja, jede Person, während der Veröffentlichung (§ 56 Abs 2 Vorarlberger Straßengesetz); die Stellungnahme ist beim Beschluss zu
    berücksichtigen (Abs 3). -/
theorem frage_vbg_stellungnahme :
    stellungnahme .schriftlich ⟨2023, 9, 4⟩ ⟨2023, 10, 16⟩ ⟨2023, 9, 20⟩ = some true := by
  decide

open AustrianLawLean.KtnStrG.Umgebungslaerm in
/-- **Frage:** Ist der Lärm meines Nachbarn in Kärnten Umgebungslärm im Sinne des Straßengesetzes?
    **Antwort:** Nein. Nachbarschaftslärm ist ausgenommen (§ 66 lit a Kärntner Straßengesetz 2017). Andere Vorschriften über Lärm bleiben
    davon unberührt. -/
theorem frage_ktn_nachbarschaftslaerm : umgebungslaerm ⟨2026, 6, 1⟩ ⟨.strasse, true, true, ja, .nachbarschaft⟩ = some nein := by
  decide

open AustrianLawLean.KtnStrG.Umgebungslaerm in
/-- **Frage:** Kommt an meiner Kärntner Landesstraße eine Lärmkarte, wenn dort 3,5 Millionen Kraftfahrzeuge im Jahr fahren?
    **Antwort:** Ja, sie ist eine Hauptverkehrsstraße (über drei Millionen, § 66 lit g), wenn sie eine öffentliche Straße nach § 3 Abs 1 ist;
    für sie sind Lärmkarten auszuarbeiten, nach 2012 alle fünf Jahre (§ 68 Abs 2 Kärntner Straßengesetz 2017, **Lesart** der Folgetermine). -/
theorem frage_ktn_laermkarte : hauptverkehrsstrasse ⟨2026, 6, 1⟩ true 3500000 = some true ∧ karteTermin .alle 3 = ⟨2027, 5, 31⟩ := by
  decide

open AustrianLawLean.KtnStrG.Umgebungslaerm in
/-- **Frage:** Kann ich in Kärnten auf Grund des Aktionsplans Lärmschutzfenster einklagen?
    **Antwort:** Offen nach anderen Rechtsgrundlagen, aus den Regeln über Aktionspläne selbst folgt kein Recht (§ 69 Abs 6 Kärntner
    Straßengesetz 2017): Maßnahmen sind vorzusehen, wenn die Voraussetzungen des Abs 5 vorliegen, ein subjektives Recht gibt Abs 6 nicht. -/
theorem frage_ktn_massnahmen : massnahmenVorzusehen ⟨2026, 6, 1⟩ ja offen offen = some ja := by
  decide

end AustrianLawLean.Fragen.StrassenLaermMaut
