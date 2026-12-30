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

/-- **Frage:** Ich habe am 11. Jänner 2027 beim Land Salzburg nach Umweltinformationen gefragt. Muss ich ohne Verlängerung der Frist spätestens am 11. Februar 2027 eine Antwort haben?
    **Antwort:** Ja. Die Stelle muss unverzüglich antworten; der Monat ist nur die Höchstfrist (§ 27 Abs 1 UUIG).
    Kann sie Ihr Anliegen wegen Umfang oder Komplexität nicht in dieser Zeit erledigen, darf sie die Frist um einen Monat verlängern
    und muss Ihnen das binnen eines Monats mitteilen (§ 27 Abs 2 UUIG). -/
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

/-- **Frage:** Ich habe am 15. Jänner 2027 beim Land Salzburg Informationen verlangt und sie nicht oder nicht vollständig bekommen. Muss die Behörde spätestens am 15. März 2027 einen Bescheid erlassen?
    **Antwort:** Ja, ohne unnötigen Aufschub, spätestens an diesem Tag; für Angelegenheiten des automationsunterstützten Datenschutzes gilt das nicht (§ 31 Abs 4 UUIG). Werden die verlangten Umweltinformationen nicht oder nicht im begehrten Umfang mitgeteilt,
    ist spätestens zwei Monate nach dem Einlangen des Begehrens ein Bescheid zu erlassen (§ 31 Abs 1 UUIG). -/
theorem frage_bescheid_zwei_monate :
    rechtzeitigBescheid ⟨2027, 1, 15⟩ ⟨2027, 3, 15⟩ = .ja ∧ rechtzeitigBescheid ⟨2027, 1, 15⟩ ⟨2027, 3, 16⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.StatistikGeodaten1
