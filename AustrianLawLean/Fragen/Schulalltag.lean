import AustrianLawLean.SchUG.Aufnahme
import AustrianLawLean.SchUG.AusserordentlicheAufnahme
import AustrianLawLean.SchUG.Gegenstaende
import AustrianLawLean.SchUG.Schulveranstaltungen
import AustrianLawLean.SchUG.Unterricht
import AustrianLawLean.SchUG.Widerspruch

/-!
# Fragen: Schulalltag

Beispielfragen zum Schulunterrichtsgesetz: Skiwoche, Hausübungen, Nachmittagsbetreuung, Deutschförderung, Aufnahme in eine Schule.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Schulalltag

open AustrianLawLean.SchUG
open Grundlagen.Wertung.Wertung

/-- **Frage:** Die Klasse Ihrer Tochter fährt eine Woche auf Skikurs mit Übernachtung. Muss sie in Österreich mitfahren? **Antwort:** Nein. Bei Schulveranstaltungen mit Übernachtung außerhalb des Wohnortes gibt es keine Pflicht zur Teilnahme. Ihre Tochter geht in dieser Zeit nach Möglichkeit in eine andere Klasse. Für die Noten zählt es nicht, dass sie nicht mitgefahren ist. -/
theorem frage_skiwoche :
    Schulveranstaltungen.teilnahmePflicht nein false true = nein ∧ Schulveranstaltungen.andereKlasse false false true = true ∧ Schulveranstaltungen.nichtteilnahmeDarfZaehlen false true = nein := by
  decide

/-- **Frage:** Ihr Sohn hat keine Lust auf den Wandertag. Darf er zu Hause bleiben? **Antwort:** Nein. In Österreich müssen Schülerinnen und Schüler an Schulveranstaltungen ohne Übernachtung teilnehmen, auch außerhalb der Schule. Anders ist es nur, wenn er fernbleiben darf, etwa weil er krank ist, oder wenn ihn der Schulleiter ausgeschlossen hat. -/
theorem frage_wandertag :
    Schulveranstaltungen.teilnahmePflicht nein false false = ja ∧ Schulveranstaltungen.teilnahmePflicht ja false false = nein ∧ Schulveranstaltungen.teilnahmePflicht nein true false = nein := by
  decide

/-- **Frage:** Darf eine Lehrerin in Österreich eine Hausübung über die Weihnachtsferien geben? **Antwort:** Nein, wenn Ihr Kind sie nur in den Ferien machen könnte. Dasselbe gilt für Samstage, Sonntage, Feiertage und die anderen Ferien. Erlaubt ist sie, wenn an den Schultagen davor oder danach genug Zeit bleibt. Für Berufsschulen mit Lehrgängen gilt das Verbot nicht. -/
theorem frage_hausuebung_ferien :
    Unterricht.hausuebungErlaubt false ja ja nein = nein ∧ Unterricht.hausuebungErlaubt false ja ja ja = ja ∧ Unterricht.hausuebungErlaubt true ja ja nein = ja := by
  decide

/-- **Frage:** Sie wollen Ihr Kind im März von der Nachmittagsbetreuung abmelden, weil es ihm dort nicht gefällt. Geht das? **Antwort:** Nein, darauf haben Sie im März in der Regel kein Recht. In Österreich können Sie das Kind während des Unterrichtsjahres nur zum Ende des ersten Semesters abmelden, und zwar spätestens drei Wochen davor. Das Semester endet mit dem Beginn der Semesterferien. Später brauchen Sie besonders berücksichtigungswürdige Gründe, die Sie der Schule erklären. -/
theorem frage_nachmittagsbetreuung_abmelden :
    Gegenstaende.betreuungAbmelden true ⟨2027, 2, 7⟩ ⟨2027, 3, 1⟩ nein = nein ∧ Gegenstaende.betreuungAbmelden false ⟨2027, 2, 7⟩ ⟨2027, 3, 1⟩ ja = ja ∧
    Gegenstaende.letzterTagErstesSemester .tirol 2027 = ⟨2027, 2, 7⟩ ∧ Gegenstaende.betreuungAbmelden true ⟨2027, 2, 7⟩ ⟨2027, 1, 15⟩ nein = ja := by
  decide +kernel

