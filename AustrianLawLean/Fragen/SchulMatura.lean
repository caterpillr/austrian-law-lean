import AustrianLawLean.SchUG.Pruefungsbeurteilung
import AustrianLawLean.SchUG.Externistenpruefung
import AustrianLawLean.SchUG.Widerspruch

/-!
# Fragen: Matura, Abschlussprüfung, Prüfung ohne Schule

Beispielfragen zum Schulunterrichtsgesetz: Fünfer vor der Matura, krank am Prüfungstag, wie oft man wiederholen darf, Kompensationsprüfung, ausgezeichneter Erfolg, Zusatzprüfung aus Latein, Externistenprüfung, häuslicher Unterricht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchulMatura

open AustrianLawLean.SchUG
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.SchUG.Aufsteigen (pg)
open AustrianLawLean.SchUG.AbschliessendePruefung (beispielVerlauf)
open AustrianLawLean.SchUG.Pruefungsbeurteilung (beispielGebiete)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung

/-- **Frage:** Ihre Tochter hat in der letzten Klasse Gymnasium einen Fünfer in Mathematik. Darf sie in Österreich zur Matura antreten? **Antwort:** Nein, solange der Fünfer steht. Sie kann aber auf Antrag noch vor der Klausur eine Wiederholungsprüfung machen, in höchstens zwei Fächern. Besteht sie, darf sie im selben Haupttermin antreten. Ohne diese Prüfung darf sie nur, wenn sie die Klasse wiederholt und im Jahr davor in Mathematik mindestens „Befriedigend“ hatte. In der semestrierten Oberstufe gibt es diese Prüfung nicht: Dort müssen beide Semester der letzten Klasse positiv sein, an manchen Schulen alle ab der 10. Schulstufe. -/
theorem frage_matura_mit_fuenfer :
    AbschliessendePruefung.letzteStufeErfuellt (.jahreszeugnis false [pg "Deutsch" .gut, pg "Mathematik" .nichtGenuegend]) none = false ∧
    AbschliessendePruefung.letzteStufeErfuellt (.jahreszeugnis false [pg "Deutsch" .gut, pg "Mathematik" .genuegend]) none = true ∧
    Wiederholungspruefung.vorKlausurMoeglich ⟨2027, 4, 30⟩ true (Wiederholungspruefung.zulassung .andere true false [Wiederholungspruefung.beispielFuenfer]) true 1 = ja ∧
    Wiederholungspruefung.vorKlausurMoeglich ⟨2027, 4, 30⟩ true (Wiederholungspruefung.zulassung .andere true false [Wiederholungspruefung.beispielFuenfer]) false 1 = nein ∧
    Wiederholungspruefung.vorKlausurMoeglich ⟨2027, 4, 30⟩ true .ja true 3 = nein ∧
    Wiederholungspruefung.vorKlausurMoeglich ⟨2027, 4, 30⟩ true (Wiederholungspruefung.zulassung .semestrierteOberstufe true false [Wiederholungspruefung.beispielFuenfer]) true 1 = nein ∧
    AbschliessendePruefung.letzteStufeErfuellt (.jahreszeugnis true [pg "Deutsch" .gut, { pg "Mathematik" .nichtGenuegend with vorWiederholungMindestensBefriedigend := true }]) none = true ∧
    AbschliessendePruefung.letzteStufeErfuellt (.semestriert 1) none = false ∧ AbschliessendePruefung.letzteStufeErfuellt (.semestriert 0) none = true ∧
    AbschliessendePruefung.letzteStufeErfuellt (.semestriert 0) (some ⟨false, true, true⟩) = false := by
  decide

/-- **Frage:** Ihr Sohn hat die Mathematik-Matura nicht bestanden. Wie oft darf er sie in Österreich wiederholen? **Antwort:** Dreimal. Er wiederholt nur das Fach, in dem er negativ war, die anderen Noten bleiben. Fehlt er unentschuldigt, verliert er eine Wiederholung. -/
theorem frage_matura_wie_oft :
    [0, 1, 2, 3].map (fun n => AbschliessendePruefung.nochmals ⟨2027, 6, 14⟩ { beispielVerlauf with wiederholt := n }) = [.ja, .ja, .ja, .nein] ∧
    AbschliessendePruefung.nochmals ⟨2027, 6, 14⟩ { beispielVerlauf with wiederholt := 2, gefehlt := 1 } = .nein ∧
    Pruefungsbeurteilung.nichtBestandeneGebiete [("Deutsch", ⟨some .gut, false⟩), ("Mathematik", ⟨some .nichtGenuegend, false⟩)] = ["Mathematik"] := by
  decide +kernel

