import AustrianLawLean.AVG.Fristen
import AustrianLawLean.KHVG.Direktanspruch

/-!
# Zulassung, Abmeldung, Aufhebung und Kennzeichen (§§ 37, 43, 44, 59 KFG)

Fassung: RIS, geltende Fassung am 6. Dezember 2026. KFG 1967 § 37 (`NOR40279585`), § 43 (`NOR40277026`),
§ 44 (`NOR40273762`), § 59 (`NOR40277036`).

Zitate:
* **§ 37 Abs 1 Satz 1 KFG:** „Kraftfahrzeuge und Anhänger sind auf Antrag und, soweit dies erforderlich
  ist, unter Vorschreibung entsprechender Auflagen zum Verkehr zuzulassen, wenn die im Abs. 2
  angeführten Voraussetzungen erfüllt sind.“
* **§ 37 Abs 2 Satz 1 KFG** (gekürzt): „Kraftfahrzeuge und Anhänger dürfen nur zugelassen werden, wenn
  der Antragsteller glaubhaft macht, dass er der rechtmäßige Besitzer des Fahrzeuges ist oder das
  Fahrzeug auf Grund eines Abzahlungsgeschäftes im Namen des rechtmäßigen Besitzers innehat, wenn er
  seinen Hauptwohnsitz oder Sitz, bei Antragstellern ohne Sitz im Bundesgebiet eine Betriebsstätte im
  Bundesgebiet hat […], wenn er eine Erklärung über die beabsichtigte Verwendungsbestimmung des
  Fahrzeuges abgibt und wenn er folgende Nachweise erbringt: a) bei der erstmaligen Zulassung den
  entsprechenden Genehmigungsnachweis für das Fahrzeug […]; b) eine Versicherungsbestätigung für das
  Fahrzeug gemäß § 61 Abs. 1; dies gilt jedoch nicht für Fahrzeuge, die gemäß § 59 Abs. 2 von der
  Versicherungspflicht ausgenommen sind; c) bei beabsichtigter Verwendungsbestimmung des Fahrzeuges zur
  gewerbsmäßigen Beförderung oder zur gewerbsmäßigen Vermietung ohne Beistellung eines Lenkers eine
  Bestätigung der zuständigen gesetzlichen Interessenvertretung über das Vorliegen der Berechtigung zu
  dieser Verwendung; […] f) bei rechtmäßigem Besitz auf Grund eines Bestandvertrages eine
  Zustimmungserklärung des Bestandgebers zur beantragten Zulassung; […] h) bei den der wiederkehrenden
  Begutachtung unterliegenden Fahrzeugen das letzte für das Fahrzeug ausgestellte Gutachten gemäß § 57a
  Abs. 4, sofern bereits eine wiederkehrende Begutachtung fällig geworden ist und das Gutachten noch
  nicht in der Begutachtungsplakettendatenbank gemäß § 57c gespeichert ist.“
* **§ 37 Abs 2a Satz 2 KFG:** „Weitere Zulassungen dürfen nur vorgenommen werden, wenn keine
  Zulassungssperre in der Genehmigungsdatenbank oder der Zulassungsevidenz eingetragen ist.“
* **§ 43 Abs 1 Satz 1 KFG:** „Die Zulassung eines Kraftfahrzeuges oder Anhängers erlischt, wenn der
  Zulassungsbesitzer das Fahrzeug bei der Behörde abgemeldet hat, in deren örtlichem Wirkungsbereich das
  Fahrzeug zugelassen ist oder in deren örtlichem Wirkungsbereich er seinen Aufenthalt hat.“
* **§ 43 Abs 3 KFG:** „Das Kennzeichen ist auf Antrag des Zulassungsbesitzers längstens zwölf Monate,
  gerechnet vom Tage der 1. Abmeldung oder 2. Ummeldung auf ein Wechselkennzeichen oder 3. Zuweisung
  eines Wunschkennzeichens an freizuhalten und dem Antragsteller für ein Fahrzeug zuzuweisen, wenn er
  dies vor Ablauf von zwölf Monaten beantragt.“
* **§ 43 Abs 4 KFG:** „Der Zulassungsbesitzer hat sein Fahrzeug abzumelden, wenn a) das Fahrzeug nicht
  mehr zur Verwendung auf Straßen mit öffentlichem Verkehr bestimmt ist, b) er den dauernden Standort
  des Fahrzeuges in den örtlichen Wirkungsbereich einer anderen Behörde verlegt hat, c) er nicht mehr
  der rechtmäßige Besitzer oder, bei Fahrzeugen, die der Zulassungsbesitzer auf Grund eines
  Abzahlungsgeschäftes im Namen des Besitzers innehatte (§ 37 Abs. 2), nicht mehr Inhaber des
  Fahrzeuges ist; die Pflicht zur Abmeldung des Fahrzeuges entfällt bei Zulassungsbesitzern, die das
  Fahrzeug in Bestand gegeben haben und keine Zustimmungserklärung zu einer vom Bestandnehmer
  beantragten Zulassung abgegeben haben (§ 37 Abs. 2 lit. f), oder d) die vorgeschriebene
  Kraftfahrzeug-Haftpflichtversicherung für das Fahrzeug nicht besteht, beendet ist oder ihre
  Versicherungssummen die vorgeschriebenen Mindestsummen nicht erreichen.“
