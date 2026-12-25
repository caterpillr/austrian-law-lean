import AustrianLawLean.OoeAWG.Tatbestaende
import AustrianLawLean.StmkAWG.Gebuehr
import AustrianLawLean.StmkAWG.Tatbestaende
import AustrianLawLean.TirAWG.Einloesung
import AustrianLawLean.TirAWG.Tarif
import AustrianLawLean.TirAWG.Sammlung

/-!
# Fragen: Abfallwirtschaft in Oberösterreich, der Steiermark und Tirol

Beispielfragen an die Module zu den drei Landes-Abfallgesetzen. Die Antworten gelten im Modell und für die angegebenen Tage (Stand der Texte: 25. Dezember 2026).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AbfallGemeinden

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Sie veranstalten 2026 in Oberösterreich ein Fest nach dem Veranstaltungssicherheitsgesetz mit Getränkeausschank, zu dem bis zu 400 Personen kommen können. Dürfen Sie Pappbecher verwenden?
**Antwort:** Nein, solange Mehrweg nicht aus Sicherheitsgründen verboten ist. Bei mehr als 300 möglichen Besuchern geben Sie Getränke in Oberösterreich nur in Mehrweggebinden aus. Karton ist nur bei Speisen dem Mehrweggeschirr gleichgestellt. -/
theorem frage_ooe_pappbecher :
    OoeAWG.Veranstaltung.mehrwegPflicht ⟨2026, 7, 4⟩ ⟨true, 400, false⟩ = some true ∧
      OoeAWG.Veranstaltung.getraenkGebindeZulaessig ⟨2026, 7, 4⟩ ⟨true, 400, false⟩ .nachwachsend false = some .unzulaessig ∧
      OoeAWG.Veranstaltung.speiseGeschirrZulaessig ⟨2026, 7, 4⟩ ⟨true, 400, false⟩ .nachwachsend false = some .zulaessig := by
  decide

/-- **Frage:** Sie planen in Oberösterreich ein Konzert mit Getränkeausschank für 3 000 Besucher in einer Halle, für die ohnehin ein Abfallwirtschaftskonzept zu erstellen ist. Brauchen Sie ein eigenes Abfallkonzept?
**Antwort:** Nein, in Oberösterreich entfällt das Abfallkonzept für eine solche Anlage. Die Pflicht zu Mehrweggebinden für Getränke gilt trotzdem. -/
theorem frage_ooe_halle :
    OoeAWG.Veranstaltung.konzeptPflicht ⟨2026, 7, 4⟩ ⟨true, 3000, true⟩ = some .nein ∧
      OoeAWG.Veranstaltung.mehrwegPflicht ⟨2026, 7, 4⟩ ⟨true, 3000, true⟩ = some true := by
  decide

/-- **Frage:** Sie lassen 2026 in Oberösterreich ein bewilligungspflichtiges Haus abbrechen, dabei fallen 80 Tonnen Abfall an. Müssen Sie die Mengen melden?
**Antwort:** Nein, in Oberösterreich müssen Sie erst bei mehr als 100 Tonnen melden. Vor dem 18. August 2021 gab es keine solche Schwelle. -/
theorem frage_ooe_abbruch :
    OoeAWG.Gemeinde.abbruchMeldepflichtig ⟨2026, 6, 1⟩ true 80000 = some false ∧
      OoeAWG.Gemeinde.abbruchMeldepflichtig ⟨2021, 6, 1⟩ true 80000 = some true := by
  decide

/-- **Frage:** Sie haben in der Steiermark die Restmülltonne der Gemeinde zurückgeschickt, weil Sie Ihren Müll selbst entsorgen. Sind Sie weiter an die Abfuhr angeschlossen?
**Antwort:** Ja, eine einmal entstandene Anschlusspflicht bleibt. Die eigenmächtige Rückgabe der Tonne beendet sie in der Steiermark nicht. So hat es das Landesverwaltungsgericht entschieden. -/
theorem frage_stmk_tonne :
    StmkAWG.Anschluss.anschlusspflichtBesteht ⟨2026, 6, 1⟩ ⟨true, some ⟨2020, 1, 1⟩, none, true, false, true⟩ = some true := by
  decide

