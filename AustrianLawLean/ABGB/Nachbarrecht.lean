/-!
# Nachbarrecht, Bäume und Gebäudehaftung (§§ 353, 354, 364, 364a, 422, 1319 ABGB)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Dokumentnummern: § 353
(`NOR12018079`), § 354 (`NOR12018080`), § 364 (`NOR40045307`), § 364a (`NOR12018091`), § 422
(`NOR40045308`), § 1319 (`NOR12019062`).

Zitate:
* **§ 353 ABGB:** „Alles, was jemanden zugehöret, alle seine körperlichen und unkörperlichen Sachen,
  heißen sein Eigenthum.“
* **§ 354 ABGB:** „Als ein Recht betrachtet, ist Eigenthum das Befugniß, mit der Substanz und den
  Nutzungen einer Sache nach Willkühr zu schalten, und jeden Andern davon auszuschließen.“
* **§ 364 Abs 1 ABGB:** „Ueberhaupt findet die Ausübung des Eigenthumsrechtes nur in so fern Statt,
  als dadurch weder in die Rechte eines Dritten ein Eingriff geschieht, noch die in den Gesetzen zur
  Erhaltung und Beförderung des allgemeinen Wohles vorgeschriebenen Einschränkungen übertreten
  werden. Im Besonderen haben die Eigentümer benachbarter Grundstücke bei der Ausübung ihrer Rechte
  aufeinander Rücksicht zu nehmen.“
* **§ 364 Abs 2 ABGB:** „Der Eigentümer eines Grundstückes kann dem Nachbarn die von dessen Grund
  ausgehenden Einwirkungen durch Abwässer, Rauch, Gase, Wärme, Geruch, Geräusch, Erschütterung und
  ähnliche insoweit untersagen, als sie das nach den örtlichen Verhältnissen gewöhnliche Maß
  überschreiten und die ortsübliche Benutzung des Grundstückes wesentlich beeinträchtigen.
  Unmittelbare Zuleitung ist ohne besonderen Rechtstitel unter allen Umständen unzulässig.“
* **§ 364 Abs 3 ABGB:** „Ebenso kann der Grundstückseigentümer einem Nachbarn die von dessen Bäumen
  oder anderen Pflanzen ausgehenden Einwirkungen durch den Entzug von Licht oder Luft insoweit
  untersagen, als diese das Maß des Abs. 2 überschreiten und zu einer unzumutbaren Beeinträchtigung
  der Benutzung des Grundstücks führen. Bundes- und landesgesetzliche Regelungen über den Schutz von
  oder vor Bäumen und anderen Pflanzen, insbesondere über den Wald-, Flur-, Feld-, Ortsbild-,
  Natur- und Baumschutz, bleiben unberührt.“
* **§ 364a ABGB:** „Wird jedoch die Beeinträchtigung durch eine Bergwerksanlage oder eine behördlich
  genehmigte Anlage auf dem nachbarlichen Grund in einer dieses Maß überschreitenden Weise
  verursacht, so ist der Grundbesitzer nur berechtigt, den Ersatz des zugefügten Schadens gerichtlich
  zu verlangen, auch wenn der Schaden durch Umstände verursacht wird, auf die bei der behördlichen
  Verhandlung keine Rücksicht genommen wurde.“
* **§ 422 Abs 1 ABGB:** „Jeder Eigentümer kann die in seinen Grund eindringenden Wurzeln eines
  fremden Baumes oder einer anderen fremden Pflanze aus seinem Boden entfernen und die über seinem
  Luftraum hängenden Äste abschneiden oder sonst benützen. Dabei hat er aber fachgerecht vorzugehen
  und die Pflanze möglichst zu schonen. Bundes- und landesgesetzliche Regelungen über den Schutz von
  oder vor Bäumen und anderen Pflanzen, insbesondere über den Wald-, Flur-, Feld-, Ortsbild-,
  Natur- und Baumschutz, bleiben unberührt.“
