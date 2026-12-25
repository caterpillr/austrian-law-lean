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

/-- **Frage:** Eine Veranstaltung im Sinn des Oö. Veranstaltungssicherheitsgesetzes, bei der Getränke ausgeschenkt werden und 400 Personen gleichzeitig teilnehmen können, will 2026 Pappbecher verwenden. Darf es das?
    **Antwort:** Nein, sofern Mehrweg nicht aus Sicherheitsgründen verboten ist: Ab mehr als 300 Personen sind Getränke nur in Mehrweggebinden auszugeben (§ 4a Abs 1 Z 2 Oö AWG). Die Gleichstellung des Geschirrs aus Karton (Abs 2) gilt nur für Speisen. -/
theorem frage_ooe_pappbecher :
    OoeAWG.Veranstaltung.mehrwegPflicht ⟨2026, 7, 4⟩ ⟨true, 400, false⟩ = some true ∧
      OoeAWG.Veranstaltung.getraenkGebindeZulaessig .nachwachsend false = false := by
  decide

/-- **Frage:** Braucht ein Konzert mit 3 000 möglichen Besuchern und Getränkeausschank in einer Halle in Oberösterreich, für die als Betriebsanlage ein Abfallwirtschaftskonzept zu erstellen ist, ein eigenes Abfallkonzept?
    **Antwort:** Nein: Findet die Veranstaltung in einer Anlage statt, für die nach § 10 AWG 2002 oder § 353 GewO 1994 ein Abfallwirtschaftskonzept zu erstellen ist, gilt die Konzeptpflicht nicht (§ 4a Abs 4 Satz 2). -/
theorem frage_ooe_halle :
    OoeAWG.Veranstaltung.konzeptPflicht ⟨2026, 7, 4⟩ ⟨true, 3000, true⟩ = some .nein := by
  decide

/-- **Frage:** Eine Oberösterreicherin lässt 2026 ein bewilligungspflichtiges Haus abbrechen, dabei fallen 80 Tonnen an. Muss sie die Mengen melden?
    **Antwort:** Nein: Die Meldepflicht der veranlassenden Person setzt mehr als 100 Tonnen voraus (§ 21 Abs 2 Oö AWG). Vor dem 18. August 2021 gab es keine Schwelle. Andere Pflichten (etwa nach Bundesrecht) sind nicht geprüft. -/
theorem frage_ooe_abbruch :
    OoeAWG.Gemeinde.abbruchMeldepflichtig ⟨2026, 6, 1⟩ true 80000 = some false ∧
      OoeAWG.Gemeinde.abbruchMeldepflichtig ⟨2021, 6, 1⟩ true 80000 = some true := by
  decide

/-- **Frage:** Ein Steirer hat die Restmülltonne der Gemeinde zurückgeschickt, weil er seinen Müll selbst entsorgt. Bleibt er trotzdem an die Abfuhr angeschlossen?
    **Antwort:** Ja: Eine entstandene Anschlusspflicht erlischt nicht durch die eigenmächtige Zurückstellung des Behälters (LVwG Steiermark 61.37-1831/2023). -/
theorem frage_stmk_tonne :
    StmkAWG.Anschluss.anschlusspflichtBesteht ⟨2026, 6, 1⟩ ⟨true, some ⟨2020, 1, 1⟩, none, true, false, true⟩ = some true := by
  decide

/-- **Frage:** Darf eine steirische Gemeinde 2026 Gebühren festsetzen, deren voraussichtlicher Jahresertrag das Doppelte des Jahreserfordernisses ausmacht?
    **Antwort:** Ja, das Doppelte ist die Obergrenze (§ 13 Abs 5 Stmk AWG). Einen Cent darüber wäre es unzulässig; ob die Gründe für den Ertrag über den Kosten tragen, prüft das Modell nicht. -/
theorem frage_stmk_doppelt :
    StmkAWG.Gebuehr.ertragZulaessig ⟨2026, 1, 1⟩ 2000000 1000000 = some true ∧
      StmkAWG.Gebuehr.ertragZulaessig ⟨2026, 1, 1⟩ 2000001 1000000 = some false := by
  decide

