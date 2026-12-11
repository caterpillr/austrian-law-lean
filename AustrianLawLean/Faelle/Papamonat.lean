import AustrianLawLean.FamZeitbG.Anspruch
import AustrianLawLean.FamZeitbG.Hoehe
import AustrianLawLean.MeldeG.Meldepflicht

/-!
# Fall: Kaiserschnitt im Dezember, Familienzeit über den Jahreswechsel (fiktiver Fall)

## Sachverhalt

Lukas und Mira leben in Graz in einer gemeinsamen Wohnung, beide sind dort mit Hauptwohnsitz gemeldet. Ihre
Tochter kommt am 10. Dezember 2026 per Kaiserschnitt zur Welt (Tag 0). Mira und das gesunde Kind bleiben bis
zum 13. Dezember im Krankenhaus (Tage 0 bis 3); Lukas ist jeden dieser vier Tage drei Stunden bei ihnen. Am
14. Dezember (Tag 4) kommen Mutter und Kind nach Hause, die Tochter wird am 25. Dezember (Tag 15) mit
Hauptwohnsitz angemeldet.

Lukas ist seit Jahren unselbständig erwerbstätig; im Sommer 2026 wechselte er den Dienstgeber und hatte zwischen
den beiden Dienstverhältnissen zehn Tage ohne Arbeit, Arbeitslosengeld bezog er nicht. Mit seinem Dienstgeber hat er vereinbart, vom 10. Dezember 2026
bis zum 9. Jänner 2027 (Tage 0 bis 30, 31 Tage) nicht zu arbeiten; danach arbeitet er wieder. Familienbeihilfe
wird bezogen. Den Antrag auf den Familienzeitbonus für 31 Tage ab dem Tag der Geburt schickt er ab, er langt am
19. Jänner 2027 (Tag 40) beim Krankenversicherungsträger ein.

Bekommt Lukas den Familienzeitbonus, für wie viele Tage und in welcher Höhe? Was ändert sich, wenn der Antrag
erst am Tag 122 einlangt, oder wenn er den Bonus erst ab dem 62. Tag nach der Geburt nehmen will?

## Was der Fall zeigt

* **Der Krankenhausaufenthalt entscheidet über vier Tage.** Ist der Aufenthalt von Mira nach dem Kaiserschnitt
  medizinisch indiziert (eine Wertung, die der Fall nicht trifft, sondern in beiden Richtungen durchrechnet),
  wird nach § 2 Abs 3b FamZeitbG der gemeinsame Haushalt angenommen, weil Lukas im Schnitt mehr als zwei Stunden
  täglich im Beisein des Kindes da ist: 31 Tage, 1 700,97 Euro (`lukas_indiziert`; dass Abs 3b auch gilt, wenn das
  gesunde Kind mit der Mutter aufgenommen ist, ist eine **Lesart** des Wortlauts, siehe `## Spannungen` in
  `FamZeitbG/Anspruch.lean`). Ist er nicht indiziert,
  fehlt nach RS0132377 (Lesart: Abs 3b kann dann nicht greifen) an den vier Tagen der Haushalt. Dann gebühren
  die übrigen 27 Tage anteilig, 1 481,49 Euro, wenn der Aufenthalt bei der Antragstellung nicht geplant war,
  sondern sich nachträglich ergab (RS0133955 mit Beisatz T3). In OGH 10 ObS 60/25h war nur ein Tag ungeplant: Die
  Familienzeit begann am geplanten Entlassungstag, und Mutter und Kind kamen einen Tag später heim (27 von 28 Tagen);
  bei Lukas dagegen dauert der ganze Aufenthalt vom Tag der Geburt an vier Tage; stand er schon bei der Planung fest, gebührt nichts (Anwendung
  von OGH 10 ObS 118/25p und 10 ObS 44/26g). Den Antrag stellt Lukas erst nach dem Krankenhausaufenthalt (er langt am
  Tag 40 ein), und 10 ObS 60/25h stellt auf den „Zeitpunkt der Antragstellung“ ab; ob der Aufenthalt in diesem
  Sinn ungeplant war, ist eine zweite Wertung, die der Fall in allen drei Ausgängen durchrechnet (`lukas_nicht_indiziert`). Bleibt die Wertung zur Indikation offen,
  ist das Ergebnis offen (`lukas_offen`).
* **Die späte Anmeldung schadet nicht.** Die Tochter ist elf Tage nach der Unterkunftnahme angemeldet: nach § 3
  Abs 1 MeldeG verspätet, nach § 2 Abs 3 Satz 2 FamZeitbG mit RS0132533 (13 Tage) unschädlich
  (`lukas_meldung`). Der Fall gibt den Haushalt ab Tag 4 deshalb als Eingabe an; `pruefen` prüft die Meldung
  nicht selbst.
* **Der Jahreswechsel kostet nichts.** 22 Tage liegen im Jahr 2026, 9 im Jahr 2027; der Tagesbetrag ist in beiden
  Jahren 54,87 Euro, weil die Anpassung für 2026 bis 2028 ausgesetzt ist (`lukas_betrag`).
* **Verspätet oder zu spät begonnen.** Langt der Antrag erst am Tag 122 ein, ist er verspätet (letzter Tag ist
  Tag 121, § 902 Abs 1 ABGB), und der Anspruch geht verloren; 31 Tage ab Tag 62 reichen über den 91-Tage-Zeitraum
  hinaus, nach beiden Zählungen des Zeitraums (`lukas_varianten`). Das Modell gibt dann auch für die Tage innerhalb
  des Zeitraums nichts (`ausserhalbRahmen`), weil der Bonus nach § 3 Abs 2 „ausschließlich“ für einen Zeitraum
  innerhalb der 91 Tage gebührt; so auch OGH 10 ObS 118/25p, wo der Vater schon bei der Antragstellung einen
  Zeitraum über die 91 Tage hinaus gewählt hatte (kein anteiliger Bonus für die Tage innerhalb).

