import AustrianLawLean.BVG.Individualantrag
import AustrianLawLean.BVG.SchuleNeutralitaet
import AustrianLawLean.GlBG.Tatbestaende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.SchUG.Kopftuchverbot

/-!
# Fall 7.20: Schule, Kopftuch und Rechtsweg (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt, und es gibt keine Aktenzahl und keine Entscheidung dazu. Er zeigt nur, wie `SchUG.Kopftuchverbot` (§ 43a, § 80b, § 82 Abs 29 SchUG),
`BVG.Individualantrag` (Art 140 Abs 1 Z 1 lit c B-VG) und `BVG.SchuleNeutralitaet` (Rechtssatz G4/2020) an einem Sachverhalt zusammenspielen. Alle Wertungen unten sind **Annahmen des Falls**, keine Aussagen über die Rechtslage.
**Das Modell sagt nie, ob § 43a SchUG verfassungsmäßig ist**, und hält keine Meinung zum Kopftuch oder zu einer Religion.

## Sachverhalt

Person A ist die Mutter von Kind B, geboren am 15. November 2014. B besucht eine öffentliche Mittelschule in Wien (Annahme: Schule im Sinn von § 1 Abs 1 SchUG) und trägt in der Schule ein Kopftuch, das das Haupt nach islamischen Traditionen verhüllt (Annahme).
Am Montag, 6. Juli 2026 (57 Tage vor dem Inkrafttreten, 12 Jahre alt) erwägt A, die neue Regelung beim Verfassungsgerichtshof anzufechten. Das Schuljahr 2026/27 beginnt in Wien am Montag, 7. September 2026; am Freitag, 4. September 2026 ist B in der Schule (Annahme des Falls, nur um den Tag zwischen Inkrafttreten und Schulbeginn durchzurechnen: B holt Unterlagen ab, es ist noch kein Unterricht).
Am Montag, 14. Dezember 2026 trägt B das Kopftuch in der Schule (Annahme: erstmaliger Verstoß), A wird zum Gespräch geladen; später wird A zu einem Gespräch bei der Schulbehörde geladen (Annahme: Ladung ist ergangen, Ort und Zeit wie in § 43a Abs 3), und B trägt das Kopftuch erneut.

Varianten: (B) Antrag vor dem Inkrafttreten; (C) Antrag nach dem Inkrafttreten, ohne Wertung zum zumutbaren Weg, mit der Wertung der Analogie zu G4/2020, und mit der Wertung, dass ein anderer Weg zumutbar ist (`nein`); (D) B am 14. Geburtstag: am Dienstag, 14. November 2028, am Mittwoch, 15. November 2028,
am Donnerstag, 16. November 2028; (E) der Verlauf nach dem Gespräch der Schulbehörde: Z 3 (Nichtteilnahme), Z 4 lit a und lit b; (F) Arbeitsplatz: A verliert ihre Stelle wegen eines Kopftuchs (nur Verweis auf `GlBG.Tatbestaende`, AP 192).

Gilt das Verbot für B, kann A dagegen etwas unternehmen, und wer wird bestraft?

## Was der Fall zeigt