* **§ 44 Abs 1 KFG** (gekürzt): „Die Zulassung ist von der Behörde, die das Fahrzeug zugelassen hat,
  aufzuheben, wenn a) sich das Fahrzeug nicht in verkehrs- und betriebssicherem Zustand befindet oder
  mehr Lärm, Rauch, übler Geruch oder schädliche Luftverunreinigungen als bei ordnungsgemäßem Zustand
  und sachgemäßem Betrieb unvermeidlich ist, verursacht werden und nicht glaubhaft gemacht wird, dass
  es erst nach Behebung dieses Zustandes weiter auf Straßen mit öffentlichem Verkehr verwendet wird,
  […] c) die Gemeinschaftseinrichtung der zum Betrieb der Kraftfahrzeug-Haftpflichtversicherung
  berechtigten Versicherer der Behörde, in deren Wirkungsbereich das Fahrzeug zugelassen ist, unter
  Angabe des Kennzeichens angezeigt hat, dass kein haftender Versicherer festgestellt werden kann (§ 47
  Abs. 4b letzter Satz), oder d) das Fahrzeug-Genehmigungsdokument seine Gültigkeit verloren hat; dies
  gilt jedoch nicht bei der Genehmigung von Änderungen an einem Fahrzeug gemäß § 33 Abs. 2, oder e) die
  Bundesfinanzverwaltung dies für ein Fahrzeug beantragt, für das eine Anrechnung der
  Normverbrauchsabgabe gemäß § 12b Normverbrauchsabgabegesetz, BGBl. Nr. 695/1991 in der jeweils
  geltenden Fassung erfolgt ist.“
* **§ 44 Abs 2 KFG** (gekürzt): „Die Zulassung kann von der Behörde, die das Fahrzeug zugelassen hat,
  aufgehoben werden, wenn a) der Aufforderung, ein Fahrzeug zur Überprüfung vorzuführen, wiederholt
  nicht entsprochen wurde, b) ein Fahrzeug, das nur für bestimmte Straßenzüge (Routen) zugelassen ist,
  wiederholt auf anderen Straßen mit öffentlichem Verkehr verwendet wurde, c) Auflagen, unter denen das
  Fahrzeug zugelassen worden ist, nicht eingehalten wurden, d) ein vorübergehend zugelassenes Fahrzeug
  zur gewerbsmäßigen Beförderung verwendet wurde (§ 38 Abs. 3), e) das Fahrzeug-Genehmigungsdokument
  durch die Genehmigung von Änderungen am Fahrzeug seine Gültigkeit verloren hat und der Behörde nicht
  abgeliefert wurde (§ 33 Abs. 2) oder f) bei Fahrzeugen, die zur Verwendung zur gewerbsmäßigen
  Beförderung oder zur gewerbsmäßigen Vermietung ohne Beistellung eines Lenkers gemäß § 103 Abs. 1 lit.
  c Z 22 GewO 1973 bestimmt sind, die in Betracht kommende Gewerbeberechtigung erloschen ist. g) der
  Zulassungsbesitzer den Verpflichtungen gemäß § 43 Abs. 4 lit. a bis c nicht nachkommt, h) der
  Zulassungsbesitzer gestorben ist oder i) der Zulassungsbesitzer eine juristische Person, eine
  Personengesellschaft des Handelsrechtes oder eine Genossenschaft ist, diese aufgelöst oder beendigt
  worden ist, j) von einer Zulassungsstelle bei der Zulassung eines Fahrzeugs einschlägige
  Rechtsvorschriften nicht beachtet wurden und das Fahrzeug rechtswidrig zugelassen worden ist.“
* **§ 44 Abs 3 und 3a KFG:** „(3) Eine Beschwerde gegen die Aufhebung der Zulassung gemäß Abs. 1 lit. a
  oder c hat keine aufschiebende Wirkung. (3a) In den Fällen des Abs. 1 lit. a und lit. d sowie des
  Abs. 2 lit. a und lit. e ist in der Genehmigungsdatenbank eine Zulassungssperre einzutragen und auf
  Teil II der Zulassungsbescheinigung zu vermerken.“
* **§ 59 Abs 1 lit a KFG:** „Eine den Vorschriften des Kraftfahrzeug-Haftpflichtversicherungsgesetzes
  1994, BGBl. Nr. 651/1994 (KHVG 1994), in der jeweils geltenden Fassung entsprechende
  Kraftfahrzeug-Haftpflichtversicherung, auf die österreichisches Recht anzuwenden ist, muß bei einem zum
  Betrieb dieses Versicherungszweiges in Österreich berechtigten Versicherer bestehen a) für
  Kraftfahrzeuge und Anhänger, die zum Verkehr zugelassen sind (§§ 37 bis 39)“
* **§ 59 Abs 2 KFG:** „Fahrzeuge im Besitz des Bundes, der Länder, der Gemeindeverbände, der
  Ortsgemeinden mit mehr als 50 000 Einwohnern, der von diesen Gebietskörperschaften unter ihrer
  Haftung betriebenen Unternehmungen sowie Fahrzeuge von Verkehrsunternehmungen im ausschließlichen
  Eigentum des Bundes sind von der im Abs. 1 angeführten Versicherungspflicht ausgenommen. Diese
  Fahrzeugbesitzer haben bei Schäden, für die ohne die eingeräumte Ausnahme eine
  Kraftfahrzeug-Haftpflichtversicherung zu bestehen hätte, für Personen, die mit ihrem Willen beim
  Betriebe des Fahrzeuges tätig sind, in gleicher Weise und in gleichem Umfang einzutreten wie ein
  Haftpflichtversicherer bei Bestehen einer den Vorschriften des KHVG 1994 in der jeweils geltenden
  Fassung entsprechenden Kraftfahrzeug-Haftpflichtversicherung. Diese Verpflichtung entfällt, wenn die
  befreiten Fahrzeugbesitzer eine Kraftfahrzeug-Haftpflichtversicherung abgeschlossen haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KFG 1967 §43" --gericht Vwgh --text` (44 Treffer) und `"KFG 1967 §44"`