* **§ 422 Abs 2 ABGB:** „Die für die Entfernung der Wurzeln oder das Abschneiden der Äste
  notwendigen Kosten hat der beeinträchtigte Grundeigentümer zu tragen. Sofern diesem aber durch die
  Wurzeln oder Äste ein Schaden entstanden ist oder offenbar droht, hat der Eigentümer des Baumes
  oder der Pflanze die Hälfte der notwendigen Kosten zu ersetzen.“
* **§ 1319 ABGB:** „Wird durch Einsturz oder Ablösung von Teilen eines Gebäudes oder eines anderen
  auf einem Grundstück aufgeführten Werkes jemand verletzt oder sonst ein Schaden verursacht, so ist
  der Besitzer des Gebäudes oder Werkes zum Ersatze verpflichtet, wenn die Ereignung die Folge der
  mangelhaften Beschaffenheit des Werkes ist und er nicht beweist, daß er alle zur Abwendung der
  Gefahr erforderliche Sorgfalt angewendet habe.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (Review 6. 12. 2026): OGH zu § 364 Abs 2, § 364 Abs 2 Satz 2 und § 364a ABGB. Die
Eigentumsklage (§ 366) steht in `ABGB/Eigentum.lean`, die Eigentumsfreiheitsklage (§ 523) in
`ABGB/Dienstbarkeiten.lean`. Rechtssätze, nur im Wortlaut verwendet:

* RS0010587 (zuletzt 5Ob174/24k): „Das Untersagungsrecht besteht daher nur dann, wenn die auf den
  betroffenen Grund wirkenden Einflüsse einerseits das nach den örtlichen Verhältnissen gewöhnliche
  Maß übersteigen und zugleich die ortsübliche Benutzung dieser Liegenschaft wesentlich
  beeinträchtigen.“ Im Modell: `ueberMassUndWesentlich`.
* RS0010635 (zuletzt 2Ob40/26k): „Unmittelbare Einwirkungen sind solche, die durch eine
  Veranstaltung bewirkt werden, die für eine Einwirkung gerade in der Richtung auf das
  Nachbargrundstück hin ursächlich ist“; dazu RS0115461: erdbautechnische Veränderungen mit
  maßgeblicher Änderung der natürlichen Abflussverhältnisse seien „als unmittelbare Zuleitungen“ zu
  beurteilen. Das erklärt den Parameter `unmittelbareZuleitung`.
* RS0010683 (ECLI:AT:OGH0002:1975:RS0010683): „Unmittelbare Zuleitung ist nach § 364 Abs 2 ABGB ohne
  besonderen Titel auch bei behördlich genehmigten Anlagen unzulässig.“ Das bestätigt die Reihenfolge in
  `anspruchBeiImmission`: Die unzulässige Zuleitung wird vor der genehmigten Anlage geprüft.

## Spannungen

### Der Unterlassungsanspruch gegen Immissionen entfällt nicht nur bei behördlich genehmigten Anlagen, sondern auch bei vergleichbarer Lage
**Art:** Analogie

**Wortlaut:** § 364a ABGB: „Wird jedoch die Beeinträchtigung durch eine Bergwerksanlage oder eine behördlich genehmigte Anlage auf dem nachbarlichen Grund in einer dieses Maß überschreitenden Weise verursacht, so ist der Grundbesitzer nur berechtigt, den Ersatz des zugefügten Schadens gerichtlich zu verlangen“ (`NOR12018091`).

**Rechtsprechung:** OGH, RS0010668 (zuletzt 2Ob40/26k): „Eine § 364a ABGB analoge Situation wird in Fällen angenommen, in denen durch die Baubewilligung der Anschein der Gefahrlosigkeit und damit der Rechtmäßigkeit der bewilligten Maßnahme hervorgerufen und dadurch die Abwehr zwar nicht rechtlich ausgeschlossen, aber faktisch derart erschwert wird, dass der Nachbar die Maßnahme praktisch hinnehmen muss.“ RS0130587 (zuletzt 3Ob177/25p): Bei gemeinwichtigen Anlagen seien „Unterlassungsansprüche nach § 364 Abs 2 ABGB grundsätzlich auch dann ausgeschlossen, wenn den betroffenen Nachbarn keine verfahrensrechtliche Parteistellung eingeräumt wird“. Dagegen RS0010685: „§ 364a ABGB ist dann nicht anzuwenden, wenn nur eine Baugenehmigung für die Anlage vorliegt“.

