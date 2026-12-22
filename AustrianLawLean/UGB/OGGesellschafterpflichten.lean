import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UGB.OGBeschlussfassung

/-!
# Offene Gesellschaft: Aufwendungsersatz, Verzinsung, Treue- und Wettbewerbsverbot (§§ 110 bis 113 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 110 (`NOR40069826`), § 111 (`NOR40069827`), § 112 (`NOR40165278`), § 113 (`NOR40165279`).

Diese Paragraphen regeln, was Gesellschafter einander und der Gesellschaft schulden: Ersatz für Aufwendungen und Verluste, Vorschuss und Herausgabe (§ 110), Zinsen bei verspäteter Einzahlung, Ablieferung und unbefugter Entnahme (§ 111), die Pflicht zu redlicher Mitwirkung, die Gleichbehandlung und das Wettbewerbsverbot (§ 112) und die Folgen eines Verstoßes gegen das Wettbewerbsverbot samt kurzer Verjährung (§ 113). Der Vorrang des Gesellschaftsvertrags (§ 108) gilt für alle diese Paragraphen (`OGAnmeldungBeteiligung.quelleP108`); der Beschluss der übrigen Gesellschafter nach § 113 Abs 2 verwendet `OGBeschlussfassung.beschlussGefasst`.

Zitate:
* **§ 110 UGB:**
  * § 110 Abs 1: „Macht der Gesellschafter in den Gesellschaftsangelegenheiten Aufwendungen, die er den Umständen nach für erforderlich halten darf, oder erleidet er unmittelbar durch seine Geschäftsführung oder aus Gefahren, die mit ihr untrennbar verbunden sind, Verluste, so ist ihm die Gesellschaft zum Ersatz verpflichtet.“
  * § 110 Abs 2: „Aufgewendetes Geld hat die Gesellschaft von der Zeit der Aufwendungen an zu verzinsen.“
  * § 110 Abs 3: „Ein Gesellschafter kann für die Aufwendungen, die zur Erledigung der Gesellschaftsangelegenheiten nötig sind, von der Gesellschaft einen Vorschuss verlangen.“
  * § 110 Abs 4: „Er hat alles, was er zur Führung der Geschäfte erhält und was er aus der Geschäftsführung erlangt, an die Gesellschaft herauszugeben.“
* **§ 111 UGB:**
  * § 111 Abs 1: „Ein Gesellschafter, der seine Geldeinlage nicht zur rechten Zeit einzahlt oder eingenommenes Gesellschaftsgeld nicht zur rechten Zeit an die Gesellschaftskasse abliefert oder unbefugt Geld aus der Gesellschaftskasse für sich entnimmt, hat Zinsen von dem Tage an zu entrichten, an welchem die Zahlung oder die Ablieferung hätte geschehen sollen oder die Herausnahme des Geldes erfolgt ist.“
  * § 111 Abs 2: „Die Geltendmachung eines weiteren Schadens ist nicht ausgeschlossen.“
* **§ 112 UGB:**
  * § 112 Abs 1 Satz 1: „Die Gesellschafter haben unter Wahrung ihrer Rechte an der gesellschaftlichen Willensbildung und den zu treffenden Maßnahmen nach Kräften und mit gebotener Sorgfalt mitzuwirken, den Zweck und den Gegenstand der Gesellschaft redlich zu fördern und alles zu unterlassen, was den Gesellschaftsinteressen schadet.“
  * § 112 Abs 1 Satz 2: „Die Gesellschafter sind unter gleichen Voraussetzungen gleich zu behandeln.“
  * § 112 Abs 2: „Ein Gesellschafter darf ohne Einwilligung der anderen Gesellschafter weder im Geschäftszweig der Gesellschaft Geschäfte machen noch an einer anderen gleichartigen Gesellschaft als unbeschränkt haftender Gesellschafter teilnehmen.“
  * § 112 Abs 3: „Die Einwilligung zur Teilnahme an einer anderen Gesellschaft gilt als erteilt, wenn den übrigen Gesellschaftern bei Eingehung der Gesellschaft bekannt ist, daß der Gesellschafter an einer anderen Gesellschaft als unbeschränkt haftender Gesellschafter teilnimmt, und gleichwohl die Aufgabe dieser Beteiligung nicht ausdrücklich bedungen wird.“
* **§ 113 UGB:**
  * § 113 Abs 1: „Verletzt ein Gesellschafter die ihm nach § 112 Abs. 2 obliegende Verpflichtung, so kann die Gesellschaft Schadensersatz fordern; sie kann statt dessen von dem Gesellschafter verlangen, daß er die für eigene Rechnung gemachten Geschäfte als für Rechnung der Gesellschaft eingegangen gelten lasse und die aus Geschäften für fremde Rechnung bezogene Vergütung herausgebe oder seinen Anspruch auf die Vergütung abtrete.“
  * § 113 Abs 2: „Über die Geltendmachung dieser Ansprüche beschließen die übrigen Gesellschafter.“
  * § 113 Abs 3: „Die Ansprüche verjähren in drei Monaten von dem Zeitpunkt an, in welchem die übrigen Gesellschafter von dem Abschlusse des Geschäfts oder von der Teilnahme des Gesellschafters an der anderen Gesellschaft Kenntnis erlangen; sie verjähren ohne Rücksicht auf diese Kenntnis in fünf Jahren von ihrer Entstehung an.“
  * § 113 Abs 4: „Das Recht der Gesellschafter, die Auflösung der Gesellschaft zu verlangen, wird durch diese Vorschriften nicht berührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 110 (0 Treffer), § 111 (0), § 112 (0), § 113 (1). Nicht abgefragt: VwGH und VfGH.
