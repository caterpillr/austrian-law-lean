import AustrianLawLean.StGG.Grundrechte

/-!
# Erwerbsfreiheit und Berufswahl (Art 6 und Art 18 StGG)

Fassung: RIS, 11. Dezember 2026, CC BY 4.0. Staatsgrundgesetz über die allgemeinen Rechte der Staatsbürger
(Gesetzesnummer 10000006): Art 6 `NOR12000062`, Art 18 `NOR12000057`. Die Freizügigkeitsteile von Art 6 Abs 1 (Aufenthalt und
Wohnsitz) stehen in `StGG/Freizuegigkeit.lean`; das Eigentum in `StGG/Eigentum.lean`.

Zitate (Wortlaut aus dem RIS):
* **Art 6 Abs 1 StGG:** „Jeder Staatsbürger kann an jedem Orte des Staatsgebietes seinen Aufenthalt und Wohnsitz nehmen,
  Liegenschaften jeder Art erwerben und über dieselben frei verfügen, sowie unter den gesetzlichen Bedingungen jeden Erwerbszweig
  ausüben.“
* **Art 6 Abs 2 StGG:** „Für die todte Hand sind Beschränkungen des Rechtes, Liegenschaften zu erwerben und über sie zu
  verfügen, im Wege des Gesetzes aus Gründen des öffentlichen Wohles zulässig.“
* **Art 18 StGG:** „Es steht Jedermann frei, seinen Beruf zu wählen und sich für denselben auszubilden, wie und wo er will.“

Quelle der Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gelesen sind die Rechtssätze (Abfragen `ris.py judikatur "StGG Art6" --gericht Vfgh` und `"StGG Art18"`); die Volltexte der
Erkenntnisse sind nicht gelesen.

* **Wechselseitiger Bezug von Art 6 und Art 18; Erwerbsantritt und Erwerbsausübung.** VfGH G79/87 (1. 3. 1988, VfSlg 11.625,
  ECLI:AT:VFGH:1988:G79.1987), Schrottlenkungsgesetz 1985: Der VfGH hat „für gesetzliche Regelungen, die den Zugang zu einem Beruf
  (also den Erwerbsantritt) beschränken, wegen des dadurch bewirkten, besonders gravierenden Eingriffs […] einen geringeren
  rechtspolitischen Gestaltungsspielraum des Gesetzgebers angenommen als für Vorschriften, die lediglich die Berufsausübung
  betreffen“. Aus dem „wechselseitigen Bezug der beiden grundrechtlichen Gewährleistungen“ sei zu schließen, „daß gesetzliche
  Regelungen, die weitere Bewerber aus nicht in deren Person gelegenen Gründen von einem bestimmten Beruf ausschließen, […] vom
  Gesetzesvorbehalt des Art6 StGG verfahrensrechtlich nur dann gedeckt sind, wenn öffentliche Interessen diese Einschränkung
  gebieten“. Zitiert wird VfSlg 4011/1961: Art 18 verbiete nicht, „daß durch gesetzliche Vorschriften für die Antretung gewisser
  Berufe bestimmte Voraussetzungen aufgestellt werden, zumal ja Art6 StGG die Freiheit der Erwerbsbetätigung nur unter den
  gesetzlichen Bedingungen gewährleistet“. Der Rechtssatz hält die ordnungsgemäße Schrottentsorgung für ein öffentliches Interesse,
  sieht aber die Nichtzulassung weiterer Werkbelieferungshändler nicht als „geeignetes, zur Zielerreichung adäquates und auch sonst
  sachlich zu rechtfertigendes Mittel“.
* **Ziele und Konkurrenzschutz.** VfGH G49/2013 (27. 11. 2013, VfSlg 19.814, ECLI:AT:VFGH:2013:G49.2013), § 94 Z 20 GewO 1994
  (Berufsfotograf als reglementiertes Gewerbe, aufgehoben): § 94 Z 20 regle „nicht bloß die Erwerbsausübung, sondern auch den
  Erwerbsantritt“, daher sei „der rechtspolitische Gestaltungsspielraum des Gesetzgebers […] insoweit geringer“. Ziele
  reglementierter Gewerbe seien „der Schutz vor Gefahren für die Gesundheit und Sicherheit sowie der Schutz der Konsumenten“; sie
  „liegen im öffentlichen Interesse“. Die Regelung sei aber „unter Berücksichtigung der Gegenüberstellung der Schwere des Eingriffs
  mit dem Gewicht der ihn rechtfertigenden Gründe nicht verhältnismäßig“. Und: „Das Ziel eines (bloßen) Konkurrenzschutzes kann
  für sich genommen nicht als legitimes öffentliches Interesse angesehen werden“ (mit Verweis auf VfSlg 16538/2002).