**Modell:** `Immission.genehmigteAnlage` ist ein Parameter; er steht für „§ 364a gilt“, einschließlich der Fälle, in denen die Rechtsprechung § 364a entsprechend anwendet. Ob eine Lage so einzuordnen ist, entscheidet das Modell nicht. Der Wortlaut ist am Parameter ablesbar: `anspruch_ausgaenge` (genehmigte Anlage: `.nurSchadenersatz`, sonst `.unterlassung`).

## Befunde

* **Abs 3 ist enger als Abs 2 (`baum_licht_enger_als_immission`):** Bäume dürfen nur untersagt
  werden, wenn der Entzug von Licht oder Luft das Maß des Abs 2 überschreitet **und** die Benutzung
  unzumutbar beeinträchtigt; Abs 2 verlangt, dass die Einwirkung das örtlich gewöhnliche Maß
  überschreitet und die ortsübliche Benutzung wesentlich beeinträchtigt (RS0010587), nicht auch
  Unzumutbarkeit. Wo Abs 3 greift, greift auch das Maß des Abs 2 (`baum_untersagbar_impliziert_ueber_mass`).
* **Genehmigte Anlage: nur Geld (`genehmigte_anlage_nur_schaden`):** Überschreitet eine behördlich
  genehmigte Anlage das Maß, gibt es nach § 364a nur Schadenersatz, keinen Unterlassungsanspruch,
  außer bei unmittelbarer Zuleitung ohne besonderen Rechtstitel: Die ist nach § 364 Abs 2 Satz 2
  „unter allen Umständen“ zu untersagen (`zuleitung_immer_unterlassung`).
* **Hälfte der Kosten (`kosten_summe`, `baumeigentuemer_hoechstens_haelfte`):** Beim Abschneiden trägt
  der Beeinträchtigte die Kosten; ist ein Schaden entstanden oder droht offenbar, zahlt der
  Baumeigentümer die Hälfte, nie mehr, und beide Anteile ergeben genau die Kosten.
* **Das Schneiden steht unter Vorbehalt des Baumschutzes (`schnitt_baumschutz_geht_vor`):** § 422
  Abs 1 Satz 3 lässt öffentlich-rechtliche Schutzvorschriften unberührt; das Modell gibt dann
  „Baumschutz prüfen“ aus, nie „erlaubt“.

**Annahmen:** Die Tatbestandsmerkmale (örtliches Maß, wesentliche Beeinträchtigung,
Unzumutbarkeit, mangelhafte Beschaffenheit, Sorgfalt) sind Parameter; das Modell entscheidet sie nicht.

## Nicht modelliert

* Die Maßstäbe selbst (örtlich gewöhnliches Maß, ortsübliche Benutzung, Unzumutbarkeit), die
  Immissionen aus Grundstücken in anderen Verhältnissen (Planung, Widmung), Immissionen durch Laub,
  Nadeln, Blüten (Auslegung von „ähnliche“, nicht im Wortlaut), Verjährung und Verwirkung.
* Das öffentliche Baum- und Waldrecht (Baumschutzgesetze, Forstgesetz, Naturschutz), der
  Nachbarschutz im Baurecht, Schadenersatz nach den §§ 1293 ff, Verschulden und Verjährung.
* Zur Gebäudehaftung: Wer „Besitzer“ ist (insbesondere bei mehreren Miteigentümern), das Maß der
  Sorgfalt, die Haftung des Wegehalters (§ 1319a), der Umfang des Ersatzes, Mitverschulden.
* Die Rechtsfolge im Einzelnen: Wie die Unterlassung durchgesetzt wird, Klage und Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.Nachbarrecht

/-- § 364 Abs 2 ABGB: Die ausdrücklich genannten Arten von Einwirkungen, dazu „ähnliche“. -/
inductive Einwirkung where
  | abwaesser
  | rauch
  | gase
  | waerme
  | geruch
  | geraeusch
  | erschuetterung
  | aehnliche
  deriving DecidableEq, Repr