* **RS0034478** (`ECLI:AT:OGH0002:1979:RS0034478`, 1Ob596/79; 4Ob603/89; 6Ob219/20d; 2020-11-25), zu § 113 Abs 3 HGB (jetzt UGB): »Eine zwischen den Gesellschaftern vereinbarte Vertragsstrafe unterliegt nicht der kurzen Verjährungszeit des § 113 Abs 3 HGB, sondern der des § 1489 ABGB; sie läuft für jedes verbotswidrige Geschäft besonders.« Im Modell: `OGGesellschafterpflichten.verjaehrungNachP113` gibt für die Vertragsstrafe `none` (kein Ergebnis nach § 113 Abs 3; es gilt § 1489 ABGB, nicht modelliert).
* Die Rechtssätze zur Treuepflicht, die das RIS unter § 108 führt (RS0107912, RS0061585, RS0061745, RS0107913, RS0061582), stehen nicht bei § 112; RS0061582 sagt: »Aus der Treuepflicht ergibt sich positiv die Pflicht, die Interessen der Gesellschaft wahrzunehmen, und negativ die Pflicht, alles zu unterlassen, was dieses Interesse schädigt.« Das entspricht dem Wortlaut des § 112 Abs 1 Satz 1 (Mitwirkungs-, Förder- und Unterlassungspflicht); das Modell führt die drei Teile als Wertungen (`OGGesellschafterpflichten.pflichtenErfuellt`). Die Rechtssätze zur Interessenabwägung (RS0107913, RS0061745) sagen, dass die Pflicht nur im Einzelfall bestimmt werden kann; das ist der Grund für die Wertung statt eines festen Ergebnisses.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 110 Abs 1: „den Umständen nach für erforderlich halten darf“ ist eine Wertung (Maßstab: das Urteil des Gesellschafters zum Zeitpunkt der Aufwendung, nicht das Ergebnis). „Unmittelbar“ und „untrennbar verbunden“ (Verluste) ebenso; das Modell gibt `offen`, solange die Wertung offen ist.
* § 110 Abs 2: Der Text nennt weder Zinssatz noch Zählweise. Das Modell nimmt den Zinssatz als Eingabe (Basispunkte je Jahr), rechnet 365 Tage je Jahr und zählt die Tage von dem Tag der Aufwendung (er zählt als erster Zinstag) bis zum Tag vor der Zahlung. Bei einer anderen Zählweise (Tag der Aufwendung nicht mitgezählt) ändert sich das Ergebnis um einen Tag Zinsen.
* § 110 Abs 3: „kann … verlangen“ gibt dem Gesellschafter den Anspruch, wenn die Aufwendungen „nötig“ sind (Wertung); fehlt das, sagt der Text nicht, dass der Vorschuss ausgeschlossen ist (`nichtErfasst`).
* § 111 Abs 1: „von dem Tage an … an welchem die Zahlung … hätte geschehen sollen“: Das Modell zählt diesen Tag als ersten Zinstag und zählt bis zum Zahltag (ohne diesen). Zahlt der Gesellschafter am Fälligkeitstag, fallen keine Zinsen an. Der Zinssatz steht nicht im Text und ist Eingabe.
* § 111 Abs 2: „nicht ausgeschlossen“: Wie weitere Schäden auf die Zinsen anzurechnen sind, sagt der Text nicht; das Modell gibt nur, dass der Schaden geltend gemacht werden kann.
* § 112 Abs 1 Satz 1: Die drei Pflichten sind unbestimmte Rechtsbegriffe („nach Kräften“, „gebotener Sorgfalt“, „redlich“, „Gesellschaftsinteressen“); das Modell verknüpft sie nach Kleene (ein `nein` entscheidet, `ja` nur zusammen mit `ja`).
* § 112 Abs 1 Satz 2: Bei ungleichen Voraussetzungen sagt der Satz nichts; das Modell gibt `offen`. Wurde gleich behandelt, ist die Pflicht gewahrt, ob die Voraussetzungen gleich waren oder nicht („feststehend schlägt offen“).
* § 112 Abs 2: Das Verbot gilt für Geschäfte „im Geschäftszweig der Gesellschaft“ und die Teilnahme an einer „gleichartigen“ Gesellschaft „als unbeschränkt haftender Gesellschafter“; die Teilnahme als Kommanditist oder an einer ungleichartigen Gesellschaft nennt der Text nicht (`nichtErfasst`, nicht „erlaubt“). Ob eine Gesellschaft „gleichartig“ ist, ist Eingabe.
* § 112 Abs 3: Die Einwilligung gilt nur für die Teilnahme als erteilt, nicht für Geschäfte im Geschäftszweig. Die Aufgabe der anderen Beteiligung muss „ausdrücklich bedungen“ sein; eine stillschweigende Vereinbarung genügt nicht (Modell: feststehende Tatsache).
* § 113 Abs 1: „statt dessen“ macht Schadensersatz und Eintrittsrecht zu Alternativen; die Alternative wählt die Gesellschaft.
* § 113 Abs 2: Bleibt nach dem Ausschluss des Verletzers kein Stimmberechtigter, gibt das Modell `Wertung.offen`; die Kopfrechnung des § 119 Abs 2 Satz 3 wird über die verbleibenden Gesellschafter gerechnet (Annahme).
* § 113 Abs 2: „die übrigen Gesellschafter“ beschließen; wie (einstimmig oder mit Mehrheit), sagt § 113 nicht, es gilt § 119 (Einstimmigkeit, Mehrheit nur bei Klausel im Gesellschaftsvertrag). Der verletzende Gesellschafter stimmt nicht mit.
* § 113 Abs 3: Eine Verjährungsfrist, die an einem Samstag, Sonntag oder Feiertag endet, endet am nächsten Werktag (§ 903 Satz 3 ABGB, Art 5 EuFrÜb; OGH 1 Ob 55/13i, 7 Ob 157/07z, RS0017550, siehe `Grundlagen.Fristende`); das Modell rechnet das Ende mit `Fristfunktion.zivilrecht`, `offen` ist es nur, wenn das Ende auf einen Karfreitag fällt (Notifikation offen). Für den Samstag fand sich keine Entscheidung zu einer Verjährung nach 2012 (Annahme, siehe `Grundlagen.Fristende`). Die Frist von drei Monaten rechnet nach § 902 ABGB (der Tag der Kenntnis zählt nicht mit, Ende am entsprechenden Tag des dritten Folgemonats, `Datum.plusMonate`). Die Fünfjahresfrist („ohne Rücksicht auf diese Kenntnis“) ist wie die Dreimonatsfrist behandelt; ihre Eigenschaft als Höchstfrist ändert an ihrer Berechnung nichts, die Verschiebungsfrage ist dieselbe.
* § 113 Abs 4: Das Auflösungsverlangen bleibt unberührt, gleich ob ein Verstoß vorliegt.

