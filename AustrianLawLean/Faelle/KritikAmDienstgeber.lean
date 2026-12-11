import AustrianLawLean.StGB.Ehre
import AustrianLawLean.StGB.Verhetzung
import AustrianLawLean.ABGB.Ehre
import AustrianLawLean.AngG.Entlassung
import AustrianLawLean.StGG.Schranken

/-!
# Fall 7.15: Kritik am Dienstgeber im Netz (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt, und es gibt keine Aktenzahl und keine Entscheidung dazu. Er zeigt nur, wie `StGB.Ehre` (§§ 111, 112, 114, 115 StGB), `StGB.Verhetzung` (§ 283 StGB), `ABGB.Ehre` (§ 1330 ABGB), `AngG.Entlassung` (§ 27 Z 1 und 6 AngG)
und `StGG.Schranken` (Art 10 EMRK) an einem Sachverhalt zusammenspielen. Alle Wertungen unten sind **Annahmen des Falls**, keine Aussagen über die Rechtslage.

## Sachverhalt

Die Angestellte A schreibt am Freitag, 11. Dezember 2026, auf ihrem für jedermann sichtbaren Profil in einem sozialen Netzwerk: „Mein Chef lässt seit Monaten die Zeitaufzeichnungen fälschen, damit er keine Überstunden zahlen muss.“ Chef ist der Geschäftsführer B der C GmbH, der Dienstgeberin.
Der Beitrag steht mehrere Tage online. B entlässt A fristlos und verlangt die Löschung und den Widerruf. Ob die Behauptung stimmt, ist im wirklichen Verfahren zu klären. **Annahme des Hauptfalls:** Die Behauptung ist unwahr, A wusste das, hat sie ohne Anhaltspunkte aufgestellt und kann sie nicht beweisen (`unwahr`, `kenntnis` und `kennenMuessen` sind `ja`); die Folgen unten (Anspruch nach § 1330 Abs 2, Entlassungsgrund) hängen an dieser Annahme.

Varianten: (B) Die Behauptung wird als wahr erwiesen. (C) A kann sie nicht beweisen, hatte aber hinreichende Gründe, sie für wahr zu halten. (D) Der Beitrag stand nur in einer geschlossenen Gruppe mit 40 Mitgliedern; ob damit eine breite Öffentlichkeit erreicht ist, ist nicht entschieden.
(E) A hat den Beitrag unmittelbar nach einer ihr gegenüber gemachten Beschimpfung durch B in Entrüstung geschrieben (Hauptfall sonst).

Ist A strafbar (üble Nachrede), ist die Entlassung berechtigt, hat B einen Anspruch nach § 1330 ABGB, und ist ein Strafurteil mit der Meinungsfreiheit vereinbar?

## Was der Fall zeigt

* **Üble Nachrede, Hauptfall (`haupt_nachrede`):** Die Behauptung ist eine ehrverletzende Tatsachenbehauptung (Vorwurf eines unehrenhaften Verhaltens, geeignet, B verächtlich zu machen), wahrnehmbar für Dritte; weder Wahrheit noch guter Glaube erwiesen; der Beitrag ist für jedermann sichtbar (Annahme: breite Öffentlichkeit `ja`).
  Ergebnis: strafbar nach Abs 2 (Rahmen bis 12 Monate oder 720 Tagessätze, `haupt_rahmen`).
* **Wahrheit schlägt alles (`variante_b`):** Bei erwiesener Wahrheit ist A nicht zu bestrafen, die Entlassung hat keinen Grund nach Z 6 (die Wertung `wahrheitOderGutglaube` ist `ja`), und § 1330 Abs 2 ABGB gibt keinen Anspruch (die Behauptung ist nicht unwahr).
* **Guter Glaube entlastet nur im Fall des Abs 1 (`variante_c`):** Bei breiter Öffentlichkeit hilft der Beweis hinreichender Gründe nicht (Abs 3 Satz 2 gilt nur im Fall des Abs 1): A bleibt strafbar. Die Entlassung hat keinen Grund nach Z 6: Das Modell wertet „hinreichende Gründe“ als guten Glauben (`wahrheitOderGutglaube`); das ist eine **Lesart**, denn RS0029754 regelt nur die Beweislast, und die Rechtsprechung zum guten Glauben bei Z 6 ist in `AngG.Entlassung` nachzulesen. § 1330 Abs 2 ABGB gibt keinen Anspruch,
  weil A die Unwahrheit weder kannte noch kennen musste. Unter den Annahmen des Falls (insbesondere keine Rechtsausübung nach § 114 Abs 1, kein § 114 Abs 2, keine Prüfung nach Art 10 EMRK, keine berechtigte Kritik) kommen Strafrecht und Zivilrecht hier zu verschiedenen Ergebnissen (`variante_c_unterschied`).
