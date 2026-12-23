import AustrianLawLean.AVG.Fristen

/-!
# Abgabenhinterziehung und grob fahrlässige Abgabenverkürzung (§§ 8, 13, 33, 34, 49 FinStrG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. FinStrG § 8 (`NOR40173948`), § 13
(`NOR12043044`), § 33 (`NOR40273559`), § 34 (`NOR40273560`), § 49 (`NOR40123233`).

Zitate:
* **§ 8 Abs 1 FinStrG:** „Vorsätzlich handelt, wer einen Sachverhalt verwirklichen will, der einem
  gesetzlichen Tatbild entspricht; dazu genügt es, daß der Täter diese Verwirklichung ernstlich für möglich
  hält und sich mit ihr abfindet.“
* **§ 8 Abs 2 FinStrG:** „Fahrlässig handelt, wer die Sorgfalt außer acht läßt, zu der er nach den Umständen
  verpflichtet und nach seinen geistigen und körperlichen Verhältnissen befähigt ist und die ihm zuzumuten
  ist, und deshalb nicht erkennt, daß er einen Sachverhalt verwirklichen könne, der einem gesetzlichen
  Tatbild entspricht. Fahrlässig handelt auch, wer es für möglich hält, daß er einen solchen Sachverhalt
  verwirkliche, ihn aber nicht herbeiführen will.“
* **§ 8 Abs 3 FinStrG:** „Grob fahrlässig handelt, wer ungewöhnlich und auffallend sorgfaltswidrig handelt,
  sodass der Eintritt eines dem gesetzlichen Tatbild entsprechenden Sachverhaltes als geradezu wahrscheinlich
  vorhersehbar war.“
* **§ 13 Abs 1 FinStrG:** „Die Strafdrohungen für vorsätzliche Finanzvergehen gelten nicht nur für die
  vollendete Tat, sondern auch für den Versuch und für jede Beteiligung an einem Versuch.“
* **§ 13 Abs 2 FinStrG:** „Die Tat ist versucht, sobald der Täter seinen Entschluß, sie auszuführen oder
  einen anderen dazu zu bestimmen (§ 11), durch eine der Ausführung unmittelbar vorangehende Handlung
  betätigt.“
* **§ 33 Abs 1 FinStrG:** „Der Abgabenhinterziehung macht sich schuldig, wer vorsätzlich unter Verletzung
  einer abgabenrechtlichen Anzeige-, Offenlegungs- oder Wahrheitspflicht eine Abgabenverkürzung bewirkt oder
  zu Unrecht Verluste erklärt, die in zukünftigen Veranlagungszeiträumen einkommensmindernd geltend gemacht
  werden könnten.“
* **§ 33 Abs 2 FinStrG:** „Der Abgabenhinterziehung macht sich weiters schuldig, wer vorsätzlich a) unter
  Verletzung der Verpflichtung zur Abgabe von dem § 21 des Umsatzsteuergesetzes 1994 entsprechenden
  Voranmeldungen eine Verkürzung von Umsatzsteuer (Vorauszahlungen oder Gutschriften) oder b) unter Verletzung
  der Verpflichtung zur Führung von dem § 76 des Einkommensteuergesetzes 1988 sowie dazu ergangener
  Verordnungen entsprechenden Lohnkonten eine Verkürzung von Lohnsteuer, Dienstgeberbeiträgen zum
  Ausgleichsfonds für Familienbeihilfen oder Zuschlägen zum Dienstgeberbeitrag bewirkt und dies nicht nur für
  möglich, sondern für gewiß hält.“
* **§ 33 Abs 3 lit a und b FinStrG:** „Eine Abgabenverkürzung nach Abs. 1 oder 2 ist bewirkt, a) mit
  Bekanntgabe des Bescheides oder Erkenntnisses, mit dem bescheidmäßig festzusetzende Abgaben zu niedrig
  festgesetzt wurden oder wenn diese infolge Unkenntnis der Abgabenbehörde von der Entstehung des
  Abgabenanspruches mit dem Ablauf der gesetzlichen Erklärungsfrist (Anmeldefrist, Anzeigefrist) nicht
  festgesetzt werden konnten, b) wenn Abgaben, die selbst zu berechnen sind, ganz oder teilweise nicht
  entrichtet (abgeführt) wurden“ (Fälle c bis f nicht zitiert).