## Befunde

* **Ersatz für Aufwendungen und Verluste, Vorschuss, Herausgabe (`OGGesellschafterpflichten.aufwendungsersatz_beispiele`, `OGGesellschafterpflichten.verlustersatz_beispiele`, `OGGesellschafterpflichten.og_pflichten_vorschuss_beispiele`, `OGGesellschafterpflichten.herausgabe_beispiele`).**
* **Zinsen ab dem Tag der Aufwendung und bei Verzug (`OGGesellschafterpflichten.og_pflichten_zinsen_beispiele`, `OGGesellschafterpflichten.verzugszinsen_beispiele`, `OGGesellschafterpflichten.weiterer_schaden_beispiele`).**
* **Pflichten der Gesellschafter und Gleichbehandlung als Wertungen (`OGGesellschafterpflichten.og_pflichten_pflichten_beispiele`, `OGGesellschafterpflichten.og_pflichten_gleichbehandlung_beispiele`).**
* **Wettbewerbsverbot mit fingierter Einwilligung bei bekannter Teilnahme (`OGGesellschafterpflichten.wettbewerb_beispiele`).**
* **Folgen eines Verstoßes: Schadensersatz oder Eintritt, Beschluss der übrigen, kurze Verjährung mit verschobenem Fristende (`OGGesellschafterpflichten.og_pflichten_wahl_beispiele`, `OGGesellschafterpflichten.og_pflichten_eintritt_beispiele`, `OGGesellschafterpflichten.beschluss_geltendmachung_beispiele`, `OGGesellschafterpflichten.og_pflichten_verjaehrung_beispiele`, `OGGesellschafterpflichten.vertragsstrafe_nicht_p113`).**

**Annahmen:** (1) Beträge sind Cent, Zinssätze Basispunkte je Jahr (365 Tage), Teilungen runden ab. (2) Die Voraussetzungen („unmittelbar“, „erforderlich halten darf“, „nötig“) sind Wertungen oder feststehende Eingaben, nie `true`-Voreinstellungen. (3) Ein Gesellschafter wird durch eine Zahl bezeichnet. (4) Der Vorrang des Gesellschaftsvertrags gilt für alle Vorschriften dieser Paragraphen, soweit nicht eine selbst Abweichungen ausschließt (§ 108).

## Mutationstest

Geprüft am 16. Dezember 2026 mit `tools/mutiere.py`: 66 Mutanten, 54 gültig, 49 getötet, 5 überlebt, 12 ungültig. Überlebende, alle gleichwertig: Vertauschung der Argumente von `Wertung.oder` (`verlustersatz`; kommutativ), der letzten beiden Argumente von `zinsen` in `zinsenAufAufwendung` und `verzugszinsen` (Zinsen sind ein Produkt, kommutativ), Umklammerung in `Wertung.und` (`pflichtenErfuellt`; assoziativ). Für `aufwendungsersatz`, `vorschuss`, `Verzug.zinsbeginn` und `fristAbgelaufen` gab es keinen gültigen Werkzeug-Mutanten; Handmutanten (Negation, Zinsbeginn um einen Monat verschoben, `Wertung.nicht` entfernt) werden getötet. Satz `vertragsstrafe_nicht_p113`: allgemeine Aussage (`rfl`), ohne brechenden Mutanten. Nach der Umstellung von `verjaehrungsende` auf `Fristfunktion.zivilrecht` (18. Dezember 2026) überlebte der Mutant `argKalender .ja` statt `.offen`; `verjaehrung_karfreitag` (Ende am Karfreitag) tötet ihn. Ungültige Mutanten übersetzen nicht und zählen nicht.

## Nicht modelliert

* Keine: Alle Absätze und Sätze der §§ 110 bis 113 sind einer Definition zugeordnet. Das Gericht, die Beweislast und die Höhe eines Schadens bleiben außerhalb des Modells.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 110 bis 113 UGB (Aufwendungsersatz, Verzinsung, Treuepflicht, Wettbewerbsverbot mit fingierter Einwilligung, kurze Verjährung mit verschobenem Fristende), OGH RS0034478 | `aufwendungsersatz_beispiele`, `og_pflichten_zinsen_beispiele`, `wettbewerb_beispiele`, `og_pflichten_verjaehrung_beispiele`, `verjaehrung_karfreitag`, `vertragsstrafe_nicht_p113`

namespace AustrianLawLean.UGB.OGGesellschafterpflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion Ende argKalender)
open AustrianLawLean.UGB.OGBeschlussfassung (Stimmberechtigter)

/-! ## § 110: Aufwendungen, Verluste, Vorschuss, Herausgabe -/

/-- Ob ein Anspruch besteht: mit Betrag (Cent), nicht von der Vorschrift erfasst, oder von einer offenen Wertung abhängig. -/
inductive Anspruch where
  /-- Der Anspruch besteht in Höhe des Betrags (Cent). -/
  | besteht (betrag : Nat)
  /-- Die Vorschrift gibt den Anspruch nicht; andere Grundlagen bleiben unentschieden. -/
  | nichtErfasst
  /-- Das hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Anspruch zu einer Wertung: `ja` gibt den Anspruch, `nein` nicht (`nichtErfasst`), `offen` bleibt offen. -/
def anspruchAus (w : Wertung) (betrag : Nat) : Anspruch :=
  match w with
  | .ja => .besteht betrag
  | .nein => .nichtErfasst
  | .offen => .offen

/-- § 110 Abs 1 (Aufwendungen): Macht der Gesellschafter in den Gesellschaftsangelegenheiten Aufwendungen, die er den Umständen nach für erforderlich halten darf
    (`erforderlichHalten`: Wertung), ist ihm die Gesellschaft zum Ersatz verpflichtet.
    @key p110/abs1 -/
