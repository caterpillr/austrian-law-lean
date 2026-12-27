import AustrianLawLean.FSG.Umschreibung23
import AustrianLawLean.FSG.Gueltigkeit17a
import AustrianLawLean.FSG.Moped18
import AustrianLawLean.FSG.Motorrad18a
import AustrianLawLean.FSG.Heer22

/-!
# Fragen: Ausländischer Führerschein, Ablauf, Moped, Motorrad, Heer

Beispielfragen an die Module zu den §§ 17a bis 23 FSG. Die Antworten gelten im Modell. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FuehrerscheinAusland

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG

/-- **Frage:** Sie sind vor sieben Monaten aus der Türkei nach Wien gezogen: Dürfen Sie mit Ihrem türkischen Führerschein noch fahren?
    **Antwort:** Nein, außer die Behörde hat die Frist verlängert. Nach dem Wohnsitzbeginn gilt ein Führerschein aus einem Staat außerhalb des EWR nur sechs Monate. Verlängert wird nur auf Antrag und nur, wenn Sie nachweislich beruflich oder zur Ausbildung höchstens ein Jahr bleiben. Wer danach fährt, begeht eine Verwaltungsübertretung. -/
theorem frage_sieben_monate :
    AuslaendischerFuehrerschein23.darfMitWohnsitz ⟨.offen, .ja, ⟨1990, 1, 1⟩, false, ⟨2026, 3, 10⟩, ⟨2015, 1, 1⟩, false⟩ ⟨2026, 10, 10⟩ = .nein ∧
    AuslaendischerFuehrerschein23.darfMitWohnsitz ⟨.ja, .ja, ⟨1990, 1, 1⟩, false, ⟨2026, 3, 10⟩, ⟨2015, 1, 1⟩, true⟩ ⟨2026, 10, 10⟩ = .ja ∧
    AuslaendischerFuehrerschein23.verlaengerungZuGewaehren .ja .nein .ja = .nein ∧ AuslaendischerFuehrerschein23.verlaengerungZuGewaehren .ja .ja .nein = .nein ∧
    AuslaendischerFuehrerschein23.fristVerstrichen ⟨.ja, .ja, ⟨1990, 1, 1⟩, false, ⟨2026, 3, 10⟩, ⟨2015, 1, 1⟩, false⟩ ⟨2026, 10, 10⟩ = true := by
  decide +kernel

/-- **Frage:** Müssen Sie für die Umschreibung eines Führerscheins aus einem Staat außerhalb des EWR eine Fahrprüfung machen?
    **Antwort:** Nicht unbedingt. Für Führerscheine etwa aus der Schweiz oder dem Vereinigten Königreich entfällt sie in allen Klassen, für solche aus den USA oder Kanada nur in der Klasse B. Für Staaten, die nicht auf der Liste stehen, brauchen Sie die Prüfung. Ist die Frist im Führerschein abgelaufen, brauchen Sie sie auch, außer Sie weisen die Gültigkeit nach. -/
theorem frage_fahrpruefung :
    Umschreibung23.gleichartig .schweiz false ⟨2026, 12, 27⟩ = .ja ∧ Umschreibung23.gleichartig .vereinigtesKoenigreich false ⟨2026, 12, 27⟩ = .ja ∧
    Umschreibung23.gleichartig .usa true ⟨2026, 12, 27⟩ = .ja ∧ Umschreibung23.gleichartig .usa false ⟨2026, 12, 27⟩ = .nein ∧
    Umschreibung23.gleichartig .kanada false ⟨2026, 12, 27⟩ = .nein ∧ Umschreibung23.gleichartig .anderer true ⟨2026, 12, 27⟩ = .nein ∧
    Umschreibung23.befaehigung { Umschreibung23.beispiel with gleichwertig := .nein } = .nein ∧
    Umschreibung23.befaehigung { Umschreibung23.beispiel with gleichwertig := .nein, pruefung := .ja } = .ja ∧
    Umschreibung23.befaehigung { Umschreibung23.beispiel with abgelaufen := true } = .nein ∧
    Umschreibung23.befaehigung { Umschreibung23.beispiel with abgelaufen := true, gueltigTrotzdem := .ja } = .ja := by
  decide +kernel