/-- Der Sachverhalt einer Einwirkung vom Nachbargrund (§ 364 Abs 2 und § 364a). -/
structure Immission where
  /-- Art der Einwirkung (§ 364 Abs 2 Satz 1). -/
  art : Einwirkung := .geraeusch
  /-- „das nach den örtlichen Verhältnissen gewöhnliche Maß überschreiten“ (Parameter). -/
  ueberOertlichemMass : Bool := false
  /-- „die ortsübliche Benutzung des Grundstückes wesentlich beeinträchtigen“ (Parameter). -/
  wesentlicheBeeintraechtigung : Bool := false
  /-- „Unmittelbare Zuleitung“ (§ 364 Abs 2 Satz 2); nach RS0010635 eine Einwirkung durch eine
      Veranstaltung, die gerade in Richtung auf das Nachbargrundstück ursächlich ist. -/
  unmittelbareZuleitung : Bool := false
  /-- „besonderer Rechtstitel“ für die Zuleitung (etwa eine Dienstbarkeit). -/
  besondererRechtstitel : Bool := false
  /-- Verursacht durch eine Bergwerksanlage oder behördlich genehmigte Anlage (§ 364a). -/
  genehmigteAnlage : Bool := false
  deriving DecidableEq, Repr

/-- Was der Gestörte verlangen kann. -/
inductive Anspruch where
  /-- Untersagung (Unterlassung) der Einwirkung (§ 364 Abs 2 oder 3). -/
  | unterlassung
  /-- Nur Ersatz des zugefügten Schadens in Geld, keine Untersagung (§ 364a). -/
  | nurSchadenersatz
  /-- Kein Anspruch nach § 364 Abs 2 oder 3: die Einwirkung ist zu dulden (andere Ansprüche,
      etwa Schadenersatz nach den §§ 1293 ff, sind damit nicht ausgeschlossen). -/
  | dulden
  deriving DecidableEq, Repr

/-- § 364 Abs 2 Satz 1 ABGB: Das Maß ist überschritten und die ortsübliche Benutzung wesentlich
    beeinträchtigt. -/
def ueberMassUndWesentlich (i : Immission) : Bool :=
  i.ueberOertlichemMass && i.wesentlicheBeeintraechtigung

/-- § 364 Abs 2 Satz 2 ABGB: „Unmittelbare Zuleitung ist ohne besonderen Rechtstitel unter allen
    Umständen unzulässig.“ -/
def zuleitungUnzulaessig (i : Immission) : Bool :=
  i.unmittelbareZuleitung && !i.besondererRechtstitel

/-- §§ 364 Abs 2, 364a ABGB: Anspruch des Nachbarn bei einer Einwirkung. Unmittelbare Zuleitung
    ohne Rechtstitel ist nach dem Wortlaut („unter allen Umständen“) immer zu untersagen. Sonst
    gilt: Überschreitet die Einwirkung das Maß und beeinträchtigt wesentlich, so gibt es bei einer
    genehmigten Anlage nur Schadenersatz (§ 364a), sonst Unterlassung. -/
def anspruchBeiImmission (i : Immission) : Anspruch :=
  if zuleitungUnzulaessig i then .unterlassung
  else if ueberMassUndWesentlich i then
    (if i.genehmigteAnlage then .nurSchadenersatz else .unterlassung)
  else .dulden

/-- Sachverhalt eines Baums oder einer anderen Pflanze auf dem Nachbargrund. -/
structure Baum where
  /-- Entzieht Licht oder Luft. -/
  entzugVonLichtOderLuft : Bool := false
  /-- „das Maß des Abs. 2 überschreiten“ (Parameter). -/
  ueberMassDesAbs2 : Bool := false
  /-- Unzumutbare Beeinträchtigung der Benutzung des Grundstücks (Parameter). -/
  unzumutbar : Bool := false
  /-- Wurzeln dringen in den Boden ein. -/
  wurzelnDringenEin : Bool := false
  /-- Äste hängen über den Luftraum. -/
  aesteHaengenUeber : Bool := false
  /-- Es gibt eine Baumschutz- oder ähnliche Vorschrift (Bund oder Land), die den Baum erfasst. -/
  baumschutzvorschrift : Bool := false
  deriving DecidableEq, Repr