* **§ 33 Abs 4 FinStrG:** „Der Abgabenhinterziehung macht sich ferner schuldig, wer vorsätzlich eine
  Abgabenverkürzung dadurch bewirkt, daß er Sachen, für die eine Abgabenbegünstigung gewährt wurde, zu einem
  anderen als jenem Zweck verwendet, der für die Abgabenbegünstigung zur Bedingung gemacht war, und es
  unterläßt, dies der Abgabenbehörde vor der anderweitigen Verwendung anzuzeigen.“
* **§ 34 Abs 1 FinStrG:** „Der grob fahrlässigen Abgabenverkürzung macht sich schuldig, wer die im § 33 Abs.
  1 bezeichnete Tat grob fahrlässig begeht; § 33 Abs. 3 und Abs. 3a gelten entsprechend.“
* **§ 34 Abs 2 FinStrG:** „Der grob fahrlässigen Abgabenverkürzung macht sich auch schuldig, wer die im § 33
  Abs. 4 bezeichnete Tat grob fahrlässig begeht.“
* **§ 49 Abs 1 lit a FinStrG:** „Einer Finanzordnungswidrigkeit macht sich schuldig, wer vorsätzlich a)
  Abgaben, die selbst zu berechnen sind, insbesondere Vorauszahlungen an Umsatzsteuer, nicht spätestens am
  fünften Tag nach Fälligkeit entrichtet oder abführt, es sei denn, daß der zuständigen Abgabenbehörde bis zu
  diesem Zeitpunkt die Höhe des geschuldeten Betrages bekanntgegeben wird; im übrigen ist die Versäumung
  eines Zahlungstermines für sich allein nicht strafbar“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen: `ris.py judikatur "FinStrG §33" --gericht Vwgh` (399 Treffer, die ersten zehn gelesen) und
`--gericht Justiz` (150 Treffer, die ersten zehn gelesen).
* **OGH RS0126994:** »Werden bescheidmäßig festzusetzende Abgaben durch Nichtabgabe von
  Jahressteuererklärungen verkürzt, ist die Tat grundsätzlich mit dem Ablauf der gesetzlichen Erklärungsfrist
  vollendet (§ 33 Abs 3 lit a zweiter Fall FinStrG). Kommt es jedoch danach zur bescheidmäßigen
  Abgabenfestsetzung in der richtigen Höhe, prävaliert der erste Fall des § 33 Abs 3 lit a FinStrG, womit die
  Tat ins Versuchsstadium zurücktritt.« (`stand_bei_nichtabgabe`)
* **OGH RS0086719:** Die Abgabenhinterziehung nach § 33 Abs 2 lit a FinStrG wird, wenn in der Folge mit
  Beziehung auf den gleichen Umsatzsteuerverkürzungsbetrag und denselben Steuerzeitraum auch die
  Abgabenhinterziehung nach § 33 Abs 1 FinStrG zumindest versucht wird, von dieser konsumiert
  (`Hinterziehung.voranmeldungVerdraengt`).
* **VwGH Ra 2025/16/0044** (ECLI:AT:VWGH:2026:RA2025160044.L02): »Die Feststellung des verkürzten
  Abgabenbetrages ist keine Vorfrage, sondern vielmehr Hauptfrage des Finanzstrafverfahrens.« Der Betrag wird
  hier nur als Eingabe genommen (siehe `FinStrG/Strafrahmen.lean`).
* **VwGH Ra 2025/13/0112** (ECLI:AT:VWGH:2026:RA2025130112.L02): Aus der Annahme einer hinterzogenen Abgabe
  nach abgabenrechtlichen Maßstäben (§ 207 Abs 2 BAO) folgt nicht, dass nach finanzstrafrechtlichen Maßstäben
  eine Abgabenhinterziehung vorliegt (`FinStrG/Verjaehrung.lean`).

