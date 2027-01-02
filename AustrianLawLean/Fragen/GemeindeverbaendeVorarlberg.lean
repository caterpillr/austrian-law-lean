import AustrianLawLean.VlbgGemeindeverbaende.Schulerhalterverband
import AustrianLawLean.VlbgGemeindeverbaende.Krankenhausverband
import AustrianLawLean.VlbgGemeindeverbaende.Verbandsverordnung
import AustrianLawLean.Grundlagen.Datum

/-!
# Fragen: Gemeindeverbände in Vorarlberg

Beispielfragen zu drei Vorarlberger Verordnungen (Gesetzesnummern 20000049, 20000780, 20000827). Die Antworten gelten im Modell, für
die Fassung im RIS vom 1. Jänner 2027 und mit den dort genannten Lesarten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindeverbaendeVorarlberg

open AustrianLawLean.VlbgGemeindeverbaende

/-- **Frage:** Sie sind Obmann des Schulerhalterverbands Sulz-Röthis in Vorarlberg. Dürfen Sie einen Auftrag über genau 725 Euro selbst vergeben?
**Antwort:** Ja. Dem Obmann stehen Vergaben bis zu 725 Euro zu, erst darüber ist der Vorstand dran (§§ 7 und 8 der Verordnung über den Schulerhalterverband). -/
theorem frage_vergabe_725_euro :
    Schulerhalterverband.vergabeZustaendigkeit ⟨2027, 1, 1⟩ 72500 true = .obmann
      ∧ Schulerhalterverband.vergabeZustaendigkeit ⟨2027, 1, 1⟩ 72501 true = .vorstand := by
  decide

/-- **Frage:** Im Schulerhalterverband Sulz-Röthis in Vorarlberg steht ein Auftrag für die Schulerhaltung über 20.000 Euro an. Darf der Vorstand ihn vergeben, wenn der Verwaltungsausschuss nicht abgewartet werden kann?
**Antwort:** Ja, wenn das Warten der Sache schaden oder für den Verband die Gefahr eines Schadens bringen würde. Sonst entscheidet der Verwaltungsausschuss (§§ 6 und 7 der Verordnung über den Schulerhalterverband). -/
theorem frage_eilvergabe_vorstand :
    Schulerhalterverband.vergabeZustaendigkeit ⟨2027, 1, 1⟩ 2000000 true = .ausschuss
      ∧ Schulerhalterverband.darfVergeben .vorstand .ausschuss .ja = .ja
      ∧ Schulerhalterverband.darfVergeben .vorstand .ausschuss .nein = .nein := by
  decide

/-- **Frage:** Im Verwaltungsausschuss des Gemeindeverbands Krankenhaus und Altersheim Au in Vorarlberg sind fünf Mitglieder aus nur zwei Gemeinden da, zum Beispiel vier aus Au und eines aus Warth. Kann er beschließen?
**Antwort:** Nein. Es müssen fünf Mitglieder aus mindestens drei Gemeinden anwesend sein (§ 7 der Verordnung über diesen Gemeindeverband). -/
theorem frage_ausschuss_zwei_gemeinden :
    Krankenhausverband.ausschussBeschlussfaehig ⟨2027, 1, 1⟩ true (fun | .au => 4 | .warth => 1 | _ => 0) = some false := by
  decide

/-- **Frage:** Sie unterschreiben in Vorarlberg als Obmann des Verbands Krankenhaus und Altersheim Au einen Vertrag, und das zweite Vorstandsmitglied kommt aus Ihrer eigenen Gemeinde. Reicht das?
**Antwort:** Nein. Das zweite Mitglied muss aus einer anderen Gemeinde kommen als Sie (§ 13 der Verordnung über diesen Gemeindeverband). -/
theorem frage_urkunde_gleiche_gemeinde :
    Krankenhausverband.urkundeFormGewahrt true true true = false := by
  decide

/-- **Frage:** Ihre Gemeinde in Vorarlberg will mit anderen durch Vereinbarung einen Gemeindeverband bilden. Darf darin der Austritt durch einseitige Erklärung für zwölf Jahre ausgeschlossen werden?
**Antwort:** Nein. Der Austritt darf höchstens zehn Jahre ab Inkrafttreten der Vereinbarung ausgeschlossen werden (§ 4 Gemeindeverbandsverordnung). -/
theorem frage_austrittssperre :
    Verbandsverordnung.austrittssperreDauerGewahrt ⟨2027, 1, 1⟩ ⟨2039, 1, 1⟩ = some false := by
  decide

/-- **Frage:** Ihre Gemeinde hat in einem durch Vereinbarung gebildeten Gemeindeverband in Vorarlberg vier Mitglieder in der Verbandsversammlung. Können zwei davon eine Sitzung verlangen?
**Antwort:** Das ist offen. Die Mehrheit der Mitglieder Ihrer Gemeinde, bei vier also drei, kann das jedenfalls; ob auch zwei nach den Regeln des Gemeindegesetzes genügen, sagt die Verordnung nicht (§ 6 Gemeindeverbandsverordnung). -/
theorem frage_verlangen_sitzung :
    Verbandsverordnung.verlangenDerGemeinde ⟨2027, 1, 1⟩ 4 2 = none
      ∧ Verbandsverordnung.verlangenDerGemeinde ⟨2027, 1, 1⟩ 4 3 = some true := by
  decide

end AustrianLawLean.Fragen.GemeindeverbaendeVorarlberg