* **Die geschlossene Gruppe (`variante_d`):** Ist die breite Öffentlichkeit nicht entschieden, ist die Wirkung des guten Glaubens nicht entschieden; das Ergebnis nach § 111 ist `offen`, nicht „straflos“ und nicht „strafbar“.
  Die Entlassung ist trotzdem nicht berechtigt, wenn hinreichende Gründe feststehen (Z 6 verneint).
* **Entrüstung (`variante_e`):** Die Entlassung hat keinen Grund, wenn die Ehrverletzung nach den besonderen Umständen entschuldbar ist (RS0060938), auch wenn sie erheblich ist; strafrechtlich bleibt § 111 (die Entrüstung des § 115 Abs 3 betrifft nur die Beleidigung, nicht die üble Nachrede).
* **Keine Verhetzung (`keine_verhetzung`):** Ein Dienstgeber ist keine Gruppe nach den Merkmalen des § 283 Abs 1 Z 1 (`Merkmal.anderes`); der Tatbestand ist verneint, auch wenn die übrigen Merkmale offen sind.
* **Strafrahmen mit Zahlen (`rahmen_tagessaetze`):** 500 Tagessätze liegen im Rahmen des Abs 2 (bis 720), nicht in dem des Abs 1 (bis 360); 360 genügen für Abs 1, 361 nicht.
* **Meinungsfreiheit (`art10_offen`):** Ein Strafurteil gegen A wäre ein Eingriff, der sich an Art 10 EMRK messen lassen muss. Die Verhältnismäßigkeit ist Wertung des Gerichts; das Modell lässt sie offen, das Ergebnis ist `offen`, nie „gerechtfertigt“. Die Entlassung selbst ist kein Eingriff des Staates (siehe Nicht modelliert).
* **Der Anschluss an das Mediengesetz (`medienG_vorfall`):** Aus dem entschiedenen Tatbestand wird ein Vorfall im Sinn von `MedienG.Entschaedigung`; bei offenem Tatbestand gibt es keinen.

## Verwendete Normen

RIS, 11. Dezember 2026, CC BY 4.0. Der volle Wortlaut samt Rechtsprechung steht in den Modulen `StGB/Ehre.lean` (§§ 111, 112, 114, 115, 117, `NOR40173633`, `NOR12029655`, `NOR12029657`, `NOR40194044`, `NOR40194045`), `StGB/Verhetzung.lean` (§ 283, `NOR40229320`),
`ABGB/Ehre.lean` (§ 1330, `NOR12019074`), `AngG/Entlassung.lean` (§ 27, `NOR12092396`) und `StGG/Schranken.lean` (Art 10 EMRK).
Judikatur (in den Modulen zitiert): OGH RS0075690 und RS0075702 (Tatsachen und Werturteile), RS0029754 (Beweislast bei der Entlassung wegen Ehrverletzung), RS0060938 (Entschuldbarkeit), RS0115694 (Unwahrheit), RS0075696 (Meinungsfreiheit).

## Nicht modelliert

* Ob der Beitrag eine Tatsachenbehauptung ist, ob eine breite Öffentlichkeit erreicht ist (Rechtsprechung zu Beiträgen in sozialen Netzwerken ist hier nicht belegt; die Suche im RIS zu „Facebook“ bei § 27 AngG ergab keinen Treffer), und die Beweiswürdigung der Wahrheit.
* Die Unverzüglichkeit der Entlassung und ihre Folgen, die Löschungs- und Unterlassungsansprüche, § 6 MedienG (Entschädigung; setzt ein Medium und einen Medieninhaber voraus), das Datenschutzrecht und das Hinweisgeberschutzrecht.
* Die Meinungsfreiheit im Arbeitsverhältnis: Der Arbeitgeber ist kein Staat; ob und wie Art 10 EMRK auf die Auslegung des § 27 AngG wirkt, ist hier nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.KritikAmDienstgeber

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StGB.Ehre (UebleNachrede Strafrahmen rahmen111Abs1 rahmen111Abs2)
open AustrianLawLean.StGG.Schranken (Aeusserungsart pruefeAeusserung medienGVorfall)