* **Erwerbsausübung.** VfGH V75/2019 ua, G207/2019 ua (3. 3. 2021, VfSlg 20.445, ECLI:AT:VFGH:2021:V75.2019), Apothekenvorbehalt:
  Gesundheits- und Konsumentenschutz, der Schutz von Kindern und Jugendlichen und die Heilmittelversorgung seien „legitime
  öffentliche Interessen“, die „eine Beschränkung der Erwerbsausübungsfreiheit rechtfertigen können“; die Anträge wurden abgewiesen.
* **Ärzte-Wohlfahrtsfonds.** VfGH E3591/2025 (29. 9. 2026, ECLI:AT:VFGH:2026:E3591.2025): Ablehnung der Behandlung der Beschwerde
  (Art 144 Abs 2 B-VG, keine Sachentscheidung) gegen die Höhe der Altersversorgungsleistungen, die Pensionssicherungsbeiträge nach
  § 109 Abs 8 ÄrzteG 1998 und der Satzung des Wohlfahrtsfonds der Ärztekammer für Tirol (höchstens 20 vH der Versorgungsleistung);
  der Eingriff in erworbene Versorgungsleistungen habe nicht hohe Intensität, sei „gerechtfertigt und verhältnismäßig“. Das betrifft
  Art 5 StGG und Art 1 des 1. ZP (Eigentum), nicht die Erwerbsfreiheit (Praxisfall 32).
* **Abs 2 (tote Hand):** Im RIS findet sich kein Rechtssatz des VfGH zur „todten Hand“ (Suchworte „todte Hand“, Abfrage vom 11. 12. 2026,
  0 Treffer); der Wortlaut ist nur zitiert, nicht modelliert.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Das Modell verwendet das Schema `EMRK.Eingriff.pruefe` über `StGG.Grundrechte.pruefeStGG`. Schutzbereich (ein „Erwerbszweig“, Beruf oder Ausbildung),
gesetzliche Grundlage, Zielverfolgung und Verhältnismäßigkeit sind `Wertung` mit der Voreinstellung `offen`; die Eingriffsart
(Antritt oder Ausübung), der Personenkreis und der Eingriff sind Tatsachen.

* **Das Ziel (`zweckLegitim`).** Gesundheit, Sicherheit und Konsumentenschutz liegen im öffentlichen Interesse: `ja` (G49/2013 nennt
  Gefahrenabwehr und Konsumentenschutz beim reglementierten Gewerbe, V75/2019 den Gesundheits- und Konsumentenschutz; die Verallgemeinerung auf
  jeden Beruf ist eine **Lesart** des Modells, die Wertung gehört zum Fall). Das
  Ziel eines **bloßen** Konkurrenzschutzes „für sich genommen“ ist es nicht: `nein` (G49/2013). Jeder andere Zweck: `offen`. Das
  sagt nicht, dass eine Maßnahme verhältnismäßig ist: In G49/2013 liegt das Ziel im öffentlichen Interesse, die Maßnahme ist aber
  unverhältnismäßig (`legitimes_ziel_genuegt_nicht`). Dass der Zweck tatsächlich verfolgt wird, ist eine eigene Wertung.
* **Ausschluss aus nicht in der Person gelegenen Gründen (`Fall.gesetzlicheGrundlage`, `Fall.ausschlussAusFremdenGruenden`).**
  Nach G79/87 deckt der Gesetzesvorbehalt des Art 6 den Ausschluss weiterer Bewerber aus nicht in deren Person gelegenen Gründen nur,
  wenn öffentliche Interessen die Einschränkung gebieten; das Modell verknüpft in diesem Fall die Grundlage nach Kleene mit dem „Gebot“
  (`ausschluss_ohne_gebot_verletzt`). Welche Gründe „in der Person“ liegen, entscheidet das Modell nicht (Tatsache als Eingabe).