/-- § 364 Abs 3 ABGB: Der Entzug von Licht oder Luft durch Bäume kann untersagt werden, wenn er das
    Maß des Abs 2 überschreitet und zu einer unzumutbaren Beeinträchtigung führt. -/
def lichtUntersagbar (b : Baum) : Bool :=
  b.entzugVonLichtOderLuft && b.ueberMassDesAbs2 && b.unzumutbar

/-- Ergebnis des Schneidens nach § 422 Abs 1 ABGB. -/
inductive Schnitt where
  /-- Weder Wurzeln dringen ein noch hängen Äste über: § 422 Abs 1 gibt hier kein Recht. -/
  | keinEingriffInDenGrund
  /-- Die Selbsthilfe ist möglich, aber nur fachgerecht und die Pflanze möglichst schonend. -/
  | erlaubtFachgerechtUndSchonend
  /-- Eine Baumschutzvorschrift bleibt „unberührt“ (§ 422 Abs 1 Satz 3): ob geschnitten werden darf,
      ist nach diesem öffentlichen Recht zu prüfen, nicht modelliert. -/
  | baumschutzPruefen
  deriving DecidableEq, Repr

/-- § 422 Abs 1 ABGB: Darf der Nachbar die eindringenden Wurzeln entfernen und überhängende Äste
    abschneiden? -/
def schnittErlaubnis (b : Baum) : Schnitt :=
  if !(b.wurzelnDringenEin || b.aesteHaengenUeber) then .keinEingriffInDenGrund
  else if b.baumschutzvorschrift then .baumschutzPruefen
  else .erlaubtFachgerechtUndSchonend

/-- § 422 Abs 2 Satz 2 ABGB: Der Anteil des Baumeigentümers an den notwendigen Kosten (in Cent):
    die Hälfte (abgerundet), wenn dem Beeinträchtigten ein Schaden entstanden ist oder „offenbar
    droht“; sonst nichts. -/
def kostenAnteilBaumeigentuemer (kosten : Nat) (schadenEntstandenOderDroht : Bool) : Nat :=
  if schadenEntstandenOderDroht then kosten / 2 else 0

/-- § 422 Abs 2 Satz 1 ABGB: Den Rest der notwendigen Kosten trägt der beeinträchtigte
    Grundeigentümer. -/
def kostenAnteilBeeintraechtigter (kosten : Nat) (schadenEntstandenOderDroht : Bool) : Nat :=
  kosten - kostenAnteilBaumeigentuemer kosten schadenEntstandenOderDroht

/-- § 1319 ABGB: Ausgang der Haftung des Besitzers eines Gebäudes oder Werkes. -/
inductive Haftung where
  /-- Der Besitzer ist zum Ersatz verpflichtet. -/
  | haftet
  /-- Mangel liegt vor, aber der Besitzer beweist die gebotene Sorgfalt: keine Haftung nach § 1319. -/
  | entlastet
  /-- Die Voraussetzungen des § 1319 liegen nicht vor (kein Einsturz oder keine Ablösung von
      Teilen, oder nicht Folge mangelhafter Beschaffenheit). -/
  | keineHaftungNachP1319
  deriving DecidableEq, Repr

/-- Sachverhalt zu § 1319 ABGB. -/
structure Bauwerksschaden where
  /-- „Einsturz oder Ablösung von Teilen“ eines Gebäudes oder Werkes mit Schaden. -/
  einsturzOderAbloesung : Bool
  /-- „die Folge der mangelhaften Beschaffenheit des Werkes“. -/
  folgeMangelhafterBeschaffenheit : Bool
  /-- Der Besitzer „beweist, daß er alle zur Abwendung der Gefahr erforderliche Sorgfalt
      angewendet habe“. -/
  sorgfaltBewiesen : Bool
  deriving DecidableEq, Repr

