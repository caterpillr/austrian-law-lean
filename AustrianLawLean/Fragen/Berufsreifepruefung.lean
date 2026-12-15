import AustrianLawLean.BRPG.Zugang
import AustrianLawLean.BRPG.Pruefung

/-!
# Fragen: Berufsreifeprüfung

Beispielfragen an die Module `BRPG/Zugang.lean` und `BRPG/Pruefung.lean` (Berufsreifeprüfungsgesetz). Die Antworten
gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Berufsreifepruefung

/-! ## Berufsreifeprüfung: Zugang, Antritt und Wiederholung -/

open AustrianLawLean.BRPG.Zugang in
/-- **Frage:** Ich habe vor einem Jahr meine Lehrabschlussprüfung bestanden und bin am 10. März 2007 geboren. Darf ich
    am 9. März 2026, am Tag vor meinem 19. Geburtstag, zur letzten Teilprüfung der Berufsreifeprüfung antreten?
    **Antwort:** Nein, zur letzten Teilprüfung darf man nicht vor Vollendung des 19. Lebensjahres antreten (§ 4 Abs 3
    BRPG); am 10. März 2026 selbst ist das Lebensjahr nach der Konvention des Modells schon vollendet, also ja. -/
theorem frage_letzte_teilpruefung_mit_neunzehn :
    antrittZulaessig (antritt ⟨2007, 3, 10⟩ ⟨2026, 3, 9⟩ true .ja 0 true) = .nein ∧
    antrittZulaessig (antritt ⟨2007, 3, 10⟩ ⟨2026, 3, 10⟩ true .ja 0 true) = .ja := by
  decide

open AustrianLawLean.BRPG.Zugang in
/-- **Frage:** Ich habe eine 30 Monate dauernde Ausbildung im medizinisch-technischen Fachdienst absolviert und will
    die Berufsreifeprüfung machen; ich habe keine Reifeprüfung. Genügt das als Zugang? Und wenn die Ausbildung nach dem
    Gesundheits- und Krankenpflegegesetz 30 Monate gedauert hätte? **Antwort:** Ja für den medizinisch-technischen
    Fachdienst (mindestens 30 Monate, § 1 Abs 1 Z 5 BRPG), Nein für die Krankenpflege-Ausbildung (dort mindestens
    dreijährig, Z 4). Eine Ausbildung in der Pflegefachassistenz genügt dagegen ohne Mindestdauer (Z 15): Der
    erfolgreiche Abschluss reicht, im Modell hat `Vorbildung.pflegefachassistenz` keinen Dauerparameter. -/
theorem frage_ausbildung_dreissig_monate :
    zugang true (.medizinischTechnisch 30) = .ja ∧ zugang true (.krankenpflege 30) = .nein ∧
    zugang true .pflegefachassistenz = .ja := by
  decide

open AustrianLawLean.BRPG.Zugang in
/-- **Frage:** Ich habe die Matura schon, möchte aber trotzdem noch die Berufsreifeprüfung machen, weil ich auch eine
    Meisterprüfung habe. Habe ich den Zugang? **Antwort:** Nein, die Berufsreifeprüfung steht „Personen ohne
    Reifeprüfung“ offen (§ 1 Abs 1 BRPG); eine Meisterprüfung ändert daran nichts. -/
theorem frage_mit_matura_kein_zugang : zugang false .meister = .nein := by decide

open AustrianLawLean.BRPG.Pruefung in
/-- **Frage:** Meine Mathematikklausur wurde zum dritten Mal mit „Nicht genügend“ beurteilt. Darf ich noch einmal
    antreten? Und nach dem vierten Mal? **Antwort:** Ja nach dem dritten Fehlversuch (das ist die dritte Wiederholung,
    § 7 Abs 4 BRPG: höchstens dreimal wiederholt); nach dem vierten Fehlversuch Nein. -/
theorem frage_wiederholung_vierter_versuch :
    weitererAntritt 3 = true ∧ weitererAntritt 4 = false := by decide

open AustrianLawLean.BRPG.Pruefung in
/-- **Frage:** Mein Deutschteil wurde am 31. Dezember 2026 mit „Nicht genügend“ beurteilt. Darf ich ihn am 28. Februar
    2027 wiederholen? Am 1. März 2027? **Antwort:** Nein am 28. Februar, Ja am 1. März: Wiederholt werden darf erst
    „nach Ablauf von zwei Monaten“ (§ 7 Abs 4 BRPG); die Frist endet am 28. Februar 2027 (der 31. fehlt im Februar),
    der nächste Tag ist der erste mögliche (Lesart, siehe Modul). -/
theorem frage_wiederholung_nach_zwei_monaten :
    wiederholungZulaessig ⟨2026, 12, 31⟩ ⟨2027, 2, 28⟩ = false ∧
    wiederholungZulaessig ⟨2026, 12, 31⟩ ⟨2027, 3, 1⟩ = true := by decide

open AustrianLawLean.BRPG.Pruefung in
/-- **Frage:** Ich habe in der Mathematikklausur ein „Nicht genügend“ und mache die mündliche Kompensationsprüfung.
    Kann ich danach noch ein „Gut“ bekommen? Und kann ich die Deutschklausur kompensieren? **Antwort:** Nein, nach der
    Kompensation gibt es höchstens „Befriedigend“ (§ 7 Abs 5 BRPG), und Nein, die Kompensationsprüfung gibt es nur in
    Mathematik (§ 3 Abs 1 Z 2, § 4 Abs 3a BRPG). -/
theorem frage_kompensation :
    kompensationNoteZulaessig .gut = false ∧ kompensationNoteZulaessig .befriedigend = true ∧
    kompensationMoeglich .deutsch .nichtGenuegend = false := by decide

open AustrianLawLean.BRPG.Pruefung in
/-- **Frage:** Ich bin Tischler und habe eine Prüfung in meinem Beruf abgelegt, die nach meiner Auffassung ebenso
    anspruchsvoll ist wie die Fachbereichsprüfung der Berufsreifeprüfung. Entfällt der Fachbereich, wenn meine
    Prüfung nicht in der Verordnung des Bundesministers genannt ist? **Antwort:** Nein; ob eine Prüfung zum Entfall führt, entscheidet
    die Verordnung, nicht eine Prüfung der Gleichwertigkeit im Einzelfall (§ 3 Abs 2 BRPG, VfGH V 11/2018). -/
theorem frage_entfall_ohne_verordnung : entfallBerechtigt .fachbereich false = false := by decide

end AustrianLawLean.Fragen.Berufsreifepruefung
