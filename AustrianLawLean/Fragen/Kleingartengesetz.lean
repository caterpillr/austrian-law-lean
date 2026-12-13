import AustrianLawLean.KlGG.Begriff
import AustrianLawLean.KlGG.Kuendigung
import AustrianLawLean.KlGG.Pachtzins

/-!
# Fragen: Kleingarten und Kleingartenpacht

Beispielfragen an die Module zum Kleingartengesetz (`KlGG/Begriff.lean`, `KlGG/Kuendigung.lean`, `KlGG/Pachtzins.lean`).
Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kleingartengesetz

/-! ## Kleingarten und Kleingartenpacht -/

open KlGG.Begriff in
/-- **Frage:** Mein Pachtgarten in einer Kleingartenanlage hat 651 Quadratmeter und dient der Erholung. Ist das noch ein
    Kleingarten im Sinn des Kleingartengesetzes?
    **Antwort:** Nein, nach § 1 Abs 1 KlGG sind es höchstens 650 m². Bei 650 m² wäre es einer; ein höheres baurechtliches
    Höchstausmaß (§ 1 Abs 2) kann die Grenze anheben, das hängt von den Bauvorschriften vor Ort ab. Gerade 120 m² sind
    noch keiner, 121 m² schon. -/
theorem frage_groesse :
    istKleingarten { muster with flaecheM2 := 651 } = false ∧ istKleingarten { muster with flaecheM2 := 650 } = true ∧
    istKleingarten { muster with flaecheM2 := 120 } = false ∧ istKleingarten { muster with flaecheM2 := 121 } = true := by
  decide

open KlGG.Begriff in
/-- **Frage:** Mein Unterpachtvertrag über einen Kleingarten läuft auf fünf Jahre. Gilt er dann nur fünf Jahre?
    **Antwort:** Nein, nach § 2 KlGG gilt ein auf kürzere Zeit geschlossener Pachtvertrag als auf zehn Jahre geschlossen
    (fünf Jahre sind 60 Monate, es gelten 120). Ein Vertrag mit genau zehn Jahren bleibt, wie er ist. Nach der Rechtsprechung
    (RS0075141) endet er auch dann nicht von selbst, sondern braucht eine Kündigung. -/
theorem frage_fuenf_jahre :
    geltendeDauerMonate (.bestimmt 60) = some 120 ∧ geltendeDauerMonate (.bestimmt 120) = some 120 ∧
    endetVonSelbst (.bestimmt 60) true = false := by
  decide

open KlGG.Kuendigung in
/-- **Frage:** Der Kleingärtnerverein als Generalpächter will meinen Unterpachtvertrag zum 31. März 2027 aufkündigen; die gerichtliche
    Kündigung wird mir am 31. Dezember 2026 zugestellt. Ist der Termin eingehalten?
    **Antwort:** Ja, nach § 12 Abs 1 KlGG gelten nur der 31. März und der 30. November als Termine, mit dreimonatiger Frist;
    ein Zugang am 31. Dezember reicht noch, ein Zugang am 1. Jänner 2027 nicht mehr. Wie die Frist zu zählen ist, sagt
    das Gesetz nicht (Lesart: Monatsfrist mit Klemmregel). Gekündigt werden darf nur gerichtlich (§ 12 Abs 5 mit § 7 Abs 1;
    ein bloßer Brief genügt nicht) und nur aus einem wichtigen Grund (§ 12 Abs 2); beides prüft das Modell nicht. -/
theorem frage_kuendigung_termin :
    unterpachtKuendigungZulaessig ⟨2026, 12, 31⟩ ⟨2027, 3, 31⟩ = true ∧
    unterpachtKuendigungZulaessig ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ = false ∧
    terminNachFrist ⟨2027, 1, 1⟩ = ⟨2027, 11, 30⟩ := by
  decide

open KlGG.Kuendigung in
/-- **Frage:** Ich habe meinen Unterpachtzins trotz Mahnung per Einschreiben vom 15. Jänner 2027 noch nicht bezahlt. Darf mich
    der Verein am 16. Februar 2027 aus diesem Grund kündigen?
    **Antwort:** Ja, nach § 12 Abs 2 lit a KlGG ist ein Rückstand von mehr als einem Monat nach der Mahnung ein wichtiger Grund
    (am 15. Februar noch nicht). Zahlen Sie aber vor Schluss der Verhandlung erster Instanz und trifft Sie kein grobes
    Verschulden, ist die Kündigung aufzuheben (§ 12 Abs 6). Ob das Verschulden grob war, ist eine Wertung; das Modell lässt sie
    offen. Der Fristbeginn ab der Mahnung ist eine Lesart. -/
theorem frage_rueckstand :
    unterpaechterInVerzug ⟨2027, 1, 15⟩ ⟨2027, 2, 16⟩ = true ∧ unterpaechterInVerzug ⟨2027, 1, 15⟩ ⟨2027, 2, 15⟩ = false ∧
    kuendigungAufzuheben true true .offen = .offen ∧ kuendigungAufzuheben true true .nein = .ja := by
  decide

open KlGG.Kuendigung in
/-- **Frage:** Mein Vater, Unterpächter eines Kleingartens, ist am 31. Dezember 2026 gestorben. Kann ich noch am 1. März 2027
    schriftlich erklären, den Pachtvertrag fortzusetzen?
    **Antwort:** Nein, nach § 15 Abs 1 KlGG muss die Erklärung binnen zwei Monaten nach dem Tod erfolgen, das ist hier der
    28. Februar 2027 (fehlender Tag: Monatsletzter). Sonst ist der Unterpachtvertrag mit dem Tod aufgelöst (anders bei gemeinsamen Unterpächtern: § 15 Abs 1a, nicht modelliert). -/
theorem frage_tod_unterpaechter :
    eintrittsErklaerungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ = true ∧
    eintrittsErklaerungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = false := by
  decide

open KlGG.Pachtzins in
/-- **Frage:** Der Verein hat 1 000 Euro Kosten für die Anlage (Pachtzins, Abgaben, Verwaltung, gemeinsame Einrichtungen) auf
    5 000 Quadratmeter Gesamtfläche verteilt. Darf er von mir bei 400 Quadratmetern 80,01 Euro verlangen?
    **Antwort:** Nein, nach § 11 Abs 1 und 2 KlGG höchstens den Flächenanteil, hier 80,00 Euro. Ein zu viel gezahlter
    Betrag ist drei Jahre ab der Leistung rückforderbar (§ 11 Abs 6), eine überhöhte Ablöse nur ein Jahr (§ 11 Abs 5). -/
theorem frage_flaechenanteil :
    betragZulaessig 8000 100000 400 5000 = true ∧ betragZulaessig 8001 100000 400 5000 = false ∧
    pachtzinsRueckforderbar ⟨2027, 5, 10⟩ ⟨2030, 5, 10⟩ = true ∧ abloeseRueckforderbar ⟨2027, 5, 10⟩ ⟨2028, 5, 11⟩ = false := by
  decide

end AustrianLawLean.Fragen.Kleingartengesetz