* **Gestaltungsspielraum (`spielraum`).** Beim Erwerbsantritt ist er geringer, bei der Ausübung (verglichen damit) größer (G79/87, G49/2013).
  Das Modell gibt das nur als Ergebnisangabe aus; es setzt die Verhältnismäßigkeit nicht herab oder herauf.

## Befunde

* **Erwerbsfreiheit ist kein schrankenloses Recht (`gesundheit_ziel_nicht_ausreichend`):** Der Gesetzesvorbehalt verlangt Grundlage, Ziel und
  Verhältnismäßigkeit; ein legitimes Ziel allein gibt nie `gerechtfertigt`.
* **Bloßer Konkurrenzschutz trägt nichts (`blosser_konkurrenzschutz_verletzt`):** Bei Schutzbereich, Eingriff und Grundlage ist ein Eingriff, der nur
  den bestehenden Betrieben vor Konkurrenz dienen soll, verletzt (kein legitimes Ziel), auch wenn die Verhältnismäßigkeit offen ist.
* **Personenkreis (`nichtstaatsbuerger_art6_nicht_betroffen`):** Art 6 gilt nach dem Wortlaut („Jeder Staatsbürger“) nur für Staatsbürger;
  Art 18 („Jedermann“) gilt für alle. Ein Nicht-Staatsbürger ist bei Art 6 `nichtBetroffen`, bei Art 18 nicht.
* **Berufswahl und Ausbildung (`berufswahl_nicht_betroffen_bei_erwerb`):** Art 18 hat eigene Schutzbereichs-Wertung; er kommt zum selben
  Ergebnis wie Art 6 nur, wenn derselbe Sachverhalt beide Schutzbereiche eröffnet.

## Spannungen

### Art 18 StGG sagt nichts über Voraussetzungen für den Berufszugang
**Art:** Ergänzung

**Wortlaut:** Art 18 StGG: „Es steht Jedermann frei, seinen Beruf zu wählen und sich für denselben auszubilden, wie und wo er will.“ Ein Gesetzesvorbehalt steht nicht im Wortlaut; Art 6 Abs 1 StGG gewährleistet die Erwerbsbetätigung „unter den gesetzlichen Bedingungen“.

**Rechtsprechung:** VfGH G79/87, 1. 3. 1988 (VfSlg 11.625), unter Verweis auf VfSlg 4011/1961: Art 18 verbiete nicht, „daß durch gesetzliche Vorschriften für die Antretung gewisser Berufe bestimmte Voraussetzungen aufgestellt werden, zumal ja Art6 StGG die Freiheit der Erwerbsbetätigung nur unter den gesetzlichen Bedingungen gewährleistet“.

**Modell:** Das Modell prüft Art 18 mit demselben Schema wie Art 6, also mit Gesetzesvorbehalt; das ist eine Lesart der Rechtsprechung (`pruefeArt18`).

### Der Gesetzesvorbehalt in Art 6 Abs 1 StGG deckt nach dem VfGH nicht jede gesetzliche Bedingung
**Art:** Einschränkung

**Wortlaut:** Art 6 Abs 1 StGG: „[…] sowie unter den gesetzlichen Bedingungen jeden Erwerbszweig ausüben.“

**Rechtsprechung:** VfGH G79/87, 1. 3. 1988 (VfSlg 11.625): Regelungen, die weitere Bewerber aus nicht in deren Person gelegenen Gründen von einem Beruf ausschließen, sind „vom Gesetzesvorbehalt des Art6 StGG verfahrensrechtlich nur dann gedeckt sind, wenn öffentliche Interessen diese Einschränkung gebieten“; VfGH G49/2013, 27. 11. 2013 (VfSlg 19.814): „Das Ziel eines (bloßen) Konkurrenzschutzes kann für sich genommen nicht als legitimes öffentliches Interesse angesehen werden“.

**Modell:** Das Modell verlangt neben der Grundlage ein legitimes Ziel und die Verhältnismäßigkeit (`pruefeArt6`) und verknüpft im Fall des Ausschlusses aus fremden Gründen die Grundlage mit dem „Gebot“ (`Fall.gesetzlicheGrundlage`).

## Nicht modelliert

* Art 6 Abs 2 (tote Hand; nur Wortlaut), Liegenschaftserwerb und freie Verfügung (Landesrecht, Grundverkehr), der Aufenthalt und Wohnsitz
  (`StGG/Freizuegigkeit.lean`).