/-- **Frage:** Ihr Kind kann beim Schuleintritt in Österreich noch wenig Deutsch. Kann es jahrelang außerordentlicher Schüler bleiben? **Antwort:** Nein, höchstens zwölf Monate. Hat es ohne eigenes Verschulden noch zu wenig Deutsch gelernt, sind höchstens weitere zwölf möglich. Beginnt der Besuch erst im zweiten Semester, zählen die Monate ab dem folgenden 1. September. Danach ist Ihr Kind ordentlicher Schüler, auch wenn es noch nicht gut Deutsch kann. -/
theorem frage_ausserordentlich_wie_lange :
    AusserordentlicheAufnahme.monateHoechstens .sprache false = 12 ∧ AusserordentlicheAufnahme.monateHoechstens .sprache true = 24 ∧
    AusserordentlicheAufnahme.beginn ⟨2027, 3, 1⟩ true = ⟨2027, 9, 1⟩ ∧ Aufnahme.spracheGenuegt { Aufnahme.muster with unterrichtssprache := nein, nachAusserordentlichemBesuch := true } = ja := by
  decide

/-- **Frage:** Ihr Kind besucht zu Beginn des zweiten Semesters 2026/27 eine Deutschförderklasse in einer Volksschule in Österreich. Muss es in die Sommerschule? **Antwort:** Ja. Wer am ersten Tag des zweiten Semesters eine Deutschförderklasse oder einen Deutschförderkurs besucht, muss teilnehmen. Dasselbe gilt für Kinder, die erst im Sommersemester wegen zu geringer Deutschkenntnisse aufgenommen werden. -/
theorem frage_sommerschule_pflicht :
    AusserordentlicheAufnahme.sommerschulePflicht ⟨2027, 2, 15⟩ false .foerderklasse .genuegend = some true ∧ AusserordentlicheAufnahme.sommerschulePflicht ⟨2027, 2, 15⟩ false .foerderkurs .genuegend = some true ∧
    AusserordentlicheAufnahme.sommerschulePflicht ⟨2027, 5, 3⟩ false .genuegend .foerderkurs = some true ∧ AusserordentlicheAufnahme.sommerschulePflicht ⟨2027, 2, 15⟩ false .genuegend .genuegend = some false := by
  decide

/-- **Frage:** Sie sind mit Ihrer 13-jährigen Tochter aus dem Ausland nach Österreich gezogen. Sie hat kein österreichisches Zeugnis. Kann sie trotzdem in eine passende Schulstufe kommen? **Antwort:** Ja, wenn sie eine Einstufungsprüfung besteht und genug Deutsch kann; sonst kommt eine Aufnahme als außerordentliche Schülerin in Frage. Zur Prüfung zulassen muss die Schule sie, wenn sie für die Schulstufe nicht zu jung ist und im Schuljahr davor nicht schon die Stufe darunter besucht hat. Ob dafür auch ein Schuljahr im Ausland zählt, sagt das Gesetz nicht. Besteht sie nicht, darf sie die Prüfung einmal wiederholen, und zwar in den Gebieten mit „Nicht genügend“. -/
theorem frage_einstufungspruefung :
    Aufnahme.zurEinstufungspruefung .sekundarschule false false nein = ja ∧ Aufnahme.zurEinstufungspruefung .sekundarschule false true nein = nein ∧ Aufnahme.zurEinstufungspruefung .sekundarschule false false ja = nein ∧
    Aufnahme.zurEinstufungspruefung .sekundarschule false false offen = offen ∧ Aufnahme.ordentlichAufzunehmen { Aufnahme.muster with unterrichtssprache := nein } = nein ∧
    AusserordentlicheAufnahme.grund .foerderklasse false = some .sprache ∧ Aufnahme.einstufungWiederholen 1 = ja ∧ Aufnahme.zuWiederholen [("Deutsch", 4), ("Mathematik", 5)] = ["Mathematik"] := by
  decide