* **Haupt: das Verbot nach dem Wortlaut (`haupt_wortlaut`):** Am Montag, 14. Dezember 2026 ist B in der Schule an einem Tag nach dem Schulbeginn (7. 9. 2026), 12 Jahre alt, mit einem Kopftuch im Sinn des Gesetzes (Annahme): Das Ergebnis ist `untersagt`. Das heißt **nur**: Der Wortlaut untersagt es. Die Verfassungsmäßigkeit bleibt `offen` (`haupt_verfassung_offen`).
* **Die Tage vor dem Schulbeginn (`stichtage`):** Am 31. 8. 2026 war die Regelung noch nicht in Kraft, am 4. 9. 2026 (Freitag) in Kraft, aber nach dem Zusatz in § 82 Abs 29 Z 1 (BGBl. I Nr. 76/2026) noch nicht anzuwenden; der Schulbeginn in Wien ist der 7. 9. 2026 (Montag; `Datum.wochentag` 0). Mit dem Zusatz „der ab Beginn des Schuljahres 2026/27 anzuwenden ist“ liest das Modell § 43a als erst mit dem Schulbeginn anzuwenden (Lesart nach dem Satzbau).
* **Antrag vor dem Inkrafttreten: unzulässig (`variante_antrag_vorher`):** Ein Individualantrag am 6. 7. 2026 (57 Tage vor dem 1. 9. 2026) betraf eine Regelung, die noch nicht in Kraft war; die Vorbringen, die der VfGH in G76/2026 prüfte (veränderte Wahrnehmung, Sorge, bloße Möglichkeit einer Verwaltungsstrafe), begründeten keine Vorwirkungen. Das Modell wertet ihn als `unzulaessig`; im Original lautet die Entscheidung: zurückgewiesen. Das ist das Ergebnis der Rechenregel mit den Wertungen des VfGH; es sagt nichts über die Begründetheit.
* **Antrag nach dem Inkrafttreten: offen (`variante_antrag_nachher`):** Mit der Wertung „kein anderer zumutbarer Weg“ (Analogie zu G4/2020, frühere Fassung) ergäbe sich `zulaessig`, ohne diese Wertung bleibt es `offen`, und mit der Wertung, ein anderer Weg sei zumutbar (`nein`), ist der Antrag `unzulaessig`. `zulaessig` heißt nicht „begründet“; die Gleichheit der Lage mit G4/2020 ist **nicht entschieden**.
* **Der 14. Geburtstag (`variante_geburtstag`):** Am Tag davor gilt das Verbot, am Geburtstag ist es `offen` (Lesart des „bis zur Vollendung des 14. Lebensjahrs“, keine Rechtsprechung zu § 43a), am Tag danach nicht mehr.
* **Strafe (`variante_strafe`):** Nur die Erziehungsberechtigte A kann nach § 80b Abs 2 Z 3 oder 4 bestraft werden (nach dem Wortlaut „wer als Erziehungsberechtigter“), nicht B. Z 3 bei ungerechtfertigter Nichtteilnahme, Z 4 lit a beim erneuten Verstoß an einem Schultag nach dem anberaumten Gespräch, lit b nach mehr als fünf weiteren Schultagen; ohne anberaumtes Gespräch gibt es keine Übertretung. Der Strafrahmen beträgt 150 € bis 800 €.
* **Neutralitätsmaßstab (`neutralitaet_offen`):** Ob die Regelung eine Überzeugung „selektiv herausgreift“, ist für die neue Fassung nicht entschieden; die Schablone nach G4/2020 gibt dann `offen`. Nur in einer Wertung, die der Aufrufer von G4/2020 ableitet (selektiv `ja`, Rechtfertigung `nein`), wäre das Ergebnis „nicht vereinbar“; sie ist hier **nicht** getroffen.
* **Arbeitsplatz (`arbeitsplatz_verweis`):** Für A am Arbeitsplatz gilt das GlBG, nicht § 43a (`GlBG.Tatbestaende`): ohne Entscheidung zur Ausnahme des § 20 Abs 1 bleibt es offen.

## Verwendete Normen

RIS, 11. Dezember 2026, CC BY 4.0. Wortlaut und Rechtsprechung stehen in den Modulen `SchUG/Kopftuchverbot.lean` (§ 43a `NOR40273735`, § 80b `NOR40273736`, § 82 `NOR40282004`, § 1 `NOR40136221`), `BVG/Individualantrag.lean` (Art 140 B-VG, `NOR40152548`) und `BVG/SchuleNeutralitaet.lean` (Art 14 Abs 5a B-VG, `NOR40197291`).
Judikatur (in den Modulen zitiert): VfGH G76/2026 ua, G4/2020; OGH RS0131190, RS0131196 (über `GlBG/Tatbestaende.lean`).

## Nicht modelliert

