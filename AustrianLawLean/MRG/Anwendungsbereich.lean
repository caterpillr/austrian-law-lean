import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.MRG.Mietvertrag

/-!
# Anwendungsbereich des MRG: Voll-, Teil- und Ausnahmebereich (§ 1 Abs 1 bis 5 MRG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026; § 49d, § 1 alt und § 20 WGG am 29. Dezember 2026. MRG § 1 (`NOR40105099`), Gesetzesnummer 10002531.

Zitate:
* **§ 1 Abs 1 MRG (Auszug):** „Dieses Bundesgesetz gilt für die Miete von Wohnungen, einzelnen
  Wohnungsteilen oder Geschäftsräumlichkeiten aller Art […] samt den etwa mitgemieteten (§ 1091 ABGB)
  Haus- oder Grundflächen“
* **§ 1 Abs 2 MRG:** „In den Anwendungsbereich dieses Bundesgesetzes fallen nicht 1. Mietgegenstände, die
  im Rahmen des Betriebes eines Beherbergungs-, Garagierungs-, Verkehrs-, Flughafenbetriebs-,
  Speditions- oder Lagerhausunternehmens oder eines hiefür besonders eingerichteten Heimes für ledige oder betagte
  Menschen, Lehrlinge, jugendliche Arbeitnehmer, Schüler oder Studenten vermietet werden, 1a. Wohnungen
  oder Wohnräume, die von einer karitativen oder humanitären Organisation im Rahmen sozialpädagogisch
  betreuten Wohnens vermietet werden, 2. Wohnungen, die auf Grund eines Dienstverhältnisses oder im
  Zusammenhang mit einem solchen als Dienst-, Natural- oder Werkswohnung überlassen werden, 3.
  Mietverträge, die durch Ablauf der Zeit ohne Kündigung erlöschen, sofern die ursprüngliche oder
  verlängerte vertragsmäßige Dauer ein halbes Jahr nicht übersteigt und der Mietgegenstand a) eine
  Geschäftsräumlichkeit oder b) eine Wohnung der Ausstattungskategorie A oder B (§ 15a Abs. 1 Z 1 und 2)
  ist und der Mieter diese nur zum schriftlich vereinbarten Zweck der Nutzung als Zweitwohnung wegen
  eines durch Erwerbstätigkeit verursachten vorübergehenden Ortswechsels mietet, 4. Wohnungen oder
  Wohnräume, die vom Mieter bloß als Zweitwohnung zu Zwecken der Erholung oder der Freizeitgestaltung
  gemietet werden; eine Zweitwohnung im Sinne der Z 3 und 4 liegt vor, wenn daneben ein gewöhnlicher
  Aufenthalt im Sinne des § 66 JN besteht, 5. Mietgegenstände in einem Gebäude mit nicht mehr als zwei
  selbständigen Wohnungen oder Geschäftsräumlichkeiten, wobei Räume, die nachträglich durch einen Ausbau
  des Dachbodens neu geschaffen wurden oder werden, nicht zählen.“
* **§ 1 Abs 3 MRG:** „Für Mietgegenstände in Gebäuden, die von einer gemeinnützigen Bauvereinigung im
  eigenen Namen errichtet worden sind, gelten die Bestimmungen dieses Bundesgesetzes nach Maßgabe des
  § 20 des Wohnungsgemeinnützigkeitsgesetzes.“
* **§ 1 Abs 4 MRG:** „Die §§ 14, 16b, 29 bis 36, 45, 46 und 49, nicht jedoch die übrigen Bestimmungen
  des I. und II. Hauptstückes, gelten für 1. Mietgegenstände, die in Gebäuden gelegen sind, die ohne
  Zuhilfenahme öffentlicher Mittel auf Grund einer nach dem 30. Juni 1953 erteilten Baubewilligung neu
  errichtet worden sind, 2. Mietgegenstände, die durch den Ausbau eines Dachbodens oder einen Aufbau auf
  Grund einer nach dem 31. Dezember 2001 erteilten Baubewilligung neu errichtet worden sind, sowie
  unausgebaute Dachbodenräumlichkeiten, die mit der Abrede vermietet werden, dass – wenn auch zum Teil
  oder zur Gänze durch den Hauptmieter – entweder in ihnen oder in einem an ihrer Stelle durchgeführten
  Aufbau eine Wohnung oder Geschäftsräumlichkeit errichtet werde, 2a. Mietgegenstände, die durch einen
  Zubau auf Grund einer nach dem 30. September 2006 erteilten Baubewilligung neu errichtet worden sind,
  3. Mietgegenstände, die im Wohnungseigentum stehen, sofern der Mietgegenstand in einem Gebäude gelegen
  ist, das auf Grund einer nach dem 8. Mai 1945 erteilten Baubewilligung neu errichtet worden ist.“
* **§ 1 Abs 5 MRG:** „Die §§ 14 und 29 bis 36, nicht jedoch die übrigen Bestimmungen des I. und II.
  Hauptstückes, gelten für Mietgegenstände in einem Wirtschaftspark, das ist eine wirtschaftliche Einheit
  von ausschließlich zu Geschäftszwecken genutzten Gebäuden und Liegenschaften in (auf) denen jedoch nicht
  überwiegend Handelsgewerbe im Sinne der Gewerbeordnung 1973 betrieben werden.“