def aufwendungsersatz (betrag : Nat) (erforderlichHalten : Wertung) : Anspruch := anspruchAus erforderlichHalten betrag

/-- § 110 Abs 1 (Verluste): Erleidet der Gesellschafter unmittelbar durch seine Geschäftsführung (`unmittelbarDurchGeschaeftsfuehrung`) oder aus Gefahren, die mit ihr
    untrennbar verbunden sind (`gefahrUntrennbar`: Wertung), Verluste, ist ihm die Gesellschaft zum Ersatz verpflichtet. -/
def verlustersatz (betrag : Nat) (unmittelbarDurchGeschaeftsfuehrung : Bool) (gefahrUntrennbar : Wertung) : Anspruch :=
  anspruchAus (Wertung.oder (Wertung.ofBool unmittelbarDurchGeschaeftsfuehrung) gefahrUntrennbar) betrag

theorem aufwendungsersatz_beispiele :
    aufwendungsersatz 5000 .ja = .besteht 5000 ∧ aufwendungsersatz 5000 .nein = .nichtErfasst ∧
    aufwendungsersatz 5000 .offen = .offen ∧ aufwendungsersatz 0 .ja = .besteht 0 := by
  decide

theorem verlustersatz_beispiele :
    verlustersatz 900 true .nein = .besteht 900 ∧ verlustersatz 900 false .ja = .besteht 900 ∧
    verlustersatz 900 false .nein = .nichtErfasst ∧ verlustersatz 900 false .offen = .offen ∧
    -- feststehend schlägt offen: unmittelbare Verursachung genügt
    verlustersatz 900 true .offen = .besteht 900 := by
  decide

/-- Die Tage, für die Zinsen laufen: vom Beginn (er zählt als erster Zinstag) bis zum Zahltag (er zählt nicht mehr). Liegt der Zahltag nicht nach dem Beginn, sind es 0. -/
def zinstage (beginn zahltag : Datum) : Nat := Datum.toTag zahltag - Datum.toTag beginn

/-- Zinsen in Cent: Kapital mal Zinssatz (Basispunkte je Jahr) mal Tage durch 10 000 mal 365 (abgerundet). Den Zinssatz nennen die §§ 110 und 111 nicht. -/
def zinsen (kapital basispunkte tage : Nat) : Nat := kapital * basispunkte * tage / (10000 * 365)

/-- § 110 Abs 2: Aufgewendetes Geld hat die Gesellschaft von der Zeit der Aufwendungen an zu verzinsen: die Zinsen laufen vom Tag der Aufwendung (`aufwendungstag`) bis zum
    Zahltag.
    @key p110/abs2 -/
def zinsenAufAufwendung (aufwand basispunkte : Nat) (aufwendungstag zahltag : Datum) : Nat :=
  zinsen aufwand basispunkte (zinstage aufwendungstag zahltag)

theorem og_pflichten_zinsen_beispiele :
    -- 365 Tage zu 4 % (400 Basispunkte) aus 100 000 Cent: 4 000 Cent
    zinsenAufAufwendung 100000 400 ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ = 4000 ∧
    -- Zahlung am Tag der Aufwendung: keine Zinsen; ein Tag später: ein Tag Zinsen
    zinsenAufAufwendung 100000 400 ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = 0 ∧
    zinstage ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = 1 ∧
    -- Zahltag vor der Aufwendung: keine negativen Tage
    zinstage ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = 0 ∧
    zinsenAufAufwendung 0 400 ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ = 0 ∧
    -- ein Jahr zu 100 % (10 000 Basispunkte) verdoppelt nicht, sondern ergibt genau das Kapital
    zinsen 1000000 10000 365 = 1000000 := by
  decide +kernel

/-- § 110 Abs 3: Ein Gesellschafter kann für die Aufwendungen, die zur Erledigung der Gesellschaftsangelegenheiten nötig sind (`noetig`: Wertung), einen Vorschuss in Höhe
    des nötigen Betrags verlangen.
    @key p110/abs3 -/
def vorschuss (noetigerBetrag : Nat) (noetig : Wertung) : Anspruch := anspruchAus noetig noetigerBetrag

theorem og_pflichten_vorschuss_beispiele :
    vorschuss 800 .ja = .besteht 800 ∧ vorschuss 800 .nein = .nichtErfasst ∧ vorschuss 800 .offen = .offen := by
  decide

/-- § 110 Abs 4: Der Gesellschafter hat alles, was er zur Führung der Geschäfte erhält und was er aus der Geschäftsführung erlangt, an die Gesellschaft herauszugeben.
    @key p110/abs4 -/
def herauszugeben (zurFuehrungErhalten ausGeschaeftsfuehrungErlangt : Nat) : Nat := zurFuehrungErhalten + ausGeschaeftsfuehrungErlangt

theorem herausgabe_beispiele :
    herauszugeben 100 50 = 150 ∧ herauszugeben 100 0 = 100 ∧ herauszugeben 0 50 = 50 := by
  decide

/-! ## § 111: Verzinsung -/

/-- Die Fälle des § 111 Abs 1 mit dem Tag, an dem die Zinsen zu laufen beginnen. -/
inductive Verzug where
  /-- Die Geldeinlage wird nicht zur rechten Zeit eingezahlt; `soll` ist der Tag, an dem die Zahlung hätte geschehen sollen. -/
  | einlage (soll : Datum)
  /-- Eingenommenes Gesellschaftsgeld wird nicht zur rechten Zeit abgeliefert; `soll` ist der Tag der Ablieferung. -/
  | ablieferung (soll : Datum)
  /-- Geld wird unbefugt aus der Gesellschaftskasse entnommen; `entnommen` ist der Tag der Herausnahme. -/
  | entnahme (entnommen : Datum)
  deriving DecidableEq, Repr

/-- Der Tag, von dem an Zinsen zu entrichten sind (§ 111 Abs 1). -/
def Verzug.zinsbeginn : Verzug → Datum
  | .einlage d => d
  | .ablieferung d => d
  | .entnahme d => d

