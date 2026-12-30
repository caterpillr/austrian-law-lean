import AustrianLawLean.Grundlagen.Wertung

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

* RS0010587 (zuletzt 5Ob174/24k): »Das Untersagungsrecht besteht daher nur dann, wenn die auf den
  betroffenen Grund wirkenden Einflüsse einerseits das nach den örtlichen Verhältnissen gewöhnliche
  Maß übersteigen und zugleich die ortsübliche Benutzung dieser Liegenschaft wesentlich
  beeinträchtigen.« Im Modell: `ueberMassUndWesentlich`.
* RS0010635 (zuletzt 2Ob40/26k): »Unmittelbare Einwirkungen sind solche, die durch eine
  Veranstaltung bewirkt werden, die für eine Einwirkung gerade in der Richtung auf das
  Nachbargrundstück hin ursächlich ist«; dazu RS0115461: erdbautechnische Veränderungen mit maßgeblicher Änderung der natürlichen Abflussverhältnisse seien »als unmittelbare Zuleitungen« zu
  beurteilen. Das erklärt den Parameter `unmittelbareZuleitung`.
* RS0010683 (ECLI:AT:OGH0002:1975:RS0010683): »Unmittelbare Zuleitung ist nach § 364 Abs 2 ABGB ohne
  besonderen Titel auch bei behördlich genehmigten Anlagen unzulässig.« Das bestätigt die Reihenfolge in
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
  Abs 1 Satz 3 lässt öffentlich-rechtliche Schutzvorschriften unberührt; bei `baumschutzvorschrift = true`
  (und Eingriff in den Grund) gibt das Modell „Baumschutz prüfen“ aus (bei der Voreinstellung
  `baumschutzvorschrift = false` wird angenommen, es greife keine Schutzvorschrift).

**Annahmen:** Die Tatbestandsmerkmale (örtliches Maß, wesentliche Beeinträchtigung, Maß des Abs 2,
Unzumutbarkeit) sind Wertungsparameter (`Grundlagen.Wertung.Wertung`, Voreinstellung `offen`); mangelhafte
Beschaffenheit und Sorgfalt bei § 1319 sind Pflichtparameter ohne Voreinstellung. Das Modell entscheidet sie
nicht.

## Wertungen (AP 177)

Die vier Wertungsfelder zu § 364 Abs 2 und 3 ABGB sind `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`)
mit Voreinstellung `offen`: `Immission.ueberOertlichemMass`, `Immission.wesentlicheBeeintraechtigung`,
`Baum.ueberMassDesAbs2` und `Baum.unzumutbar`.

`ueberMassUndWesentlich` und `lichtUntersagbar` rechnen nach Kleene (`Wertung.und`). Fehlt eine
Voraussetzung (`nein`), steht `dulden` (ohne unzulässige Zuleitung) bzw. `lichtUntersagbar = nein` auch
bei offener anderer Wertung fest (Abs 2: RS0010587; Abs 3: schon nach dem Wortlaut „und“); ebenso erzwingt
eine unzulässige unmittelbare Zuleitung `unterlassung` unabhängig von den Wertungen des § 364 Abs 2 Satz 1
(`zuleitung_immer_unterlassung`). Hängt das Ergebnis von einer noch nicht entschiedenen Wertung ab, liefert
`anspruchBeiImmission` den eigenen Offen-Ausgang `Anspruch.immissionOffen` und `lichtUntersagbar` liefert
`offen`, nie `dulden`, `unterlassung`, `nurSchadenersatz` oder `ja` (`anspruchBeiImmission_bestimmt_bleibt`,
`anspruchBeiImmission_offen`, `lichtUntersagbar_mono`, `lichtUntersagbar_bestimmt_bleibt`).

**Verbleibende `Bool`-Felder und ihre Voreinstellungsrichtung:**
* `Immission.unmittelbareZuleitung : Bool := false` (Tatsachenparameter zu § 364 Abs 2 Satz 2, RS0010635;
  Voreinstellung `false` = permissiv für den Einwirkenden, es wird keine unmittelbare Zuleitung angenommen).
* `Immission.besondererRechtstitel : Bool := false` (Tatsachenparameter zu § 364 Abs 2 Satz 2;
  Voreinstellung `false` = streng gegen den Zuleitenden, es wird kein besonderer Rechtstitel angenommen).