## Befunde

* **Wissentlichkeit bei Voranmeldung und Lohnkonten (`abs2_nur_wissentlich`):** Bedingter Vorsatz genügt für
  § 33 Abs 2 nicht; die Verkürzung muss für gewiss gehalten werden. Das Ergebnis heißt dann
  `tatbestandNichtErfuellt .wissentlichkeitFehlt`, nicht „straflos“: § 33 Abs 1 für die Jahreserklärung und
  § 49 Abs 1 lit a bleiben zu prüfen.
* **Grobe Fahrlässigkeit nie bei Abs 2 (`abs2_nie_grob_fahrlaessig`):** § 34 Abs 1 verweist auf § 33 Abs 1,
  Abs 2 auf § 33 Abs 4, nicht auf § 33 Abs 2. Die grob fahrlässige Verkürzung von Umsatzsteuer-Vorauszahlungen
  durch bloße Nichtabgabe oder Falschabgabe der Voranmeldung ist nach § 34 nicht strafbar. **OGH RS0095976:** »Ein dem
  § 33 Abs 2 lit a FinStrG entsprechendes Fahrlässigkeitsdelikt ist dem Finanzstrafgesetz fremd.«
* **Leichte Fahrlässigkeit nie Finanzvergehen nach §§ 33, 34 (`leichte_fahrlaessigkeit_nie_hinterziehung_oder_verkuerzung`).**
* **Fahrlässigkeit kennt keinen Versuch (`fahrlaessig_nie_versuch`):** § 13 Abs 1 gilt nur für vorsätzliche
  Finanzvergehen.
* **Nichtabgabe (`stand_bei_nichtabgabe`):** Wer die Erklärung nicht abgibt, hat mit Ablauf der Erklärungsfrist
  vollendet, es sei denn, die Behörde setzt später richtig fest; dann bleibt es beim Versuch (OGH RS0126994).