(89 Treffer), je die zehn neuesten Rechtssätze gelesen. Wortlaut:
* VwGH Ra 2015/11/0105 (28. Jänner 2016, `ECLI:AT:VWGH:2016:RA2015110105.L01`, Stammrechtssatz): »Bei der Frage, ob in den Fällen des § 44 Abs 2 KFG die Zulassung aufzuheben ist oder nicht, handelt es sich um eine Ermessensentscheidung«; ebenda `.L02` (`ECLI:AT:VWGH:2016:RA2015110105.L00`): »Die Aufhebung der Zulassung stellt keine Bestrafung eines
  ungehorsamen Zulassungsbesitzers dar, sondern eine vorbeugende Administrativmaßnahme im Interesse u.a.
  der Verkehrssicherheit«. Beides bestätigt den Wortlaut („kann […] aufgehoben werden“) und gibt ihm
  nichts hinzu (`aufhebungMoeglich` ist daher keine Pflicht).
* VwGH Ro 2014/02/0010 (31. Jänner 2014, `ECLI:AT:VWGH:2014:RO2014020010.J02`): »Ist der Zulassungsbesitzer eine physische Person, so gilt auch dann, wenn ein Gewerbe (Unternehmen) betrieben wird, als dauernder Standort des Fahrzeuges iSd § 43 Abs. 4 lit. b KFG 1967 immer der ‚Hauptwohnsitz‘« (Ergänzung zu lit b, im Modell steht `standortVerlegt` als Parameter); `.J01`: Die Verwaltungsübertretung nach § 43 Abs 4 lit b sei „ein Unterlassungsdelikt“ (Tatort nicht modelliert).
* VwGH 99/11/0267 (24. April 2001, `ECLI:AT:VWGH:2001:1999110267.X01`): Voraussetzung der Aufhebung nach § 44 Abs 2 lit g ist, dass der Zulassungsbesitzer den Verpflichtungen aus § 43 Abs 4 lit a bis c „nicht nachkommt“; bei lit b müsse er den Standort nach der Zulassung verlegt haben (Wortlaut des Rechtssatzes: »dass der Zulassungsbesitzer den dauernden Standort seines Fahrzeuges nach dessen
  Zulassung in den örtlichen Wirkungsbereich einer anderen Behörde verlegt, das Fahrzeug jedoch nicht
  abgemeldet hat«).
* VwGH 2010/11/0232 (26. September 2013, `ECLI:AT:VWGH:2013:2010110232.X01`) zu § 44 Abs 1 lit b in der damaligen Fassung (inzwischen aufgehoben, BGBl. I Nr. 40/2016; Anmerkung im RIS-Text der heutigen Fassung): Ob die Prämienvorschreibung zu Recht erfolgt ist, betreffe das Innenverhältnis; es komme »auf die Ursache des Unterbleibens einer Prämienzahlung nicht« an (Übergangsrecht, nicht modelliert).

## Befunde

* **Versicherungsbestätigung ist Zulassungsvoraussetzung, außer für befreite Besitzer
  (`zulassung_genau_ohne_maengel`, `ausnahme_beispiele`):** Der Bund, die Länder, Gemeindeverbände und
  Ortsgemeinden mit mehr als 50 000 Einwohnern brauchen keine Haftpflichtversicherung; eine Gemeinde mit
  50 000 Einwohnern genau schon. Sie stehen aber wie ein Versicherer für Schäden ein
  (`befreiter_haftet_ohne_versicherung`), solange sie keine Versicherung abgeschlossen haben.
* **Eine Zulassung gibt es nur ohne Mangel (`zulassung_genau_ohne_maengel`):** Der Antrag wird
  abgewiesen, sobald ein Mangel der Liste (Besitz, Inlandsbezug, Verwendungserklärung,
  Genehmigungsnachweis, Versicherungsbestätigung, Bestätigung der Interessenvertretung, Zustimmung des
  Bestandgebers, Gutachten, Zulassungssperre) vorliegt; das Modell liefert die Mängel, nicht nur ein
  Nein (`maengel`).
* **Abmeldepflicht beim Verkauf, nicht beim Vermieten (`abmeldung_beispiele`):** Wer das Fahrzeug
  verkauft (nicht mehr rechtmäßiger Besitzer), muss es abmelden; wer es in Bestand gegeben hat und
  keine Zustimmung zu einer Zulassung des Bestandnehmers abgegeben hat, nicht. Eine fehlende
  Haftpflichtversicherung löst die Abmeldepflicht nach lit d aus.
* **Zwingende und ermessensabhängige Aufhebung (`aufhebung_beispiele`, `mehr_gruende_nie_milder`):**
  Aus § 44 Abs 1 folgt die Pflicht, aufzuheben; aus Abs 2 nur die Möglichkeit. Zusätzliche Gründe
  machen die Folge nie milder. Eine Beschwerde hat nur bei Abs 1 lit a und c keine aufschiebende
  Wirkung (`ohneAufschiebendeWirkung`), nicht bei lit d und e.
* **Kennzeichen zwölf Monate frei (`kennzeichen_beispiele`):** Auf Antrag wird das Kennzeichen bis zu
  zwölf Monate ab der Abmeldung freigehalten; ein Antrag danach bekommt es nicht mehr.