/-- **Frage:** Ihre Tochter will die Matura im Herbst wiederholen, die Prüfung ist am Mittwoch, 22. September 2027. Bis wann muss sie sich in Österreich anmelden? **Antwort:** Bis Mittwoch, 25. August 2027, also vier Wochen davor. Ohne Antrag wird sie zu einer Wiederholung nicht zugelassen. Zum ersten Antritt im Haupttermin braucht sie keinen. -/
theorem frage_matura_antrag :
    AbschliessendePruefung.antragRechtzeitig ⟨2027, 9, 22⟩ ⟨2027, 8, 25⟩ = .ja ∧ AbschliessendePruefung.antragRechtzeitig ⟨2027, 9, 22⟩ ⟨2027, 8, 26⟩ = .nein ∧
    AbschliessendePruefung.zuzulassen .wiederholung false = .nein ∧ AbschliessendePruefung.zuzulassen .erstmalsHaupttermin false = .ja := by
  decide +kernel

/-- **Frage:** Ihr Sohn hat die schriftliche Matura in Englisch mit „Nicht genügend“ geschrieben. Kann er das in Österreich noch im selben Termin ausbessern? **Antwort:** Ja, mit einer mündlichen Kompensationsprüfung, die er beantragen muss. Bis wann, sagt das Schulunterrichtsgesetz nicht; die Frist kann kurz sein, er soll sofort in der Schule fragen. Danach ist höchstens „Befriedigend“ möglich. Geht auch die Kompensationsprüfung daneben, kann es beim „Nicht genügend“ bleiben. Bleibt er ihr unentschuldigt fern, verliert er sie. -/
theorem frage_klausur_negativ :
    AbschliessendePruefung.zuzulassen (.kompensation true true false) true = .ja ∧ AbschliessendePruefung.zuzulassen (.kompensation true true false) false = .nein ∧
    AbschliessendePruefung.zuzulassen (.kompensation true true true) true = .nein ∧
    Pruefungsbeurteilung.moeglicheNoten .nichtGenuegend true = [.befriedigend, .genuegend, .nichtGenuegend] := by
  decide

/-- **Frage:** Ihre Tochter ist am Tag der Mathematik-Matura krank. Verliert sie dadurch in Österreich einen Antritt? **Antwort:** Nein, wenn sie gerechtfertigt verhindert ist. Sie darf die Prüfung nachholen, sobald sie wieder gesund ist, noch im selben Prüfungstermin, wenn die Schule das einrichten kann. Geht das nicht mehr, kann sie beim ersten Antritt aus wichtigen Gründen einen späteren Termin beantragen. Bleibt sie ohne Rechtfertigung weg, verliert sie eine von drei Wiederholungen. -/
theorem frage_matura_krank :
    AbschliessendePruefung.nachholenImSelbenTermin .ja .ja .ja = .ja ∧ AbschliessendePruefung.nachholenImSelbenTermin .ja .ja .nein = .nein ∧
    AbschliessendePruefung.nachholenImSelbenTermin .nein .ja .ja = .nein ∧ AbschliessendePruefung.zuzulassen (.erstmalsSpaeter .ja) true = .ja ∧
    AbschliessendePruefung.nochmals ⟨2027, 6, 14⟩ { beispielVerlauf with grund := .ferngeblieben, gefehlt := 1, gleichBeimErstenMalGefehlt := true } = .ja ∧
    AbschliessendePruefung.nochmals ⟨2027, 6, 14⟩ { beispielVerlauf with wiederholt := 2, gefehlt := 1 } = .nein ∧ AbschliessendePruefung.nochmals ⟨2027, 6, 14⟩ { beispielVerlauf with wiederholt := 2 } = .ja := by
  decide +kernel

/-- **Frage:** Ihre Tochter hat bei der Matura mit sieben Prüfungsgebieten einen Dreier. Kann sie in Österreich trotzdem mit ausgezeichnetem Erfolg bestehen? **Antwort:** Ja, mit fünf Einsern und einem Zweier. Ohne Dreier genügen vier Einser und drei Zweier. Mit einem Vierer geht es nicht. -/
theorem frage_matura_ausgezeichnet :
    Pruefungsbeurteilung.gesamtergebnis (beispielGebiete [.sehrGut, .sehrGut, .sehrGut, .sehrGut, .sehrGut, .gut, .befriedigend]) = some .ausgezeichnet ∧
    Pruefungsbeurteilung.gesamtergebnis (beispielGebiete [.sehrGut, .sehrGut, .sehrGut, .sehrGut, .gut, .gut, .befriedigend]) = some .guterErfolg ∧
    Pruefungsbeurteilung.gesamtergebnis (beispielGebiete [.sehrGut, .sehrGut, .sehrGut, .sehrGut, .gut, .gut, .gut]) = some .ausgezeichnet ∧
    Pruefungsbeurteilung.gesamtergebnis (beispielGebiete [.sehrGut, .sehrGut, .sehrGut, .sehrGut, .sehrGut, .sehrGut, .genuegend]) = some .bestanden := by
  decide

