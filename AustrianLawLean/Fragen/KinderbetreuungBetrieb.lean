import AustrianLawLean.SbgKBBG.Gruppen
import AustrianLawLean.SbgKBBG.Personal
import AustrianLawLean.SbgKBBG.Betrieb
import AustrianLawLean.StmkKBBG.Gruppen
import AustrianLawLean.StmkKBBG.Personal
import AustrianLawLean.StmkKBBG.Betrieb
import AustrianLawLean.BgldKBBG.Gruppen
import AustrianLawLean.BgldKBBG.Personal
import AustrianLawLean.BgldKBBG.Betrieb

/-!
# Fragen: Kinderbetreuung in Salzburg, der Steiermark und dem Burgenland (Gruppen, Personal, Betrieb)

Beispielfragen an die Module zu den drei Kinderbildungs- und -betreuungsgesetzen. Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KinderbetreuungBetrieb

open AustrianLawLean.Grundlagen

open AustrianLawLean.SbgKBBG.Gruppen in
/-- **Frage:** In einer alterserweiterten Gruppe in Salzburg sind acht Kinder unter drei Jahren. Darf noch ein neuntes unter
    drei dazukommen?
    **Antwort:** Nein. Kinder unter drei Jahren zählen doppelt, acht füllen die 16 Plätze (außerhalb der Sommerausnahme 2026). -/
theorem frage_salzburg_unter_drei :
    einhaltung ⟨2026, 12, 27⟩ .alterserweitert ⟨0, 8, 0⟩ = some .ja ∧
    einhaltung ⟨2026, 12, 27⟩ .alterserweitert ⟨0, 9, 0⟩ = some .nein := by
  decide

open AustrianLawLean.SbgKBBG.Gruppen in
/-- **Frage:** In einer alterserweiterten Gruppe in Salzburg waren im Juli 2026 zehn Kinder ab drei Jahren und fünf unter
    drei. War das zulässig?
    **Antwort:** Offen. Von Juni bis August 2026 durfte die Höchstzahl um bis zu zwei Kinder überschritten werden; ob damit
    zwei Kinder (die bis zu vier Plätze zählen) oder zwei Plätze gemeint sind, sagt der Text nicht. -/
theorem frage_salzburg_sommer :
    einhaltung ⟨2026, 7, 1⟩ .alterserweitert ⟨10, 5, 0⟩ = some .offen := by
  decide

open AustrianLawLean.SbgKBBG.Betrieb in
/-- **Frage:** Ihr Kind soll in Salzburg vorübergehend vom Besuch ausgeschlossen werden (Suspendierung). Darf das beim ersten Mal
    sechs Wochen dauern?
    **Antwort:** Nein. Eine erstmalige Suspendierung dauert höchstens vier Wochen. -/
theorem frage_salzburg_suspendierung :
    suspendierungDauer ⟨2026, 12, 27⟩ true false 42 = some false ∧
    suspendierungDauer ⟨2026, 12, 27⟩ true false 28 = some true := by
  decide

open AustrianLawLean.StmkKBBG.Gruppen in
/-- **Frage:** Ein Kindergarten in der Steiermark hat 23 Kinder in einer Gruppe, ohne zusätzliche Betreuungsperson und ohne
    Ausnahmebewilligung. Ist das im Winter 2026 erlaubt?
    **Antwort:** Nein. Ohne zusätzliche Betreuungsperson sind es höchstens 22 Kinder. Ab den Betriebsjahren 2028/29 und
    2031/32 sinkt die Zahl auf 21 und 20. -/
theorem frage_steiermark_gruppe :
    kindergartenZulaessig ⟨2026, 12, 27⟩ 23 false false none false = some false ∧
    kindergartenZulaessig ⟨2026, 12, 27⟩ 23 true false none false = some true ∧
    kindergartenHoechst ⟨2028, 9, 11⟩ = some 21 ∧ kindergartenHoechst ⟨2031, 9, 8⟩ = some 20 := by
  decide +kernel

open AustrianLawLean.StmkKBBG.Personal in
/-- **Frage:** In einer Kindergartengruppe in der Steiermark sind sieben Kinder anwesend. Genügt dann eine pädagogische
    Fachkraft allein?
    **Antwort:** Ja, bei höchstens sieben (unter drei Jahren doppelt gezählt) und nicht in einer Krippe. -/
theorem frage_steiermark_allein :
    einePersonGenuegt ⟨2026, 12, 27⟩ false 7 0 = some true ∧ einePersonGenuegt ⟨2026, 12, 27⟩ true 7 0 = some false := by
  decide

open AustrianLawLean.StmkKBBG.Betrieb in
/-- **Frage:** Ihr Kind ist in der Steiermark besuchspflichtig, und es gibt einen kostenlosen Halbtagsplatz. Können Sie
    bestraft werden, wenn Sie es ohne Rechtfertigungsgrund nicht hinschicken?
    **Antwort:** Ja. Die Geldstrafe reicht von 110 bis 440 Euro. -/
theorem frage_steiermark_strafe :
    elternStrafbar ⟨2026, 12, 27⟩ true true = some true ∧ strafrahmen ⟨2026, 12, 27⟩ .eltern = some (11000, 44000) := by
  decide

open AustrianLawLean.BgldKBBG.Gruppen in
/-- **Frage:** In einer Kindergartengruppe im Burgenland sind 16 Kinder ab drei Jahren und sechs Kinder unter drei. Passt ein
    weiteres Kind ab drei dazu, ohne Ausnahme?
    **Antwort:** Nein. Die Kinder unter drei zählen eineinhalbfach, die Gruppe ist damit bei 25. Eine Überschreitung ist nur
    unter den Voraussetzungen des § 13 Abs 7 zulässig. -/
theorem frage_burgenland_gruppe :
    einhaltung ⟨2026, 12, 27⟩ .kindergarten false ⟨6, 0, 16, 0⟩ = some true ∧
    einhaltung ⟨2026, 12, 27⟩ .kindergarten false ⟨6, 0, 17, 0⟩ = some false := by
  decide

open AustrianLawLean.BgldKBBG.Betrieb in
/-- **Frage:** Ihnen wird im Burgenland am 6. Jänner 2027 eine ordentliche Kündigung der Betreuungsvereinbarung zugestellt, und
    es ist nichts anderes vereinbart. Wirkt sie schon Ende Februar?
    **Antwort:** Nein. Zwischen Zugang und Monatsende müssen acht Wochen liegen, daher wirkt sie zum 31. März 2027. -/
theorem frage_burgenland_kuendigung :
    kuendigungZum false ⟨2027, 1, 6⟩ = some ⟨2027, 3, 31⟩ := by
  decide +kernel

open AustrianLawLean.BgldKBBG.Betrieb in
/-- **Frage:** Hat ein Kindergarten im Burgenland am 11. November 2027 (einem Donnerstag) geöffnet?
    **Antwort:** Nein. Der 11. November ist im Gesetz als Schließtag genannt. -/
theorem frage_burgenland_martini :
    schliesstag ⟨2027, 11, 11⟩ = some true ∧ Datum.wochentag ⟨2027, 11, 11⟩ = 3 := by
  decide +kernel

end AustrianLawLean.Fragen.KinderbetreuungBetrieb