* `Immission.genehmigteAnlage : Bool := false` (Tatsachen- und Wertungsparameter zu § 364a, einschließlich
  analoger Fälle nach RS0010668 und RS0130587; Voreinstellung `false` = streng gegen den Einwirkenden, keine
  Anwendung des § 364a angenommen).
* `Baum.entzugVonLichtOderLuft : Bool := false` (Tatsachenparameter zu § 364 Abs 3; Voreinstellung `false`
  = permissiv für den Baumeigentümer, es wird kein Entzug von Licht oder Luft angenommen).
* `Baum.wurzelnDringenEin : Bool := false` und `Baum.aesteHaengenUeber : Bool := false` (Tatsachenparameter
  zu § 422 Abs 1; Voreinstellung `false` = streng gegen den Nachbarn, kein Eingriff und daher kein
  Schnittrecht angenommen).
* `Baum.baumschutzvorschrift : Bool := false` (Rechtslagenparameter zu § 422 Abs 1 Satz 3; Voreinstellung
  `false` = permissiv für das Abschneiden, keine entgegenstehende Baumschutzvorschrift angenommen).
* Pflichtparameter ohne Voreinstellung: `Bauwerksschaden` (`einsturzOderAbloesung`,
  `folgeMangelhafterBeschaffenheit`, `sorgfaltBewiesen`), `kostenAnteilBaumeigentuemer` /
  `kostenAnteilBeeintraechtigter` (`schadenEntstandenOderDroht`), `eigentumsausuebungZulaessig`
  (`greiftInRechteDritterEin`, `uebertrittGesetzlicheSchranke`).

## Schlichtung (Art III ZivRÄG 2004)

Gelesen am 30. Dezember 2026 im Bundesgesetzblatt (BGBl I Nr. 91/2003, Art III und IV, keine NOR in `stand/`, weil die Bestimmung nicht als konsolidierte Fassung im RIS gefunden wurde). Z 1 (eigene Wiedergabe): ‚Vor einer Klage wegen Entzugs von Licht oder Luft durch fremde Bäume oder Pflanzen ist zur gütlichen Einigung eine Schlichtungsstelle zu befassen, ein Antrag nach § 433 Abs 1 ZPO zu stellen oder, wenn der Eigentümer der Pflanzen einverstanden ist, ein Mediator zu befassen; die Klage ist nur zulässig, wenn nicht längstens binnen drei Monaten ab Einleitung eine Einigung erzielt worden ist.‘ Die Kosten trägt nach Z 3 zunächst, wer die Einigung angestrebt hat; nach Z 4 hat der Kläger die Bestätigung beizulegen (`klageLichtZulaessig`, `klageLicht_braucht_schlichtung`).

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

-- Modultabelle: §§ 353, 354, 364, 364a, 422, 1319 ABGB | `baum_licht_enger_als_immission`, `genehmigte_anlage_nur_schaden`, `kosten_summe`, `schnitt_baumschutz_geht_vor`, `anspruchBeiImmission_bestimmt_bleibt`, `lichtUntersagbar_bestimmt_bleibt` (verbleibende `Bool` mit Voreinstellung `false`: `ABGB.Nachbarrecht.Immission.unmittelbareZuleitung` und `ABGB.Nachbarrecht.Baum.entzugVonLichtOderLuft` sowie Rechtslagenparameter `ABGB.Nachbarrecht.Baum.baumschutzvorschrift` permissiv; `ABGB.Nachbarrecht.Immission.besondererRechtstitel`, `ABGB.Nachbarrecht.Baum.wurzelnDringenEin`, `ABGB.Nachbarrecht.Baum.aesteHaengenUeber` sowie Tatsachen- und Wertungsparameter `ABGB.Nachbarrecht.Immission.genehmigteAnlage` streng)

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

/-- Der Sachverhalt einer Einwirkung vom Nachbargrund (§ 364 Abs 2 und § 364a). Die beiden
    Wertungsmerkmale des § 364 Abs 2 Satz 1 sind `Grundlagen.Wertung.Wertung` mit Voreinstellung `offen`. -/