* **§ 49d Abs 2 MRG (`NOR40026138`):** „§ 1 Abs. 2 und 4, § 16 und § 30 Abs. 2 jeweils in der Fassung der Mietrechtsnovelle 2001, BGBl. I Nr. 161/2001, gelten für Mietverträge, die nach dem 31. Dezember 2001 geschlossen wurden.“
* **§ 1 Abs 4 Z 2 MRG, Fassung bis 31. Dezember 2001 (`NOR12037203`):** „Wohnungen in einem Wohnhaus mit nicht mehr als zwei selbständigen Wohnungen, wobei Wohnräume, die nachträglich durch einen Ausbau des Dachbodens neu geschaffen wurden oder werden, nicht zählen,“
  Für solche Verträge gilt also die Teilanwendung mit Kündigungsschutz; die Vollausnahmen des heutigen Abs 2 Z 1a und 5 gibt es nicht. Gezählt werden nur Wohnungen (Parameter `geschaeftsraeume`).
* **§ 20 Abs 1 Z 1 lit b WGG (`NOR40244831`):** Die §§ 25 bis 42a MRG (darunter Kündigungsschutz und § 29) sind „auch in den Fällen anzuwenden, in denen § 1 des Mietrechtsgesetzes anderes bestimmt“. Deshalb geht die Zuordnung zur gemeinnützigen Bauvereinigung der Vollausnahme vor.

## Rechtsprechung

Abgefragt: `ris.py judikatur "MRG §1"` (Justiz).
* **OGH RS0066883** (`ECLI:AT:OGH0002:1984:RS0066883`): »Das MRG umfasst auf Grund des Wortlautes seines
  § 1 Abs 1 nur mehr "Raummiete".« Die Miete bloßer Grundflächen fällt also nicht darunter (Parameter
  `raummiete`).
* **OGH RS0069666** (`ECLI:AT:OGH0002:1983:RS0069666`): »Bei der Frage ob eine Zweitwohnung im Sinne des
  § 1 Abs 2 Z 4 MRG vorliegt, kommt es nicht auf die Verwendung, sondern auf den Vertragszweck an.«
* **OGH RS0133596** (`ECLI:AT:OGH0002:2021:RS0133596`): War bei Vertragsabschluss schon klar, dass beim
  vereinbarten Mietbeginn mehr als zwei selbständige Wohnungen oder Geschäftsräumlichkeiten vorhanden
  sein werden, ist nicht auf den baulichen Zustand beim Abschluss, sondern auf jenen beim Mietbeginn
  abzustellen (zu Abs 2 Z 5; im Modell ist `selbstaendigeObjekte` der Wert zum Mietbeginn).