/-- § 111 Abs 1: Wer seine Geldeinlage nicht zur rechten Zeit einzahlt, eingenommenes Gesellschaftsgeld nicht zur rechten Zeit abliefert oder unbefugt Geld aus der Kasse
    entnimmt, hat Zinsen von dem Tag an zu entrichten, an dem die Zahlung oder Ablieferung hätte geschehen sollen oder die Herausnahme erfolgt ist.
    @key p111/abs1 -/
def verzugszinsen (v : Verzug) (betrag basispunkte : Nat) (zahltag : Datum) : Nat :=
  zinsen betrag basispunkte (zinstage v.zinsbeginn zahltag)

theorem verzugszinsen_beispiele :
    -- jeder Fall rechnet ab seinem Tag; Zahlung am Fälligkeitstag ohne Zinsen, einen Tag später mit einem Tag Zinsen
    verzugszinsen (.einlage ⟨2026, 3, 1⟩) 365000 1000 ⟨2026, 3, 1⟩ = 0 ∧
    verzugszinsen (.einlage ⟨2026, 3, 1⟩) 365000 1000 ⟨2026, 3, 2⟩ = 365000 * 1000 / 3650000 ∧
    verzugszinsen (.ablieferung ⟨2026, 3, 1⟩) 365000 1000 ⟨2026, 3, 11⟩ = 10 * (365000 * 1000 / 3650000) ∧
    verzugszinsen (.entnahme ⟨2026, 3, 1⟩) 365000 1000 ⟨2026, 3, 3⟩ = 2 * (365000 * 1000 / 3650000) ∧
    (Verzug.einlage ⟨2026, 3, 1⟩).zinsbeginn = ⟨2026, 3, 1⟩ ∧ (Verzug.ablieferung ⟨2026, 4, 1⟩).zinsbeginn = ⟨2026, 4, 1⟩ ∧
    (Verzug.entnahme ⟨2026, 5, 1⟩).zinsbeginn = ⟨2026, 5, 1⟩ := by
  decide +kernel

/-- § 111 Abs 2: Die Geltendmachung eines weiteren Schadens ist nicht ausgeschlossen, auch wenn Zinsen geschuldet sind (`_zinsenGeschuldet`).
    @key p111/abs2 -/
def weitererSchadenAusgeschlossen (_zinsenGeschuldet : Bool) : Bool := false

/-- Dokumentationssatz (kein Prüfsatz): § 111 Abs 2 schließt den weiteren Schaden nicht aus; die Funktion ist konstant. -/
theorem weiter_schaden_beispiele : weitererSchadenAusgeschlossen true = false ∧ weitererSchadenAusgeschlossen false = false := by decide

/-! ## § 112: Mitwirkung, Gleichbehandlung, Wettbewerb -/

/-- Die drei Teile der Pflicht des § 112 Abs 1 Satz 1, jeweils als Wertung, ob der Gesellschafter sie erfüllt. -/
structure Mitwirkung where
  /-- Er wirkt unter Wahrung seiner Rechte nach Kräften und mit gebotener Sorgfalt an der Willensbildung und den Maßnahmen mit. -/
  wirktMitSorgfaeltig : Wertung
  /-- Er fördert Zweck und Gegenstand der Gesellschaft redlich. -/
  foerdertRedlich : Wertung
  /-- Er unterlässt alles, was den Gesellschaftsinteressen schadet. -/
  unterlaesstSchaedliches : Wertung
  deriving DecidableEq, Repr

/-- § 112 Abs 1 Satz 1: Die Gesellschafter haben nach Kräften und mit gebotener Sorgfalt mitzuwirken, den Zweck und den Gegenstand redlich zu fördern und alles zu
    unterlassen, was den Gesellschaftsinteressen schadet. Erfüllt ist die Pflicht, wenn alle drei Teile erfüllt sind (Kleene-Und).
    @key p112/abs1/satz1 -/
def pflichtenErfuellt (m : Mitwirkung) : Wertung :=
  Wertung.und m.wirktMitSorgfaeltig (Wertung.und m.foerdertRedlich m.unterlaesstSchaedliches)

theorem og_pflichten_pflichten_beispiele :
    pflichtenErfuellt ⟨.ja, .ja, .ja⟩ = .ja ∧ pflichtenErfuellt ⟨.ja, .nein, .ja⟩ = .nein ∧
    pflichtenErfuellt ⟨.ja, .ja, .nein⟩ = .nein ∧ pflichtenErfuellt ⟨.nein, .ja, .ja⟩ = .nein ∧
    pflichtenErfuellt ⟨.ja, .ja, .offen⟩ = .offen ∧
    -- feststehend schlägt offen
    pflichtenErfuellt ⟨.offen, .nein, .offen⟩ = .nein := by
  decide

/-- § 112 Abs 1 Satz 2: Die Gesellschafter sind unter gleichen Voraussetzungen gleich zu behandeln (`gleicheVoraussetzungen`: Wertung). Wurde gleich behandelt, ist die Pflicht
    gewahrt; wurde ungleich behandelt, ist sie bei gleichen Voraussetzungen verletzt (`nein`), bei ungleichen oder offenen sagt der Satz nichts (`offen`).
    @key p112/abs1/satz2 -/
def gleichbehandlungGewahrt (gleicheVoraussetzungen : Wertung) (gleichBehandelt : Bool) : Wertung :=
  if gleichBehandelt then .ja
  else
    match gleicheVoraussetzungen with
    | .ja => .nein
    | _ => .offen

theorem og_pflichten_gleichbehandlung_beispiele :
    gleichbehandlungGewahrt .ja true = .ja ∧ gleichbehandlungGewahrt .ja false = .nein ∧
    gleichbehandlungGewahrt .nein false = .offen ∧ gleichbehandlungGewahrt .offen false = .offen ∧
    gleichbehandlungGewahrt .nein true = .ja ∧ gleichbehandlungGewahrt .offen true = .ja := by
  decide