* Das Verwaltungsstrafverfahren, die Zuständigkeit der Schulbehörde im Einzelnen, die Verständigung des Kinder- und Jugendhilfeträgers, die Beschwerde gegen ein Straferkenntnis (Art 144 B-VG, `BVG/Beschwerde.lean`), die Begründetheit eines Antrags und die Frage, ob die Regelung mit Art 9 EMRK, Art 14 StGG oder dem Gleichheitssatz vereinbar ist.
* Ob die Wertungen (Kopftuch im Sinn des Gesetzes, Schule im Sinn von § 1 SchUG, Rechtfertigung der Nichtteilnahme, zumutbarer Weg) tatsächlich vorliegen: Annahmen des Falls.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.SchuleKopftuchRechtsweg

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.SchUG.Kopftuchverbot

/-- Geburtstag von B. -/
def geburtB : Datum := ⟨2014, 11, 15⟩

/-- Die Schülerin B am Tag `tag`: Wien, öffentliche Schule, Schülerin, in der Schule, Kopftuch im Sinn des Gesetzes (Annahme). -/
def schuelerinB (tag : Datum) : Sachverhalt :=
  { bundesland := .wien, schule := .oeffentlichOderMitOeffentlichkeitsrecht, schuelerin := true, geburtsdatum := geburtB, tag := tag,
    ort := .inDerSchule, kopftuch := .ja }

/-- Haupt: Am 14. Dezember 2026 (Montag, nach Schulbeginn, B ist 12) ist das Tragen nach dem Wortlaut `untersagt`. -/
theorem haupt_wortlaut : pruefe (schuelerinB ⟨2026, 12, 14⟩) = .untersagt := by decide

/-- Die Verfassungsmäßigkeit ist trotzdem `offen`: Das Modell entscheidet sie nicht. -/
theorem haupt_verfassung_offen :
    (beurteile (schuelerinB ⟨2026, 12, 14⟩)).wortlaut = .untersagt ∧ (beurteile (schuelerinB ⟨2026, 12, 14⟩)).verfassung = .offen := by
  decide

/-- Die Tage vor dem Schulbeginn: 31. 8. 2026 noch nicht in Kraft, 4. 9. 2026 in Kraft, aber nicht anzuwenden; der 7. 9. 2026 ist der Schulbeginn in Wien (ein Montag). Die Zahlen: 57 Tage von 6. 7. bis 1. 9. 2026. -/
theorem stichtage :
    pruefe (schuelerinB ⟨2026, 8, 31⟩) = .nichtErfasst .nochNichtInKraft ∧
    pruefe (schuelerinB ⟨2026, 9, 4⟩) = .nichtErfasst .nochNichtAnzuwenden ∧
    pruefe (schuelerinB ⟨2026, 9, 7⟩) = .untersagt ∧
    Datum.wochentag ⟨2026, 9, 7⟩ = 0 ∧ Datum.wochentag ⟨2026, 9, 4⟩ = 4 ∧
    Datum.toTag inkrafttreten - Datum.toTag ⟨2026, 7, 6⟩ = 57 := by
  decide

/-- Variante B: Der Antrag am 6. 7. 2026, vor dem Inkrafttreten, mit den Vorbringen aus G76/2026: unzulässig (die Voraussetzung „wirksam“ fehlt). -/
theorem variante_antrag_vorher :
    BVG.Individualantrag.pruefe
      { behauptung := true, wirksamOhneEntscheidung := .ja, inKraft := inKraftAm ⟨2026, 7, 6⟩, wirksamFuerAntragsteller := .nein,
        vorwirkungen := BVG.Individualantrag.vorwirkungenAus [.veraenderteWahrnehmungUndSorge, .moeglichkeitVerwaltungsstrafe],
        aktuellBeeintraechtigt := .nein, keinAndererWeg := .offen } = .unzulaessig .wirksam := by
  decide

