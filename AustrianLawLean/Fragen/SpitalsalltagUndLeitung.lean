import AustrianLawLean.KAKuG.Aenderungen
import AustrianLawLean.KAKuG.Betriebsformen
import AustrianLawLean.KAKuG.Haftpflicht
import AustrianLawLean.KAKuG.Leitung
import AustrianLawLean.KAKuG.Patientenrechte

/-!
# Fragen: Alltag und Leitung im Spital

Fragen von Patienten, Angehörigen und Betreibern in Österreich zu Besuch, Notaufnahme, Kosten, Haftung und Leitung eines Spitals (§§ 4 bis 7b KAKuG). Die Antworten gelten im Modell, Einzelheiten stehen in den Modulen unter `KAKuG/`. Das KAKuG ist ein Grundsatzgesetz. Im Einzelfall gilt das Krankenanstaltengesetz des Landes. Helfen kann in Österreich die Patientenanwaltschaft des Landes.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SpitalsalltagUndLeitung

/-! ## Für Patienten und Angehörige -/

open KAKuG.Patientenrechte in
/-- **Frage:** Meine Mutter liegt in Österreich im Sterben. Darf ich auch in der Nacht zu ihr ins Spital? **Antwort:** Ja, wenn Sie ihre Vertrauensperson sind. Das Spital muss den Kontakt auch außerhalb der Besuchszeiten möglich machen, ebenso, wenn sich ihr Zustand nachhaltig verschlechtert (§ 5a Abs 1 Z 4 und 9 KAKuG). Die Einzelheiten regelt das Landesgesetz. -/
theorem frage_besuch_in_der_nacht :
    vorgeschrieben (.besuchAusserhalbDerZeiten false true) = .ja ∧ vorgeschrieben (.besuchAusserhalbDerZeiten true false) = .ja := by decide

open KAKuG.Patientenrechte in
/-- **Frage:** Ich zahle meine Operation in Österreich selbst. Muss mir das Spital vorher sagen, was sie kostet? **Antwort:** Ja, soweit der Preis bei der Aufnahme vorhersehbar ist (§ 5a Abs 4 KAKuG). Das gilt nicht für Leistungen, die die Krankenkasse oder der Landesgesundheitsfonds zahlt. -/
theorem frage_preis_vorher :
    vorgeschrieben (.preise true false) = .ja ∧ vorgeschrieben (.preise false false) = .nein ∧ vorgeschrieben (.preise true true) = .nein := by decide

open KAKuG.Betriebsformen in
/-- **Frage:** Wie lange darf man mich in Österreich auf der Notfallstation liegen lassen? **Antwort:** Vorgesehen sind höchstens 36 Stunden. Dann kommen Sie auf eine andere Station oder werden entlassen (§ 6 Abs 7 Z 4 KAKuG). In der Zentralen Ambulanten Erstversorgung sind es höchstens 24 Stunden zur Beobachtung (Z 6). Was bei Überschreitung gilt, sagt das Gesetz nicht. -/
theorem frage_notfallstation :
    aufenthaltPasst (.notfallstation 36 true true) = .ja ∧ aufenthaltPasst (.notfallstation 37 true true) = .nein ∧ aufenthaltPasst (.erstversorgung 25) = .nein := by decide

open KAKuG.Betriebsformen in
/-- **Frage:** Darf ich meinen Assistenzhund in Österreich ins Spital mitnehmen? **Antwort:** Das Spital kann Bereiche festlegen, in denen er aus hygienischen Gründen nicht erlaubt ist (§ 6 Abs 1 lit i KAKuG). Für andere Bereiche sieht das KAKuG kein Verbot vor, es erlaubt den Hund dort aber auch nicht ausdrücklich. Fragen Sie vorher nach der Anstaltsordnung. -/
theorem frage_assistenzhund : hundAusschliessbar true true = .ja ∧ hundAusschliessbar false true = .offen := by decide

open KAKuG.Betriebsformen in
/-- **Frage:** Darf die Anstaltsordnung eines Spitals in Österreich Schwangerschaftsabbrüche verbieten? **Antwort:** Nein, wenn der Abbruch straflos ist (§ 6 Abs 3 KAKuG). Sie darf aber auch niemanden benachteiligen, der ihn nicht durchführen oder nicht daran mitwirken will. Ein Recht auf den Eingriff in einem bestimmten Spital steht in diesem Absatz nicht. -/
theorem frage_schwangerschaftsabbruch :
    klauselErlaubt true .verbietetAbbruch = .nein ∧ klauselErlaubt true .nachteilBeiWeigerung = .nein := by decide

