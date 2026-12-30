import AustrianLawLean.SbgUIG.Umweltinformation

/-!
# Fragen: Umweltinformation in Salzburg (Fristen für Begehren)

Beispielfragen an das Modul `AustrianLawLean.SbgUIG.Umweltinformation` (Salzburger Umweltschutz- und Umweltinformationsgesetz,
§§ 26 bis 31). Die Antworten gelten im Modell: Sie setzen die Fassung ab 23. Dezember 2026 voraus, die Fristen bleiben offen,
wo das Gesetz eine Verschiebung nicht selbst anordnet. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StatistikGeodaten1

open AustrianLawLean.SbgUIG
open AustrianLawLean.Grundlagen

/-- **Frage:** Mein Begehren um Umweltinformationen ist am 11. Jänner 2027 beim Land Salzburg eingelangt. Muss ich ohne Verlängerung spätestens am 11. Februar 2027 eine Erledigung haben?
    **Antwort:** Ja, wenn Ihr Begehren klar genug war; die Stelle muss unverzüglich erledigen, auch durch Ablehnung (§ 27 Abs 1 UUIG).
    Müssen Sie es auf ihr Ersuchen hin fristgerecht präzisieren, beginnt die Frist erst mit der Präzisierung (§ 26 Abs 2 UUIG).
    Wegen Umfang oder Komplexität darf sie um einen Monat verlängern und muss Ihnen das binnen eines Monats mitteilen (§ 27 Abs 2 UUIG). -/
theorem frage_frist_eine_monat : erledigungsfrist ⟨2027, 1, 11⟩ = ⟨2027, 2, 11⟩ := by
  decide +kernel

/-- **Frage:** Meine Frist für eine Auskunft des Landes Salzburg endet an einem Samstag. Muss die Antwort dann schon am Freitag da sein, oder zählt auch der Montag?
    **Antwort:** Offen. Bis Samstag ist die Antwort rechtzeitig. Ob der Sonntag und der Montag noch zählen, sagt das
    Umweltinformationsgesetz nicht; es hängt davon ab, ob das Verfahrensrecht den Termin auf den nächsten Werktag verschiebt (§ 27 Abs 1 UUIG).
    Ohne Verlängerung ist die Antwort ab Dienstag zu spät; eine wirksame Verlängerung nach § 27 Abs 2 UUIG würde das ändern. -/
theorem frage_samstag_offen :
    rechtzeitigErledigung ⟨2026, 12, 23⟩ ⟨2027, 1, 23⟩ .nein = .ja ∧
    rechtzeitigErledigung ⟨2026, 12, 23⟩ ⟨2027, 1, 25⟩ .nein = .offen ∧
    rechtzeitigErledigung ⟨2026, 12, 23⟩ ⟨2027, 1, 26⟩ .nein = .nein := by
  decide +kernel

/-- **Frage:** Mein Begehren ist am 15. Jänner 2027 beim Land Salzburg eingelangt, und ich habe die Informationen nicht oder nicht vollständig bekommen. Muss spätestens am 15. März 2027 ein Bescheid da sein?
    **Antwort:** Ja, ohne unnötigen Aufschub und spätestens zwei Monate nach dem Einlangen (§ 31 Abs 1 UUIG); nach einer Präzisierung zählt ihr Einlangen (§ 26 Abs 2 UUIG).
    Für den Schutz personenbezogener Daten im automationsunterstützten Verkehr gilt das nicht (§ 31 Abs 4 UUIG). Kommt kein Bescheid,
    können Sie danach Säumnisbeschwerde erheben (§ 8 Abs 1 VwGVG). -/
theorem frage_bescheid_zwei_monate :
    rechtzeitigBescheid false ⟨2027, 1, 15⟩ ⟨2027, 3, 15⟩ = .ja ∧ rechtzeitigBescheid false ⟨2027, 1, 15⟩ ⟨2027, 3, 16⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.StatistikGeodaten1