* Welche Tätigkeit ein „Erwerbszweig“ ist, was in der Person gelegene Gründe sind, die Abwägung selbst (Eignung, Erforderlichkeit,
  Angemessenheit) und die Gewerbeordnung (`GewO/*`), das Ärztegesetz (`AerzteG/*`) und das Apothekenrecht.
* Der Grundrechtsschutz für Nicht-Staatsbürger (Unionsrecht, Staatsverträge, Art 2 StGG) und die Kammerumlagen und Pflichtbeiträge der
  Interessenvertretungen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGG.Erwerbsfreiheit

open Grundlagen.Wertung EMRK.Eingriff

/-- Antritt oder Ausübung eines Berufs: Die Rechtsprechung unterscheidet nach der Schwere des Eingriffs (G79/87, G49/2013). -/
inductive Eingriffsart where
  | erwerbsantritt
  | erwerbsausuebung
  deriving DecidableEq, Repr

/-- Der Gestaltungsspielraum des Gesetzgebers: beim Erwerbsantritt geringer, bei der Erwerbsausübung verglichen damit größer. -/
inductive Spielraum where
  | enger
  | weiter
  deriving DecidableEq, Repr

/-- Der Spielraum nach der Eingriffsart (G79/87: beim Erwerbsantritt „geringeren rechtspolitischen Gestaltungsspielraum […] als für
    Vorschriften, die lediglich die Berufsausübung betreffen“). -/
def Eingriffsart.spielraum : Eingriffsart → Spielraum
  | .erwerbsantritt => .enger
  | .erwerbsausuebung => .weiter

/-- Der Zweck einer Beschränkung der Erwerbsfreiheit, soweit die Rechtsprechung ihn bewertet hat. -/
inductive Zweck where
  | gesundheit
  | sicherheit
  | konsumentenschutz
  /-- Ein bloßer Konkurrenzschutz („für sich genommen“, G49/2013). -/
  | blosserKonkurrenzschutz
  | sonstiger
  deriving DecidableEq, Repr

/-- Ist der Zweck ein legitimes öffentliches Interesse? Gesundheit, Sicherheit und Konsumentenschutz: `ja` (G49/2013); bloßer
    Konkurrenzschutz für sich genommen: `nein` (G49/2013); jeder andere Zweck: `offen`. -/
def Zweck.legitim : Zweck → Wertung
  | .gesundheit => .ja
  | .sicherheit => .ja
  | .konsumentenschutz => .ja
  | .blosserKonkurrenzschutz => .nein
  | .sonstiger => .offen

/-- Ein Fall: Eingriffsart, Personenkreis, Tatsachen und Wertungen (alle Wertungen mit der Voreinstellung `offen`). -/
structure Fall where
  art : Eingriffsart
  /-- Ist die betroffene Person österreichische Staatsbürgerin oder österreichischer Staatsbürger (Tatsache)? -/
  staatsbuerger : Bool
  /-- Greift der Staat in die Erwerbstätigkeit ein (Tatsache)? -/
  eingriff : Bool
  /-- Werden weitere Bewerber aus nicht in deren Person gelegenen Gründen ausgeschlossen (G79/87; Tatsache als Eingabe)? -/
  ausschlussAusFremdenGruenden : Bool
  zweck : Zweck
  /-- Ist die Tätigkeit ein „Erwerbszweig“ im Sinn von Art 6 Abs 1 StGG? -/
  erwerbszweig : Wertung := .offen
  /-- Betrifft die Maßnahme die Berufswahl oder die Ausbildung im Sinn von Art 18 StGG? -/
  berufswahlOderAusbildung : Wertung := .offen
  /-- Gibt es ein Gesetz („unter den gesetzlichen Bedingungen“)? -/
  grundlage : Wertung := .offen
  /-- Gebieten öffentliche Interessen den Ausschluss (G79/87)? Nur beim Ausschluss aus fremden Gründen erheblich. -/
  gebietet : Wertung := .offen
  /-- Wird der Zweck von der Maßnahme tatsächlich verfolgt? -/
  zweckVerfolgt : Wertung := .offen
  /-- Ist die Maßnahme verhältnismäßig (Eignung, Erforderlichkeit, Gewicht der Gründe gegen Schwere des Eingriffs)? -/
  verhaeltnismaessig : Wertung := .offen