open KAKuG.Haftpflicht in
/-- **Frage:** Bei einer Operation in einer österreichischen Privatklinik ist ein Fehler passiert. Kann ich gleich die Versicherung klagen? **Antwort:** Ja, soweit der Versicherungsvertrag den Schaden deckt. Die Versicherung haftet dann gemeinsam mit der Klinik (§ 5c Abs 3 KAKuG). Private Spitäler müssen versichert sein, mit mindestens zwei Millionen Euro je Schadensfall. Wie es versichert ist, muss Ihnen das Spital auf Nachfrage sagen (§ 5a Abs 5). -/
theorem frage_versicherung_klagen :
    noetig .anderer = .ja ∧ versicherungKlagen .ja true false = .ja ∧ versicherungKlagen .nein true false = .nein ∧ mindestsumme = 2000000 ∧ KAKuG.Patientenrechte.vorgeschrieben .haftpflichtversicherung = .ja := by decide

/-! ## Für Ärzte und Betreiber -/

open KAKuG.Aenderungen in
/-- **Frage:** Wir wollen in Österreich unser Ambulatorium verkaufen oder verpachten. Brauchen wir dafür eine Bewilligung? **Antwort:** Ja, von der Landesregierung, auch wenn Sie nur einen Teil übertragen (§ 5 KAKuG). Schon ein neuer Name braucht eine Bewilligung. -/
theorem frage_verkauf : bewilligen .nein .uebertragung = .ja ∧ bewilligen .nein .verpachtung = .ja ∧ bewilligen .nein .bezeichnung = .ja := by decide

open KAKuG.Aenderungen in
/-- **Frage:** Wir bauen in Österreich eine Station um. Was müssen wir tun? **Antwort:** Jede räumliche Veränderung müssen Sie der Landesregierung anzeigen, eine wesentliche braucht eine Bewilligung (§ 4 Abs 1 KAKuG). Wesentliche neue Geräte oder ein wesentlich anderes Angebot brauchen sie auch. -/
theorem frage_umbau :
    anzeigen .raeumlicheVeraenderung = .ja ∧ bewilligen .nein .raeumlicheVeraenderung = .nein ∧ bewilligen .ja .raeumlicheVeraenderung = .ja ∧ bewilligen .ja .ausstattung = .ja ∧ bewilligen .ja .leistungsangebot = .ja := by decide

open KAKuG.Leitung in
/-- **Frage:** Wer darf in Österreich eine Abteilung im Spital leiten? **Antwort:** Ein Facharzt des Fachs, auch in Vertretung (§ 7 Abs 4 KAKuG). Gibt es für das Gebiet kein eigenes Fach, genügt ein fachlich qualifizierter Arzt. Bei zusammengelegten Abteilungen für Orthopädie und Traumatologie darf auch ein Orthopäde oder ein Unfallchirurg leiten, wenn dort mindestens zwei Fachärzte des anderen Fachs arbeiten. -/
theorem frage_abteilungsleitung :
    ausbildungGenuegt .mitSonderfach .facharztDesFachs = true ∧ ausbildungGenuegt .mitSonderfach (.andererArzt true) = false ∧ ausbildungGenuegt .ohneSonderfach (.andererArzt true) = true ∧ ausbildungGenuegt (.zusammengelegt 1 2) .facharztOrthopaedie = true := by decide

open KAKuG.Leitung in
/-- **Frage:** Muss das Land in Österreich einen neuen ärztlichen Leiter genehmigen? **Antwort:** Ja, und zwar bevor er den Dienst antritt (§ 7 Abs 5 KAKuG). Dasselbe gilt für die Leitung der Pathologie (Prosektur) und eines Zahnambulatoriums. Ausgenommen sind Stellen, die nach Universitätsrecht besetzt werden. -/
theorem frage_leiter_genehmigen :
    genehmigungNoetig false .aerztlicherLeiter = true ∧ genehmigungNoetig false .prosektur = true ∧ genehmigungNoetig false .zahnambulatorium = true ∧ genehmigungNoetig true .aerztlicherLeiter = false := by decide

end AustrianLawLean.Fragen.SpitalsalltagUndLeitung