/-- Die Annahmen des Falls je Szenario (Wertungen, keine Rechtsaussagen). -/
structure Szenario where
  /-- Ist die Wahrheit der Behauptung erwiesen? -/
  wahrheitErwiesen : Wertung
  /-- Sind hinreichende Gründe erwiesen, die Behauptung für wahr zu halten? -/
  hinreichendeGruende : Wertung
  /-- Ist die breite Öffentlichkeit erreicht? -/
  breit : Wertung
  /-- Ist die Behauptung unwahr (sachlicher Kern)? -/
  unwahr : Wertung
  /-- Kannte A die Unwahrheit? -/
  kenntnis : Wertung
  /-- Musste A die Unwahrheit kennen? -/
  kennenMuessen : Wertung
  /-- Ist die Ehrverletzung erheblich? -/
  erheblich : Wertung
  /-- Ist die Ehrverletzung nach besonderen Umständen entschuldbar? -/
  entschuldbar : Wertung

/-- Hauptfall: öffentlicher Beitrag, Wahrheit nicht erwiesen, keine hinreichenden Gründe, unwahr, A kannte die Unwahrheit, erheblich, nicht entschuldbar. -/
def hauptfall : Szenario :=
  { wahrheitErwiesen := .nein, hinreichendeGruende := .nein, breit := .ja, unwahr := .ja, kenntnis := .ja, kennenMuessen := .ja,
    erheblich := .ja, entschuldbar := .nein }

/-- Variante B: Die Behauptung wird als wahr erwiesen. -/
def varianteB : Szenario :=
  { hauptfall with wahrheitErwiesen := .ja, hinreichendeGruende := .ja, unwahr := .nein, kenntnis := .nein, kennenMuessen := .nein }

/-- Variante C: nicht erwiesen, aber hinreichende Gründe; objektiv unwahr, A kannte und musste die Unwahrheit nicht kennen. -/
def varianteC : Szenario :=
  { hauptfall with hinreichendeGruende := .ja, kenntnis := .nein, kennenMuessen := .nein }

/-- Variante D: geschlossene Gruppe, breite Öffentlichkeit nicht entschieden, hinreichende Gründe; `kennenMuessen` nicht entschieden. -/
def varianteD : Szenario :=
  { hauptfall with breit := .offen, hinreichendeGruende := .ja, kenntnis := .nein, kennenMuessen := .offen }

/-- Variante E: Entrüstung über eine Beschimpfung; entschuldbar. -/
def varianteE : Szenario :=
  { hauptfall with entschuldbar := .ja }

/-- Der Beitrag als üble Nachrede (§ 111 StGB): ehrverletzende Tatsachenbehauptung, für Dritte wahrnehmbar, A beruft sich auf Wahrheit und guten Glauben, § 112 Satz 2 greift nicht, kein Recht ausgeübt. -/
def nachrede (s : Szenario) : UebleNachrede :=
  { vorwurf := .ja, geeignet := .ja, wahrnehmbarFuerDritten := true, tatsachenbehauptung := .ja, werturteilTatbildlich := .nein,
    breiteOeffentlichkeit := s.breit, beruftSich := true, beweisAusgeschlossen := .nein, wahrheitErwiesen := s.wahrheitErwiesen,
    hinreichendeGruende := s.hinreichendeGruende, rechtAusgeuebt := .nein }

