import AustrianLawLean.Grundlagen.Wertung

/-!
# Staatsgrundgesetz Art 19: Gleichberechtigung der Volksstämme und ihrer Sprachen

**Karte „Grundrechte“:** Grundrecht: Gleichberechtigung aller Volksstämme, Recht auf Wahrung und Pflege von Nationalität und Sprache, Gleichberechtigung der landesüblichen Sprachen in Schule, Amt und öffentlichem Leben (Art 19 StGG).
Schablone: kein Gleichheitsprüfschema, sondern **ein Parameter für die Lesart der Fortgeltung** (`Lesart`): Ob Art 19 StGG heute noch anwendbar ist, ist in den gelesenen Quellen nicht einheitlich beantwortet; das Modell führt jede Lesart mit ihrer Quelle und leitet nur unter einer anwendbaren Lesart etwas ab.
Die heute geltenden Minderheitenrechte stehen in `StVStGermain.Gleichheit`, `StVStGermain.Volksschule`, `StVWien.Minderheitenrechte` und `VoGrG.Volksgruppen`.

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Staatsgrundgesetz über die allgemeinen Rechte der Staatsbürger für die im Reichsrate vertretenen Königreiche und Länder, RGBl. Nr. 142/1867 (Gesetzesnummer 10000006, Typ BVG), Art 19 `NOR12000058`, in Kraft seit 23. 12. 1867.
RIS-Hinweis bei Art 19: „Geltung fraglich; vgl. Art. 66, 67 und 68 des Staatsvertrages von St. Germain iVm Art. 8 B-VG“.

* **Art 19:** „Artikel 19. Alle Volksstämme des Staates sind gleichberechtigt, und jeder Volksstamm hat ein unverletzliches Recht auf Wahrung und Pflege seiner Nationalität und Sprache. Die Gleichberechtigung aller landesüblichen Sprachen in Schule, Amt und öffentlichem Leben wird vom Staate anerkannt. In den Ländern, in welchen mehrere Volksstämme wohnen, sollen die öffentlichen Unterrichtsanstalten derart eingerichtet sein, daß ohne Anwendung eines Zwanges zur Erlernung einer zweiten Landessprache jeder dieser Volksstämme die erforderlichen Mittel zur Ausbildung in seiner Sprache erhält.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung (Rechtssätze des VfGH, gelesen am 11. Dezember 2026)

Abgefragt: `ris.py judikatur "StGG Art19" --gericht Vfgh` (5 Treffer, alle als Rechtssatz gelesen).

* **VfGH B160/52** (17. 12. 1952, ECLI:AT:VFGH:1952:B160.1952, Rechtssatz `JFR_19521217_52B00160_01`; auch VfSlg 2459/1952), im Wortlaut: „Dem Art. 19 StGG ist durch die gemäß Art. 149 B-VG als verfassungsgesetzliche Bestimmungen geltenden Art. 66, 67 und 68 des Staatsvertrages von St. Germain im Zusammenhalt mit Art. 8 B-VG derogiert worden. Der aus der Zeit der Doppelmonarchie stammende Art. 19 StGG hatte den Bestand von verschiedenen Volksstämmen und verschiedenen landesüblichen Sprachen zur Voraussetzung. Diese Voraussetzung ist aber seit dem Zerfall des alten Völkerstaates nicht mehr gegeben.“
* **VfGH B251/61** (22. 6. 1962, ECLI:AT:VFGH:1962:B251.1962, Rechtssatz `JFR_19620622_61B00251_01`), im Wortlaut: „Im heutigen Österreich gibt es keine Volksstämme und keine landesüblichen Sprachen i. S. des Art. 19 StGG, sondern nur mehr Minderheiten, deren rechtliche Stellung ausschließlich durch Art. 67 des Staatsvertrages von St. Germain geregelt ist, so daß für eine Anwendung des Art. 19 StGG überhaupt kein Raum mehr bleibt.“ (Der Rechtssatz enthält auch den Satz zur Derogation durch Art 66, 67 und 68.)
* **VfGH B161/58** (12. 3. 1959, ECLI:AT:VFGH:1959:B161.1959, Rechtssatz `JFR_19590312_58B00161_01`), im Wortlaut: „Es kann dahingestellt bleiben, ob Art. 19 StGG heute überhaupt noch eine normative Bedeutung hat. Keinesfalls räumte er einem Ausländer ein verfassungsgesetzlich gewährleistetes Recht darauf ein, daß die Verwaltungsbehörden ein Bekenntnis zu einer bestimmten Sprache in den Fällen, in denen die Sprachzugehörigkeit rechtlich von Bedeutung ist, ungeprüft hinnehmen muß.“
* **VfGH B1085/07** (12. 6. 2008, ECLI:AT:VFGH:2008:B1085.2007, Rechtssatz `JFR_09919388_07B01085_01`), im Wortlaut: „Zu Art19 StGG betreffend die "Volksstämme" und ihre "landesüblichen Sprachen" siehe bereits VfSlg 2459/1952 (auf Monarchie und Vielvölkerstaat abgestellt; heute Minderheiten und deren Rechte).“
* **VfGH WI-9/79** (5. 10. 1981, ECLI:AT:VFGH:1981:WI9.1979): nennt Art 19 Abs 1 StGG in der Normenliste (Kärntner Landtagswahlordnung); der Rechtssatz stützt sich auf Art 67 und 68 St. Germain und Art 7 StV Wien (siehe `StVStGermain.Volksschule`), eine eigene Aussage zu Art 19 ist im gelesenen Rechtssatz nicht enthalten.