structure Immission where
  /-- Art der Einwirkung (§ 364 Abs 2 Satz 1). -/
  art : Einwirkung := .geraeusch
  /-- „das nach den örtlichen Verhältnissen gewöhnliche Maß überschreiten“ (Wertung, Voreinstellung
      `offen`). -/
  ueberOertlichemMass : Grundlagen.Wertung.Wertung := .offen
  /-- „die ortsübliche Benutzung des Grundstückes wesentlich beeinträchtigen“ (Wertung, Voreinstellung
      `offen`). -/
  wesentlicheBeeintraechtigung : Grundlagen.Wertung.Wertung := .offen
  /-- „Unmittelbare Zuleitung“ (§ 364 Abs 2 Satz 2); nach RS0010635 eine Einwirkung durch eine
      Veranstaltung, die gerade in Richtung auf das Nachbargrundstück ursächlich ist (Tatsachenparameter,
      Voreinstellung `false` = permissiv für den Einwirkenden). -/
  unmittelbareZuleitung : Bool := false
  /-- „besonderer Rechtstitel“ für die Zuleitung (etwa eine Dienstbarkeit; Tatsachenparameter,
      Voreinstellung `false` = streng gegen den Zuleitenden). -/
  besondererRechtstitel : Bool := false
  /-- Verursacht durch eine Bergwerksanlage, eine behördlich genehmigte Anlage oder eine analoge Lage
      (§ 364a, RS0010668, RS0130587; Tatsachen- und Wertungsparameter, Voreinstellung `false` = streng gegen
      den Einwirkenden). -/
  genehmigteAnlage : Bool := false
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Immission`: `i'` verfeinert `i`, wenn die beiden Wertungen verfeinert werden
    und alle Tatsachenfelder gleich bleiben. -/
