import AustrianLawLean.DMSG.Unterschutzstellung
import AustrianLawLean.DMSG.Veraenderung
import AustrianLawLean.DMSG.Bodenfunde
import AustrianLawLean.DMSG.Strafen

/-!
# Fragen: Denkmalschutz

Beispielfragen an die Module von AP 86. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Denkmalschutz

/-! ## Denkmalschutz am eigenen Haus -/

open DMSG.Unterschutzstellung in
/-- **Frage:** Mein altes Bauernhaus ist wertvoll, aber das Bundesdenkmalamt hat nie einen Bescheid erlassen
    und es steht in keiner Verordnung. Steht es trotzdem unter Denkmalschutz?
    **Antwort:** Nein, bei einem privaten Gebäude gilt weder die gesetzliche Vermutung (§ 2 DMSG) noch eine
    Verordnung; es steht erst mit einem Bescheid nach § 3 DMSG unter Schutz. Das Bundesdenkmalamt kann
    diesen Bescheid aber jederzeit von Amts wegen erlassen. -/
theorem frage_bauernhaus_ohne_bescheid :
    untersSchutz bauernhaus = false ∧
    untersSchutz { bauernhaus with bescheid := .erhaltungImInteresse } = true := by
  decide

open DMSG.Unterschutzstellung DMSG.Veraenderung in
/-- **Frage:** Mein Bauernhaus ist durch Bescheid geschützt. Darf ich die alten Fenster ohne Rückfrage
    gegen neue tauschen?
    **Antwort:** Nein, eine Maßnahme, die Bestand oder überlieferte Erscheinung beeinflussen kann, ist eine
    Veränderung und ohne Bewilligung des Bundesdenkmalamtes verboten (§ 4 Abs 2 DMSG). Mit der Bewilligung
    nach § 5 ist sie erlaubt. -/
theorem frage_fenstertausch :
    let s := status { bauernhaus with bescheid := .erhaltungImInteresse }
    (beurteile s { beeinflusstBestand := true } false).erlaubt = false ∧
    (beurteile s { beeinflusstBestand := true } true).erlaubt = true := by
  decide

open DMSG.Unterschutzstellung DMSG.Veraenderung in
/-- **Frage:** Für mein kleines Gartenhaus in Wien braucht es nach der Bauordnung gar nichts. Brauche ich
    auf dem denkmalgeschützten Grund trotzdem etwas?
    **Antwort:** Ja, die Bewilligung des Bundesdenkmalamtes, wenn das Gartenhaus die überlieferte
    Erscheinung beeinflussen kann; die Bauordnung ersetzt sie nicht (§ 4 Abs 2 DMSG). Umgekehrt ersetzt
    auch die Bewilligung nach dem DMSG keine Baubewilligung, wo die Bauordnung eine verlangt. -/
theorem frage_gartenhaus_und_bauordnung :
    ausfuehrbar .frei true
      (beurteile (status { bauernhaus with bescheid := .erhaltungImInteresse })
        { beeinflusstBestand := true } false) = false ∧
    ausfuehrbar .bewilligung false .bewilligt = false := by
  decide

/-! ## Funde im Boden -/

open DMSG.Bodenfunde in
/-- **Frage:** Ein Bauarbeiter findet beim Umbau römische Münzen im Aushub. Muss er selbst das Bundesdenkmalamt
    verständigen?
    **Antwort:** Nein, bei einem Fund durch eine Hilfskraft muss der Vorgesetzte oder der Auftraggeber melden
    (§ 8 Abs 3 DMSG); die Hilfskraft muss ihn nur sofort verständigen (§ 8 Abs 4). Bis fünf Werktage nach
    Einlangen der Meldung ist die Fundstelle unverändert zu lassen (§ 9 Abs 1). -/
theorem frage_bauarbeiter_muenzen :
    (folgen muenzen).meldung = some .vorgesetzterOderAuftraggeber ∧
    (folgen { muenzen with umstand := { verborgen := true, bedeutung := true } }).meldung = some .finder := by
  decide