## Verwendete Normen

§§ 2, 3, 12 FamZeitbG (`FamZeitbG/Anspruch.lean`, `FamZeitbG/Hoehe.lean`), § 3 Abs 1 MeldeG
(`MeldeG/Meldepflicht.lean`), § 902 Abs 1 ABGB; OGH RS0132377, RS0133955, RS0132533, RS0132835, 10 ObS 60/25h,
10 ObS 118/25p, 10 ObS 44/26g.

## Nicht modelliert

Ob ein Krankenhausaufenthalt nach einem Kaiserschnitt medizinisch indiziert ist (Wertung, in beiden Richtungen
gerechnet); die Hauptwohnsitzmeldung der Eltern (als erfüllt angenommen); Mittelpunkt der Lebensinteressen und
Aufenthalt (als erfüllt angenommen); die Freistellung nach dem VKG oder eine Vereinbarung mit dem Dienstgeber im
Einzelnen; das Kinderbetreuungsgeld, das Mira daneben bezieht (für eine andere Person kein Ausschluss nach § 2
Abs 2 Satz 2 FamZeitbG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Papamonat

open AustrianLawLean.Grundlagen.Wertung
open FamZeitbG.Anspruch

/-- Die vier Tage im Krankenhaus mit der Wertung `w` zur medizinischen Indikation: 4 mal 180 Minuten. -/
def krankenhaus (w : Wertung) : Tageslage := .mutterUndKindImKrankenhaus ⟨4, w, 720, 0⟩

/-- Lukas' Antrag; `w` ist die Wertung zur Indikation, `einlangen` der Tag des Einlangens, `beginn` der erste Tag,
    `u` die Wertung, ob der Aufenthalt ungeplant war (nur von Belang, wenn er nicht indiziert ist). -/
def lukas (w : Wertung) (einlangen beginn : Nat := 40) (u : Wertung := .offen) : Fall where
  geburtNachOktober2023 := true
  beginn := beginn
  dauer := 31
  einlangen := einlangen
  familienbeihilfe := true
  mittelpunkt := .ja
  aufenthalt := true
  vorbeschaeftigung := ⟨10, false, .keine⟩
  familienzeit := ⟨beginn, beginn + 30, false, .offen, .rueckkehr⟩
  tage := List.replicate 4 (krankenhaus w) ++ List.replicate 27 .gemeinsamerHaushalt
  schonBezogen := false
  kinderbetreuungsgeld := false
  ungeplant := u

/-- Ist Miras Aufenthalt medizinisch indiziert (Annahme), gebührt der Bonus für alle 31 Tage (Lesart: Abs 3b gilt
    auch mit dem Kind im Krankenhaus). -/
theorem lukas_indiziert : pruefen (lukas .ja 40 0) = .anspruch 31 := by decide

/-- Ist er nicht indiziert (Annahme): 27 Tage, wenn der Aufenthalt ungeplant war (RS0133955 mit Beisatz T3),
    keiner, wenn er geplant war, und offen zwischen beiden, wenn diese Wertung offen bleibt. -/
theorem lukas_nicht_indiziert :
    pruefen (lukas .nein 40 0 .ja) = .anteilig 27 ∧
    pruefen (lukas .nein 40 0 .nein) = .keinAnspruch .haushaltGeplantLueckenhaft ∧
    pruefen (lukas .nein 40 0) = .anteiligOderKeiner 27 := by decide

/-- Ohne Wertung bleibt das Ergebnis offen. -/
theorem lukas_offen : pruefen (lukas .offen 40 0) = .offen := by decide

/-- Die Anmeldung der Tochter am Tag 15 nach der Geburt, elf Tage nach der Unterkunftnahme am Tag 4: nach dem
    MeldeG verspätet, für den Familienzeitbonus unschädlich. -/
theorem lukas_meldung :
    MeldeG.Meldepflicht.anmeldung 4 15 = .verspaetet ∧ meldungUnschaedlich 4 15 = true := by decide

/-- Der Betrag: 22 Tage 2026 und 9 Tage 2027 ergeben 1 700,97 Euro; anteilig nach RS0133955 27 Tage (erste vier
    Tage ohne Anspruch, also 18 Tage 2026 und 9 Tage 2027) ergeben 1 481,49 Euro. -/
theorem lukas_betrag :
    FamZeitbG.Hoehe.gesamtCent true (List.replicate 22 2026 ++ List.replicate 9 2027) = some 170097 ∧
    FamZeitbG.Hoehe.gesamtCent true (List.replicate 18 2026 ++ List.replicate 9 2027) = some 148149 := by
  decide

/-- Varianten: Antrag erst am Tag 122 eingelangt (am Tag 121 wäre er noch rechtzeitig), oder Beginn am Tag 62
    mit 31 Tagen (nach beiden Zählungen des Zeitraums zu spät). -/
theorem lukas_varianten :
    pruefen (lukas .ja 122 0) = .keinAnspruch .antragVerspaetet ∧ pruefen (lukas .ja 121 0) = .anspruch 31 ∧
    pruefen (lukas .ja 40 62) = .keinAnspruch .ausserhalbRahmen ∧ imRahmenOhneGeburtstag 62 31 = false := by decide

end AustrianLawLean.Faelle.Papamonat