/-- Die Entlassung wegen erheblicher Ehrverletzung gegen den Dienstgeber (§ 27 Z 6 AngG); Z 1 nicht angenommen. Annahmen des Falls: Die Ehrverletzung steht fest (`ehrverletzung := .ja`), berechtigte Kritik liegt nicht vor (`berechtigteKritik := .nein`); „Wahrheit oder guter Glaube“ ist `oder` aus erwiesener Wahrheit und hinreichenden Gründen (Lesart, siehe oben). -/
def entlassung (s : Szenario) : AngG.Entlassung.Ergebnis :=
  AngG.Entlassung.pruefe .nein
    { adressat := .dienstgeber, ehrverletzung := .ja, erheblich := s.erheblich, berechtigteKritik := .nein,
      wahrheitOderGutglaube := oder s.wahrheitErwiesen s.hinreichendeGruende, entschuldbar := s.entschuldbar }

/-- Der Anspruch nach § 1330 Abs 2 ABGB: Tatsache, Gefährdung des Fortkommens (Annahme: `ja`), öffentlich (Annahme: `ja`, auch in Variante D, der geschlossenen Gruppe; ohne Folgen, weil `berechtigtesInteresse` `nein` ist und die Verbreitung dort nicht entscheidet), kein berechtigtes Interesse. -/
def anspruch (s : Szenario) : ABGB.Ehre.Ergebnis :=
  ABGB.Ehre.Abs2.beurteile
    { tatsache := .ja, gefaehrdet := .ja, unwahr := s.unwahr, kenntnis := s.kenntnis, kennenMuessen := s.kennenMuessen,
      oeffentlich := .ja, berechtigtesInteresse := .nein }

/-- **Frage:** Ist A im Hauptfall wegen übler Nachrede strafbar? **Antwort:** Ja: Der Tatbestand ist erfüllt, weder Wahrheit noch guter Glaube sind erwiesen, und die breite Öffentlichkeit ist angenommen; A ist nach dem Rahmen des Abs 2 strafbar. -/
theorem haupt_nachrede : (nachrede hauptfall).beurteile = .strafbar rahmen111Abs2 := by decide

/-- Im Hauptfall: Die Entlassung hat einen Grund nach Z 6, und der Anspruch nach § 1330 Abs 2 besteht (Ersatz, Widerruf und Veröffentlichung). -/
theorem haupt_entlassung_und_anspruch :
    entlassung hauptfall = .grundVorhanden ∧ anspruch hauptfall = .anspruch ABGB.Ehre.ersatzUndWiderruf := by decide

/-- **Frage:** Wie hoch ist die Strafdrohung im Hauptfall? **Antwort:** Bis zu einem Jahr Freiheitsstrafe oder bis zu 720 Tagessätzen (Abs 2). -/
theorem haupt_rahmen : rahmen111Abs2.bisMonaten = 12 ∧ rahmen111Abs2.geldstrafeBisTagessaetze = some 720 := by decide

/-- **Frage:** Ist A bei erwiesener Wahrheit strafbar, entlassbar und ersatzpflichtig? **Antwort:** Nein: nicht zu bestrafen (Wahrheitsbeweis), kein Entlassungsgrund nach Z 6 und kein Anspruch nach § 1330 Abs 2 ABGB (die Behauptung ist nicht unwahr). -/
theorem variante_b :
    (nachrede varianteB).beurteile = .nichtStrafbar .wahrheitsbeweis ∧
    entlassung varianteB = .keinGrund ∧ anspruch varianteB = .keinAnspruch := by decide

/-- **Frage:** Hilft A bei breiter Öffentlichkeit der Beweis hinreichender Gründe? **Antwort:** Nein, nicht im Strafrecht: Abs 3 Satz 2 gilt nur im Fall des Abs 1; A bleibt strafbar. Entlassung und Anspruch nach § 1330 Abs 2 scheitern dagegen am guten Glauben (kein Grund, kein Anspruch). -/
theorem variante_c :
    (nachrede varianteC).beurteile = .strafbar rahmen111Abs2 ∧
    entlassung varianteC = .keinGrund ∧ anspruch varianteC = .keinAnspruch := by decide

/-- Der Unterschied in Variante C unter den Annahmen des Falls: strafbar (mit dem Rahmen des Abs 2), aber weder Grund zur Entlassung noch Anspruch nach § 1330 ABGB. -/
theorem variante_c_unterschied :
    (∃ r, (nachrede varianteC).beurteile = .strafbar r) ∧ entlassung varianteC = .keinGrund ∧ anspruch varianteC = .keinAnspruch :=
  ⟨⟨rahmen111Abs2, by decide⟩, by decide, by decide⟩