/-- Die Gesetzesgrundlage im Sinn des Gesetzesvorbehalts: Beim Ausschluss aus fremden Gründen verknüpft mit dem „Gebot“ (Kleene-`und`,
    G79/87), sonst die Grundlage selbst. -/
def Fall.gesetzlicheGrundlage (f : Fall) : Wertung :=
  if f.ausschlussAusFremdenGruenden then Wertung.und f.grundlage f.gebietet else f.grundlage

/-- Der Sachverhalt der Schablone mit dem gegebenen Schutzbereich. -/
def Fall.sachverhalt (f : Fall) (schutzbereich : Wertung) : Sachverhalt Grundrechte.Interesse :=
  { schutzbereich := schutzbereich, eingriff := Wertung.ofBool f.eingriff, gesetzlicheGrundlage := f.gesetzlicheGrundlage,
    ziel := some .oeffentlich, zielVerfolgt := Wertung.und f.zweck.legitim f.zweckVerfolgt,
    verhaeltnismaessig := f.verhaeltnismaessig }

/-- Prüfung nach Art 6 Abs 1 StGG (Erwerbsfreiheit): nur Staatsbürger. -/
def pruefeArt6 (f : Fall) : Ergebnis := Grundrechte.art6 f.staatsbuerger (f.sachverhalt f.erwerbszweig)

/-- Prüfung nach Art 18 StGG (Berufswahl, Ausbildung): jedermann; das Schema ist dasselbe (Lesart, siehe Spannungen). -/
def pruefeArt18 (f : Fall) : Ergebnis := Grundrechte.pruefeStGG false f.staatsbuerger (f.sachverhalt f.berufswahlOderAusbildung)

/-- Das Ergebnis: beide Prüfungen und der Gestaltungsspielraum. -/
structure Pruefung where
  art6 : Ergebnis
  art18 : Ergebnis
  spielraum : Spielraum
  deriving DecidableEq, Repr

/-- Die Prüfung eines Falls. -/
def pruefe (f : Fall) : Pruefung :=
  { art6 := pruefeArt6 f, art18 := pruefeArt18 f, spielraum := f.art.spielraum }

/-- Ein Beispielfall: Erwerbsantritt, Staatsbürger, Eingriff, Gesundheit als Zweck, alles Verlangte `ja` (ausgewiesen: Setzung). -/
def beispiel : Fall :=
  { art := .erwerbsantritt, staatsbuerger := true, eingriff := true, ausschlussAusFremdenGruenden := false,
    zweck := .gesundheit, erwerbszweig := .ja, berufswahlOderAusbildung := .ja, grundlage := .ja, zweckVerfolgt := .ja,
    verhaeltnismaessig := .ja }

/-- Alles bejaht: beide Rechte gerechtfertigt, der Spielraum ist beim Antritt enger. -/
theorem beispiel_gerechtfertigt :
    pruefe beispiel = { art6 := .gerechtfertigt, art18 := .gerechtfertigt, spielraum := .enger } := by
  decide

/-- Der Spielraum folgt allein der Eingriffsart: Antritt enger, Ausübung weiter (G79/87). -/
theorem spielraum_nach_art (f : Fall) :
    (pruefe f).spielraum = .enger ↔ f.art = .erwerbsantritt := by
  cases h : f.art <;> simp [pruefe, Eingriffsart.spielraum, h]

/-- Ein legitimes Ziel genügt nicht (G49/2013): Gesundheit als Zweck, Zielverfolgung `ja`, aber die Verhältnismäßigkeit offen: das
    Ergebnis ist offen an der Verhältnismäßigkeit, nie gerechtfertigt; ist sie verneint, ist es verletzt. -/
theorem legitimes_ziel_genuegt_nicht :
    pruefeArt6 { beispiel with verhaeltnismaessig := .offen } = .offen .verhaeltnismaessigkeit ∧
    pruefeArt6 { beispiel with verhaeltnismaessig := .nein } = .verletzt .unverhaeltnismaessig := by
  decide

/-- Gesundheit, Sicherheit und Konsumentenschutz sind legitime Ziele (`ja`), der bloße Konkurrenzschutz nicht (`nein`). -/
theorem zweck_legitim_werte :
    Zweck.gesundheit.legitim = .ja ∧ Zweck.sicherheit.legitim = .ja ∧ Zweck.konsumentenschutz.legitim = .ja ∧
    Zweck.blosserKonkurrenzschutz.legitim = .nein ∧ Zweck.sonstiger.legitim = .offen := by
  decide