Nicht gelesen: Entscheidungen nach 2008, die Art 19 StGG anwenden; Schrifttum.

## Modell

* **`Lesart`:** `derogiert` (B160/52, B251/61: Art 19 ist durch Art 66 bis 68 St. Germain derogiert; „kein Raum mehr“), `dahingestellt` (B161/58: ob Art 19 „heute überhaupt noch eine normative Bedeutung hat“, bleibt offen) und `risHinweis` („Geltung fraglich“, RIS-Beachte).
* **`Lesart.anwendbar`:** `derogiert`: `nein` (der Rechtssatz sagt, es bleibe für eine Anwendung „überhaupt kein Raum“); `dahingestellt` und `risHinweis`: `offen`. **Keine Lesart gibt `ja`.**
* **`ableitbar`:** Eine Rechtsfolge aus Art 19 (Kleene-`und` von Anwendbarkeit und Tragfähigkeit des Wortlauts für die behauptete Folge) ist nie `ja`, weil keine gelesene Quelle Art 19 als anwendbar bezeichnet. Der Rechtssatz „Minderheit hat Anspruch auf eine Ortstafel“ lässt sich daher **nicht** auf Art 19 stützen (`nie_ableitbar`).
* **Maßgebliche Lesart der Rechtsprechung (`rechtsprechungsLesart`):** `derogiert`; die Spannung zur Anmerkung des RIS („Geltung fraglich“) und zu B161/58 steht unten.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

Ob Art 19 StGG anwendbar ist, ist eine Wertung mit den Ausgängen `nein` (nach B160/52 und B251/61) und `offen` (nach B161/58 und dem RIS-Hinweis); `ja` gibt es nicht. `offen` heißt nicht „Art 19 gilt“.

## Befunde

* **Nie anwendbar nach den gelesenen Quellen (`keine_lesart_ja`):** Keine der drei Lesarten ergibt `ja`.
* **Ableitung nie `ja` (`nie_ableitbar`):** Aus Art 19 StGG lässt sich unter keiner Lesart eine Rechtsfolge als gegeben herleiten.
* **Rechtsprechung strenger als der RIS-Hinweis (`rechtsprechung_strenger`):** Der VfGH sagt `nein` (derogiert), das RIS sagt `offen` (fraglich): Die Rechtsprechungslesart ist entschiedener als der Hinweis.

## Spannungen

### „Geltung fraglich“ (RIS) gegenüber „derogiert“ (VfGH B160/52, B251/61) und „dahingestellt“ (B161/58)
**Art:** Höchstgericht

**Wortlaut:** Art 19 StGG: „Alle Volksstämme des Staates sind gleichberechtigt […]“ (`NOR12000058`); RIS-Beachte: „Geltung fraglich; vgl. Art. 66, 67 und 68 des Staatsvertrages von St. Germain iVm Art. 8 B-VG“.