/-- § 1319 ABGB: Haftung des Besitzers (Beweislastumkehr zu Lasten des Besitzers). -/
def gebaeudehaftung (s : Bauwerksschaden) : Haftung :=
  if s.einsturzOderAbloesung && s.folgeMangelhafterBeschaffenheit then
    (if s.sorgfaltBewiesen then .entlastet else .haftet)
  else .keineHaftungNachP1319

/-- § 364 Abs 1 Satz 1 ABGB: Der Eigentümer darf sein Recht nur ausüben, soweit er weder in Rechte
    Dritter eingreift noch gesetzliche Einschränkungen zum allgemeinen Wohl übertritt. -/
def eigentumsausuebungZulaessig (greiftInRechteDritterEin uebertrittGesetzlicheSchranke : Bool) : Bool :=
  !greiftInRechteDritterEin && !uebertrittGesetzlicheSchranke

/-! ### Sätze -/

/-- § 364 Abs 3 ABGB: Wo Bäume untersagt werden können, ist das Maß des Abs 2 überschritten. -/
theorem baum_untersagbar_impliziert_ueber_mass (b : Baum) (h : lichtUntersagbar b = true) :
    b.ueberMassDesAbs2 = true := by
  simp_all [lichtUntersagbar]

/-- § 364 Abs 3 mit Abs 2 ABGB: Abs 3 verlangt mehr als Abs 2 (zusätzlich Unzumutbarkeit). Ist ein
    Baum nicht unzumutbar, ist der Entzug nicht untersagbar, auch wenn Maß und Wesentlichkeit nach
    Abs 2 für eine gleich starke Einwirkung vorlägen. -/
theorem baum_licht_enger_als_immission :
    lichtUntersagbar { entzugVonLichtOderLuft := true, ueberMassDesAbs2 := true,
                       unzumutbar := false } = false ∧
    anspruchBeiImmission { ueberOertlichemMass := true, wesentlicheBeeintraechtigung := true }
      = .unterlassung := by
  decide

/-- § 364a ABGB: Bei einer genehmigten Anlage, die das Maß überschreitet, gibt es nie
    Unterlassung (außer bei unmittelbarer Zuleitung ohne Rechtstitel, siehe `anspruchBeiImmission`),
    sondern nur Schadenersatz. -/
theorem genehmigte_anlage_nur_schaden (i : Immission) (h1 : i.genehmigteAnlage = true)
    (h2 : ueberMassUndWesentlich i = true) (h3 : zuleitungUnzulaessig i = false) :
    anspruchBeiImmission i = .nurSchadenersatz := by
  simp [anspruchBeiImmission, h1, h2, h3]

/-- § 364 Abs 2 Satz 2 ABGB: Unmittelbare Zuleitung ohne Rechtstitel ist immer zu untersagen,
    auch bei einer genehmigten Anlage und auch unterhalb des gewöhnlichen Maßes. -/
theorem zuleitung_immer_unterlassung (i : Immission) (h : zuleitungUnzulaessig i = true) :
    anspruchBeiImmission i = .unterlassung := by
  simp [anspruchBeiImmission, h]

/-- § 422 Abs 2 ABGB: Beide Anteile ergeben genau die notwendigen Kosten. -/
theorem kosten_summe (kosten : Nat) (schaden : Bool) :
    kostenAnteilBaumeigentuemer kosten schaden + kostenAnteilBeeintraechtigter kosten schaden
      = kosten := by
  unfold kostenAnteilBeeintraechtigter
  have : kostenAnteilBaumeigentuemer kosten schaden ≤ kosten := by
    unfold kostenAnteilBaumeigentuemer; split <;> omega
  omega

/-- § 422 Abs 2 ABGB: Der Baumeigentümer trägt höchstens die Hälfte der Kosten. -/
theorem baumeigentuemer_hoechstens_haelfte (kosten : Nat) (schaden : Bool) :
    2 * kostenAnteilBaumeigentuemer kosten schaden ≤ kosten := by
  unfold kostenAnteilBaumeigentuemer; split <;> omega

/-- § 422 Abs 1 Satz 3 ABGB: Gibt es eine Baumschutzvorschrift und greift der Baum in den Grund
    ein, ist das Schneiden nie einfach „erlaubt“, sondern „Baumschutz prüfen“. -/