**Annahmen:** (1) Die zwölf Monate rechnen nach § 32 Abs 2 AVG (Fristende am Tag gleicher Zahl im
letzten Monat); „vor Ablauf von zwölf Monaten“ wird als ‚spätestens am letzten Tag der Frist‘ gelesen
(Anwendung, nicht in der Rechtsprechung gefunden). (2) Alle Begriffe (rechtmäßiger Besitz, Inlandsbezug,
Standort, verkehrs- und betriebssicherer Zustand) sind Parameter der Aufrufer.

## Nicht modelliert

* Die Zulassungsstellen und das Verfahren (§§ 40 bis 40b), die Zuweisung des Kennzeichens (§§ 47 bis
  49: Kennzeichentafeln, Farben, Wunschkennzeichen), die Auflagen (§ 37 Abs 1 und 3), die Zulassung
  ohne Versicherungsbestätigung bei Fahrzeugen ohne Versicherungspflicht außer § 59 Abs 2 (etwa nach
  § 59 Abs 3), die Besonderheiten für Anhänger, Sattelfahrzeuge und Leasing.
* Doppelt vorhanden ist § 59 Abs 1 und 2 KFG: `KHVG/Direktanspruch` (`pflicht`) nimmt die Befreiung als
  Parameter `befreit`, dieses Modul leitet sie aus dem Besitzer ab (`ausgenommen`); die beiden stimmen
  überein (`stimmt_mit_khvg`). § 61 Abs 4 (Anzeige der Beendigung) steht nur in `KHVG/Direktanspruch`.
* Maut (BStMG): Der Zulassungsbesitzer als Haftender und Adressat der Ersatzmaut steht in
  `BStMG/Mautprellerei`; die Verbindung zur Lenkerauskunft (§ 103 Abs 2) ist dort nicht hergestellt.
* Die Unternehmungen der befreiten Gebietskörperschaften (§ 59 Abs 2 Satz 1 „unter ihrer Haftung
  betriebenen Unternehmungen“), die Versicherung selbst (siehe `KHVG/Direktanspruch`, § 61 Abs 4 KFG)
  und die Abnahme von Zulassungsschein und Kennzeichentafeln (§ 61 Abs 5).