/-- **Frage:** Ihr Sohn hat die Aufnahmsprüfung für das Schuljahr 2026/27 an einem Gymnasium bestanden, dort aber keinen Platz bekommen. Gilt die Prüfung in Österreich auch an einem anderen Gymnasium? **Antwort:** Ja. Sie gilt an allen Schulen derselben Schulart, und zwar auch noch für die zwei folgenden Schuljahre. Die übrigen Voraussetzungen muss er weiter erfüllen. Verlangen Sie ein Zeugnis über die Prüfung, darauf hat er wegen des Platzmangels ein Recht. -/
theorem frage_aufnahmspruefung_andere_schule :
    [2026, 2027, 2028, 2029].map (Aufnahme.pruefungBerechtigt .ahs .ahs 2026 · false) = [true, true, true, false] ∧ Aufnahme.zeugnisAufVerlangen true true = ja := by
  decide

/-- **Frage:** Ihre Tochter besucht eine Handelsakademie in Österreich und hat trotz vieler Bewerbungen keinen Platz für das Pflichtpraktikum gefunden. Muss sie es nachholen? **Antwort:** Nein, wenn sie der Schule glaubhaft macht, dass es keinen Praktikumsplatz gab. Heben Sie deshalb Bewerbungen und Absagen auf. In der Höheren Lehranstalt für Pflege und Sozialbetreuung gilt diese Ausnahme nicht. -/
theorem frage_pflichtpraktikum :
    Gegenstaende.praktikum false true false false false = .entfaellt ∧ Gegenstaende.praktikum false true false true false = .nachholen := by
  decide

/-- **Frage:** Ihr Sohn hat sich das Knie operieren lassen und kann nicht turnen. Muss ihn die Schule in Österreich vom Turnen befreien? **Antwort:** Ja, solange er aus gesundheitlichen Gründen nicht teilnehmen kann. Im Zweifel darf die Schule ein ärztliches Zeugnis verlangen. In der Berufsschule gilt dafür nicht diese Regel, sondern das Schulpflichtgesetz. -/
theorem frage_turnbefreiung :
    Gegenstaende.befreiung (.gesundheit ja) false false = ja ∧ Gegenstaende.attestVerlangen offen = true ∧ Gegenstaende.befreiung (.gesundheit ja) true true = offen := by
  decide

/-- **Frage:** Ihre Tochter ist mit der dritten Klasse Volksschule überfordert. Die Lehrerin will sie noch während des Schuljahres in die zweite Klasse zurückstufen, Sie sind dagegen. Darf die Schule das in Österreich? **Antwort:** Ja, das kann die Schulkonferenz auch gegen Ihren Willen entscheiden. Die niedrigere Klasse muss aber besser zu Ihrer Tochter passen, und sie darf dort nicht unterfordert sein. Dagegen können Sie binnen fünf Tagen schriftlich bei der Schule Widerspruch erheben, nicht per E-Mail. Bekommen Sie die Entscheidung am Mittwoch, 13. Jänner 2027, geht das bis Montag, 18. Jänner. -/
theorem frage_zurueckstufen :
    Unterricht.stufenwechsel 3 2 false true ja nein = ja ∧ Unterricht.stufenwechsel 3 2 false true ja ja = nein ∧ Unterricht.stufenwechsel 4 3 false true ja nein = nein ∧
    Widerspruch.zulaessigkeit .stufenwechsel ⟨⟨2027, 1, 13⟩, ⟨2027, 1, 18⟩, true, false, true⟩ = .zulaessig ∧ Widerspruch.zulaessigkeit .stufenwechsel ⟨⟨2027, 1, 13⟩, ⟨2027, 1, 19⟩, true, false, true⟩ = .verfristet ∧
    Widerspruch.zulaessigkeit .stufenwechsel ⟨⟨2027, 1, 13⟩, ⟨2027, 1, 18⟩, true, true, true⟩ = .formfehler := by
  decide +kernel

end AustrianLawLean.Fragen.Schulalltag