/-- **Frage:** Ihr B-Führerschein ist nach 15 Jahren abgelaufen: Dürfen Sie noch fahren?
    **Antwort:** Ja, in Österreich, außer eine andere Befristung ist abgelaufen, etwa eine aus gesundheitlichen Gründen. Mit dem Ablauf des Führerscheins erlischt die Lenkberechtigung nicht. Im Ausland verlassen Sie sich nicht darauf. -/
theorem frage_abgelaufener_fuehrerschein :
    Gueltigkeit17a.lenkenNachFuehrerscheinAblauf false = .berechtigt ∧ Gueltigkeit17a.lenkenNachFuehrerscheinAblauf true = .nichtGeklaert := by
  decide

/-- **Frage:** Ihre Tochter will den Mopedführerschein machen: Müssen beide Eltern unterschreiben?
    **Antwort:** Nein, nach dem Wortlaut genügt die Einwilligung eines Erziehungsberechtigten. Sie ist nur nötig, solange Ihre Tochter nicht 16 ist. Mit der Ausbildung darf sie schon zwei Monate vor dem 15. Geburtstag beginnen. Den Führerschein bekommt sie frühestens mit 15. -/
theorem frage_moped_eltern :
    Moped18.darfErteilt ⟨2011, 1, 15⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ Moped18.beispiel .ja true false = .ja ∧
    Moped18.einwilligungNoetig ⟨2011, 1, 15⟩ ⟨2026, 3, 1⟩ = .ja ∧ Moped18.einwilligungNoetig ⟨2010, 1, 15⟩ ⟨2026, 3, 1⟩ = .nein ∧
    Moped18.kursDarfBeginnen ⟨2012, 1, 15⟩ ⟨2026, 11, 15⟩ = .ja ∧ Moped18.darfErteilt ⟨2011, 3, 2⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ Moped18.beispiel .ja true false = .nein := by
  decide +kernel

/-- **Frage:** Sie haben seit zwei Jahren den Führerschein A2: Brauchen Sie für die Klasse A eine Prüfung?
    **Antwort:** Nicht unbedingt, statt der Prüfung genügt eine Ausbildung von sieben Einheiten. Eines von beiden ist nötig, dazu die zweite Ausbildungsphase. Mindestens 20 Jahre alt müssen Sie auch sein. -/
theorem frage_a2_zu_a :
    Motorrad18a.vonA2ZuA ⟨2024, 9, 1⟩ ⟨2026, 9, 1⟩ true false true = .ja ∧ Motorrad18a.vonA2ZuA ⟨2024, 9, 1⟩ ⟨2026, 9, 1⟩ true true false = .ja ∧
    Motorrad18a.vonA2ZuA ⟨2024, 9, 1⟩ ⟨2026, 9, 1⟩ true false false = .nein ∧ Motorrad18a.vonA2ZuA ⟨2024, 9, 1⟩ ⟨2026, 9, 1⟩ false true true = .nein ∧
    Mindestalter6.klasseAErfuellt ⟨2006, 9, 1⟩ ⟨2026, 9, 1⟩ (some ⟨2024, 9, 1⟩) = true ∧ Mindestalter6.klasseAErfuellt ⟨2006, 9, 2⟩ ⟨2026, 9, 1⟩ (some ⟨2024, 9, 1⟩) = false := by
  decide +kernel

/-- **Frage:** Sie haben einen Heeresführerschein und sind vor zehn Monaten abgerüstet: Können Sie noch den zivilen Führerschein beantragen?
    **Antwort:** Ja. Der Antrag geht bis ein Jahr nach dem Ausscheiden. Der neue Führerschein gilt als erstmals erteilt. Sie haben also wieder Probezeit und müssen die zweite Ausbildungsphase machen. -/
theorem frage_heer :
    Heer22.antragRechtzeitig ⟨2026, 2, 27⟩ ⟨2026, 12, 27⟩ = .ja ∧ Heer22.antragRechtzeitig ⟨2025, 2, 27⟩ ⟨2026, 12, 27⟩ = .nein ∧
    Heer22.probezeitNachUmschreibung ⟨2027, 1, 10⟩ ⟨2027, 1, 11⟩ = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.FuehrerscheinAusland