* @nicht-modelliert 10011384/p59/abs1/litb: Versicherung für Probefahrten.
* @nicht-modelliert 10011384/p59/abs1/litc: Versicherung für Überstellungsfahrten.
* @nicht-modelliert 10011384/p59/abs3: Mitteilungen an die Europäische Kommission.
* @nicht-modelliert 10011384/p37/abs1/satz2: Mit der Zulassung wird das Kennzeichen bestimmt.
* @nicht-modelliert 10011384/p37/abs2/litd: Fahrzeuge für Diplomaten.
* @nicht-modelliert 10011384/p37/abs2/litg: Legitimationskarte für Diplomaten.
* @nicht-modelliert 10011384/p37/abs2/lith/satz2: Prüfnachweis aus einem anderen EU-Staat.
* @nicht-modelliert 10011384/p37/abs2/lith/satz3: Gemietetes Fahrzeug aus einem anderen EU-Staat.
* @nicht-modelliert 10011384/p37/abs2a/satz3: Zulassung auf Basis von Typendaten.
* @nicht-modelliert 10011384/p37/abs2a/satz4: Fehlender Datensatz: Das Verfahren wird unterbrochen.
* Tatort und Strafbarkeit der Unterlassung der Abmeldung (siehe `KFG/Strafen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37, 43, 44, 59 KFG, VwGH Ra 2015/11/0105 | `zulassung_genau_ohne_maengel`, `ausnahme_beispiele`, `abmeldung_beispiele`, `mehr_gruende_nie_milder`, `kennzeichen_beispiele`

namespace AustrianLawLean.KFG.Zulassung

open AustrianLawLean.AVG.Fristen

/-! ## Versicherungspflicht und ihre Ausnahme (§ 59 Abs 1 und 2) -/

/-- Besitzer eines Fahrzeuges im Sinn des § 59 Abs 2 KFG. -/
inductive Besitzer where
  /-- Eine Privatperson oder ein Unternehmen. -/
  | privatOderUnternehmen
  /-- Der Bund. -/
  | bund
  /-- Ein Land. -/
  | land
  /-- Ein Gemeindeverband. -/
  | gemeindeverband
  /-- Eine Ortsgemeinde mit der angegebenen Einwohnerzahl. -/
  | ortsgemeinde (einwohner : Nat)
  /-- Ein Verkehrsunternehmen im ausschließlichen Eigentum des Bundes. -/
  | bundesverkehrsunternehmen
  deriving DecidableEq, Repr

/-- § 59 Abs 2 Satz 1 KFG: Ist der Besitzer von der Versicherungspflicht ausgenommen? Ortsgemeinden
    nur bei mehr als 50 000 Einwohnern.
    * @key 10011384/p59/abs2/satz1 -/
def ausgenommen : Besitzer → Bool
  | .privatOderUnternehmen => false
  | .bund | .land | .gemeindeverband | .bundesverkehrsunternehmen => true
  | .ortsgemeinde n => decide (50000 < n)

/-- § 59 Abs 1 lit a und Abs 2 KFG: Muss für das zugelassene Fahrzeug eine
    Kraftfahrzeug-Haftpflichtversicherung bestehen?
    * @key 10011384/p59/abs1/satz1
    * @key 10011384/p59/abs1/lita -/
def versicherungspflichtig (b : Besitzer) : Bool := !ausgenommen b

/-- § 59 Abs 2 Satz 2 und 3 KFG: Der befreite Besitzer muss wie ein Haftpflichtversicherer einstehen,
    solange er keine Haftpflichtversicherung abgeschlossen hat.
    * @key 10011384/p59/abs2/satz2
    * @key 10011384/p59/abs2/satz3 -/
def stehtWieVersichererEin (b : Besitzer) (versicherungAbgeschlossen : Bool) : Bool :=
  ausgenommen b && !versicherungAbgeschlossen

/-- Beispiele: alle Ausgänge. Eine Gemeinde mit genau 50 000 Einwohnern ist nicht befreit. -/
theorem ausnahme_beispiele :
    versicherungspflichtig .privatOderUnternehmen = true ∧
    versicherungspflichtig .bund = false ∧
    versicherungspflichtig (.ortsgemeinde 50001) = false ∧
    versicherungspflichtig (.ortsgemeinde 50000) = true ∧
    versicherungspflichtig (.ortsgemeinde 3000) = true ∧
    stehtWieVersichererEin .land false = true ∧
    stehtWieVersichererEin .land true = false := by
  decide

/-- Befund: Wer befreit ist und nicht versichert hat, haftet wie ein Versicherer; wer
    versicherungspflichtig ist, nie auf diese Weise. -/
theorem befreiter_haftet_ohne_versicherung (b : Besitzer) (v : Bool) :
    stehtWieVersichererEin b v = true → versicherungspflichtig b = false := by
  intro h
  simp [stehtWieVersichererEin, versicherungspflichtig] at h ⊢
  exact h.1

/-- Übereinstimmung mit `KHVG.Direktanspruch.pflicht` für zugelassene Fahrzeuge: Wer hier
    versicherungspflichtig ist, hat dort `versicherungspflicht`; wer befreit ist, hat dort
    `befreitMitEintrittspflicht` (ohne Versicherung) bzw. `befreitVersichert`. -/
theorem stimmt_mit_khvg (b : Besitzer) (v : Bool) :
    KHVG.Direktanspruch.pflicht true false false (ausgenommen b) v =
      (if versicherungspflichtig b then .versicherungspflicht
       else if v then .befreitVersichert else .befreitMitEintrittspflicht) ∧
    (stehtWieVersichererEin b v = true ↔
      KHVG.Direktanspruch.pflicht true false false (ausgenommen b) v = .befreitMitEintrittspflicht) := by
  cases h : ausgenommen b <;> cases v <;>
    simp [KHVG.Direktanspruch.pflicht, versicherungspflichtig, stehtWieVersichererEin, h]

/-! ## Voraussetzungen der Zulassung (§ 37 Abs 2) -/

/-- Antrag auf Zulassung. Jedes Feld nennt, was glaubhaft gemacht oder nachgewiesen ist. -/
structure Antrag where
  /-- Der Antragsteller macht glaubhaft, dass er der rechtmäßige Besitzer ist (oder das Fahrzeug im
      Namen des rechtmäßigen Besitzers innehat). -/
  besitzGlaubhaft : Bool := false
  /-- Hauptwohnsitz oder Sitz (bzw. Betriebsstätte) im Bundesgebiet. -/
  inlandsbezug : Bool := false
  /-- Erklärung über die beabsichtigte Verwendungsbestimmung abgegeben. -/
  verwendungserklaerung : Bool := false
  /-- Genehmigungsnachweis (lit a) erbracht. -/
  genehmigungsnachweis : Bool := false
  /-- Versicherungsbestätigung (lit b) vorgelegt. -/
  versicherungsbestaetigung : Bool := false
  /-- Der Besitzer des Fahrzeuges (zur Frage, ob die Versicherungsbestätigung entfällt). -/
  besitzer : Besitzer := .privatOderUnternehmen
  /-- Verwendung zur gewerbsmäßigen Beförderung oder Vermietung ohne Lenker beabsichtigt (lit c). -/
  gewerbsmaessig : Bool := false
  /-- Bestätigung der gesetzlichen Interessenvertretung (lit c) vorgelegt. -/
  interessenvertretungBestaetigt : Bool := false
  /-- Der Besitz beruht auf einem Bestandvertrag (lit f). -/
  imBestand : Bool := false
  /-- Zustimmungserklärung des Bestandgebers (lit f) vorgelegt. -/
  zustimmungBestandgeber : Bool := false
  /-- Eine wiederkehrende Begutachtung ist bereits fällig geworden und das Gutachten noch nicht
      gespeichert (lit h): dann ist das letzte Gutachten vorzulegen. -/
  gutachtenNoetig : Bool := false
  /-- Das letzte Gutachten (lit h) vorgelegt. -/
  gutachtenVorgelegt : Bool := false
  /-- Eine Zulassungssperre ist eingetragen (§ 37 Abs 2a). -/
  zulassungssperre : Bool := false
  deriving DecidableEq, Repr

/-- Mängel eines Zulassungsantrags. -/
inductive Mangel where
  /-- Besitz nicht glaubhaft gemacht. -/
  | besitzNichtGlaubhaft
  /-- Kein Hauptwohnsitz, Sitz oder keine Betriebsstätte im Inland. -/
  | keinInlandsbezug
  /-- Keine Erklärung über die Verwendungsbestimmung. -/
  | verwendungserklaerungFehlt
  /-- Genehmigungsnachweis fehlt (lit a). -/
  | genehmigungsnachweisFehlt
  /-- Versicherungsbestätigung fehlt (lit b). -/
  | versicherungsbestaetigungFehlt
  /-- Bestätigung der Interessenvertretung fehlt (lit c). -/
  | interessenvertretungFehlt
  /-- Zustimmung des Bestandgebers fehlt (lit f). -/
  | zustimmungBestandgeberFehlt
  /-- Gutachten fehlt (lit h). -/
  | gutachtenFehlt
  /-- Zulassungssperre (Abs 2a). -/
  | zulassungssperre
  deriving DecidableEq, Repr

/-- § 37 Abs 2 und 2a KFG: Die Mängel eines Antrags, in der Reihenfolge der Bestimmung. Die
    Versicherungsbestätigung entfällt für Fahrzeuge, die nach § 59 Abs 2 ausgenommen sind.
    * @key 10011384/p37/abs2/satz1
    * @key 10011384/p37/abs2/lita
    * @key 10011384/p37/abs2/litb
    * @key 10011384/p37/abs2/litc
    * @key 10011384/p37/abs2/litf
    * @key 10011384/p37/abs2/lith/satz1
    * @key 10011384/p37/abs2a/satz1
    * @key 10011384/p37/abs2a/satz2 -/
def maengel (a : Antrag) : List Mangel :=
  (if a.besitzGlaubhaft then [] else [Mangel.besitzNichtGlaubhaft]) ++
  (if a.inlandsbezug then [] else [Mangel.keinInlandsbezug]) ++
  (if a.verwendungserklaerung then [] else [Mangel.verwendungserklaerungFehlt]) ++
  (if a.genehmigungsnachweis then [] else [Mangel.genehmigungsnachweisFehlt]) ++
  (if a.versicherungsbestaetigung || ausgenommen a.besitzer then []
   else [Mangel.versicherungsbestaetigungFehlt]) ++
  (if !a.gewerbsmaessig || a.interessenvertretungBestaetigt then []
   else [Mangel.interessenvertretungFehlt]) ++
  (if !a.imBestand || a.zustimmungBestandgeber then [] else [Mangel.zustimmungBestandgeberFehlt]) ++
  (if !a.gutachtenNoetig || a.gutachtenVorgelegt then [] else [Mangel.gutachtenFehlt]) ++
  (if a.zulassungssperre then [Mangel.zulassungssperre] else [])

/-- § 37 Abs 1 und 2 KFG: Ist das Fahrzeug zuzulassen (Voraussetzungen erfüllt)? Auflagen
    (§ 37 Abs 1) sind nicht modelliert.
    * @key 10011384/p37/abs1/satz1 -/
def zuzulassen (a : Antrag) : Bool := (maengel a).isEmpty

/-- Ein vollständiger Antrag einer Privatperson. -/
def vollstaendig : Antrag :=
  { besitzGlaubhaft := true, inlandsbezug := true, verwendungserklaerung := true,
    genehmigungsnachweis := true, versicherungsbestaetigung := true }

/-- Befund: Eine Zulassung gibt es genau dann, wenn kein Mangel vorliegt. Beispiele erreichen beide
    Ausgänge: der vollständige Antrag ja; ohne Versicherungsbestätigung nein (Mangel genannt); für den
    Bund auch ohne Versicherungsbestätigung ja; eine Zulassungssperre verhindert die Zulassung
    ebenso wie ein fehlendes Gutachten. -/
theorem zulassung_genau_ohne_maengel :
    zuzulassen vollstaendig = true ∧
    maengel { vollstaendig with versicherungsbestaetigung := false }
      = [.versicherungsbestaetigungFehlt] ∧
    zuzulassen { vollstaendig with versicherungsbestaetigung := false, besitzer := .bund } = true ∧
    zuzulassen { vollstaendig with zulassungssperre := true } = false ∧
    maengel { vollstaendig with gutachtenNoetig := true } = [.gutachtenFehlt] ∧
    zuzulassen { vollstaendig with gutachtenNoetig := true, gutachtenVorgelegt := true } = true ∧
    maengel { vollstaendig with gewerbsmaessig := true, imBestand := true }
      = [.interessenvertretungFehlt, .zustimmungBestandgeberFehlt] := by
  decide

/-- Befund (allgemein): Wer zugelassen wird, hat Besitz, Inlandsbezug, Verwendungserklärung und
    Genehmigungsnachweis. -/
theorem zulassung_braucht_grunddaten (a : Antrag) (h : zuzulassen a = true) :
    a.besitzGlaubhaft = true ∧ a.inlandsbezug = true ∧ a.verwendungserklaerung = true ∧
    a.genehmigungsnachweis = true := by
  unfold zuzulassen maengel at h
  cases hb : a.besitzGlaubhaft <;> cases hi : a.inlandsbezug <;>
    cases hv : a.verwendungserklaerung <;> cases hg : a.genehmigungsnachweis <;>
    simp_all

/-! ## Abmeldung (§ 43 Abs 1 und 4) -/

/-- Lage des Zulassungsbesitzers im Sinn des § 43 Abs 4 KFG. -/
structure Lage where
  /-- Lit a: Das Fahrzeug ist nicht mehr zur Verwendung auf Straßen mit öffentlichem Verkehr
      bestimmt. -/
  nichtMehrFuerStrassenBestimmt : Bool := false
  /-- Lit b: Der dauernde Standort liegt jetzt im Wirkungsbereich einer anderen Behörde. -/
  standortVerlegt : Bool := false
  /-- Lit c: Er ist nicht mehr rechtmäßiger Besitzer (oder Inhaber). -/
  nichtMehrBesitzer : Bool := false
  /-- Lit c Halbsatz 2: Er hat das Fahrzeug in Bestand gegeben. -/
  inBestandGegeben : Bool := false
  /-- Lit c Halbsatz 2: Er hat eine Zustimmungserklärung zu einer vom Bestandnehmer beantragten
      Zulassung abgegeben. -/
  zustimmungZurZulassungDesBestandnehmers : Bool := false
  /-- Lit d: Die vorgeschriebene Haftpflichtversicherung besteht nicht, ist beendet oder erreicht die
      Mindestsummen nicht. -/
  versicherungFehlt : Bool := false
  deriving DecidableEq, Repr

/-- § 43 Abs 4 KFG: Muss der Zulassungsbesitzer sein Fahrzeug abmelden? Lit c entfällt für den, der
    das Fahrzeug in Bestand gegeben und keine Zustimmung zu einer Zulassung des Bestandnehmers
    abgegeben hat.
    * @key 10011384/p43/abs4/lita
    * @key 10011384/p43/abs4/litc
    * @key 10011384/p43/abs4/litd -/
def abmeldepflichtig (l : Lage) : Bool :=
  l.nichtMehrFuerStrassenBestimmt || l.standortVerlegt ||
  (l.nichtMehrBesitzer &&
    !(l.inBestandGegeben && !l.zustimmungZurZulassungDesBestandnehmers)) ||
  l.versicherungFehlt

/-- Beispiele: Verkauf: Pflicht; Vermietung ohne Zustimmung: keine; Vermietung mit Zustimmung zur
    Zulassung des Mieters: Pflicht; Ende der Haftpflichtversicherung: Pflicht; nichts: keine. -/
theorem abmeldung_beispiele :
    abmeldepflichtig { nichtMehrBesitzer := true } = true ∧
    abmeldepflichtig { nichtMehrBesitzer := true, inBestandGegeben := true } = false ∧
    abmeldepflichtig { nichtMehrBesitzer := true, inBestandGegeben := true,
                       zustimmungZurZulassungDesBestandnehmers := true } = true ∧
    abmeldepflichtig { versicherungFehlt := true } = true ∧
    abmeldepflichtig { standortVerlegt := true } = true ∧
    abmeldepflichtig {} = false := by
  decide

/-! ## Aufhebung der Zulassung (§ 44) -/

/-- Gründe für die Aufhebung der Zulassung. Zuerst die des Abs 1 (zwingend), dann die des Abs 2. -/
inductive Grund where
  /-- Abs 1 lit a: Das Fahrzeug ist nicht verkehrs- und betriebssicher oder verursacht unvermeidbar
      zu viel Lärm, Rauch, Geruch oder Luftverunreinigung, und es wird nicht glaubhaft gemacht, dass es
      erst nach Behebung weiter verwendet wird. -/
  | unsicherOderZuVielEmission
  /-- Abs 1 lit c: Die Gemeinschaftseinrichtung der Versicherer zeigt an, dass kein haftender
      Versicherer festgestellt werden kann. -/
  | keinHaftenderVersicherer
  /-- Abs 1 lit d: Das Fahrzeug-Genehmigungsdokument hat seine Gültigkeit verloren (nicht bei
      Änderungen nach § 33 Abs 2). -/
  | genehmigungsdokumentUngueltig
  /-- Abs 1 lit e: Die Bundesfinanzverwaltung beantragt es (Anrechnung der Normverbrauchsabgabe). -/
  | normverbrauchsabgabe
  /-- Abs 2 lit a: Wiederholt nicht zur Überprüfung vorgeführt. -/
  | vorfuehrungVerweigert
  /-- Abs 2 lit b: Fahrzeug mit Routenzulassung wiederholt auf anderen Straßen verwendet. -/
  | routeVerletzt
  /-- Abs 2 lit c: Auflagen nicht eingehalten. -/
  | auflagenMissachtet
  /-- Abs 2 lit d: Vorübergehend zugelassenes Fahrzeug gewerbsmäßig zur Beförderung verwendet. -/
  | vorUebergehendGewerbsmaessig
  /-- Abs 2 lit e: Genehmigungsdokument durch Änderungsgenehmigung ungültig und nicht abgeliefert. -/
  | dokumentNichtAbgeliefert
  /-- Abs 2 lit f: Die Gewerbeberechtigung ist erloschen. -/
  | gewerbeberechtigungErloschen
  /-- Abs 2 lit g: Der Zulassungsbesitzer kommt der Abmeldepflicht nach § 43 Abs 4 lit a bis c nicht
      nach (nicht lit d). -/
  | abmeldepflichtMissachtet
  /-- Abs 2 lit h: Der Zulassungsbesitzer ist gestorben. -/
  | zulassungsbesitzerGestorben
  /-- Abs 2 lit i: Die juristische Person und andere Gesellschaften sind aufgelöst oder beendigt. -/
  | gesellschaftAufgeloest
  /-- Abs 2 lit j: Rechtswidrig zugelassen (Rechtsvorschriften bei der Zulassung nicht beachtet). -/
  | rechtswidrigZugelassen
  deriving DecidableEq, Repr

/-- Zwingend (Abs 1) oder im Ermessen (Abs 2). -/
inductive Art where
  | zwingend
  | ermessen
  deriving DecidableEq, Repr

/-- § 44 Abs 1 („ist […] aufzuheben“) gegenüber Abs 2 („kann […] aufgehoben werden“).
    * @key 10011384/p44/abs1/satz1
    * @key 10011384/p44/abs1/lita
    * @key 10011384/p44/abs1/litc
    * @key 10011384/p44/abs1/litd
    * @key 10011384/p44/abs1/lite
    * @key 10011384/p44/abs2/satz1
    * @key 10011384/p44/abs2/lita
    * @key 10011384/p44/abs2/litb
    * @key 10011384/p44/abs2/litc
    * @key 10011384/p44/abs2/litd
    * @key 10011384/p44/abs2/lite
    * @key 10011384/p44/abs2/litf
    * @key 10011384/p44/abs2/litg
    * @key 10011384/p44/abs2/lith
    * @key 10011384/p44/abs2/liti
    * @key 10011384/p44/abs2/litj -/
def Grund.art : Grund → Art
  | .unsicherOderZuVielEmission | .keinHaftenderVersicherer | .genehmigungsdokumentUngueltig
  | .normverbrauchsabgabe => .zwingend
  | _ => .ermessen

/-- Folge der Gründe für die Zulassung. -/
inductive Folge where
  /-- Kein Grund: keine Aufhebung. -/
  | keineAufhebung
  /-- Nur Gründe nach Abs 2: Die Behörde kann aufheben (Ermessen, nicht „muss“). -/
  | aufhebungMoeglich
  /-- Ein Grund nach Abs 1: Die Behörde hat aufzuheben. -/
  | aufhebungGeboten
  deriving DecidableEq, Repr

/-- Rang einer Folge. -/
def Folge.rang : Folge → Nat
  | .keineAufhebung => 0
  | .aufhebungMoeglich => 1
  | .aufhebungGeboten => 2

/-- Folge aus den beiden Fragen: Liegt ein zwingender Grund vor? Liegt überhaupt kein Grund vor? -/
def folgeAus (zwingend keinGrund : Bool) : Folge :=
  if zwingend then .aufhebungGeboten
  else if keinGrund then .keineAufhebung
  else .aufhebungMoeglich

/-- § 44 Abs 1 und 2 KFG: Folge der vorliegenden Gründe. -/
def folge (gruende : List Grund) : Folge :=
  folgeAus (gruende.any (fun g => g.art == .zwingend)) gruende.isEmpty

/-- § 44 Abs 3 KFG: Eine Beschwerde gegen die Aufhebung hat keine aufschiebende Wirkung bei Abs 1
    lit a und lit c.
    * @key 10011384/p44/abs3 -/
def ohneAufschiebendeWirkung (g : Grund) : Bool :=
  g == .unsicherOderZuVielEmission || g == .keinHaftenderVersicherer

/-- § 44 Abs 3a KFG: Eine Zulassungssperre ist einzutragen bei Abs 1 lit a und lit d sowie Abs 2 lit a
    und lit e.
    * @key 10011384/p44/abs3a -/
def zulassungssperreEintragen (g : Grund) : Bool :=
  g == .unsicherOderZuVielEmission || g == .genehmigungsdokumentUngueltig ||
  g == .vorfuehrungVerweigert || g == .dokumentNichtAbgeliefert

/-- Beispiele: alle drei Ausgänge. -/
theorem aufhebung_beispiele :
    folge [] = .keineAufhebung ∧
    folge [.vorfuehrungVerweigert] = .aufhebungMoeglich ∧
    folge [.auflagenMissachtet, .abmeldepflichtMissachtet] = .aufhebungMoeglich ∧
    folge [.genehmigungsdokumentUngueltig] = .aufhebungGeboten ∧
    folge [.vorfuehrungVerweigert, .keinHaftenderVersicherer] = .aufhebungGeboten ∧
    ohneAufschiebendeWirkung .keinHaftenderVersicherer = true ∧
    ohneAufschiebendeWirkung .genehmigungsdokumentUngueltig = false ∧
    zulassungssperreEintragen .genehmigungsdokumentUngueltig = true ∧
    zulassungssperreEintragen .keinHaftenderVersicherer = false := by
  decide

/-- Befund: Zusätzliche Gründe machen die Folge nie milder. -/
theorem mehr_gruende_nie_milder (g : Grund) (gs : List Grund) :
    (folge gs).rang ≤ (folge (g :: gs)).rang := by
  have h : ∀ zw leer c : Bool,
      (folgeAus zw leer).rang ≤ (folgeAus (c || zw) false).rang := by decide
  simp only [folge, List.any_cons, List.isEmpty_cons]
  exact h _ _ _

/-! ## Kennzeichen (§ 43 Abs 3) -/

/-- § 43 Abs 3 KFG: Letzter Tag, bis zu dem das Kennzeichen freigehalten wird: zwölf Monate ab dem Tag
    der Abmeldung (oder Ummeldung auf ein Wechselkennzeichen, Zuweisung eines Wunschkennzeichens),
    gerechnet nach § 32 Abs 2 AVG. -/
def freihaltungEnde (abmeldung : Datum) : Tag := (plusMonate abmeldung 12).toTag

/-- § 43 Abs 3 KFG: Wird das Kennzeichen dem Antragsteller zugewiesen? Nur wenn er es vor Ablauf der
    zwölf Monate beantragt (Annahme: spätestens am letzten Tag). -/
def kennzeichenZuweisbar (abmeldung : Datum) (antrag : Tag) : Bool :=
  decide (antrag ≤ freihaltungEnde abmeldung)

/-- Beispiele: Abmeldung am 15. März 2026: Antrag am 15. März 2027 noch rechtzeitig, am 16. März 2027
    nicht. Abmeldung am 29. Februar 2028: Frist endet am 28. Februar 2029 (Monatsende klemmt). -/
theorem kennzeichen_beispiele :
    kennzeichenZuweisbar ⟨2026, 3, 15⟩ (tagNr 2027 3 15) = true ∧
    kennzeichenZuweisbar ⟨2026, 3, 15⟩ (tagNr 2027 3 16) = false ∧
    freihaltungEnde ⟨2028, 2, 29⟩ = tagNr 2029 2 28 := by
  decide

end AustrianLawLean.KFG.Zulassung