/-- **Frage:** Sie sind in einer steirischen Gemeinde für die Müllgebühren zuständig. Dürfen Sie 2026 Gebühren festsetzen, deren erwarteter Jahresertrag doppelt so hoch ist wie das Jahreserfordernis?
**Antwort:** Ja, das Doppelte ist in der Steiermark die Obergrenze. Schon ein Cent darüber wäre unzulässig. -/
theorem frage_stmk_doppelt :
    StmkAWG.Gebuehr.ertragZulaessig ⟨2026, 1, 1⟩ 2000000 1000000 = some true ∧
      StmkAWG.Gebuehr.ertragZulaessig ⟨2026, 1, 1⟩ 2000001 1000000 = some false := by
  decide

/-- **Frage:** Sie bekommen 2026 in der Steiermark eine Zahlungsaufforderung für die Müllgebühr. Können Sie binnen zwei Wochen Einspruch erheben, wie es früher hieß?
**Antwort:** Nein, diesen Einspruch sieht das steirische Abfallwirtschaftsgesetz seit dem 1. Jänner 2024 nicht mehr vor. -/
theorem frage_stmk_einspruch :
    StmkAWG.Gebuehr.einspruch Grundlagen.Fristende.argKalender ⟨2026, 3, 1⟩ ⟨2026, 3, 5⟩ = some .entfallen := by
  decide +kernel

/-- **Frage:** Sie bezahlen in der Steiermark den Gebührenbescheid für die Müllabfuhr nicht. Ist das eine Verwaltungsübertretung nach dem Abfallwirtschaftsgesetz?
**Antwort:** Nein, das steirische Abfallwirtschaftsgesetz nimmt Gebührenbescheide ausdrücklich aus. -/
theorem frage_stmk_gebuehrenbescheid :
    StmkAWG.Tatbestaende.strafbar ⟨2026, 6, 1⟩ (.bescheidNichtErfuellt true) false = .nichtErfasst := by
  decide

/-- **Frage:** Ihr Grundstück in Tirol liegt im Entwurf eines Abfallwirtschaftskonzepts als Standort, aufgelegt am 1. Mai 2024, und das Konzept ist nie erlassen worden. Kann die Baubewilligung für ein widersprechendes Gebäude noch 2030 wegen der Bausperre verweigert werden?
**Antwort:** Nein, die Bausperre endet in Tirol jedenfalls fünf Jahre nach Beginn der Auflegung. -/
theorem frage_tir_bausperre :
    TirAWG.Einloesung.bausperre ⟨2024, 5, 1⟩ ⟨2030, 1, 1⟩ none = some .nein := by
  decide

/-- **Frage:** Sie beantragen 2026 in Tirol schriftlich die Einlösung Ihres Grundstücks, das seit mehr als drei Jahren im Abfallwirtschaftskonzept als Standort ausgewiesen ist, und ein Jahr später gibt es keine Vereinbarung. Muss das Land noch zustimmen?
**Antwort:** Nein, nach Ablauf dieses Jahres gilt die Zustimmung des Landes Tirol als gegeben. Die Vergütung ist damit noch nicht festgesetzt. -/
theorem frage_tir_einloesung :
    TirAWG.Einloesung.zustimmungGilt ⟨2020, 1, 1⟩ ⟨2026, 1, 15⟩ ⟨2027, 1, 16⟩ true true false = some .ja := by
  decide

/-- **Frage:** Sie betreiben in Tirol eine öffentliche Abfallbehandlungsanlage. Können Sie 2026 eine Genehmigung Ihres Tarifs für zwölf Jahre bekommen?
**Antwort:** Nein, höchstens für zehn Jahre. Vor dem 1. Dezember 2021 waren es höchstens fünf. -/
theorem frage_tir_tarif :
    TirAWG.Tarif.befristungZulaessig ⟨2026, 1, 1⟩ (some 144) = some false ∧
      TirAWG.Tarif.befristungZulaessig ⟨2020, 1, 1⟩ (some 72) = some false := by
  decide

/-- **Frage:** Sie kompostieren in Tirol Küchenabfälle fachgerecht auf Ihrem Grundstück. Müssen Sie sie trotzdem in die Biotonne werfen?
**Antwort:** Nein, solange die Bioabfälle bei Ihnen abgeholt werden, denn dann ersetzt der fachgerechte Kompost die Biotonne. Wird bei Ihnen nicht abgeholt, ist offen, ob der Kompost genügt oder Sie zur Sammelstelle müssen. -/
theorem frage_tir_kompost :
    TirAWG.Sammlung.bioabfallRichtig .keine false false true false false = .ja ∧
      TirAWG.Sammlung.bioabfallRichtig .grundstueck false false true false false = .offen := by
  decide

end AustrianLawLean.Fragen.AbfallGemeinden