* **Fünf-Tage-Grenze (`fuenf_tage_grenze`):** Die Zahlung am fünften Tag nach Fälligkeit ist noch keine
  Finanzordnungswidrigkeit nach § 49 Abs 1 lit a; am sechsten Tag schon, außer die Höhe wurde bis zum fünften
  Tag bekanntgegeben (`bekanntgabe_verhindert_49`). Gerechnet werden Kalendertage, ohne Verschiebung auf
  einen Werktag (Lesart des Wortlauts: ‚über den fünften Tag nach Fälligkeit hinaus‘ ist kein
  Fristende, das § 108 Abs 3 BAO verschöbe; § 56 Abs 2 FinStrG verweist für „Fristen“ nur im
  verwaltungsbehördlichen Verfahren auf die BAO; kein Rechtssatz gefunden; die Säumnis nach § 217 BAO
  rechnet dagegen in Werktagen, siehe `BAO/Saeumnis.lean`). Belegt ist nur, dass sich der Fälligkeitstag selbst
  verschiebt: § 210 Abs 3 BAO (`NOR40013957`, Fassung vom 5. 12. 2026): „Werden Abgaben,
  ausgenommen Eingangs- oder Ausgangsabgaben, an einem Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder
  24. Dezember fällig, so gilt als Fälligkeitstag der nächste Tag, der nicht einer der vorgenannten Tage ist.“
  Der Parameter `f` ist daher der Fälligkeitstag nach dieser Regel; ob der fünfte Tag danach selbst verschoben
  wird, entscheidet keine gefundene Entscheidung (VwGH und OGH zu § 49 und § 56 FinStrG gesichtet; die
  Entscheidungen des UFS und des BFG, die § 108 BAO im Finanzstrafverfahren anwenden, betreffen
  Rechtsmittelfristen und Fälligkeit von Geldstrafen).
  Abgefragt (Issue #41, Stand 9. 12. 2026): § 56 Abs 2 FinStrG (`NOR40273563`) steht im Zweiten Unterabschnitt
  (Verwaltungsbehördliches Finanzstrafverfahren) und erklärt für „Anbringen, Niederschriften, Aktenvermerke,
  Vorladungen, Erledigungen, Fristen sowie Zwangs- und Ordnungsstrafen“ den 3. Abschnitt der BAO „sinngemäß“ für
  anwendbar; § 108 Abs 3 BAO (`NOR12043881`) verschiebt „das Ende einer Frist“ auf den nächsten Werktag. Ob der
  fünfte Tag nach Fälligkeit eine solche Frist ist, sagt keine Entscheidung. VwGH-Volltextsuche „fünften Tag
  nach Fälligkeit“ (4 Rechtssätze: Ra 2023/16/0085, 2011/16/0080, 2009/16/0188, 99/15/0142) und BVwG (1
  Entscheidung W233 1222337-4, nur Sachverhalt) nennen den Tag nur als Tatbild; zu Samstag, Sonntag, Feiertag
  oder § 108 Abs 3 BAO nichts. OGH (Justiz): keine Treffer; Rechtssätze zu BAO § 108 (VwGH Ra 2022/13/0035,
  Ra 2020/15/0124, Ra 2018/15/0038) betreffen Einbringung von Schriftsätzen. Zwei Websuchen ohne bindenden Fund.
  Das Modell bleibt bei Kalendertagen (`fuenf_tage_grenze_wochenende`). Offen bleibt auch die Dreitagesfrist des § 211 Abs 2 BAO (`NOR40274683`)
  (Gutschrift „zwar verspätet, aber noch innerhalb von drei Tagen nach Ablauf der zur Entrichtung einer Abgabe
  zustehenden Frist“ bleibt „ohne Rechtsfolgen“), ob sie im Finanzstrafrecht neben der Fünf-Tage-Grenze wirkt.

**Annahmen:** Alle Merkmale (Pflichtverletzung, Verkürzung bewirkt, unmittelbares Ansetzen, Schuldform) sind
Eingaben; das Modell prüft nicht, ob eine Pflicht verletzt wurde. Es gibt genau eine Schuldform je Tat. Es gilt das
Recht seit 1. Jänner 2016: Davor strafte § 34 (`NOR40123219`) jede Fahrlässigkeit; für solche Taten gibt
`FinStrG/Schuld.lean` keine `Schuldform` heraus, sondern `fahrlaessigAlt`, und beurteilt sie selbst.

## Nicht modelliert

* In eigenen Modulen: Zeitpunkt der Bewirkung (§ 33 Abs 3 und 3a), Wertbetrag bei Verlusten und Zusammentreffen von Abs 1 mit
  Abs 2 (`Hinterziehung`), Schmuggel und Hehlerei (`Eingangsabgaben`), Abgabenbetrug (`Qualifikation`), die übrigen
  Finanzordnungswidrigkeiten (`Ordnungswidrigkeiten`).
* Untauglicher Versuch und Rücktritt (§ 13 Abs 3, § 14) sowie Beteiligung (§§ 11, 12) stehen in
  `FinStrG/Versuch.lean`, Irrtum, Alter und Zurechnungsfähigkeit (§§ 7, 9) in `FinStrG/Schuld.lean`. Das Ergebnis
  `hinterziehungsversuch` heißt daher nur, dass ein Versuch vorliegt, nicht, dass er strafbar ist.
* Beweisfragen: Vorsatz und grobe Fahrlässigkeit sind Wertungen, die im Verfahren festzustellen sind (VwGH
  Ra 2025/13/0112: anderes Beweismaß als im Abgabenverfahren).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 13, 33, 34, 49 FinStrG, OGH RS0126994, RS0086719, VwGH Ra 2025/16/0044, Ra 2025/13/0112 | `abs2_nur_wissentlich`, `abs2_nie_grob_fahrlaessig`, `fahrlaessig_nie_versuch`, `fuenf_tage_grenze`

namespace AustrianLawLean.FinStrG.Tatbestand

open AustrianLawLean.AVG.Fristen (Tag)

/-- Schuldform nach § 8 FinStrG, in der Abstufung, die §§ 33 und 34 brauchen. -/
inductive Schuldform where
  /-- § 33 Abs 2: Der Täter hält die Verkürzung „nicht nur für möglich, sondern für gewiß“ (zugleich
      Vorsatz nach § 8 Abs 1). -/
  | wissentlich
  /-- § 8 Abs 1: Vorsatz, auch bedingter (ernstlich für möglich halten und sich abfinden), ohne
      Wissentlichkeit. -/
  | vorsatz
  /-- § 8 Abs 3: grobe Fahrlässigkeit. -/
  | grobFahrlaessig
  /-- § 8 Abs 2: einfache (leichte) Fahrlässigkeit. -/
  | leichtFahrlaessig
  deriving DecidableEq, Repr

/-- § 8 Abs 1: Vorsatz (wissentlich oder sonst vorsätzlich). -/
def Schuldform.istVorsatz : Schuldform → Bool
  | .wissentlich => true
  | .vorsatz => true
  | _ => false

/-- Der Weg der Tat, nach den Absätzen des § 33. -/
inductive Weg where
  /-- § 33 Abs 1 und § 34 Abs 1: Verletzung einer Anzeige-, Offenlegungs- oder Wahrheitspflicht
      (Jahreserklärung u. Ä.). -/
  | veranlagung
  /-- § 33 Abs 2 lit a: Verkürzung von Umsatzsteuer unter Verletzung der Voranmeldungspflicht. -/
  | voranmeldung
  /-- § 33 Abs 2 lit b: Verkürzung von Lohnsteuer, DB oder DZ unter Verletzung der Lohnkontenpflicht. -/
  | lohnkonten
  /-- § 33 Abs 4 und § 34 Abs 2: zweckwidrige Verwendung begünstigter Sachen ohne Anzeige. -/
  | abgabenbeguenstigung
  /-- § 33 Abs 1 zweiter Fall und § 34 Abs 1: zu Unrecht erklärte Verluste, die in künftigen Veranlagungszeiträumen einkommensmindernd geltend gemacht werden könnten. Strafbar erst seit 1. Jänner 2026
      (`Hinterziehung.verlusteStrafbar`). Bewirkt ist die Tat mit Bekanntgabe des Bescheides, der den Verlust ausweist (Abs 3a). -/
  | verluste
  deriving DecidableEq, Repr

/-- § 33 Abs 2: Die Wege der Voranmeldung und der Lohnkonten, die Wissentlichkeit verlangen. -/
def Weg.istAbs2 : Weg → Bool
  | .voranmeldung => true
  | .lohnkonten => true
  | _ => false

/-- Der Sachverhalt, wie §§ 33 und 34 ihn abfragen. -/
structure Tat where
  /-- Weg nach § 33. -/
  weg : Weg := .veranlagung
  /-- § 33 Abs 1: Eine Anzeige-, Offenlegungs- oder Wahrheitspflicht (Abs 2: Voranmelde- oder
      Lohnkontenpflicht, Abs 4: Anzeigepflicht vor der Zweckänderung) wurde verletzt. -/
  pflichtverletzung : Bool := true
  /-- Schuldform (§ 8). -/
  schuld : Schuldform
  /-- § 33 Abs 3 und 3a: Die Abgabenverkürzung ist bewirkt (Zeitpunkt: `Hinterziehung.bewirktAm`). -/
  verkuerzungBewirkt : Bool := true
  /-- § 13 Abs 2: Der Täter hat seinen Entschluss durch eine der Ausführung unmittelbar vorangehende
      Handlung betätigt. -/
  unmittelbarAngesetzt : Bool := true
  deriving DecidableEq, Repr

/-- Gründe, aus denen §§ 33 und 34 nicht erfüllt sind. Das ist kein Freispruch von jedem Finanzvergehen:
    andere Tatbestände (§§ 49, 51, auch § 33 Abs 1 neben Abs 2) bleiben zu prüfen. -/
inductive Grund where
  /-- § 33 Abs 1: keine Pflichtverletzung. -/
  | pflichtverletzungFehlt
  /-- § 33 Abs 2: Verkürzung nicht für gewiss gehalten (und § 34 verweist nicht auf Abs 2). -/
  | wissentlichkeitFehlt
  /-- Nur leichte Fahrlässigkeit: weder § 33 noch § 34. -/
  | nurLeichteFahrlaessigkeit
  /-- Vorsatz, aber keine Verkürzung bewirkt und kein unmittelbares Ansetzen (§ 13 Abs 2). -/
  | keinVersuch
  /-- Grobe Fahrlässigkeit, aber keine Verkürzung bewirkt: der Versuch ist nicht strafbar (§ 13 Abs 1). -/
  | fahrlaessigerVersuchStraflos
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach §§ 33, 34, 13. -/
inductive Ergebnis where
  /-- § 33: vollendete Abgabenhinterziehung. -/
  | hinterziehung
  /-- § 33 mit § 13 Abs 1 und 2: versuchte Abgabenhinterziehung; Untauglichkeit und Rücktritt sind nicht geprüft
      (`FinStrG.Versuch.versuchStrafbar`). -/
  | hinterziehungsversuch
  /-- § 34: grob fahrlässige Abgabenverkürzung. -/
  | grobFahrlaessigeVerkuerzung
  /-- §§ 33, 34 nicht erfüllt (siehe `Grund`); nicht gleichbedeutend mit „straflos“. -/
  | tatbestandNichtErfuellt (grund : Grund)
  deriving DecidableEq, Repr

/-- §§ 33, 34, 13 FinStrG: Prüfreihenfolge Pflichtverletzung, Wissentlichkeit bei Abs 2, dann nach
    Schuldform: Vorsatz (vollendet oder Versuch), grobe Fahrlässigkeit (nur vollendet), sonst nichts. -/
def ergebnis (t : Tat) : Ergebnis :=
  if !t.pflichtverletzung then .tatbestandNichtErfuellt .pflichtverletzungFehlt
  else if t.weg.istAbs2 && decide (t.schuld ≠ .wissentlich) then
    .tatbestandNichtErfuellt .wissentlichkeitFehlt
  else if t.schuld.istVorsatz then
    (if t.verkuerzungBewirkt then .hinterziehung
     else if t.unmittelbarAngesetzt then .hinterziehungsversuch
     else .tatbestandNichtErfuellt .keinVersuch)
  else if t.schuld == .grobFahrlaessig then
    (if t.verkuerzungBewirkt then .grobFahrlaessigeVerkuerzung
     else .tatbestandNichtErfuellt .fahrlaessigerVersuchStraflos)
  else .tatbestandNichtErfuellt .nurLeichteFahrlaessigkeit

/-- Befund (§ 33 Abs 2): Bei Voranmeldung und Lohnkonten genügt bedingter Vorsatz nicht. -/
theorem abs2_nur_wissentlich (w : Weg) (hw : w.istAbs2 = true) (p b u : Bool) :
    ergebnis { weg := w, pflichtverletzung := p, schuld := .vorsatz, verkuerzungBewirkt := b,
               unmittelbarAngesetzt := u }
      = (if p then .tatbestandNichtErfuellt .wissentlichkeitFehlt
         else .tatbestandNichtErfuellt .pflichtverletzungFehlt) := by
  cases p <;> simp [ergebnis, hw]

/-- Befund (§ 34 verweist nur auf § 33 Abs 1 und Abs 4): Bei Voranmeldung und Lohnkonten ist das Ergebnis
    nie eine grob fahrlässige Abgabenverkürzung. -/
theorem abs2_nie_grob_fahrlaessig (t : Tat) (h : t.weg.istAbs2 = true) :
    ergebnis t ≠ .grobFahrlaessigeVerkuerzung := by
  obtain ⟨w, p, s, b, u⟩ := t
  simp only at h
  cases p <;> cases s <;> cases b <;> cases u <;> simp [ergebnis, h, Schuldform.istVorsatz]

/-- Befund: Leichte Fahrlässigkeit ist nie Abgabenhinterziehung, Versuch oder grob fahrlässige
    Verkürzung. -/
theorem leichte_fahrlaessigkeit_nie_hinterziehung_oder_verkuerzung (t : Tat)
    (h : t.schuld = .leichtFahrlaessig) :
    ∃ g, ergebnis t = .tatbestandNichtErfuellt g := by
  obtain ⟨w, p, s, b, u⟩ := t
  simp only at h
  subst h
  cases w <;> cases p <;> cases b <;> cases u <;> simp [ergebnis, Weg.istAbs2, Schuldform.istVorsatz]

/-- Befund (§ 13 Abs 1): Bei Fahrlässigkeit gibt es nie einen strafbaren Versuch. -/
theorem fahrlaessig_nie_versuch (t : Tat) (h : t.schuld.istVorsatz = false) :
    ergebnis t ≠ .hinterziehungsversuch ∧ ergebnis t ≠ .hinterziehung := by
  obtain ⟨w, p, s, b, u⟩ := t
  simp only at h
  cases w <;> cases p <;> cases s <;> cases b <;> cases u <;>
    simp_all [ergebnis, Weg.istAbs2, Schuldform.istVorsatz]

/-- Befund: Ohne Pflichtverletzung ist weder § 33 noch § 34 erfüllt. -/
theorem ohne_pflichtverletzung_nichts (t : Tat) (h : t.pflichtverletzung = false) :
    ergebnis t = .tatbestandNichtErfuellt .pflichtverletzungFehlt := by
  simp [ergebnis, h]

/-! ## Nicht-Leerheit: jeder Ausgang kommt vor -/

/-- Beispiele für jeden Ausgang: Hinterziehung (Jahreserklärung, Vorsatz), Versuch, grob fahrlässige
    Verkürzung, und jeder Grund der Nichterfüllung. -/
theorem beispiele_ergebnis :
    ergebnis { schuld := .vorsatz } = .hinterziehung ∧
    ergebnis { weg := .voranmeldung, schuld := .wissentlich } = .hinterziehung ∧
    ergebnis { schuld := .vorsatz, verkuerzungBewirkt := false } = .hinterziehungsversuch ∧
    ergebnis { schuld := .grobFahrlaessig } = .grobFahrlaessigeVerkuerzung ∧
    ergebnis { weg := .verluste, schuld := .vorsatz } = .hinterziehung ∧
    ergebnis { weg := .verluste, schuld := .grobFahrlaessig } = .grobFahrlaessigeVerkuerzung ∧
    ergebnis { weg := .abgabenbeguenstigung, schuld := .grobFahrlaessig }
      = .grobFahrlaessigeVerkuerzung ∧
    ergebnis { schuld := .vorsatz, pflichtverletzung := false }
      = .tatbestandNichtErfuellt .pflichtverletzungFehlt ∧
    ergebnis { weg := .voranmeldung, schuld := .vorsatz }
      = .tatbestandNichtErfuellt .wissentlichkeitFehlt ∧
    ergebnis { weg := .lohnkonten, schuld := .grobFahrlaessig }
      = .tatbestandNichtErfuellt .wissentlichkeitFehlt ∧
    ergebnis { schuld := .leichtFahrlaessig } = .tatbestandNichtErfuellt .nurLeichteFahrlaessigkeit ∧
    ergebnis { schuld := .vorsatz, verkuerzungBewirkt := false, unmittelbarAngesetzt := false }
      = .tatbestandNichtErfuellt .keinVersuch ∧
    ergebnis { schuld := .grobFahrlaessig, verkuerzungBewirkt := false }
      = .tatbestandNichtErfuellt .fahrlaessigerVersuchStraflos := by
  decide

/-! ## Vollendung bei Nichtabgabe (§ 33 Abs 3 lit a, OGH RS0126994) -/

/-- Stand der Tat. -/
inductive Stand where
  | vollendet
  | versucht
  deriving DecidableEq, Repr

/-- § 33 Abs 3 lit a zweiter Fall und OGH RS0126994: Wurde die Erklärung nicht abgegeben und ist die
    Erklärungsfrist abgelaufen, ist die Tat vollendet, solange nicht später richtig festgesetzt wird;
    dann tritt sie ins Versuchsstadium zurück. Vor Fristablauf: `none` (noch nichts bewirkt; ob schon
    ein Versuch vorliegt, sagt § 13 Abs 2). -/
def standBeiNichtabgabe (erklaerungsfristAbgelaufen spaeterRichtigFestgesetzt : Bool) : Option Stand :=
  if !erklaerungsfristAbgelaufen then none
  else if spaeterRichtigFestgesetzt then some .versucht
  else some .vollendet

/-- Beispiele für alle drei Ausgänge. -/
theorem stand_bei_nichtabgabe :
    standBeiNichtabgabe false false = none ∧ standBeiNichtabgabe true false = some .vollendet ∧
    standBeiNichtabgabe true true = some .versucht := by
  decide

/-! ## Finanzordnungswidrigkeit bei verspäteter Zahlung (§ 49 Abs 1 lit a) -/

/-- § 49 Abs 1 lit a: Wer vorsätzlich selbst zu berechnende Abgaben nicht spätestens am fünften Tag nach
    Fälligkeit entrichtet, ohne dass bis dahin die Höhe bekanntgegeben wurde. `entrichtet` ist der Tag der
    Zahlung (ist noch nicht gezahlt, der Stichtag der Beurteilung). -/
def finanzordnungswidrigkeit49 (vorsaetzlich : Bool) (faelligkeit entrichtet : Tag)
    (hoeheBisZumFuenftenTagBekannt : Bool) : Bool :=
  vorsaetzlich && decide (faelligkeit + 5 < entrichtet) && !hoeheBisZumFuenftenTagBekannt

/-- Befund: Zahlung am fünften Tag nach Fälligkeit ist nie strafbar, am sechsten schon (vorsätzlich und
    ohne Bekanntgabe). -/
theorem fuenf_tage_grenze (f : Tag) :
    finanzordnungswidrigkeit49 true f (f + 5) false = false ∧
    finanzordnungswidrigkeit49 true f (f + 6) false = true := by
  simp [finanzordnungswidrigkeit49]

/-- Issue #41, Beispiel: Fälligkeit Montag (Tag 0), fünfter Tag danach ist Samstag (Tag 5). Zahlung am
    folgenden Montag (Tag 7). Kalendertage (Modell): strafbar. Verschöbe man den fünften Tag auf den nächsten
    Werktag (Montag, Tag 7; hier als Schwelle `f + 7` über Fälligkeit 2 ausgedrückt), wäre dieselbe Zahlung
    noch rechtzeitig. Welche Lesart gilt, ist offen; das Modell rechnet die erste. -/
theorem fuenf_tage_grenze_wochenende :
    finanzordnungswidrigkeit49 true 0 7 false = true ∧
    finanzordnungswidrigkeit49 true 2 7 false = false ∧
    finanzordnungswidrigkeit49 true 0 5 false = false := by
  decide

/-- Befund: Wird die Höhe bis zum fünften Tag bekanntgegeben, ist die Verspätung für sich nicht strafbar. -/
theorem bekanntgabe_verhindert_49 (v : Bool) (f e : Tag) :
    finanzordnungswidrigkeit49 v f e true = false := by
  simp [finanzordnungswidrigkeit49]

/-- Befund: Ohne Vorsatz keine Finanzordnungswidrigkeit nach § 49 Abs 1 lit a. -/
theorem ohne_vorsatz_keine_49 (f e : Tag) (b : Bool) :
    finanzordnungswidrigkeit49 false f e b = false := by
  simp [finanzordnungswidrigkeit49]

end AustrianLawLean.FinStrG.Tatbestand