/-- **Frage:** Ist A in der geschlossenen Gruppe strafbar? **Antwort:** Offen: Ob die breite Öffentlichkeit erreicht ist, ist nicht entschieden, damit auch nicht, ob der gute Glaube entlastet; das Ergebnis ist weder „strafbar“ noch „straflos“. Die Entlassung hat dagegen keinen Grund (hinreichende Gründe stehen fest). -/
theorem variante_d :
    (nachrede varianteD).beurteile = .offen ∧ entlassung varianteD = .keinGrund := by decide

/-- Der Anspruch nach § 1330 Abs 2 bleibt in Variante D offen, weil „kennen musste“ offen ist (und `kenntnis` `nein` ist). -/
theorem variante_d_anspruch : anspruch varianteD = .offen := by decide

/-- **Frage:** Ist die Entlassung bei entschuldbarer Entrüstung berechtigt? **Antwort:** Nein: Die Ehrverletzung ist erheblich, aber entschuldbar (RS0060938); strafrechtlich bleibt A nach § 111 strafbar. -/
theorem variante_e :
    entlassung varianteE = .keinGrund ∧ (nachrede varianteE).beurteile = .strafbar rahmen111Abs2 := by decide

/-- **Frage:** Ist die Äußerung Verhetzung? **Antwort:** Nein: Ein Dienstgeber ist keine Gruppe nach den Merkmalen des § 283 Abs 1 Z 1; der Tatbestand ist verneint, auch bei sonst offenen Merkmalen. -/
theorem keine_verhetzung :
    StGB.Verhetzung.Verhetzung.beurteile { variante := .z1, merkmal := .anderes } = .keinTatbestand := by decide

/-- **Frage:** Wären 500 Tagessätze im Rahmen? **Antwort:** Ja bei Abs 2 (bis 720), nein bei Abs 1 (bis 360); 360 genügen für Abs 1, 361 nicht. -/
theorem rahmen_tagessaetze :
    rahmen111Abs2.geldstrafeZulaessig 500 = true ∧ rahmen111Abs1.geldstrafeZulaessig 500 = false ∧
    rahmen111Abs1.geldstrafeZulaessig 360 = true ∧ rahmen111Abs1.geldstrafeZulaessig 361 = false := by decide

/-- Der Eingriff durch ein Strafurteil: Schutzbereich bejaht, gesetzliche Grundlage (§ 111) bejaht, Ziel guter Ruf verfolgt; die Verhältnismäßigkeit ist die Abwägung des Gerichts und bleibt offen. -/
def eingriff : EMRK.Eingriff.Sachverhalt EMRK.Eingriff.Ziel :=
  { schutzbereich := .ja, eingriff := true, gesetzlicheGrundlage := .ja, ziel := some .gutenRufSchuetzen, zielVerfolgt := .ja }

/-- **Frage:** Ist ein Strafurteil gegen A mit Art 10 EMRK vereinbar? **Antwort:** Offen: Die Verhältnismäßigkeit ist die Abwägung des Gerichts; das Modell entscheidet sie nicht. Mit `ja` wäre der Eingriff gerechtfertigt, mit `nein` verletzt. -/
theorem art10_offen :
    pruefeAeusserung .ehrverletzung eingriff = .offen .verhaeltnismaessigkeit ∧
    pruefeAeusserung .ehrverletzung { eingriff with verhaeltnismaessig := .ja } = .gerechtfertigt ∧
    pruefeAeusserung .ehrverletzung { eingriff with verhaeltnismaessig := .nein } = .verletzt .unverhaeltnismaessig := by decide

/-- Der Anschluss an `MedienG.Entschaedigung`: Der entschiedene Tatbestand ergibt einen Vorfall, ein offener keinen. -/
theorem medienG_vorfall :
    ((medienGVorfall (nachrede hauptfall) false).map (·.tatbestandHergestellt) = some true) ∧
    medienGVorfall { nachrede hauptfall with vorwurf := .offen } false = none := by decide

end AustrianLawLean.Faelle.KritikAmDienstgeber
