import AustrianLawLean.HalblSchV.Anmeldung
import AustrianLawLean.ProdPiratG2020.Kosten

/-!
# Fragen: Halbleiterschutz-Verordnung und Produktpirateriegesetz 2020

Beispielfragen an die Module `HalblSchV.Anmeldung` und `ProdPiratG2020.Kosten`. Die Antworten gelten im Modell, mit der Fassung vom
29. Dezember 2026 und den dort genannten Lesarten.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchutzrechteRest

open AustrianLawLean.HalblSchV.Anmeldung AustrianLawLean.ProdPiratG2020.Kosten Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- **Frage:** Ich habe die Topographie meines Chips nur mit Layout-Zeichnungen in Österreich angemeldet, ohne Masken und ohne Schichten. Reicht das?
    **Antwort:** Ja. Nach § 3 Abs 1 der Halbleiterschutz-Verordnung genügt eine der drei Arten von Unterlagen (Lesart zu „oder“; § 9 Abs 2 Z 2 des Halbleiterschutzgesetzes
    erlaubt „eine Kombination davon“). Der Antrag muss trotzdem getrennt eingereicht sein und den Namen und die Anschrift enthalten (§ 1, § 2 Abs 1 Z 1). -/
theorem frage_layout_reicht :
    (Einreichung.anforderungen { musterEinreichung with unterlagen := { layouts := true, masken := false, schichten := false } }) = ja := rfl

/-- **Frage:** Ich habe meine Anmeldung in Österreich eingereicht, aber ohne die Angabe, wann ich die Topographie zuerst verwertet habe, obwohl das vor der Anmeldung war. Erfüllt die Anmeldung die Anforderungen?
    **Antwort:** Nein. Nach § 2 Abs 3 der Halbleiterschutz-Verordnung muss das Datum der ersten nicht nur vertraulichen Verwertung angegeben werden, wenn sie vor der Anmeldung liegt.
    Ob es eine solche Verwertung gab, ist hier angenommen (Eingabe `verwertungVorAnmeldung`). -/
theorem frage_verwertungsdatum :
    (Einreichung.anforderungen (mitVerwertung ja false)) = nein := rfl

/-- **Frage:** Ich habe 1995 in Österreich eine Topographie angemeldet. Ist die Prüfung nach der heutigen Verordnung maßgeblich?
    **Antwort:** Offen. Die heutige Fassung von § 2 Abs 1 und 4 gilt erst seit dem 21. August 1996; die frühere ist nicht gelesen. Auch § 9 des Halbleiterschutzgesetzes
    gilt in der heutigen Fassung erst seit dem 1. Juli 2005. Das Modell sagt deshalb für Anmeldungen davor nie ja und nie nein. -/
theorem frage_1995_offen :
    (mitTag ⟨1995, 6, 1⟩).anforderungenFassung = offen := rfl

/-- **Frage:** Die österreichische Zollbehörde hat meine Waren schon 2019 zurückgehalten. Muss ich die Kosten nach dem Produktpirateriegesetz 2020 ersetzen?
    **Antwort:** Das ist offen. Das Gesetz gilt seit 1. Juli 2020 und regelt nicht, was für frühere Zurückhaltungen gilt (§ 8 Abs 1). -/
theorem frage_2019_nicht_in_kraft :
    kostenersatz { musterKosten with zurueckgehaltenVorInkrafttreten := true } = .offen := rfl

/-- **Frage:** Die österreichische Zollbehörde hat mir die Zurückhaltung meiner Waren mitgeteilt, und die Frist zur Antwort ist abgelaufen. Ich habe weder
    zugestimmt noch widersprochen, der andere Beteiligte auch nicht. Gilt das als Einverständnis zur Vernichtung?
    **Antwort:** Ja, wenn weder der Anmelder noch der Besitzer der Waren zugestimmt oder fristgerecht widersprochen hat und die Mitteilung
    nach Art 23 Abs 1 oder Art 26 Abs 3 der EU-Produktpiraterie-Verordnung erfolgt ist (§ 3). Solange die Frist läuft, gilt das noch nicht. -/
theorem frage_vernichtung_einverstanden :
    vernichtungFiktion true true false false = .einverstanden ∧ vernichtungFiktion true false false false = .fristLaeuft := by
  constructor <;> rfl

/-- **Frage:** Ich bin in Österreich der Inhaber der Entscheidung, die dem Antrag der Markeninhaberin stattgegeben hat. Muss ich die Lagerkosten der Zollbehörde ab der Zurückhaltung ersetzen?
    **Antwort:** Ja, wenn die Kosten dem Bund ab der Zurückhaltung entstanden sind und der Verwaltungsaufwand nicht außer Verhältnis steht (§ 5 Abs 1). Im Fall des Art 18 Abs 1 der Verordnung braucht es zusätzlich einen Antrag nach Art 5 Abs 3; das ist im Beispiel nicht angenommen. Steht er außer Verhältnis, kann die Behörde
    absehen; ob sie das tut, ist eine Ermessensfrage (§ 5 Abs 3). -/
theorem frage_kosten_ersatz :
    kostenersatz musterKosten = .ersatzPflicht ∧ kostenersatz { musterKosten with aufwandUnverhaeltnismaessig := ja } = .ermessen := by
  constructor <;> rfl

end AustrianLawLean.Fragen.SchutzrechteRest