/-- Was ein Gesellschafter tun will, das § 112 Abs 2 erfassen kann. -/
inductive Handlung where
  /-- Ein Geschäft im Geschäftszweig der Gesellschaft. -/
  | geschaeftImGeschaeftszweig
  /-- Teilnahme an einer anderen gleichartigen Gesellschaft; `unbeschraenktHaftend` sagt, ob als unbeschränkt haftender Gesellschafter. -/
  | teilnahmeAnGleichartigerGesellschaft (unbeschraenktHaftend : Bool)
  /-- Etwas anderes. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Einwilligung der anderen Gesellschafter und die Umstände des § 112 Abs 3. -/
structure Einwilligung where
  /-- Alle anderen Gesellschafter haben eingewilligt. -/
  erteiltVonAllen : Bool
  /-- Den übrigen Gesellschaftern war bei Eingehung der Gesellschaft bekannt, dass der Gesellschafter an einer anderen Gesellschaft als unbeschränkt haftender teilnimmt. -/
  bekanntBeiEingehung : Bool
  /-- Die Aufgabe dieser Beteiligung ist ausdrücklich bedungen worden. -/
  aufgabeAusdruecklichBedungen : Bool
  deriving DecidableEq, Repr

/-- § 112 Abs 3: Die Einwilligung zur Teilnahme an einer anderen Gesellschaft gilt als erteilt, wenn den übrigen Gesellschaftern bei Eingehung der Gesellschaft bekannt ist, dass
    der Gesellschafter an einer anderen Gesellschaft als unbeschränkt haftender teilnimmt, und gleichwohl die Aufgabe nicht ausdrücklich bedungen wird. Sonst entscheidet
    die Einwilligung aller.
    @key p112/abs3 -/
def einwilligungErteilt (h : Handlung) (e : Einwilligung) : Bool :=
  e.erteiltVonAllen ||
    (match h with
     | .teilnahmeAnGleichartigerGesellschaft true => e.bekanntBeiEingehung && !e.aufgabeAusdruecklichBedungen
     | _ => false)

/-- Das Ergebnis der Prüfung des Wettbewerbsverbots. -/
inductive Verbot where
  /-- Die Handlung ist ohne Einwilligung verboten. -/
  | verboten
  /-- Die Handlung ist mit Einwilligung erlaubt. -/
  | durchEinwilligungErlaubt
  /-- § 112 Abs 2 erfasst die Handlung nicht. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 112 Abs 2: Ein Gesellschafter darf ohne Einwilligung der anderen Gesellschafter weder im Geschäftszweig der Gesellschaft Geschäfte machen noch an einer anderen
    gleichartigen Gesellschaft als unbeschränkt haftender Gesellschafter teilnehmen.
    @key p112/abs2 -/
def wettbewerbsverbot (h : Handlung) (e : Einwilligung) : Verbot :=
  match h with
  | .geschaeftImGeschaeftszweig | .teilnahmeAnGleichartigerGesellschaft true =>
    if einwilligungErteilt h e then .durchEinwilligungErlaubt else .verboten
  | .teilnahmeAnGleichartigerGesellschaft false | .sonstige => .nichtErfasst

theorem wettbewerb_beispiele :
    -- Geschäft im Geschäftszweig: nur mit Einwilligung; die Fiktion des Abs 3 gilt hier nicht
    wettbewerbsverbot .geschaeftImGeschaeftszweig ⟨false, false, false⟩ = .verboten ∧
    wettbewerbsverbot .geschaeftImGeschaeftszweig ⟨true, false, false⟩ = .durchEinwilligungErlaubt ∧
    wettbewerbsverbot .geschaeftImGeschaeftszweig ⟨false, true, false⟩ = .verboten ∧
    -- Teilnahme als unbeschränkt Haftender: bekannt und Aufgabe nicht bedungen: als eingewilligt
    wettbewerbsverbot (.teilnahmeAnGleichartigerGesellschaft true) ⟨false, true, false⟩ = .durchEinwilligungErlaubt ∧
    wettbewerbsverbot (.teilnahmeAnGleichartigerGesellschaft true) ⟨false, true, true⟩ = .verboten ∧
    wettbewerbsverbot (.teilnahmeAnGleichartigerGesellschaft true) ⟨false, false, false⟩ = .verboten ∧
    wettbewerbsverbot (.teilnahmeAnGleichartigerGesellschaft true) ⟨true, true, true⟩ = .durchEinwilligungErlaubt ∧
    -- Teilnahme nicht als unbeschränkt Haftender und andere Handlungen: nicht erfasst
    wettbewerbsverbot (.teilnahmeAnGleichartigerGesellschaft false) ⟨false, false, false⟩ = .nichtErfasst ∧
    wettbewerbsverbot .sonstige ⟨false, false, false⟩ = .nichtErfasst := by
  decide

/-! ## § 113: Verletzung des Wettbewerbsverbots -/

/-- Die Rechte der Gesellschaft bei Verletzung des Wettbewerbsverbots (§ 113 Abs 1). -/
inductive Wahl where
  /-- Schadensersatz. -/
  | schadensersatz
  /-- Das Eintrittsrecht: Geschäfte für eigene Rechnung gelten als für Rechnung der Gesellschaft eingegangen, Vergütung aus Geschäften für fremde Rechnung wird herausgegeben
      oder der Anspruch darauf abgetreten. -/
  | eintrittsrecht
  deriving DecidableEq, Repr

/-- § 113 Abs 1: Verletzt ein Gesellschafter das Wettbewerbsverbot (§ 112 Abs 2), kann die Gesellschaft Schadensersatz fordern oder statt dessen das Eintrittsrecht ausüben.
    Das Ergebnis ist die Liste der Möglichkeiten; ohne Verletzung gibt Abs 1 nichts (`none`).
    @key p113/abs1 -/
def wahlmoeglichkeiten (verletzt : Bool) : Option (List Wahl) :=
  if verletzt then some [.schadensersatz, .eintrittsrecht] else none