def Immission.Verfeinert (i i' : Immission) : Prop :=
  i.art = i'.art ∧
  Grundlagen.Wertung.Wertung.Verfeinert i.ueberOertlichemMass i'.ueberOertlichemMass ∧
  Grundlagen.Wertung.Wertung.Verfeinert i.wesentlicheBeeintraechtigung i'.wesentlicheBeeintraechtigung ∧
  i.unmittelbareZuleitung = i'.unmittelbareZuleitung ∧
  i.besondererRechtstitel = i'.besondererRechtstitel ∧
  i.genehmigteAnlage = i'.genehmigteAnlage

/-- Was der Gestörte verlangen kann. -/
inductive Anspruch where
  /-- Untersagung (Unterlassung) der Einwirkung (§ 364 Abs 2 oder 3). In `anspruchBeiImmission` wirken
      die `Bool`-Voreinstellungen `unmittelbareZuleitung := false` (keine Zuleitung),
      `besondererRechtstitel := false` (kein Rechtstitel bei Zuleitung) und `genehmigteAnlage := false`
      (kein Fall des § 364a) mit. -/
  | unterlassung
  /-- Nur Ersatz des zugefügten Schadens in Geld, keine Untersagung (§ 364a). Setzt voraus, dass
      `genehmigteAnlage := true` gesetzt ist (Voreinstellung `false` nimmt keinen § 364a an) und keine
      unzulässige unmittelbare Zuleitung vorliegt (Voreinstellungen `unmittelbareZuleitung := false`,
      `besondererRechtstitel := false`). -/
  | nurSchadenersatz
  /-- Kein Anspruch nach § 364 Abs 2 oder 3: die Einwirkung ist zu dulden (andere Ansprüche,
      etwa Schadenersatz nach den §§ 1293 ff, sind damit nicht ausgeschlossen). Hängt in
      `anspruchBeiImmission` an den `Bool`-Voreinstellungen `unmittelbareZuleitung := false` (keine
      unmittelbare Zuleitung), `besondererRechtstitel := false` und `genehmigteAnlage := false`. -/
  | dulden
  /-- Keine unzulässige unmittelbare Zuleitung, aber ob die Einwirkung das örtlich gewöhnliche Maß
      überschreitet und die ortsübliche Benutzung wesentlich beeinträchtigt (`ueberMassUndWesentlich`), ist
      offen (AP 177). -/
  | immissionOffen
  deriving DecidableEq, Repr

/-- Ist das Ergebnis von `anspruchBeiImmission` offen? -/
def Anspruch.istOffen : Anspruch → Prop
  | .immissionOffen => True
  | _ => False

instance (a : Anspruch) : Decidable a.istOffen := by
  cases a <;> unfold Anspruch.istOffen <;> infer_instance

/-- § 364 Abs 2 Satz 1 ABGB: Das Maß ist überschritten und die ortsübliche Benutzung wesentlich
    beeinträchtigt (Kleene-„und“). -/
def ueberMassUndWesentlich (i : Immission) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und i.ueberOertlichemMass i.wesentlicheBeeintraechtigung

/-- **Satz (Monotonie von `ueberMassUndWesentlich`, AP 177).** -/
theorem ueberMassUndWesentlich_mono {i i' : Immission} (h : i.Verfeinert i') :
    Grundlagen.Wertung.Wertung.Verfeinert (ueberMassUndWesentlich i) (ueberMassUndWesentlich i') :=
  Grundlagen.Wertung.Wertung.und_mono h.2.1 h.2.2.1

/-- § 364 Abs 2 Satz 2 ABGB: „Unmittelbare Zuleitung ist ohne besonderen Rechtstitel unter allen
    Umständen unzulässig.“ -/
def zuleitungUnzulaessig (i : Immission) : Bool :=
  i.unmittelbareZuleitung && !i.besondererRechtstitel

/-- §§ 364 Abs 2, 364a ABGB: Anspruch des Nachbarn bei einer Einwirkung. Unmittelbare Zuleitung
    ohne Rechtstitel ist nach dem Wortlaut („unter allen Umständen“) immer zu untersagen. Sonst
    gilt: Überschreitet die Einwirkung das Maß und beeinträchtigt wesentlich (`ja`), so gibt es bei einer
    genehmigten Anlage nur Schadenersatz (§ 364a), sonst Unterlassung; ist mindestens eine der beiden
    Wertungen `nein`, ist die Einwirkung zu dulden; ist `ueberMassUndWesentlich` offen, folgt
    `Anspruch.immissionOffen`. Die drei `Bool`-Felder von `Immission` haben entscheidende Voreinstellungen:
    `unmittelbareZuleitung := false` (keine unmittelbare Zuleitung), `besondererRechtstitel := false` (kein
    besonderer Rechtstitel) und `genehmigteAnlage := false` (kein Fall des § 364a). -/
def anspruchBeiImmission (i : Immission) : Anspruch :=
  if zuleitungUnzulaessig i then .unterlassung
  else match ueberMassUndWesentlich i with
  | .ja => if i.genehmigteAnlage then .nurSchadenersatz else .unterlassung
  | .nein => .dulden
  | .offen => .immissionOffen

/-- **Satz (bestimmt bleibt bestimmt, `anspruchBeiImmission`, AP 177):** Steht der Anspruch bei einer
    Immission schon fest (kein `immissionOffen`), so bleibt er bei jeder Verfeinerung der Wertungen
    gleich. -/
theorem anspruchBeiImmission_bestimmt_bleibt {i i' : Immission} (h : i.Verfeinert i')
    (hb : ¬ (anspruchBeiImmission i).istOffen) : anspruchBeiImmission i' = anspruchBeiImmission i := by
  have hm := ueberMassUndWesentlich_mono h
  obtain ⟨_, _, _, hz, ht, hg⟩ := h
  unfold anspruchBeiImmission zuleitungUnzulaessig at hb ⊢
  rw [← hz, ← ht, ← hg]
  generalize (i.unmittelbareZuleitung && !i.besondererRechtstitel) = zul at hb ⊢
  generalize h1 : ueberMassUndWesentlich i = w1 at hm hb ⊢
  generalize h2 : ueberMassUndWesentlich i' = w2 at hm ⊢
  cases zul <;> cases w1 <;> cases w2 <;> cases i.genehmigteAnlage <;>
    simp_all [Grundlagen.Wertung.Wertung.Verfeinert, Anspruch.istOffen]

/-- **Satz (offene Immissionswertung ohne Zuleitung ergibt `immissionOffen`, AP 177):** Ohne unzulässige
    unmittelbare Zuleitung liefert ein offenes `ueberMassUndWesentlich` zwingend `immissionOffen` (nie
    `dulden`, `unterlassung` oder `nurSchadenersatz`). -/
theorem anspruchBeiImmission_offen (i : Immission) (hz : zuleitungUnzulaessig i = false)
    (ho : ueberMassUndWesentlich i = .offen) : anspruchBeiImmission i = .immissionOffen := by
  simp [anspruchBeiImmission, hz, ho]

/-- Sachverhalt eines Baums oder einer anderen Pflanze auf dem Nachbargrund. Die beiden Wertungsmerkmale
    des § 364 Abs 3 (`ueberMassDesAbs2` und `unzumutbar`) sind `Grundlagen.Wertung.Wertung` mit
    Voreinstellung `offen`. -/
structure Baum where
  /-- Entzieht Licht oder Luft (Tatsachenparameter, Voreinstellung `false` = permissiv für den
      Baumeigentümer). -/
  entzugVonLichtOderLuft : Bool := false
  /-- „das Maß des Abs. 2 überschreiten“ (Wertung, Voreinstellung `offen`). -/
  ueberMassDesAbs2 : Grundlagen.Wertung.Wertung := .offen
  /-- Unzumutbare Beeinträchtigung der Benutzung des Grundstücks (Wertung, Voreinstellung `offen`). -/
  unzumutbar : Grundlagen.Wertung.Wertung := .offen
  /-- Wurzeln dringen in den Boden ein (Tatsachenparameter, Voreinstellung `false` = streng gegen den
      Nachbarn). -/
  wurzelnDringenEin : Bool := false
  /-- Äste hängen über den Luftraum (Tatsachenparameter, Voreinstellung `false` = streng gegen den
      Nachbarn). -/
  aesteHaengenUeber : Bool := false
  /-- Es gibt eine Baumschutz- oder ähnliche Vorschrift (Bund oder Land), die den Baum erfasst
      (Rechtslagenparameter, Voreinstellung `false` = permissiv für das Abschneiden). -/
  baumschutzvorschrift : Bool := false
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Baum`: `b'` verfeinert `b`, wenn die beiden Wertungen verfeinert werden und
    alle Tatsachenfelder gleich bleiben. -/
def Baum.Verfeinert (b b' : Baum) : Prop :=
  b.entzugVonLichtOderLuft = b'.entzugVonLichtOderLuft ∧
  Grundlagen.Wertung.Wertung.Verfeinert b.ueberMassDesAbs2 b'.ueberMassDesAbs2 ∧
  Grundlagen.Wertung.Wertung.Verfeinert b.unzumutbar b'.unzumutbar ∧
  b.wurzelnDringenEin = b'.wurzelnDringenEin ∧
  b.aesteHaengenUeber = b'.aesteHaengenUeber ∧
  b.baumschutzvorschrift = b'.baumschutzvorschrift

/-- § 364 Abs 3 ABGB: Der Entzug von Licht oder Luft durch Bäume kann untersagt werden, wenn er das
    Maß des Abs 2 überschreitet und zu einer unzumutbaren Beeinträchtigung führt (Kleene-„und“). Die
    Tatsachen-Voreinstellung `entzugVonLichtOderLuft := false` nimmt keinen Entzug an und führt dann auch
    bei offenen Wertungen zu `.nein`; öffentlich-rechtliche Schutzvorschriften nach § 364 Abs 3 Satz 2
    bleiben unberührt und werden hier nicht geprüft (anders als bei `anspruchBeiImmission` gehen die
    `Immission`-Annahmen `unmittelbareZuleitung := false`, `besondererRechtstitel := false` und
    `genehmigteAnlage := false` hier nicht ein). -/
def lichtUntersagbar (b : Baum) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und
    (Grundlagen.Wertung.Wertung.ofBool b.entzugVonLichtOderLuft)
    (Grundlagen.Wertung.Wertung.und b.ueberMassDesAbs2 b.unzumutbar)

/-- **Satz (Monotonie von `lichtUntersagbar`, AP 177).** -/
theorem lichtUntersagbar_mono {b b' : Baum} (h : b.Verfeinert b') :
    Grundlagen.Wertung.Wertung.Verfeinert (lichtUntersagbar b) (lichtUntersagbar b') := by
  obtain ⟨he, hm, hu, _, _, _⟩ := h
  unfold lichtUntersagbar
  rw [he]
  exact Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _)
    (Grundlagen.Wertung.Wertung.und_mono hm hu)

/-- **Satz (bestimmt bleibt bestimmt, `lichtUntersagbar`, AP 177):** Steht `lichtUntersagbar b` schon als
    `ja` oder `nein` fest, bleibt es bei jeder Verfeinerung der Wertungen gleich. -/
theorem lichtUntersagbar_bestimmt_bleibt {b b' : Baum} (h : b.Verfeinert b')
    (hb : lichtUntersagbar b ≠ .offen) : lichtUntersagbar b' = lichtUntersagbar b :=
  (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (lichtUntersagbar_mono h) hb).symm

/-- **Satz (offene §-364-Abs-3-Wertung erlaubt nie `ja`, AP 177):** Ist `ueberMassDesAbs2` oder
    `unzumutbar` offen, liefert `lichtUntersagbar` nie `ja`. -/
theorem lichtUntersagbar_offen_nie_ja (b : Baum)
    (ho : b.ueberMassDesAbs2 = .offen ∨ b.unzumutbar = .offen) :
    lichtUntersagbar b ≠ .ja := by
  unfold lichtUntersagbar
  cases he : b.entzugVonLichtOderLuft <;> cases hm : b.ueberMassDesAbs2 <;> cases hu : b.unzumutbar <;>
    simp_all [Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool]

/-- Ergebnis des Schneidens nach § 422 Abs 1 ABGB. -/
inductive Schnitt where
  /-- Weder Wurzeln dringen ein noch hängen Äste über: § 422 Abs 1 gibt hier kein Recht. -/
  | keinEingriffInDenGrund
  /-- Die Selbsthilfe ist möglich, aber nur fachgerecht und die Pflanze möglichst schonend. Bei
      `baumschutzvorschrift = false` (Voreinstellung) wird dabei angenommen, es greife keine
      Baumschutzvorschrift von Bund oder Land (§ 422 Abs 1 Satz 3; das ist nicht geprüft). -/
  | erlaubtFachgerechtUndSchonend
  /-- Eine Baumschutzvorschrift bleibt „unberührt“ (§ 422 Abs 1 Satz 3): ob geschnitten werden darf,
      ist nach diesem öffentlichen Recht zu prüfen, nicht modelliert. -/
  | baumschutzPruefen
  deriving DecidableEq, Repr

/-- § 422 Abs 1 ABGB: Darf der Nachbar die eindringenden Wurzeln entfernen und überhängende Äste
    abschneiden? Bei `baumschutzvorschrift = false` (Voreinstellung) wird angenommen, es greife keine
    Baumschutzvorschrift von Bund oder Land (§ 422 Abs 1 Satz 3; das ist nicht geprüft);
    `wurzelnDringenEin` und `aesteHaengenUeber` stehen voreingestellt auf `false` (kein Eingriff). -/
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

/-- § 364 Abs 3 ABGB: Wo Bäume untersagt werden können (`ja`), ist das Maß des Abs 2 überschritten (`ja`). -/
theorem baum_untersagbar_impliziert_ueber_mass (b : Baum) (h : lichtUntersagbar b = .ja) :
    b.ueberMassDesAbs2 = .ja := by
  unfold lichtUntersagbar at h
  cases he : b.entzugVonLichtOderLuft <;> cases hm : b.ueberMassDesAbs2 <;> cases hu : b.unzumutbar <;>
    simp_all [Grundlagen.Wertung.Wertung.und, Grundlagen.Wertung.Wertung.ofBool]

/-- § 364 Abs 3 mit Abs 2 ABGB: Abs 3 verlangt mehr als Abs 2 (zusätzlich Unzumutbarkeit). Ist ein
    Baum nicht unzumutbar (`nein`), ist der Entzug nicht untersagbar (`nein`), auch wenn Maß und
    Wesentlichkeit nach Abs 2 für eine gleich starke Einwirkung vorlägen (`ja`). -/
theorem baum_licht_enger_als_immission :
    lichtUntersagbar { entzugVonLichtOderLuft := true, ueberMassDesAbs2 := .ja,
                       unzumutbar := .nein } = .nein ∧
    anspruchBeiImmission { ueberOertlichemMass := .ja, wesentlicheBeeintraechtigung := .ja }
      = .unterlassung := by
  decide

/-- § 364a ABGB: Bei einer genehmigten Anlage, die das Maß überschreitet und wesentlich beeinträchtigt
    (`ja`), gibt es nie Unterlassung (außer bei unmittelbarer Zuleitung ohne Rechtstitel, siehe
    `anspruchBeiImmission`), sondern nur Schadenersatz. -/
theorem genehmigte_anlage_nur_schaden (i : Immission) (h1 : i.genehmigteAnlage = true)
    (h2 : ueberMassUndWesentlich i = .ja) (h3 : zuleitungUnzulaessig i = false) :
    anspruchBeiImmission i = .nurSchadenersatz := by
  simp [anspruchBeiImmission, h1, h2, h3]

/-- § 364 Abs 2 Satz 2 ABGB: Unmittelbare Zuleitung ohne Rechtstitel ist immer zu untersagen,
    auch bei einer genehmigten Anlage, unterhalb des gewöhnlichen Maßes und bei offenen Wertungen. -/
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

/-- Alle vier Ausgänge von `Anspruch`: Lärm über dem Maß und wesentlich (`unterlassung`), ebenso von
    einer genehmigten Anlage (`nurSchadenersatz`), Lärm nicht wesentlich beeinträchtigend (`dulden`, auch
    bei offenem örtlichem Maß), offene Wertungen (`immissionOffen`); dazu Zuleitung ohne und mit
    Rechtstitel. -/
theorem anspruch_ausgaenge :
    anspruchBeiImmission { ueberOertlichemMass := .ja, wesentlicheBeeintraechtigung := .ja }
      = .unterlassung ∧
    anspruchBeiImmission { ueberOertlichemMass := .ja, wesentlicheBeeintraechtigung := .ja,
                           genehmigteAnlage := true } = .nurSchadenersatz ∧
    anspruchBeiImmission { ueberOertlichemMass := .ja, wesentlicheBeeintraechtigung := .nein }
      = .dulden ∧
    anspruchBeiImmission { wesentlicheBeeintraechtigung := .nein } = .dulden ∧
    anspruchBeiImmission {} = .immissionOffen ∧
    anspruchBeiImmission { ueberOertlichemMass := .ja } = .immissionOffen ∧
    anspruchBeiImmission { art := .abwaesser, unmittelbareZuleitung := true } = .unterlassung ∧
    anspruchBeiImmission { art := .abwaesser, unmittelbareZuleitung := true,
                           besondererRechtstitel := true, ueberOertlichemMass := .nein } = .dulden ∧
    anspruchBeiImmission { art := .abwaesser, unmittelbareZuleitung := true,
                           besondererRechtstitel := true } = .immissionOffen := by
  decide

/-- Alle Ausgänge von `Schnitt` und alle drei `Wertung`-Ausgänge von `lichtUntersagbar`. -/
theorem schnitt_ausgaenge :
    schnittErlaubnis { aesteHaengenUeber := true } = .erlaubtFachgerechtUndSchonend ∧
    schnittErlaubnis { wurzelnDringenEin := true } = .erlaubtFachgerechtUndSchonend ∧
    schnittErlaubnis { aesteHaengenUeber := true, baumschutzvorschrift := true } = .baumschutzPruefen ∧
    schnittErlaubnis {} = .keinEingriffInDenGrund ∧
    lichtUntersagbar { entzugVonLichtOderLuft := true, ueberMassDesAbs2 := .ja,
                       unzumutbar := .ja } = .ja ∧
    lichtUntersagbar { entzugVonLichtOderLuft := true, ueberMassDesAbs2 := .ja } = .offen ∧
    lichtUntersagbar { entzugVonLichtOderLuft := true, unzumutbar := .nein } = .nein ∧
    lichtUntersagbar {} = .nein := by
  decide

/-- `anspruchBeiImmission_bestimmt_bleibt` angewendet — Zweige `unterlassung` (unmittelbare Zuleitung bei
    offenen Wertungen) und `dulden` (`ueberOertlichemMass = nein` bei offener Wesentlichkeit). -/
example :
    let i1 : Immission := { art := .abwaesser, unmittelbareZuleitung := true }
    anspruchBeiImmission { i1 with ueberOertlichemMass := .nein } = anspruchBeiImmission i1 ∧
    anspruchBeiImmission { ueberOertlichemMass := .nein, wesentlicheBeeintraechtigung := .ja } =
    anspruchBeiImmission { ueberOertlichemMass := .nein } :=
  ⟨anspruchBeiImmission_bestimmt_bleibt
    ⟨rfl, Grundlagen.Wertung.Wertung.offen_verfeinert _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl, rfl, rfl⟩ (by decide),
   anspruchBeiImmission_bestimmt_bleibt
    ⟨rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _,
     Grundlagen.Wertung.Wertung.offen_verfeinert _, rfl, rfl, rfl⟩ (by decide)⟩

/-- `lichtUntersagbar_bestimmt_bleibt` angewendet (Nicht-Leerheit: `unzumutbar = nein` entscheidet bei
    offenem `ueberMassDesAbs2`, ebenso fehlender Entzug bei beiden offenen Wertungen). -/
example :
    lichtUntersagbar { entzugVonLichtOderLuft := true, ueberMassDesAbs2 := .ja, unzumutbar := .nein } =
    lichtUntersagbar { entzugVonLichtOderLuft := true, unzumutbar := .nein } ∧
    lichtUntersagbar { entzugVonLichtOderLuft := false, ueberMassDesAbs2 := .ja, unzumutbar := .ja } =
    lichtUntersagbar { entzugVonLichtOderLuft := false } :=
  ⟨lichtUntersagbar_bestimmt_bleibt
    ⟨rfl, Grundlagen.Wertung.Wertung.offen_verfeinert _,
     Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl, rfl, rfl⟩ (by decide),
   lichtUntersagbar_bestimmt_bleibt
    ⟨rfl, Grundlagen.Wertung.Wertung.offen_verfeinert _,
     Grundlagen.Wertung.Wertung.offen_verfeinert _, rfl, rfl, rfl⟩ (by decide)⟩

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

/-! ## Schlichtung vor der Klage wegen Licht oder Luft (Art III ZivRÄG 2004) -/

/-- Art III Z 1 ZivRÄG 2004 (BGBl I Nr. 91/2003, in Kraft seit 1. Juli 2004): die Zeitspanne nach der Einleitung von Schlichtung, Antrag nach § 433 Abs 1 ZPO oder Mediation, in der eine gütliche Einigung erzielt worden sein kann: „drei Monate“. -/
def schlichtungMonate : Nat := 3

/-- Art III Z 1 ZivRÄG 2004: Ist die Klage wegen Entzugs von Licht oder Luft (§ 364 Abs 3) zulässig? Vorausgesetzt ist, dass ein Schlichtungsweg eingeleitet wurde (Schlichtungsstelle, Antrag nach § 433 Abs 1 ZPO oder, mit Einverständnis des Pflanzeneigentümers, Mediator), dass seither mindestens `schlichtungMonate` volle Monate vergangen sind (so OGH 4 Ob 196/07p, ECLI:AT:OGH0002:2007:RS0122901: »das Verstreichen eines Zeitraums von drei Monaten seither ohne eine gütliche Einigung«) und dass keine Einigung erzielt wurde. Ob schon ein früher gescheiterter Versuch genügt, ist nicht entschieden (Lesart: nein). -/
def klageLichtZulaessig (schlichtungEingeleitet einigungErzielt : Bool) (monateSeitEinleitung : Nat) : Bool :=
  schlichtungEingeleitet && !einigungErzielt && decide (schlichtungMonate ≤ monateSeitEinleitung)

/-- **Satz:** Ohne eingeleiteten Schlichtungsweg und nach weniger als drei Monaten ist die Klage nie zulässig, mit Einigung auch nicht. -/
theorem klageLicht_braucht_schlichtung (e : Bool) (m : Nat) :
    klageLichtZulaessig false e m = false ∧ klageLichtZulaessig true true m = false ∧
    (m < schlichtungMonate → klageLichtZulaessig true e m = false) := by
  refine ⟨by simp [klageLichtZulaessig], by simp [klageLichtZulaessig], fun h => ?_⟩
  have : ¬ schlichtungMonate ≤ m := by omega
  simp [klageLichtZulaessig, this]

/-- **Beispiel:** Genau drei Monate ohne Einigung genügen, zwei nicht. -/
theorem klageLicht_grenze :
    klageLichtZulaessig true false 3 = true ∧ klageLichtZulaessig true false 2 = false ∧ schlichtungMonate = 3 := by
  decide

end AustrianLawLean.ABGB.Nachbarrecht