/-- Bloßer Konkurrenzschutz (G49/2013): Bei Erwerbszweig, Staatsbürger, Eingriff und Grundlage ist der Eingriff verletzt (kein legitimes
    Ziel), gleich wie die Zielverfolgung und die Verhältnismäßigkeit stehen. -/
theorem blosser_konkurrenzschutz_verletzt (z v : Wertung) :
    pruefeArt6 { beispiel with zweck := .blosserKonkurrenzschutz, zweckVerfolgt := z, verhaeltnismaessig := v }
      = .verletzt .keinLegitimesZiel := by
  cases z <;> cases v <;> decide

/-- Ausschluss aus fremden Gründen (G79/87): Ohne das „Gebot“ öffentlicher Interessen (`nein`) fehlt die Deckung durch den
    Gesetzesvorbehalt, auch wenn ein Gesetz besteht und alles andere offen ist. -/
theorem ausschluss_ohne_gebot_verletzt (z v : Wertung) :
    pruefeArt6 { beispiel with ausschlussAusFremdenGruenden := true, gebietet := .nein, zweckVerfolgt := z, verhaeltnismaessig := v }
      = .verletzt .keineGesetzlicheGrundlage := by
  cases z <;> cases v <;> decide

/-- Ist das „Gebot“ offen, bleibt der Ausschluss offen an der Grundlage, nie gerechtfertigt. -/
theorem ausschluss_gebot_offen :
    pruefeArt6 { beispiel with ausschlussAusFremdenGruenden := true, gebietet := .offen } = .offen .gesetzlicheGrundlage := by
  decide

/-- Ohne den Ausschluss aus fremden Gründen ist das „Gebot“ unerheblich. -/
theorem gebot_ohne_ausschluss_unerheblich (g : Wertung) :
    pruefeArt6 { beispiel with gebietet := g } = pruefeArt6 beispiel := by
  cases g <;> decide

/-- Personenkreis: Art 6 („Jeder Staatsbürger“) ist für einen Nicht-Staatsbürger `nichtBetroffen`, Art 18 („Jedermann“) nicht. -/
theorem nichtstaatsbuerger_art6_nicht_betroffen :
    (pruefe { beispiel with staatsbuerger := false }).art6 = .nichtBetroffen ∧
    (pruefe { beispiel with staatsbuerger := false }).art18 = .gerechtfertigt := by
  decide

/-- Eröffnet der Sachverhalt den Schutzbereich von Art 6, aber nicht den von Art 18 (`nein`), ist Art 18 nicht betroffen, Art 6 aber
    gerechtfertigt. -/
theorem berufswahl_nicht_betroffen_bei_erwerb :
    (pruefe { beispiel with berufswahlOderAusbildung := .nein }).art6 = .gerechtfertigt ∧
    (pruefe { beispiel with berufswahlOderAusbildung := .nein }).art18 = .nichtBetroffen := by
  decide

/-- Offen im Schutzbereich: ob die Tätigkeit ein „Erwerbszweig“ ist, ist nicht entschieden: nie „nicht betroffen“, nie „gerechtfertigt“. -/
example : pruefeArt6 { beispiel with erwerbszweig := .offen } = .offen .schutzbereich := by decide

/-- Nicht betroffen: Keine Erwerbstätigkeit (`nein`). -/
example : pruefeArt6 { beispiel with erwerbszweig := .nein } = .nichtBetroffen := by decide

/-- Kein Eingriff. -/
example : pruefeArt6 { beispiel with eingriff := false } = .keinEingriff := by decide

/-- Ohne Gesetz: verletzt. -/
example : pruefeArt6 { beispiel with grundlage := .nein } = .verletzt .keineGesetzlicheGrundlage := by decide

/-- Zweck nicht tatsächlich verfolgt (`nein`): verletzt, kein legitimes Ziel. -/
example : pruefeArt6 { beispiel with zweckVerfolgt := .nein } = .verletzt .keinLegitimesZiel := by decide

/-- Ein anderer Zweck (`sonstiger`) ist `offen`: Das Ergebnis bleibt offen am Ziel. -/
example : pruefeArt6 { beispiel with zweck := .sonstiger } = .offen .ziel := by decide

end AustrianLawLean.StGG.Erwerbsfreiheit