/-- **Frage:** Kann man in der Steiermark 2026 gegen eine Zahlungsaufforderung für die Müllgebühr binnen zwei Wochen Einspruch erheben, wie es früher hieß?
    **Antwort:** Nein, diesen Einspruch enthält § 13 Abs 6 seit dem 1. Jänner 2024 nicht mehr. Welche anderen Rechtsmittel gegen die Vorschreibung offenstehen, prüft das Modell nicht. -/
theorem frage_stmk_einspruch :
    StmkAWG.Gebuehr.einspruch Grundlagen.Fristende.argKalender ⟨2026, 3, 1⟩ ⟨2026, 3, 5⟩ = some .entfallen := by
  decide +kernel

/-- **Frage:** Ist es in der Steiermark eine Verwaltungsübertretung nach dem Abfallwirtschaftsgesetz, einen Gebührenbescheid für die Müllabfuhr nicht zu bezahlen?
    **Antwort:** Nein, nicht nach § 18 Abs 1 Z 7: Gebührenbescheide sind ausdrücklich ausgenommen. Die Eintreibung nach dem Abgabenrecht bleibt davon unberührt und ist nicht modelliert. -/
theorem frage_stmk_gebuehrenbescheid :
    StmkAWG.Tatbestaende.strafbar ⟨2026, 6, 1⟩ (.bescheidNichtErfuellt true) false = .nichtErfasst := by
  decide

/-- **Frage:** In Tirol liegt ein Grundstück im Entwurf eines Abfallwirtschaftskonzepts als Standort, der Entwurf wurde am 1. Mai 2024 aufgelegt, das Konzept ist nie erlassen worden. Kann die Baubewilligung für ein widersprechendes Gebäude noch 2030 verweigert werden, weil die Bausperre fortbesteht?
    **Antwort:** Nein: Die Bausperre tritt jedenfalls fünf Jahre nach Beginn der Auflegung außer Kraft (§ 6 Abs 4). Andere Gründe gegen die Bewilligung sind nicht geprüft. -/
theorem frage_tir_bausperre :
    TirAWG.Einloesung.bausperre ⟨2024, 5, 1⟩ ⟨2030, 1, 1⟩ none = some .nein := by
  decide

/-- **Frage:** Eine Tirolerin beantragt 2026, mehr als drei Jahre nach Inkrafttreten des Abfallwirtschaftskonzepts, schriftlich die Einlösung ihres darin als Standort ausgewiesenen Grundstücks; bis ein Jahr danach gibt es keine Vereinbarung. Muss das Land noch zustimmen?
    **Antwort:** Nein: Nach Ablauf des Jahres gilt die Zustimmung des Landes als gegeben (§ 7 Satz 3); die Vergütung ist damit noch nicht festgesetzt. -/
theorem frage_tir_einloesung :
    TirAWG.Einloesung.zustimmungGilt ⟨2020, 1, 1⟩ ⟨2026, 1, 15⟩ ⟨2027, 1, 16⟩ true true false = some .ja := by
  decide

/-- **Frage:** Darf in Tirol der Tarif einer öffentlichen Abfallanlage 2026 für zwölf Jahre genehmigt werden?
    **Antwort:** Nein, höchstens zehn Jahre (§ 17 Abs 2). Vor dem 1. Dezember 2021 waren es fünf. -/
theorem frage_tir_tarif :
    TirAWG.Tarif.befristungZulaessig ⟨2026, 1, 1⟩ (some 144) = some false ∧
      TirAWG.Tarif.befristungZulaessig ⟨2020, 1, 1⟩ (some 72) = some false := by
  decide

/-- **Frage:** Muss eine Tirolerin ihre Küchenabfälle in die Biotonne werfen, wenn sie sie auf dem eigenen Grundstück fachgerecht kompostiert?
    **Antwort:** Nein, wenn das Grundstück an die Bioabfallabholung angeschlossen ist: Fachgerechte Kompostierung auf dem Grundstück des Erzeugers ersetzt die Biotonne (§ 11 Abs 2 lit c). Ohne Abholung ist offen, ob der Kompost genügt, statt die Sammelstelle zu nutzen. -/
theorem frage_tir_kompost :
    TirAWG.Sammlung.bioabfallRichtig .keine false false true false false = .ja ∧
      TirAWG.Sammlung.bioabfallRichtig .grundstueck false false true false false = .offen := by
  decide

end AustrianLawLean.Fragen.AbfallGemeinden