**Zu § 1 Abs 5 (Wirtschaftspark; Issue #3, teilweise).** Abgefragt (Stand 9. 12. 2026): `ris.py` mit
`--datum` vor und nach der Einfügung, BGBl-PDF, Ausschussberichte auf parlament.gv.at, Entscheidungstexte
des OGH.
* **Normgeschichte:** Abs 5 wurde durch Art II I. Abschn Z 4 des 3. WÄG, BGBl 800/1993, „angefügt“ (BGBl-PDF) und steht im RIS erstmals in der Fassung vom 1. März 1994 (Fassung vom 1. Februar 1994
  ohne Abs 5), im Wortlaut seither unverändert. Der Katalog des Abs 4 lautete damals schon „§§ 14, 29 bis 36,
  45, 46 und 49“, umfasste also den des Abs 5 („§§ 14 und 29 bis 36“). Erst die WRN 2009, BGBl I 25/2009,
  fügte § 16b nur in Abs 4 ein (Fassung vom 1. 4. 2009; Initiativantrag 513/A, Ausschussbericht 122 BlgNR
  24. GP: „Die Bestimmung des § 16b MRG über die Kaution soll auch im Teilanwendungsbereich des MRG gelten.“).
  Beide Materialien erwähnen Abs 5 nicht; sie sagen nichts zum Zusammentreffen.
* **Materialien zu Abs 5** (Ausschussbericht 1268 BlgNR 18. GP, S 9 f, zugleich in OGH 1 Ob 34/99b zitiert):
  »Zur Sicherstellung dieser übergeordneten wirtschaftlichen Interessen sind auch für die sonst dem MRG voll
  unterliegenden Gebäude, die vor dem 1. Juli 1953 oder danach unter Zuhilfenahme öffentlicher Mittel
  errichtet worden sind, Ausnahmen vom Geltungsbereich des Mietrechtsgesetzes, insbesondere zusätzliche
  Befristungsmöglichkeiten (§ 29 Abs. 1 Z 3 lit. a), deshalb erforderlich«. Der Gesetzgeber hatte also
  Gebäude vor Augen, die nicht schon unter Abs 4 Z 1 fallen; ein Wort zum Fall, dass beide zutreffen, steht
  dort nicht. Auch § 29 Abs 1 Z 3 lit a in der Fassung des 3. WÄG nennt „einen Wirtschaftspark (§ 1 Abs. 5)“
  und „eine Wohnung in einem Wohnhaus mit nicht mehr als zwei selbständigen Wohnungen (§ 1 Abs. 4 Z 2)“
  nebeneinander als gleichrangige Fälle; das ist keine Aussage über das Zusammentreffen.
* **OGH 1 Ob 34/99b** (23. 3. 1999, Rechtssatz RS0111792, `JJT_19990323_OGH0002_0010OB00034_99B0000_000`)
  und **4 Ob 76/17f** (30. 5. 2017, `ECLI:AT:OGH0002:2018:E118298`, `JJT_20170530_OGH0002_0040OB00076_17F0000_000`):
  Der OGH folgt Dirnbacher, wonach „§ 1 Abs 5 MRG auf Liegenschaften mit bestehenden (vor dem 1. 3. 1994
  begründeten) Bestandverhältnissen nicht anwendbar (ist)“ (so 4 Ob 76/17f, Pkt 2, zu 1 Ob 34/99b). Das
  betrifft den Zeitpunkt, nicht das Zusammentreffen mit Abs 4; das Modell hat dafür keinen Parameter und
  setzt `wirtschaftspark` als erfüllt voraus (Nicht modelliert).
* **OGH 3 Ob 87/25b** (24. 9. 2025, `ECLI:AT:OGH0002:2025:0030OB00087.25B.0924.000`,
  `JJT_20250924_OGH0002_0030OB00087_25B0000_000`, Rz 26): „gemäß § 1 Abs 5 MRG für Mietgegenstände in einem
  Wirtschaftspark […] nur die §§ 14 und 29 bis 36, nicht jedoch die übrigen Bestimmungen des I. und II.
  Hauptstücks des MRG gelten“. Der Fall prüft nur Abs 5.
* **OGH 5 Ob 79/20h** (2. 10. 2020, `ECLI:AT:OGH0002:2021:E129780`, `JJT_20201002_OGH0002_0050OB00079_20H0000_000`, Pkt 3): »Wenn eine Vollausnahme von der Anwendbarkeit des MRG vorliegt, sind die Voraussetzungen für die
  Annahme einer Teilausnahme gar nicht erst zu prüfen.« Das betrifft Abs 2 (Vollausnahme) gegen Abs 5
  (Wirtschaftspark) und stützt `vollausnahme_geht_vor`. Auf das Verhältnis Abs 4 zu Abs 5 (zwei Teilausnahmen)
  lässt es sich nur als **Analogie** übertragen, und auch das nur schwach: Der Satz sagt, dass eine Teilausnahme
  neben einer Vollausnahme nicht zu prüfen ist, nicht, dass eine Teilausnahme eine andere verdrängt.
* **Ergebnis:** Keine bindende Entscheidung und kein Material findet sich zu einem Gebäude, das Abs 4 und
  Abs 5 zugleich erfüllt. Offen bleibt, ob für den Geschäftsraum im Wirtschaftspark eines Neubaus § 16b gilt
  (Modell: ja, weil beide Absätze „gelten für“ sagen und Abs 4 den Katalog des Abs 5 umfasst und um § 16b
  erweitert; Gegenlesart: Abs 5 schließe mit „nicht jedoch die übrigen Bestimmungen“ § 16b für Wirtschaftsparks
  aus). Die Gegenlesart ist nicht belegt; gesucht wurde in Rechtssätzen und Entscheidungstexten des OGH
  (Suchworte Wirtschaftspark, Norm MRG § 1) ohne Treffer zum Zusammentreffen.

## Befunde

* **Ein Gebäude mit Baubewilligung nach dem 30. Juni 1953 ohne öffentliche Mittel liegt nie im
  Vollanwendungsbereich:** Je nach Fall ist es Teilanwendung (Abs 4), Vollausnahme (Abs 2), Gebäude einer
  gemeinnützigen Bauvereinigung (Abs 3) oder nicht im MRG (`neubau_nach_1953_nie_voll`). In der
  Teilanwendung gelten nur §§ 14, 16b, 29 bis 36, 45, 46 und 49, also nicht die Mietzinsgrenze des § 16
  (`teil_gilt_kein_richtwert`).
* **Die Vollausnahme geht dem Teilanwendungsbereich vor:** Ein Haus mit höchstens zwei Wohnungen oder Geschäftsräumlichkeiten ist
  bei einem Vertrag ab 2002 auch dann ausgenommen, wenn es nach 1953 gebaut wurde (`vollausnahme_geht_vor`): dann gelten weder
  Kündigungsschutz noch Befristungsregeln des MRG (`ausnahme_ohne_mrg_schutz`).
* **Alte Verträge im Zweiwohnungshaus:** Bei Abschluss bis 31. Dezember 2001 liegt ein Zweiwohnungshaus im Teilanwendungsbereich (`zweiwohnungshaus_vor_2002_teil`).
* **Gemeinnützige Bauvereinigung vor Vollausnahme:** `gemeinnuetzig_geht_vor`. Das Modell sagt damit nur, dass § 20 WGG maßgeblich ist, nicht dass das MRG voll gilt.
* **Der Wirtschaftspark ist ein kleinerer Teilanwendungsbereich:** Es gelten nur §§ 14 und 29 bis 36,
  also keine Kaution nach § 16b (`wirtschaftspark_ohne_kaution`). Liegt zugleich ein Fall des Abs 4 vor,
  gelten beide Absätze nebeneinander und das Ergebnis ist `.teil` (`beispiel_grenzfaelle`). Ein
  Wirtschaftspark hat nur Geschäftsräumlichkeiten; Wohnungen darin gibt es im Modell nicht.
* **Gemeinnützige Bauvereinigungen:** § 1 Abs 3 verweist auf § 20 WGG; das Modell sagt dazu nichts und
  liefert `none` (`gemeinnuetzig_unbestimmt`).

## Nicht modelliert

* Die Einordnung, was „Wohnung“, „Geschäftsräumlichkeit“, „Gebäude“, „Dachbodenausbau“, „öffentliche
  Mittel“, „Zubau“ oder „Wirtschaftspark“ ist, und der Nachweis der Baubewilligung (Parameter).
* Gemischte Objekte und mitgemietete Grundflächen als Nebensache (Hauptsache entscheidet; OGH
  RS0069482, im Modell durch `raummiete` zusammengefasst).
* Die Bestimmungen des WGG nach § 1 Abs 3 und die Frage, ob die Einzelvorschriften des I. und II.
  Hauptstückes auch im Teilanwendungsbereich teilweise gelten (Modell: nur die in Abs 4 und 5
  genannten, so wie der Wortlaut es sagt).
* Das Gebäude nach Abs 4 Z 1 „neu errichtet“ im Sinn der Rechtsprechung (Wiederaufbau, Aufstockung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Abs 1 bis 5 MRG (Voll-, Teil-, Ausnahmebereich), OGH RS0066883, RS0069666, RS0133596 | `neubau_nach_1953_nie_voll`, `teil_gilt_kein_richtwert`, `vollausnahme_geht_vor`, `wirtschaftspark_ohne_kaution`

namespace AustrianLawLean.MRG.Anwendungsbereich

open Grundlagen

/-- Wie der Mietgegenstand entstanden ist (§ 1 Abs 4 Z 2, 2a MRG). -/
inductive Entstehung
  /-- Im Gebäude selbst, ohne Ausbau, Aufbau oder Zubau (Abs 4 Z 1, Z 3 zählen auf das Gebäude). -/
  | imGebaeude
  /-- Durch Ausbau eines Dachbodens oder einen Aufbau (Abs 4 Z 2 Satz 1). -/
  | dachbodenausbauOderAufbau
  /-- Unausgebauter Dachboden mit der Abrede, dass dort eine Wohnung oder Geschäftsräumlichkeit
      errichtet wird (Abs 4 Z 2 zweiter Teil). -/
  | dachbodenMitAusbauabrede
  /-- Durch einen Zubau (Abs 4 Z 2a). -/
  | zubau
  deriving DecidableEq, Repr

/-- Die für § 1 MRG erheblichen Tatsachen eines Mietgegenstands. Die Voreinstellung beschreibt eine
    Altbauwohnung (Baubewilligung 1890, zehn Wohnungen im Gebäude, keine Ausnahme). Ausnahmegründe
    sind standardmäßig nicht erfüllt; wer sich auf Abs 2 Z 3 oder Z 4 beruft, muss die Merkmale
    (`kategorieAB`, `berufszweitwohnung`, `gewoehnlicherAufenthaltAnderswo`) ausdrücklich setzen. -/
structure Objekt where
  /-- Abs 1: Miete von Räumen (Wohnung, Wohnungsteile, Geschäftsräumlichkeit), nicht bloßer Flächen. -/
  raummiete : Bool := true
  /-- Abs 1 und Abs 4 Z 1: Mietgegenstand ist eine Wohnung (sonst Geschäftsräumlichkeit). -/
  wohnung : Bool := true
  /-- Abs 2 Z 1: im Betrieb eines Beherbergungs-, Garagierungs-, Verkehrs-, Flughafenbetriebs-,
      Speditions- oder Lagerhausunternehmens oder besonderen Heims vermietet. -/
  betriebsRaum : Bool := false
  /-- Abs 2 Z 1a: sozialpädagogisch betreutes Wohnen einer karitativen oder humanitären Organisation. -/
  karitativ : Bool := false
  /-- Abs 2 Z 2: Dienst-, Natural- oder Werkswohnung. -/
  dienstwohnung : Bool := false
  /-- Abs 2 Z 3: Dauer des durch Zeitablauf erlöschenden Mietvertrags in Monaten (nur bei Befristung). -/
  befristetMonate : Option Nat := none
  /-- Abs 2 Z 3 lit b: Wohnung der Ausstattungskategorie A oder B. -/
  kategorieAB : Bool := false
  /-- Abs 2 Z 3 lit b: nur schriftlich vereinbarte Zweitwohnung wegen berufsbedingten Ortswechsels. -/
  berufszweitwohnung : Bool := false
  /-- Abs 2 Z 4: bloß als Zweitwohnung zu Zwecken der Erholung oder Freizeitgestaltung gemietet. -/
  freizeitzweitwohnung : Bool := false
  /-- Abs 2 letzter Halbsatz der Z 4: daneben besteht ein gewöhnlicher Aufenthalt (§ 66 JN). -/
  gewoehnlicherAufenthaltAnderswo : Bool := false
  /-- Abs 2 Z 5: Zahl der selbständigen Wohnungen oder Geschäftsräumlichkeiten im Gebäude zum
      Mietbeginn, ohne nachträglich durch Dachbodenausbau geschaffene Räume. -/
  selbstaendigeObjekte : Nat := 10
  /-- Davon Geschäftsräumlichkeiten: die alte Fassung des Abs 4 Z 2 zählt nur Wohnungen. -/
  geschaeftsraeume : Nat := 0
  /-- § 49d Abs 2 MRG: Tag des Vertragsabschlusses; § 1 Abs 2 und 4 idF der Mietrechtsnovelle 2001 gelten nur für Verträge nach dem 31. Dezember 2001. -/
  vertragsschluss : Datum := ⟨2010, 1, 1⟩
  /-- Abs 3: Gebäude von einer gemeinnützigen Bauvereinigung im eigenen Namen errichtet. -/
  gemeinnuetzigeBauvereinigung : Bool := false
  /-- Abs 4 Z 1, Z 3: Datum der Baubewilligung des Gebäudes. -/
  baubewilligungGebaeude : Datum := ⟨1890, 1, 1⟩
  /-- Abs 4 Z 1: Gebäude unter Zuhilfenahme öffentlicher Mittel errichtet. -/
  oeffentlicheMittel : Bool := false
  /-- Abs 4 Z 2, Z 2a: Wie der Mietgegenstand entstanden ist. -/
  entstehung : Entstehung := .imGebaeude
  /-- Abs 4 Z 2, Z 2a: Datum der Baubewilligung für Ausbau, Aufbau oder Zubau. -/
  baubewilligungAusbau : Datum := ⟨1890, 1, 1⟩
  /-- Abs 4 Z 3: Mietgegenstand steht im Wohnungseigentum. -/
  wohnungseigentum : Bool := false
  /-- Abs 5: Mietgegenstand in einem Wirtschaftspark. -/
  wirtschaftspark : Bool := false
  deriving DecidableEq, Repr

/-- Das Ergebnis der Einordnung nach § 1 MRG. -/
inductive Bereich
  /-- Abs 1 nicht erfüllt (keine Raummiete): das MRG gilt nicht. -/
  | nichtImMRG
  /-- Abs 2: Vollausnahme (es gelten ABGB und ggf. KSchG). -/
  | vollausnahme
  /-- Abs 3: gemeinnützige Bauvereinigung, es gilt das MRG nach Maßgabe des § 20 WGG. -/
  | gemeinnuetzig
  /-- Abs 4: Teilanwendungsbereich (§§ 14, 16b, 29 bis 36, 45, 46, 49). -/
  | teil
  /-- Abs 5: Wirtschaftspark (§§ 14, 29 bis 36). -/
  | wirtschaftspark
  /-- Vollanwendungsbereich (Abs 1, keine Ausnahme, kein Teilbereich). -/
  | voll
  deriving DecidableEq, Repr

/-- Eine Vorschrift des MRG, deren Geltung je Bereich verschieden ist. -/
inductive Vorschrift
  /-- § 12 (Abtretung des Mietrechts), I. Hauptstück. -/
  | abtretung12
  /-- § 14 (Mietrecht im Todesfall). -/
  | eintritt14
  /-- § 16 (Vereinbarungen über die Höhe des Hauptmietzinses), II. Hauptstück. -/
  | mietzins16
  /-- § 16b (Kaution). -/
  | kaution16b
  /-- § 24 (Anteil an besonderen Aufwendungen, Gemeinschaftsanlagen), II. Hauptstück. -/
  | gemeinschaftsanlagen24
  /-- § 27 (verbotene Vereinbarungen), II. Hauptstück. -/
  | verboteneAbloese27
  /-- §§ 29 bis 36 (Befristung, Kündigung, Verfahren). -/
  | befristungKuendigung29bis36
  /-- § 45 (Erhöhung nach Wertsicherung, Erhaltungsbeitrag). -/
  | p45
  /-- § 46. -/
  | p46
  /-- § 49. -/
  | p49
  deriving DecidableEq, Repr

/-- Abs 2 Z 3: Zweitwohnung wegen Erwerbstätigkeit oder Geschäftsräumlichkeit, befristet höchstens ein
    halbes Jahr (sechs Monate). -/
def ausnahmeZ3 (o : Objekt) : Bool :=
  match o.befristetMonate with
  | none => false
  | some m => m ≤ 6 && (!o.wohnung || (o.kategorieAB && o.berufszweitwohnung &&
      o.gewoehnlicherAufenthaltAnderswo))

/-- § 49d Abs 2 MRG: Wurde der Vertrag nach dem 31. Dezember 2001 geschlossen? -/
def nachNovelle2001 (o : Objekt) : Bool := Datum.lt ⟨2001, 12, 31⟩ o.vertragsschluss

/-- Abs 4 Z 2 in der Fassung bis 2001: Wohnung in einem Wohnhaus mit nicht mehr als zwei selbständigen Wohnungen, Vertrag bis 31. Dezember 2001. -/
def zweiwohnungshausAlt (o : Objekt) : Bool :=
  !nachNovelle2001 o && o.wohnung && decide (o.selbstaendigeObjekte - o.geschaeftsraeume ≤ 2)

/-- Abs 2: Liegt eine der Vollausnahmen Z 1, 1a, 2, 3, 4, 5 vor? Z 1a, 2 und 4 nennen „Wohnungen“ (oder
    Wohnräume) und gelten daher nur für Wohnungen, nicht für Geschäftsräumlichkeiten. Z 1a und 5
    kamen erst mit der Mietrechtsnovelle 2001 und gelten nur für Verträge ab 2002 (§ 49d Abs 2). -/
def vollausnahmeGilt (o : Objekt) : Bool :=
  o.betriebsRaum || (nachNovelle2001 o && o.wohnung && o.karitativ) || (o.wohnung && o.dienstwohnung) || ausnahmeZ3 o ||
    (o.wohnung && o.freizeitzweitwohnung && o.gewoehnlicherAufenthaltAnderswo) ||
    (nachNovelle2001 o && decide (o.selbstaendigeObjekte ≤ 2))

/-- Datum der Baubewilligung liegt nach dem Stichtag. -/
def nach (d stichtag : Datum) : Bool := Datum.lt stichtag d

/-- Abs 4: Liegt einer der Fälle Z 1, 2, 2a oder 3 vor? -/
def teilanwendung (o : Objekt) : Bool :=
  -- Z 1: Neubau nach dem 30. Juni 1953 ohne öffentliche Mittel
  (nach o.baubewilligungGebaeude ⟨1953, 6, 30⟩ && !o.oeffentlicheMittel) ||
  -- Z 2: Dachbodenausbau oder Aufbau nach dem 31. Dezember 2001, unausgebauter Dachboden mit Abrede
  (o.entstehung == .dachbodenausbauOderAufbau && nach o.baubewilligungAusbau ⟨2001, 12, 31⟩) ||
  o.entstehung == .dachbodenMitAusbauabrede ||
  -- Z 2a: Zubau nach dem 30. September 2006
  (o.entstehung == .zubau && nach o.baubewilligungAusbau ⟨2006, 9, 30⟩) ||
  -- Z 3: Wohnungseigentum in einem Gebäude mit Baubewilligung nach dem 8. Mai 1945
  (o.wohnungseigentum && nach o.baubewilligungGebaeude ⟨1945, 5, 8⟩) ||
  -- Z 2 in der Fassung bis 2001 (§ 49d Abs 2)
  zweiwohnungshausAlt o

/-- § 1 MRG: Einordnung eines Mietgegenstands. Reihenfolge: Abs 1 (Raummiete), Abs 3 (gemeinnützige Bauvereinigung,
    die nach § 20 Abs 1 Z 1 lit b WGG auch in den Fällen des § 1 anderen Inhalts gilt), Abs 2 (Vollausnahme), Abs 4 (Teilanwendung), Abs 5
    (Wirtschaftspark: nur Geschäftsräumlichkeiten, „ausschließlich zu Geschäftszwecken genutzt“), sonst
    Vollanwendung. Trifft Abs 4 und Abs 5 zugleich zu (ein Geschäftsraum im Wirtschaftspark, dessen
    Gebäude nach 1953 ohne öffentliche Mittel neu errichtet wurde), gelten die Vorschriften beider
    Absätze nebeneinander; da der Katalog des Abs 4 den des Abs 5 umfasst, ist das der
    Teilanwendungsbereich (`.teil`, mit § 16b, der nach Abs 5 allein nicht gälte). Das ist Anwendung
    des Wortlauts („gelten für“ in beiden Absätzen), keine Aussage des Gesetzes. -/
def bereich (o : Objekt) : Bereich :=
  if !o.raummiete then .nichtImMRG
  else if o.gemeinnuetzigeBauvereinigung then .gemeinnuetzig
  else if vollausnahmeGilt o then .vollausnahme
  else if teilanwendung o then .teil
  else if o.wirtschaftspark && !o.wohnung then .wirtschaftspark
  else .voll

/-- Gilt die Vorschrift im Bereich? `none` heißt: das Modell weiß es nicht (Abs 3 verweist auf § 20
    WGG). Im Teilanwendungsbereich gelten nur §§ 14, 16b, 29 bis 36, 45, 46 und 49 (Abs 4), im
    Wirtschaftspark nur §§ 14 und 29 bis 36 (Abs 5). -/
def gilt : Bereich → Vorschrift → Option Bool
  | .voll, _ => some true
  | .teil, .eintritt14 => some true
  | .teil, .kaution16b => some true
  | .teil, .befristungKuendigung29bis36 => some true
  | .teil, .p45 => some true
  | .teil, .p46 => some true
  | .teil, .p49 => some true
  | .teil, _ => some false
  | .wirtschaftspark, .eintritt14 => some true
  | .wirtschaftspark, .befristungKuendigung29bis36 => some true
  | .wirtschaftspark, _ => some false
  | .gemeinnuetzig, _ => none
  | .vollausnahme, _ => some false
  | .nichtImMRG, _ => some false

/-- Zuordnung zu der Einteilung in `MRG.Mietvertrag` (Prüfung 2). Für Fälle ohne Entsprechung `none`. -/
def fuerMietvertragPruefung : Bereich → Option Mietvertrag.Anwendungsbereich
  | .voll => some .voll
  | .teil => some .teil
  | .vollausnahme => some .ausnahme
  | _ => none

/-! ## Sätze -/

/-- Abs 4 Z 1: Ein Gebäude mit Baubewilligung nach dem 30. Juni 1953 ohne öffentliche Mittel liegt nie
    im Vollanwendungsbereich (je nach Vollausnahme oder Sonderregel des Abs 3: Teil, Vollausnahme,
    gemeinnützig oder außerhalb). -/
theorem neubau_nach_1953_nie_voll (o : Objekt)
    (h1 : Datum.lt ⟨1953, 6, 30⟩ o.baubewilligungGebaeude = true) (h2 : o.oeffentlicheMittel = false) :
    bereich o ≠ .voll := by
  have ht : teilanwendung o = true := by
    simp [teilanwendung, nach, h1, h2]
  intro h
  unfold bereich at h
  by_cases a : (!o.raummiete) = true <;> by_cases b : vollausnahmeGilt o = true <;>
    by_cases c : o.gemeinnuetzigeBauvereinigung = true <;> simp_all

/-- Abs 4 und Abs 2: Im Teilanwendungsbereich gelten § 16 (also der Richtwertmietzins) und § 27 nicht. -/
theorem teil_gilt_kein_richtwert :
    gilt .teil .mietzins16 = some false ∧ gilt .teil .verboteneAbloese27 = some false ∧
    gilt .teil .kaution16b = some true ∧ gilt .teil .eintritt14 = some true := by
  decide

/-- Abs 2 vor Abs 4: Ein Objekt in einem Gebäude mit höchstens zwei selbständigen Objekten ist bei einem Vertrag ab 2002
    Vollausnahme, auch wenn ein Fall des Abs 4 vorläge (außer bei gemeinnützigen Bauvereinigungen). -/
theorem vollausnahme_geht_vor (o : Objekt) (hr : o.raummiete = true) (h : o.selbstaendigeObjekte ≤ 2)
    (hv : nachNovelle2001 o = true) (hg : o.gemeinnuetzigeBauvereinigung = false) :
    bereich o = .vollausnahme := by
  simp [bereich, vollausnahmeGilt, hr, h, hv, hg]

/-- § 20 Abs 1 Z 1 lit b WGG: Bei einer gemeinnützigen Bauvereinigung entscheidet § 20 WGG, auch wo § 1 MRG sonst eine Ausnahme vorsähe. -/
theorem gemeinnuetzig_geht_vor (o : Objekt) (hr : o.raummiete = true) (hg : o.gemeinnuetzigeBauvereinigung = true) :
    bereich o = .gemeinnuetzig := by
  simp [bereich, hr, hg]

/-- § 49d Abs 2 MRG: Bei Abschluss bis 2001 ist eine Wohnung im Zweiwohnungshaus Teilanwendung (mit Kündigungsschutz), sofern kein anderer
    Ausnahmegrund vorliegt. -/
theorem zweiwohnungshaus_vor_2002_teil (o : Objekt) (hr : o.raummiete = true) (hw : o.wohnung = true)
    (h : o.selbstaendigeObjekte ≤ 2) (hv : nachNovelle2001 o = false) (hg : o.gemeinnuetzigeBauvereinigung = false)
    (ha : vollausnahmeGilt o = false) : bereich o = .teil := by
  have hz : zweiwohnungshausAlt o = true := by
    simp [zweiwohnungshausAlt, hv, hw]; omega
  simp [bereich, hr, hg, ha, teilanwendung, hz]

/-- Abs 4 und Abs 5: Alles, was im Wirtschaftspark gilt (§§ 14, 29 bis 36), gilt auch im Teilanwendungsbereich;
    der Teilanwendungsbereich kennt darüber hinaus § 16b, § 45, § 46 und § 49. Das ist die Grundlage für die
    Lesart, dass bei Zusammentreffen beider Absätze `.teil` herauskommt (Issue #3, Lesart). Im Wirtschaftspark
    allein gilt § 16b nicht (`wirtschaftspark_ohne_kaution`). -/
theorem teil_umfasst_wirtschaftspark (v : Vorschrift) :
    gilt .wirtschaftspark v = some true → gilt .teil v = some true := by
  cases v <;> decide

/-- Der Unterschied zwischen den Katalogen: Unter anderem § 16b, § 45, § 46 und § 49 gelten im Teilanwendungsbereich,
    nicht aber im Wirtschaftspark. -/
theorem teil_gegen_wirtschaftspark :
    gilt .teil .kaution16b = some true ∧ gilt .wirtschaftspark .kaution16b = some false ∧
    gilt .teil .p45 = some true ∧ gilt .wirtschaftspark .p45 = some false ∧
    gilt .teil .p46 = some true ∧ gilt .wirtschaftspark .p46 = some false ∧
    gilt .teil .p49 = some true ∧ gilt .wirtschaftspark .p49 = some false := by
  decide

/-- In der Vollausnahme (und außerhalb des MRG) gilt keine einzige der Vorschriften des MRG. -/
theorem ausnahme_ohne_mrg_schutz (v : Vorschrift) :
    gilt .vollausnahme v = some false ∧ gilt .nichtImMRG v = some false := by
  cases v <;> decide

/-- Abs 5: Im Wirtschaftspark gibt es keine Kaution nach § 16b, aber den Kündigungsschutz. -/
theorem wirtschaftspark_ohne_kaution :
    gilt .wirtschaftspark .kaution16b = some false ∧
    gilt .wirtschaftspark .befristungKuendigung29bis36 = some true := by
  decide

/-- Abs 3: Für gemeinnützige Bauvereinigungen verweist das MRG auf § 20 WGG, das Modell sagt `none`. -/
theorem gemeinnuetzig_unbestimmt (v : Vorschrift) : gilt .gemeinnuetzig v = none := by
  cases v <;> rfl

/-! ## Beispiele (Nicht-Leerheit, jeder Bereich) -/

/-- Altbau in Wien (Baubewilligung 1890, zehn Wohnungen): Vollanwendungsbereich. -/
theorem beispiel_altbau_voll : bereich {} = .voll := by decide

/-- Neubau von 2010 mit Baubewilligung 2008, ohne Förderung, mehrere Wohnungen: Teilanwendung. -/
theorem beispiel_neubau_2010_teil :
    bereich { baubewilligungGebaeude := ⟨2008, 3, 1⟩ } = .teil := by decide

/-- Einfamilienhaus (ein Objekt): Vollausnahme nach Abs 2 Z 5, auch wenn 2008 gebaut. -/
theorem beispiel_einfamilienhaus_ausnahme :
    bereich { baubewilligungGebaeude := ⟨2008, 3, 1⟩, selbstaendigeObjekte := 1 } = .vollausnahme := by
  decide

/-- Dienstwohnung, Zweitwohnung zur Erholung (mit Wohnsitz anderswo) und befristete Berufs-
    Zweitwohnung (6 Monate, Kategorie A, schriftlich): Vollausnahme. Mit 7 Monaten nicht mehr. -/
theorem beispiel_weitere_ausnahmen :
    bereich { dienstwohnung := true } = .vollausnahme ∧
    bereich { freizeitzweitwohnung := true, gewoehnlicherAufenthaltAnderswo := true } = .vollausnahme ∧
    bereich { freizeitzweitwohnung := true } = .voll ∧
    bereich { befristetMonate := some 6, kategorieAB := true, berufszweitwohnung := true
              gewoehnlicherAufenthaltAnderswo := true } = .vollausnahme ∧
    bereich { befristetMonate := some 7, kategorieAB := true, berufszweitwohnung := true
              gewoehnlicherAufenthaltAnderswo := true } = .voll := by
  decide

/-- Wohnungseigentum im Haus von 1960 (Abs 4 Z 3), Dachbodenausbau 2003 (Z 2) und Zubau 2007 (Z 2a):
    je Teilanwendung; ein Dachbodenausbau von 2001 und ein Zubau von 2006 sind noch Vollanwendung. -/
theorem beispiel_teilanwendungsfaelle :
    bereich { wohnungseigentum := true, baubewilligungGebaeude := ⟨1960, 1, 1⟩ } = .teil ∧
    bereich { entstehung := .dachbodenausbauOderAufbau, baubewilligungAusbau := ⟨2003, 5, 1⟩ } = .teil ∧
    bereich { entstehung := .zubau, baubewilligungAusbau := ⟨2007, 5, 1⟩ } = .teil ∧
    bereich { entstehung := .dachbodenausbauOderAufbau, baubewilligungAusbau := ⟨2001, 12, 31⟩ } = .voll ∧
    bereich { entstehung := .zubau, baubewilligungAusbau := ⟨2006, 9, 30⟩ } = .voll ∧
    bereich { wohnungseigentum := true, baubewilligungGebaeude := ⟨1940, 1, 1⟩ } = .voll := by
  decide

/-- Wirtschaftspark (Geschäftsräume), gemeinnützige Bauvereinigung, bloße Grundfläche. -/
theorem beispiel_restliche_bereiche :
    bereich { wohnung := false, wirtschaftspark := true } = .wirtschaftspark ∧
    bereich { gemeinnuetzigeBauvereinigung := true } = .gemeinnuetzig ∧
    bereich { raummiete := false } = .nichtImMRG := by
  decide

/-- Grenzfälle: Ein Geschäftsraum im Wirtschaftspark, dessen Gebäude 2010 ohne öffentliche Mittel neu
    errichtet wurde, fällt zugleich unter Abs 4 und Abs 5 und ist `.teil` (mit § 16b). Ein
    Wirtschaftspark mit Wohnung ist keiner (`.voll`). Karitativ, Dienstwohnung und Freizeit-Zweitwohnung
    sind Wohnungsausnahmen: Für einen Geschäftsraum gelten sie nicht. -/
theorem beispiel_grenzfaelle :
    bereich { wohnung := false, wirtschaftspark := true, baubewilligungGebaeude := ⟨2010, 1, 1⟩ } = .teil ∧
    gilt (bereich { wohnung := false, wirtschaftspark := true, baubewilligungGebaeude := ⟨2010, 1, 1⟩ })
      .kaution16b = some true ∧
    bereich { wohnung := true, wirtschaftspark := true } = .voll ∧
    bereich { wohnung := false, karitativ := true } = .voll ∧
    bereich { wohnung := false, dienstwohnung := true } = .voll ∧
    bereich { wohnung := false, freizeitzweitwohnung := true, gewoehnlicherAufenthaltAnderswo := true }
      = .voll := by
  decide

/-- Zweifamilienhaus: Vertrag 1998 ist Teilanwendung, Vertrag 2003 Vollausnahme; mit Geschäftslokal und zwei Wohnungen gilt 2003 die
    Vollanwendung, 1998 die Teilanwendung. -/
theorem beispiel_zweiwohnungshaus :
    bereich { selbstaendigeObjekte := 2, vertragsschluss := ⟨1998, 5, 1⟩ } = .teil ∧
    bereich { selbstaendigeObjekte := 2, vertragsschluss := ⟨2003, 5, 1⟩ } = .vollausnahme ∧
    bereich { selbstaendigeObjekte := 2, vertragsschluss := ⟨2001, 12, 31⟩ } = .teil ∧
    bereich { selbstaendigeObjekte := 3, geschaeftsraeume := 1, vertragsschluss := ⟨2003, 5, 1⟩ } = .voll ∧
    bereich { selbstaendigeObjekte := 3, geschaeftsraeume := 1, vertragsschluss := ⟨1998, 5, 1⟩ } = .teil ∧
    bereich { selbstaendigeObjekte := 2, gemeinnuetzigeBauvereinigung := true } = .gemeinnuetzig := by
  decide

/-- **Befund:** Die Stichtage sind ausschließlich: am Tag selbst gilt noch die alte Lage, einen Tag später die neue. -/
theorem beispiel_stichtage :
    bereich { selbstaendigeObjekte := 2, vertragsschluss := ⟨2001, 12, 31⟩ } = .teil ∧
    bereich { selbstaendigeObjekte := 2, vertragsschluss := ⟨2002, 1, 1⟩ } = .vollausnahme ∧
    bereich { selbstaendigeObjekte := 3, vertragsschluss := ⟨1998, 1, 1⟩ } = .voll ∧
    bereich { betriebsRaum := true } = .vollausnahme ∧
    bereich { karitativ := true, vertragsschluss := ⟨2001, 12, 31⟩ } = .voll ∧
    bereich { karitativ := true, vertragsschluss := ⟨2002, 1, 1⟩ } = .vollausnahme ∧
    bereich { entstehung := .dachbodenausbauOderAufbau, baubewilligungAusbau := ⟨2001, 12, 31⟩ } = .voll ∧
    bereich { entstehung := .dachbodenausbauOderAufbau, baubewilligungAusbau := ⟨2002, 1, 1⟩ } = .teil ∧
    bereich { entstehung := .zubau, baubewilligungAusbau := ⟨2006, 9, 30⟩ } = .voll ∧
    bereich { entstehung := .zubau, baubewilligungAusbau := ⟨2006, 10, 1⟩ } = .teil ∧
    bereich { wohnungseigentum := true, baubewilligungGebaeude := ⟨1945, 5, 8⟩ } = .voll ∧
    bereich { wohnungseigentum := true, baubewilligungGebaeude := ⟨1945, 5, 9⟩ } = .teil := by decide

/-- Die Einordnung kann für Prüfung 2 übersetzt werden; wo es keine Entsprechung gibt, bleibt `none`. -/
theorem beispiel_uebersetzung :
    fuerMietvertragPruefung (bereich {}) = some .voll ∧
    fuerMietvertragPruefung (bereich { selbstaendigeObjekte := 2 }) = some .ausnahme ∧
    fuerMietvertragPruefung .gemeinnuetzig = none := by
  decide

end AustrianLawLean.MRG.Anwendungsbereich