/-- **Frage:** Muss Ihr Sohn für die Matura am Gymnasium in Österreich eine abschließende Arbeit schreiben? **Antwort:** Nein, er kann stattdessen eine weitere Klausur schreiben oder eine weitere mündliche Prüfung ablegen. An einer HTL oder HAK ist die Arbeit Pflicht. -/
theorem frage_abschliessende_arbeit :
    AbschliessendePruefung.abschliessendeArbeit .allgemeinbildendeHoehere = .nachWahl ∧
    AbschliessendePruefung.abschliessendeArbeit .berufsbildendeHoehere = .noetig := by
  decide

/-- **Frage:** Ihr Bruder hat in Österreich mündliche Matura. Dürfen Sie zuhören? **Antwort:** Ja, die mündliche Prüfung ist öffentlich, die Präsentation der abschließenden Arbeit auch. Bei der Beratung über die Noten dürfen Sie nicht dabei sein. Ob Sie bei einer mündlichen Kompensationsprüfung zuhören dürfen, ist nicht geklärt. -/
theorem frage_matura_zuhoeren :
    Pruefungsbeurteilung.oeffentlich .muendlich = .ja ∧ Pruefungsbeurteilung.oeffentlich .praesentationDerArbeit = .ja ∧
    Pruefungsbeurteilung.oeffentlich .beratungUeberNoten = .nein ∧ Pruefungsbeurteilung.oeffentlich .kompensation = .offen := by
  decide

/-- **Frage:** Sie haben die HTL-Matura und brauchen für Ihr Studium in Österreich Latein. Können Sie die Zusatzprüfung noch nach der Matura an einer Schule ablegen? **Antwort:** Ja, auf Antrag an einer passenden höheren Schule. Schon während der Matura geht es auch, wenn die Schule einen geeigneten Prüfer hat. Die Note ändert am Ergebnis der Matura nichts. -/
theorem frage_zusatzpruefung_latein :
    AbschliessendePruefung.zusatzpruefung true true false true = true ∧ AbschliessendePruefung.zusatzpruefung true true false false = false ∧
    AbschliessendePruefung.zusatzpruefung false true true true = true ∧ AbschliessendePruefung.zusatzpruefung false true false true = false ∧
    Pruefungsbeurteilung.gesamtergebnis [⟨some .gut, false⟩, ⟨some .nichtGenuegend, true⟩] = Pruefungsbeurteilung.gesamtergebnis [⟨some .gut, false⟩] := by
  decide

/-- **Frage:** Ihre Tochter ist am 15. März 2009 geboren und lernt für die Matura am Gymnasium ohne Schule. Darf sie in Wien schon 2026 zur Hauptprüfung antreten? **Antwort:** Nicht sicher. Vor 15. April 2026 geht es nicht, sie wäre jünger als jeder Schüler ohne Überspringen. Danach ist es nicht geklärt. Sicher alt genug ist sie ab 1. Mai 2027, wenn auch ihre Altersgruppe maturiert. -/
theorem frage_matura_ohne_schule :
    Externistenpruefung.altGenug .wien ⟨2009, 3, 15⟩ 12 .matura ⟨2026, 4, 14⟩ = .nein ∧ Externistenpruefung.altGenug .wien ⟨2009, 3, 15⟩ 12 .matura ⟨2026, 4, 15⟩ = .offen ∧
    Externistenpruefung.altGenug .wien ⟨2009, 3, 15⟩ 12 .matura ⟨2027, 4, 30⟩ = .offen ∧ Externistenpruefung.altGenug .wien ⟨2009, 3, 15⟩ 12 .matura ⟨2027, 5, 1⟩ = .ja := by
  decide +kernel