theorem schnitt_baumschutz_geht_vor (b : Baum) (h : b.baumschutzvorschrift = true)
    (h2 : b.wurzelnDringenEin = true ∨ b.aesteHaengenUeber = true) :
    schnittErlaubnis b = .baumschutzPruefen := by
  rcases h2 with h2 | h2 <;> simp [schnittErlaubnis, h, h2]

/-- § 1319 ABGB: Der Besitzer haftet nie, wenn er die Sorgfalt bewiesen hat. -/
theorem sorgfaltsbeweis_entlastet (s : Bauwerksschaden) (h : s.sorgfaltBewiesen = true) :
    gebaeudehaftung s ≠ .haftet := by
  unfold gebaeudehaftung
  split <;> simp_all

/-! ### Beispiele (Nicht-Leerheit) -/

/-- Alle drei Ausgänge von `Anspruch`: Lärm über dem Maß und wesentlich (Unterlassung), ebenso von
    einer genehmigten Anlage (nur Schadenersatz), und gewöhnlicher Lärm (dulden); dazu Zuleitung
    ohne und mit Rechtstitel. -/
theorem anspruch_ausgaenge :
    anspruchBeiImmission { ueberOertlichemMass := true, wesentlicheBeeintraechtigung := true }
      = .unterlassung ∧
    anspruchBeiImmission { ueberOertlichemMass := true, wesentlicheBeeintraechtigung := true,
                           genehmigteAnlage := true } = .nurSchadenersatz ∧
    anspruchBeiImmission { ueberOertlichemMass := true } = .dulden ∧
    anspruchBeiImmission { art := .abwaesser, unmittelbareZuleitung := true } = .unterlassung ∧
    anspruchBeiImmission { art := .abwaesser, unmittelbareZuleitung := true,
                           besondererRechtstitel := true } = .dulden := by
  decide

/-- Alle Ausgänge von `Schnitt`, beide Bool-Ausgänge von `lichtUntersagbar`. -/
theorem schnitt_ausgaenge :
    schnittErlaubnis { aesteHaengenUeber := true } = .erlaubtFachgerechtUndSchonend ∧
    schnittErlaubnis { wurzelnDringenEin := true } = .erlaubtFachgerechtUndSchonend ∧
    schnittErlaubnis { aesteHaengenUeber := true, baumschutzvorschrift := true } = .baumschutzPruefen ∧
    schnittErlaubnis {} = .keinEingriffInDenGrund ∧
    lichtUntersagbar { entzugVonLichtOderLuft := true, ueberMassDesAbs2 := true,
                       unzumutbar := true } = true ∧
    lichtUntersagbar {} = false := by
  decide

/-- 600 Euro für den Schnitt: ohne Schaden trägt sie der Beeinträchtigte (60 000 Cent), mit
    Schaden (oder offenbar drohendem) zahlt der Baumeigentümer 300 Euro. -/
theorem kosten_beispiele :
    kostenAnteilBaumeigentuemer 60000 false = 0 ∧
    kostenAnteilBeeintraechtigter 60000 false = 60000 ∧
    kostenAnteilBaumeigentuemer 60000 true = 30000 ∧
    kostenAnteilBeeintraechtigter 60000 true = 30000 := by
  decide

/-- Alle drei Ausgänge von `Haftung`, und `eigentumsausuebungZulaessig` in beiden Ausgängen. -/
theorem haftung_ausgaenge :
    gebaeudehaftung ⟨true, true, false⟩ = .haftet ∧
    gebaeudehaftung ⟨true, true, true⟩ = .entlastet ∧
    gebaeudehaftung ⟨true, false, false⟩ = .keineHaftungNachP1319 ∧
    gebaeudehaftung ⟨false, true, false⟩ = .keineHaftungNachP1319 ∧
    eigentumsausuebungZulaessig false false = true ∧
    eigentumsausuebungZulaessig true false = false ∧
    eigentumsausuebungZulaessig false true = false := by
  decide

end AustrianLawLean.ABGB.Nachbarrecht