open DMSG.Bodenfunde in
/-- **Frage:** Die Münzen sind 4 000 Euro wert und niemand kann mehr den Eigentümer feststellen. Bekomme ich
    als Grundeigentümerin etwas davon?
    **Antwort:** Ja, als Schatz nach § 398 ABGB teilen sich Finder und Grundeigentümer je zur Hälfte
    (§ 399 ABGB), hier je 2 000 Euro. Die Meldepflicht nach dem DMSG ändert daran nichts. -/
theorem frage_schatz_haelfte :
    (folgen muenzen).teilung = some ⟨200000, 200000, 0, 0⟩ := by
  decide

open DMSG.Bodenfunde in
/-- **Frage:** Ich gehe als Hobby mit dem Metallsuchgerät über Äcker, um nach alten Münzen zu suchen. Brauche
    ich dafür eine Bewilligung?
    **Antwort:** Ja, die Nachforschung nach archäologischen Denkmalen mit Metallsuchgeräten ist ohne
    Bewilligung des Bundesdenkmalamtes verboten (§ 10 Abs 1 DMSG), auf Grundstücken mit geschütztem
    archäologischem Denkmal jede Verwendung (§ 10 Abs 2). Wer nur auf einer Wiese einen verlorenen Ring
    sucht, verstößt nicht gegen § 10. -/
theorem frage_sondengaenger :
    verboten sondengaenger = true ∧
    verboten { sondengaenger with suchtDenkmale := false } = false := by
  decide

open DMSG.Strafen AVG.Fristen in
/-- **Frage:** Ich habe 2025 ohne Bewilligung ein geschütztes Haus verändert, das Bundesdenkmalamt hat erst 2028
    davon erfahren. Ist die Sache nach einem Jahr verjährt?
    **Antwort:** Nein. Bei den Verwaltungsübertretungen des § 37 laufen die Fristen erst ab Kenntnis des
    Bundesdenkmalamtes und Ausforschung der Person (Abs 9), jedenfalls aber nur bis fünf Jahre nach Beendigung der
    Tat. Annahmen: vorsätzliche Veränderung, beendet am 1. Juni 2025, Kenntnis 1. März 2028, ausgeforscht am
    1. März 2029, Verfolgungshandlung am 15. März 2029, keine nicht eingerechneten Zeiten; geprüft wird ein
    Straferkenntnis am 2. Juni 2026 (ein Jahr nach der Tat) und am 31. Mai 2030. -/
theorem frage_denkmal_verjaehrung :
    verjaehrungAbs9 kalender2026 .veraenderung ⟨2025, 6, 1⟩ (some ⟨2028, 3, 1⟩) (some ⟨2029, 3, 1⟩) 0 0
      [tagNr 2029 3 15] (tagNr 2030 5 31) = some .nichtVerjaehrt ∧
    verjaehrungAbs9 kalender2026 .veraenderung ⟨2025, 6, 1⟩ (some ⟨2028, 3, 1⟩) (some ⟨2029, 3, 1⟩) 0 0
      [tagNr 2029 3 15] (tagNr 2026 6 2) = some .nichtVerjaehrt := by
  decide

open DMSG.Bodenfunde DMSG.Strafen in
/-- **Frage:** Ich suche mit dem Metallsuchgerät ohne Bewilligung nach Münzen, und zwar auf einem Grundstück mit
    geschütztem Bodendenkmal. Bekomme ich dafür zwei Strafen?
    **Antwort:** Offen. Beide Verbote des § 10 sind verletzt; ob die Strafen nach § 22 Abs 2 VStG nebeneinander zu
    verhängen sind oder die Geräteverwendung in der unbewilligten Nachforschung aufgeht, ist nicht entschieden.
    Annahmen: Gesucht wird nach archäologischen Denkmalen (die Münzen sind solche, § 10 Abs 1), nicht in Vollziehung der
    Gesetze, und mit Vorsatz. -/
theorem frage_zwei_strafen :
    geraetGesondert { sondengaenger with grundstueckMitGeschuetztemDenkmal := true } = .offen := by
  decide

end AustrianLawLean.Fragen.Denkmalschutz