/-- „Statt dessen“: Schadensersatz und Eintrittsrecht sind Alternativen; nur dieselbe Wahl lässt sich mit sich selbst verbinden. -/
def vereinbar (a b : Wahl) : Bool := a == b

theorem og_pflichten_wahl_beispiele :
    wahlmoeglichkeiten true = some [.schadensersatz, .eintrittsrecht] ∧ wahlmoeglichkeiten false = none ∧
    vereinbar .schadensersatz .eintrittsrecht = false ∧ vereinbar .eintrittsrecht .schadensersatz = false ∧
    vereinbar .schadensersatz .schadensersatz = true ∧ vereinbar .eintrittsrecht .eintrittsrecht = true := by
  decide

/-- Für wessen Rechnung das Geschäft gemacht wurde. -/
inductive Rechnung where
  /-- Für eigene Rechnung des Gesellschafters. -/
  | eigene
  /-- Für fremde Rechnung (der Gesellschafter erhielt eine Vergütung). -/
  | fremde
  deriving DecidableEq, Repr

/-- Die Folge des Eintrittsrechts. -/
inductive Eintrittsfolge where
  /-- Das Geschäft gilt als für Rechnung der Gesellschaft eingegangen. -/
  | gilt_als_fuer_gesellschaft
  /-- Die Vergütung ist herauszugeben oder der Anspruch darauf abzutreten. -/
  | verguetung_herausgeben_oder_abtreten
  deriving DecidableEq, Repr

/-- § 113 Abs 1 (Eintrittsrecht): Geschäfte für eigene Rechnung lässt der Gesellschafter als für Rechnung der Gesellschaft gelten, die aus Geschäften für fremde Rechnung bezogene
    Vergütung gibt er heraus oder tritt den Anspruch ab. -/
def eintrittsfolge : Rechnung → Eintrittsfolge
  | .eigene => .gilt_als_fuer_gesellschaft
  | .fremde => .verguetung_herausgeben_oder_abtreten

theorem og_pflichten_eintritt_beispiele :
    eintrittsfolge .eigene = .gilt_als_fuer_gesellschaft ∧ eintrittsfolge .fremde = .verguetung_herausgeben_oder_abtreten := by
  decide

/-- § 113 Abs 2: Über die Geltendmachung der Ansprüche beschließen die übrigen Gesellschafter; der verletzende Gesellschafter stimmt nicht mit. Die Gesellschafter sind (Nummer,
    Stimmberechtigter); die Beschlussrechnung ist die des § 119 (`OGBeschlussfassung.beschlussGefasst`).
    @key p113/abs2 -/
def geltendmachungBeschlossen (mehrheitsklausel : Bool) (alle : List (Nat × Stimmberechtigter)) (verletzer : Nat) : Wertung :=
  OGBeschlussfassung.beschlussGefasst mehrheitsklausel ((alle.filter (fun g => g.1 != verletzer)).map (fun g => g.2))

theorem beschluss_geltendmachung_beispiele :
    -- der Verletzer stimmt dagegen, die übrigen dafür: ohne Mitstimme einstimmig
    geltendmachungBeschlossen false [(1, ⟨true, 1, .dagegen⟩), (2, ⟨true, 1, .dafuer⟩), (3, ⟨true, 1, .dafuer⟩)] 1 = .ja ∧
    -- ein Dritter dagegen: nicht einstimmig, aber mit Mehrheitsklausel
    geltendmachungBeschlossen false [(1, ⟨true, 1, .dagegen⟩), (2, ⟨true, 1, .dafuer⟩), (3, ⟨true, 1, .dagegen⟩)] 1 = .nein ∧
    geltendmachungBeschlossen true [(1, ⟨true, 1, .dagegen⟩), (2, ⟨true, 1, .dafuer⟩), (3, ⟨true, 1, .dafuer⟩), (4, ⟨true, 1, .dagegen⟩)] 1 = .ja ∧
    -- bleibt nach dem Ausschluss des Verletzers niemand, steht nichts fest
    geltendmachungBeschlossen false [(1, ⟨true, 1, .dagegen⟩)] 1 = .offen ∧ geltendmachungBeschlossen true [] 1 = .offen := by
  decide

/-- Das Ende einer Verjährungsfrist: Fällt der rechnerische Tag auf einen Samstag, Sonntag oder Feiertag, endet die Frist am nächsten Werktag (`Fristfunktion.zivilrecht`:
    § 903 Satz 3 ABGB, Art 5 EuFrÜb, OGH 1 Ob 55/13i, RS0017550; `Grundlagen.Fristende`). `Ende.offen` nur bei einem Ende am Karfreitag (Notifikation offen). -/
def verjaehrungsende (rechnerisch : Datum) : Ende :=
  Fristfunktion.zivilrecht.ende (argKalender .offen) rechnerisch.toTag

/-- Ist die Frist, die am rechnerischen Tag endet, am `tag` abgelaufen? `nein` bis zum verschobenen Ende, `ja` danach; `offen` nur bei einem Ende am Karfreitag. -/
def fristAbgelaufen (rechnerisch tag : Datum) : Wertung :=
  Wertung.nicht ((verjaehrungsende rechnerisch).rechtzeitig tag.toTag)

/-- § 113 Abs 3 (drei Monate): Die Ansprüche verjähren in drei Monaten von dem Zeitpunkt an, in dem die übrigen Gesellschafter von dem Abschluss des Geschäfts oder der Teilnahme
    Kenntnis erlangen: Ende am entsprechenden Tag des dritten Folgemonats.
    @key p113/abs3 -/
def kurzfristEnde (kenntnis : Datum) : Datum := Datum.plusMonate kenntnis 3

/-- § 113 Abs 3 (fünf Jahre): Sie verjähren ohne Rücksicht auf diese Kenntnis in fünf Jahren von ihrer Entstehung an. -/
def langfristEnde (entstehung : Datum) : Datum := Datum.plusJahre entstehung 5