/-- **Frage:** Ihr Sohn hat häuslichen Unterricht in Wien und die Jahresprüfung im Juni 2027 nicht bestanden. Kann er sie in Österreich wiederholen? **Antwort:** Ja, einmal, wenn die Bildungsdirektion den Schulbesuch angeordnet hat, sicher bis Freitag, 17. September 2027. Bis dahin darf er in der nächsthöheren Klasse mitlernen, nach einem Widerspruch gegen das zweite Ergebnis bis zur Entscheidung darüber. In die Schule muss er trotzdem: Der Nachweis hätte vor dem Ende des Unterrichtsjahres da sein müssen, auch eine bestandene Wiederholung hebt die Anordnung nicht auf. Halten Sie schon das erste Ergebnis für falsch, erheben Sie binnen fünf Tagen Widerspruch bei der Prüfungskommission. Danach wird es nicht mehr überprüft. -/
theorem frage_haeuslicher_unterricht_nicht_bestanden :
    Externistenpruefung.haeuslichWiederholen .wien 2027 true false ⟨2027, 9, 17⟩ = .ja ∧ Externistenpruefung.haeuslichWiederholen .wien 2027 true false ⟨2027, 9, 21⟩ = .nein ∧
    Externistenpruefung.haeuslichWiederholen .wien 2027 true true ⟨2027, 9, 17⟩ = .nein ∧ Externistenpruefung.haeuslichWiederholen .wien 2027 false false ⟨2027, 9, 17⟩ = .nein ∧
    Externistenpruefung.inNaechsterKlasse .wien 2027 .ausstehend ⟨2027, 9, 13⟩ = .ja ∧ Externistenpruefung.inNaechsterKlasse .wien 2027 (.nichtBestanden true) ⟨2027, 10, 4⟩ = .ja ∧
    Externistenpruefung.inNaechsterKlasse .wien 2027 (.nichtBestanden false) ⟨2027, 10, 4⟩ = .nein ∧
    SchPflG.Schulpflicht.haeuslichLage { anzeigeTage := some 3, nachweisFehlt := true } = .zuUntersagen ∧
    (Widerspruch.fristende ⟨2027, 6, 10⟩).rechtzeitig (Datum.toTag ⟨2027, 6, 15⟩) = .ja ∧ (Widerspruch.fristende ⟨2027, 6, 10⟩).rechtzeitig (Datum.toTag ⟨2027, 6, 16⟩) = .nein := by
  decide +kernel

/-- **Frage:** Ihre Tochter hat bei der schriftlichen Matura geschummelt, die Klausur wird nicht beurteilt. Darf sie es in Österreich noch einmal versuchen? **Antwort:** Ja, das zählt wie ein „Nicht genügend“: Die Matura ist vorerst nicht bestanden, und sie hat drei Wiederholungen. Hat sie nicht geschummelt, kann sie sich wehren: mit einem Widerspruch gegen das Ergebnis „nicht bestanden“, binnen fünf Tagen. Gegen die fehlende Note allein gibt es keinen. -/
theorem frage_matura_geschummelt :
    AbschliessendePruefung.nochmals ⟨2027, 6, 14⟩ { beispielVerlauf with grund := .vorgetaeuschteLeistung } = .ja ∧
    AbschliessendePruefung.nochmals ⟨2027, 6, 14⟩ { beispielVerlauf with grund := .vorgetaeuschteLeistung, wiederholt := 2 } = .ja ∧
    AbschliessendePruefung.nochmals ⟨2027, 6, 14⟩ { beispielVerlauf with grund := .vorgetaeuschteLeistung, wiederholt := 3 } = .nein ∧
    Pruefungsbeurteilung.gesamtergebnis (⟨none, false⟩ :: beispielGebiete [.gut, .gut]) = some .nichtBestanden ∧
    (Widerspruch.fristende ⟨2027, 6, 14⟩).rechtzeitig (Datum.toTag ⟨2027, 6, 21⟩) = .ja ∧ (Widerspruch.fristende ⟨2027, 6, 14⟩).rechtzeitig (Datum.toTag ⟨2027, 6, 22⟩) = .nein := by
  decide +kernel

/-- **Frage:** Ihr Sohn hat in Wien die 6. Klasse Gymnasium im Sommer 2026 nicht geschafft und will sie nun mit einer Externistenprüfung abschließen. Darf er das in Österreich sofort? **Antwort:** Nein, für dieselbe Schulart erst zwölf Monate danach. Vor 4. Juli 2027 geht es sicher nicht, ab 7. September 2027 sicher. In den Ferien dazwischen ist es nicht geklärt. -/
theorem frage_externist_nach_nicht_geschaffter_klasse :
    Externistenpruefung.wartezeitVorbei true .wien 2026 ⟨2026, 10, 1⟩ = .nein ∧ Externistenpruefung.wartezeitVorbei true .wien 2026 ⟨2027, 7, 3⟩ = .nein ∧
    Externistenpruefung.wartezeitVorbei true .wien 2026 ⟨2027, 7, 4⟩ = .offen ∧ Externistenpruefung.wartezeitVorbei true .wien 2026 ⟨2027, 9, 6⟩ = .offen ∧
    Externistenpruefung.wartezeitVorbei true .wien 2026 ⟨2027, 9, 7⟩ = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.SchulMatura