**Rechtsprechung:** VfGH B160/52 (17. 12. 1952): „Dem Art. 19 StGG ist durch die gemäß Art. 149 B-VG als verfassungsgesetzliche Bestimmungen geltenden Art. 66, 67 und 68 des Staatsvertrages von St. Germain im Zusammenhalt mit Art. 8 B-VG derogiert worden.“ VfGH B251/61 (22. 6. 1962): „für eine Anwendung des Art. 19 StGG überhaupt kein Raum mehr“.
Dagegen VfGH B161/58 (12. 3. 1959): „Es kann dahingestellt bleiben, ob Art. 19 StGG heute überhaupt noch eine normative Bedeutung hat.“

**Modell:** folgt der Rechtsprechung der Entscheidungen B160/52 und B251/61 als `rechtsprechungsLesart` (`derogiert`, anwendbar `nein`); die Lesarten `dahingestellt` und `risHinweis` bleiben als Parameter erhalten und ergeben `offen`; aus keiner folgt `ja`.

## Nicht modelliert

* Der Inhalt des Art 19 im Einzelnen (Satz 1 bis 3), die Geltung für „landesübliche Sprachen“ und die Schulbestimmung; das Modell prüft nur die Anwendbarkeit.
* Die Frage, ob und wie Art 19 StGG und Art 8 Abs 2 B-VG (Bekenntnis der Republik zur kulturellen Vielfalt) zusammenspielen; B1085/07 erwähnt Art 8 Abs 2 B-VG, das Verhältnis ist nicht gelesen.
* Schrifttum und neuere Rechtsprechung zu Art 19 StGG, EGMR und Unionsrecht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGG.Volksstaemme

open Grundlagen.Wertung

/-- Die Lesarten der Fortgeltung von Art 19 StGG, jede mit ihrer gelesenen Quelle. -/
inductive Lesart where
  /-- VfGH B160/52 und B251/61: durch Art 66, 67 und 68 St. Germain im Zusammenhalt mit Art 8 B-VG derogiert; „überhaupt kein Raum mehr“. -/
  | derogiert
  /-- VfGH B161/58: „dahingestellt“, ob Art 19 heute noch normative Bedeutung hat. -/
  | dahingestellt
  /-- RIS-Beachte: „Geltung fraglich“. -/
  | risHinweis
  deriving DecidableEq, Repr

/-- Ist Art 19 StGG anwendbar? `derogiert`: `nein`; die beiden anderen Lesarten: `offen`. Keine Lesart ergibt `ja`. -/
def Lesart.anwendbar : Lesart → Wertung
  | .derogiert => .nein
  | .dahingestellt => .offen
  | .risHinweis => .offen

/-- Die Lesart der gelesenen Rechtsprechung (B160/52, B251/61). -/
def rechtsprechungsLesart : Lesart := .derogiert

/-- **Keine Lesart ergibt `ja`.** -/
theorem keine_lesart_ja (l : Lesart) : l.anwendbar ≠ .ja := by
  cases l <;> decide

/-- Eine Rechtsfolge aus Art 19: Anwendbarkeit (Lesart) und Tragfähigkeit des Wortlauts für die behauptete Folge (`traegt`, Wertung). -/
def ableitbar (l : Lesart) (traegt : Wertung) : Wertung :=
  Wertung.und l.anwendbar traegt

/-- **Nie `ja`:** Aus Art 19 StGG lässt sich unter keiner Lesart eine Rechtsfolge als gegeben herleiten, gleich wie der Wortlaut für die Folge trägt. -/
theorem nie_ableitbar (l : Lesart) (t : Wertung) : ableitbar l t ≠ .ja := by
  cases l <;> cases t <;> decide

/-- Nach der Lesart der Rechtsprechung (`derogiert`) ist die Ableitung `nein`, gleich ob der Wortlaut für die behauptete Folge trägt, nicht trägt oder offen ist. -/
theorem derogiert_ableitung_nein (t : Wertung) : ableitbar rechtsprechungsLesart t = .nein := by
  cases t <;> decide

/-- Die Rechtsprechung ist entschiedener als der RIS-Hinweis: `nein` gegenüber `offen`. -/
theorem rechtsprechung_strenger :
    rechtsprechungsLesart.anwendbar = .nein ∧ Lesart.risHinweis.anwendbar = .offen ∧ Lesart.dahingestellt.anwendbar = .offen := by
  decide

end AustrianLawLean.StGG.Volksstaemme