/-- Die Arten der Ansprüche, nach denen die Verjährung zu prüfen ist. -/
inductive Anspruchsart where
  /-- Ein Anspruch nach § 113 Abs 1 (Schadensersatz, Eintritt). -/
  | nachParagraph113
  /-- Eine zwischen den Gesellschaftern vereinbarte Vertragsstrafe (RS0034478). -/
  | vertragsstrafe
  deriving DecidableEq, Repr

/-- Ist ein Anspruch nach § 113 am `tag` verjährt? Die kürzere der beiden Fristen entscheidet (`oder`): drei Monate ab Kenntnis (falls `kenntnis` bekannt ist) oder fünf Jahre
    ab Entstehung. Für die Vertragsstrafe gilt § 113 Abs 3 nicht (`none`).
    @key p113/abs3 -/
def verjaehrungNachP113 (art : Anspruchsart) (entstehung : Datum) (kenntnis : Option Datum) (tag : Datum) : Option Wertung :=
  match art with
  | .vertragsstrafe => none
  | .nachParagraph113 =>
    some (Wertung.oder (fristAbgelaufen (langfristEnde entstehung) tag)
      (match kenntnis with
       | none => .nein
       | some k => fristAbgelaufen (kurzfristEnde k) tag))

theorem og_pflichten_verjaehrung_beispiele :
    -- Kenntnis am Donnerstag, 15. 1. 2026: Ende Mittwoch, 15. 4. 2026 (kein freier Tag); beidseitig
    verjaehrungNachP113 .nachParagraph113 ⟨2026, 1, 1⟩ (some ⟨2026, 1, 15⟩) ⟨2026, 4, 15⟩ = some .nein ∧
    verjaehrungNachP113 .nachParagraph113 ⟨2026, 1, 1⟩ (some ⟨2026, 1, 15⟩) ⟨2026, 4, 16⟩ = some .ja ∧
    -- Kenntnis am 12. 1. 2026: Ende Sonntag, 12. 4. 2026, rückt auf Montag, 13. 4. (noch nicht verjährt); am 14. 4. verjährt
    verjaehrungNachP113 .nachParagraph113 ⟨2026, 1, 1⟩ (some ⟨2026, 1, 12⟩) ⟨2026, 4, 12⟩ = some .nein ∧
    verjaehrungNachP113 .nachParagraph113 ⟨2026, 1, 1⟩ (some ⟨2026, 1, 12⟩) ⟨2026, 4, 13⟩ = some .nein ∧
    verjaehrungNachP113 .nachParagraph113 ⟨2026, 1, 1⟩ (some ⟨2026, 1, 12⟩) ⟨2026, 4, 14⟩ = some .ja ∧
    -- ohne Kenntnis: nur die fünf Jahre ab Entstehung (1. 3. 2026: Ende Samstag, 1. 3. 2031, rückt auf Montag, 3. 3.; am 4. 3. verjährt)
    verjaehrungNachP113 .nachParagraph113 ⟨2026, 3, 1⟩ none ⟨2030, 12, 31⟩ = some .nein ∧
    verjaehrungNachP113 .nachParagraph113 ⟨2026, 3, 1⟩ none ⟨2031, 3, 1⟩ = some .nein ∧
    verjaehrungNachP113 .nachParagraph113 ⟨2026, 3, 1⟩ none ⟨2031, 3, 3⟩ = some .nein ∧
    verjaehrungNachP113 .nachParagraph113 ⟨2026, 3, 1⟩ none ⟨2031, 3, 4⟩ = some .ja ∧
    -- die Fünfjahresfrist verjährt auch bei bekannter Kenntnis, wenn die Dreimonatsfrist noch läuft (Kenntnis am 1. 2. 2031)
    verjaehrungNachP113 .nachParagraph113 ⟨2026, 3, 1⟩ (some ⟨2031, 2, 1⟩) ⟨2031, 3, 4⟩ = some .ja := by
  decide +kernel

/-- RS0034478: Eine Vertragsstrafe unterliegt nicht der kurzen Verjährung des § 113 Abs 3. -/
theorem vertragsstrafe_nicht_p113 (e : Datum) (k : Option Datum) (t : Datum) :
    verjaehrungNachP113 .vertragsstrafe e k t = none := rfl

/-- § 113 Abs 4: Das Recht der Gesellschafter, die Auflösung der Gesellschaft zu verlangen, wird durch diese Vorschriften nicht berührt, ob ein Verstoß vorliegt oder nicht
    (`_verstoss`).
    @key p113/abs4 -/
def aufloesungsrechtBeruehrt (_verstoss : Bool) : Bool := false

/-- Dokumentationssatz (kein Prüfsatz): § 113 Abs 4 lässt das Recht, die Auflösung zu verlangen, unberührt; die Funktion ist konstant. -/
theorem aufloesungsrecht_beispiele : aufloesungsrechtBeruehrt true = false ∧ aufloesungsrechtBeruehrt false = false := by decide

/-- **Verjährung mit Ende am Karfreitag (Notifikation offen):** Endet die Frist rechnerisch am Karfreitag, 14. 4. 2028, ist das Ende `offen` zwischen dem 14. und dem Dienstag, 18. 4. 2028
    (Samstag, Sonntag und Ostermontag dazwischen). Am 14. 4. ist die Frist nicht abgelaufen (`nein`), vom 15. bis 18. 4. `offen`, ab dem 19. 4. abgelaufen (`ja`). -/
theorem verjaehrung_karfreitag :
    verjaehrungsende ⟨2028, 4, 14⟩ = Ende.offen (Datum.toTag ⟨2028, 4, 14⟩) (Datum.toTag ⟨2028, 4, 18⟩) ∧
    fristAbgelaufen ⟨2028, 4, 14⟩ ⟨2028, 4, 14⟩ = .nein ∧ fristAbgelaufen ⟨2028, 4, 14⟩ ⟨2028, 4, 15⟩ = .offen ∧
    fristAbgelaufen ⟨2028, 4, 14⟩ ⟨2028, 4, 18⟩ = .offen ∧ fristAbgelaufen ⟨2028, 4, 14⟩ ⟨2028, 4, 19⟩ = .ja := by
  decide +kernel

end AustrianLawLean.UGB.OGGesellschafterpflichten