/-- Variante C: Der Antrag nach dem Inkrafttreten (am 14. 12. 2026). Mit der Analogie zu G4/2020 `zulaessig`, ohne Wertung `offen`, bei zumutbarem anderen Weg unzulässig. -/
theorem variante_antrag_nachher :
    let sv (w : AustrianLawLean.Grundlagen.Wertung.Wertung) : BVG.Individualantrag.Sachverhalt :=
      { behauptung := true, wirksamOhneEntscheidung := .ja, inKraft := inKraftAm ⟨2026, 12, 14⟩, wirksamFuerAntragsteller := .ja,
        vorwirkungen := .nein, aktuellBeeintraechtigt := .ja, keinAndererWeg := w }
    BVG.Individualantrag.pruefe (sv BVG.Individualantrag.keinWegNachG4Analogie) = .zulaessig ∧
    BVG.Individualantrag.pruefe (sv .offen) = .offen .keinAndererWeg ∧
    BVG.Individualantrag.pruefe (sv .nein) = .unzulaessig .keinAndererWeg := by
  decide

/-- Variante D: Der 14. Geburtstag von B am 15. 11. 2028 (Mittwoch): am Tag davor untersagt, am Geburtstag offen (Lesart), am Tag danach nicht mehr. -/
theorem variante_geburtstag :
    pruefe (schuelerinB ⟨2028, 11, 14⟩) = .untersagt ∧
    pruefe (schuelerinB ⟨2028, 11, 15⟩) = .offen .alter ∧
    pruefe (schuelerinB ⟨2028, 11, 16⟩) = .nichtErfasst .altersgrenzeErreicht ∧
    Datum.wochentag ⟨2028, 11, 14⟩ = 1 ∧ Datum.wochentag ⟨2028, 11, 15⟩ = 2 ∧ Datum.wochentag ⟨2028, 11, 16⟩ = 3 := by
  decide

/-- Variante E: Der Verlauf nach dem Gespräch der Schulbehörde. Ohne Anberaumung keine Übertretung (`nein`); mit Anberaumung und erneutem Verstoß an einem Schultag `ja` (Z 4 lit a);
    nach mehr als fünf weiteren Schultagen auch lit b; bei Nichtteilnahme (Z 3) hängt es an der Rechtfertigung; die Strafe liegt im Rahmen von 150 € bis 800 €. -/
theorem variante_strafe :
    uebertretung { gespraechAnberaumt := false, erneutAnEinemSchultag := true } = .nein ∧
    uebertretung { gespraechAnberaumt := true, erneutAnEinemSchultag := true } = .ja ∧
    z4bErfuellt { gespraechAnberaumt := true, erneutAnEinemSchultag := true, weitereSchultageNachLitA := 6 } = true ∧
    z4bErfuellt { gespraechAnberaumt := true, erneutAnEinemSchultag := true, weitereSchultageNachLitA := 5 } = false ∧
    uebertretung { gespraechAnberaumt := true, nichtTeilgenommen := true } = .offen ∧
    uebertretung { gespraechAnberaumt := true, nichtTeilgenommen := true, ungerechtfertigt := .ja } = .ja ∧
    imStrafrahmen 15000 = true ∧ imStrafrahmen 80000 = true ∧ imStrafrahmen 80001 = false := by
  decide

/-- Der Neutralitätsmaßstab nach G4/2020: Für die neue Regelung ist „selektiv“ nicht entschieden, also `offen`; nur eine ausdrücklich getroffene Wertung (selektiv `ja`, Rechtfertigung `nein`) ergäbe „nicht vereinbar“. -/
theorem neutralitaet_offen :
    BVG.SchuleNeutralitaet.pruefe {} = .offen ∧
    BVG.SchuleNeutralitaet.pruefe { selektiv := .ja, gerechtfertigt := .nein } = .nichtVereinbar := by
  decide

/-- Variante F: A am Arbeitsplatz. Das GlBG, nicht § 43a, gilt (nur Verweis): ohne Entscheidung zur Ausnahme des § 20 Abs 1 GlBG ist das Ergebnis `offen`. -/
theorem arbeitsplatz_verweis :
    GlBG.Tatbestaende.pruefe
      { merkmal := .religionOderWeltanschauung, bereich := .arbeitsbedingungen, form := .unmittelbar, zusammenhang := .ja, vergleichbar := .ja,
        wenigerGuenstig := .ja, aufGrundDesMerkmals := .ja, ausnahme := .berufsanforderung .offen .ja .ja } = .offen .rechtfertigung := by
  decide

end AustrianLawLean.Faelle.SchuleKopftuchRechtsweg
