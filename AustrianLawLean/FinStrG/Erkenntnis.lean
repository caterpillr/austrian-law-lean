import AustrianLawLean.BAO.Fristen
import AustrianLawLean.FinStrG.Untersuchungshaft
import AustrianLawLean.FinStrG.Untersuchungsverfahren

/-!
# Das Erkenntnis der Finanzstrafbehörde (§§ 134, 136 bis 142 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 134 `NOR40144919`, § 136 `NOR40154156`, § 137 `NOR40273579`, § 138 `NOR40123250`, § 139 `NOR40144922`, § 140 `NOR40144923`, § 141 `NOR40144924`, § 142 `NOR40144925`. Zu Frist und Anmeldung § 150 `NOR40144929`, zur Wirkung § 151 `NOR40144930`.

* **§ 134:** Der Spruchsenat verkündet „öffentlich“ und gibt „die wesentlichen Entscheidungsgründe“ bekannt. War die Öffentlichkeit ausgeschlossen, bleibt sie es bei den Gründen, „soweit dabei“ Umstände zur Sprache kommen, die „unter die Geheimhaltungspflicht nach § 48a BAO fallen“. Der Einzelbeamte verkündet „nicht öffentlich“ oder behält die schriftliche Ausfertigung vor. Nach der Verkündung ist „Belehrung über das Erfordernis der Anmeldung einer Beschwerde zu erteilen“.
* **§ 136 Abs 1:** Einstellung, wenn ein Grund nach „§ 82 Abs. 3 lit. b bis e“ vorliegt oder die Tat „nicht erwiesen werden kann“; sonst Entscheidung „über Schuld und Strafe“.
* **§ 136 Abs 2:** Der Spruchsenat „kann“ den elektronisch überwachten Hausarrest ausschließen, wenn er „nicht genügen werde, um den Bestraften von weiteren strafbaren Handlungen abzuhalten“, oder „ausnahmsweise“, um Taten „durch andere entgegen zu wirken“.
* **§§ 137 bis 139:** Bestandteile, Spruch und Begründung. Die Begründung erstreckt sich „auf alle Teile des Spruches“.
* **§ 140:** Fehlen Rechtsmittelbelehrung oder Frist oder ist ein Rechtsmittel „zu Unrecht“ für unzulässig erklärt, „so wird die Rechtsmittelfrist nicht in Lauf gesetzt“ (Abs 2). Eine zu lange angegebene Frist gilt (Abs 3). Bei falscher Angabe der Behörde genügt auch die angegebene (Abs 4).
* **§ 141:** Zustellung an Beschuldigten, zugezogene Nebenbeteiligte und Amtsbeauftragten. Ohne Begründung nur, wenn alle Berechtigten „bei der mündlichen Verkündung“ „anwesend oder vertreten“ waren und niemand „fristgerecht angemeldet“ hat (Abs 3).
* **§ 25 Abs 1** (`NOR40088711`): „von der Verhängung einer Strafe abzusehen“ ist bei geringfügigem Verschulden und höchstens unbedeutenden Folgen; das Verfahren endet dann mit Einstellung.
* **§ 142:** Haft bei Freiheitsstrafe und Fluchtgefahr „bis zur Rechtskraft des Erkenntnisses, jedoch längstens auf die Dauer der im Erkenntnis angeordneten Freiheitsstrafe“; „§§ 87 und 88 gelten sinngemäß“. Sie braucht also einen begründeten Bescheid (§ 87 Abs 1, `NOR40224327`). Gegen Sicherheit und Gelöbnisse muss sie „auf Verlangen unterbleiben“ (§ 88 Abs 2, `NOR40205283`), „ungeachtet der Sicherheitsleistung“ ist sie zu verhängen, wenn der Beschuldigte „Anstalten zur Flucht trifft“ oder neue Umstände „seine Festnahme erfordern“ (Abs 6). Die Beschwerde schiebt diese Haft nicht auf (§ 151 Abs 2).
* **§ 150 Abs 2 bis 4:** Frist „einen Monat“ ab Zustellung. Nach mündlicher Verkündung ist die Beschwerde „innerhalb einer Woche“ „schriftlich oder mündlich zu Protokoll anzumelden“, außer für den, der „bei der mündlichen Verhandlung weder anwesend noch vertreten war“.

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm (VwGH/Justiz/VfGH): § 134 (4/0/0), § 136 (50/0/0), § 137 (70/0/0), § 138 (106/0/0), § 139 (66/0/0), § 140 (7/0/2), § 141 (7/0/0), § 142 (1/0/0). Die Zahlen zählen Rechtssätze und Entscheidungstexte zusammen; gelesen sind die Rechtssätze. Das Bundesfinanzgericht ist nicht durchsucht.

* **VwGH 2009/16/0094** (X03): Bleiben nach der Beweiswürdigung Zweifel an der Täterschaft, »hat nach dem Grundsatz "in dubio pro reo" die Einstellung des Verfahrens zu erfolgen«.
* **VwGH 2009/16/0083** (X03): Ein Schuldspruch setzt, »Von Ausnahmen« (etwa § 143 Abs 1 letzter Satz oder § 146) abgesehen, ein »wegen der selben Sache« eingeleitetes Finanzstrafverfahren voraus.
* **VwGH 91/13/0210** (X06): Sieht die Behörde nach § 25 Abs 1 von der Strafe ab, ergeht ein »Einstellungserkenntnis nach § 136 FinStrG«, verbunden mit der Verwarnung.
* **VwGH 2003/16/0092** (X02): Fällt nur die Gewerbsmäßigkeit weg, braucht es keine eigene Einstellung.
* **VwGH 2003/16/0079** (X01): Die Tat muss so eindeutig umschrieben sein, »dass kein Zweifel darüber bestehen kann, wofür der Täter bestraft worden ist«.
* **VwGH 2005/13/0153** (X01): Das vorgeworfene Verhalten ist »im Bescheidspruch und nicht nur in der Begründung zu umschreiben«.
* **VwGH 2007/16/0064** (X03): Der Spruch hat »die Anrechnung einer Vorhaft zu enthalten«.
* **VwGH 2001/15/0134** (X01): Die Behörde muss sich mit dem Vorbringen auseinandersetzen und den Schuldvorwurf »einwandfrei« begründen.
* **VwGH 2002/16/0149** (X02): Mit der mündlichen Verkündung ist der Bescheid »rechtlich existent geworden«; für den Inhalt zählt die Niederschrift.
* **VwGH 2006/15/0054** (X01): Für die Rechtsmittelfrist ist »der Tag der Zustellung des schriftlichen Bescheides maßgeblich«.
* **VwGH 2001/14/0225** (X01): Eine falsche Belehrung schützt vor der Fristversäumnis, gibt aber kein Rechtsmittel, das es nach dem Gesetz nicht gibt.
* **VwGH Ra 2021/16/0057** (L03 und L04): Auch Vertretene sind über die Anmeldung zu belehren. Unterbleibt es, sieht das Gesetz »keine Rechtsfolge für die Frist zur Anmeldung der Beschwerde vor«; es kann aber »einen Wiedereinsetzungsgrund herstellen«.

**Materialien** (Auslegungshilfe): ErläutRV 2007 BlgNR XXIV. GP, Zu Z 35: Die Belehrungspflicht des § 134 ‚soll auch im Verfahren vor dem Spruchsenat einen effektiven Rechtsschutz gewährleisten‘.

## Befunde

* **Wer im Saal saß, aber vor der Verkündung ging, muss trotzdem anmelden** (`verhandlung_oder_verkuendung`): § 150 Abs 4 befreit nur, wer bei der Verhandlung fehlte; eine Ausfertigung ohne Begründung darf in diesem Fall nach § 141 Abs 3 nicht ergehen, weil er bei der Verkündung weder anwesend noch vertreten war.
* **Eine fehlende Rechtsmittelbelehrung hält die Monatsfrist an, eine fehlende Belehrung über die Anmeldung nicht die Wochenfrist** (`finstrg_beschwerdefrist_beispiele`, `finstrg_anmeldung_beispiele`).
* **Für die Verkündung der Gründe gibt es keinen eigenen Schutz Jugendlicher** (`gruendeNichtOeffentlich`): § 127 Abs 2 lit b kam 2022 dazu, § 134 Satz 2 nennt weiter nur § 48a BAO.

## Auslegung

* **Gründe eines Erkenntnisses gegen Jugendliche:** Lesart 1: Nur § 48a BAO zählt, die Gründe sind sonst öffentlich. Lesart 2: Der Ausschluss im Interesse des Jugendlichen wirkt bis zur Verkündung. `offen`.
* **Haft länger als zwei Monate:** Lesart 1: § 142 Abs 1 regelt die Höchstdauer selbst. Lesart 2: Über Abs 3 gilt auch die Grenze des § 87 Abs 4 von „zwei Monaten“ bei Fluchtgefahr. Dazwischen `offen`.
* **Einstellung nach § 25 Abs 1:** § 136 Abs 1 nennt diesen Grund nicht eigens; dass dann ein Einstellungserkenntnis ergeht, sagt VwGH 91/13/0210.
* **Fluchtgefahr bei festem Wohnsitz:** § 142 Abs 3 verweist auf §§ 87 und 88, nicht auf § 86 Abs 2. Ob dessen Ausnahme trotzdem gilt, ist `offen` wie bei der Festnahme (`Untersuchungshaft.fluchtgefahrFestnahme`).
* **Zu kurz angegebene Frist:** § 140 regelt nur die längere. Es gilt die gesetzliche: § 56 Abs 2 verweist für Erledigungen und Fristen auf den 3. Abschnitt der BAO, und nach § 93 Abs 5 BAO (`NOR12043866`) ist auch bei Angabe einer kürzeren Frist das „innerhalb der gesetzlichen oder der angegebenen längeren Frist eingebrachte Rechtsmittel“ rechtzeitig.

## Zeitlicher Bereich

* Anmeldung und vereinfachte Ausfertigung gibt es seit 1. Jänner 2011 (`NOR40123254`, `NOR40123251`), die Belehrung darüber seit 1. Jänner 2014. Bis Ende 2013 befreite § 150 Abs 4 den, der „bei der mündlichen Verkündung“ fehlte (`NOR40143694`). Der Ausschluss des Hausarrests gilt seit 1. August 2013. Die Bezeichnung des Spruchsenates gehört seit 1. Jänner 2026 in das Erkenntnis; bis dahin nur die Namen (`NOR40205292`).
* `beschwerdefristEnde` und `stelleRichtig` gelten für Beschwerden seit 1. Jänner 2014; davor hieß das Rechtsmittel Berufung.

## Nicht modelliert

* Freiheitsstrafen in Wochen oder Tagen bei der Haftdauer (`haftDauertNoch` rechnet mit ganzen Monaten).
* Bemessung der Strafe (`Bemessung`), Kosten (`Kosten`), Fälligkeit und Vollzug (`Geldstrafenvollzug`, `Strafvollzug`), Mitteilung an andere Stellen (§ 141 Abs 2), elektronische Ausfertigung mit Amtssignatur (§ 137 lit f), ob eine Begründung inhaltlich genügt.
* Inhalt der Rechtsmittelbelehrung im Einzelnen (§ 140 Abs 1, auch der Hinweis, „daß dieses begründet werden muß“) und der Zahlungsaufforderung (§ 140 Abs 5): Eine Folge knüpft das Gesetz nur an die Fälle der Abs 2 bis 4, und die sind modelliert. Die Belehrung über die Anmeldung (§ 134 letzter Satz) hat keine Folge für die Frist (VwGH Ra 2021/16/0057).
* Enthaftungsanträge (§ 87 Abs 5) und wer sonst über die Haft entscheidet.
* Wer Beschwerde erheben darf und was das Bundesfinanzgericht entscheidet (§§ 151 ff), Wiedereinsetzung (§ 167).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 134, 136 bis 142, 150 Abs 2 bis 4 FinStrG (Verkündung, Einstellung, Spruch, Rechtsmittelbelehrung, Anmeldung, Haft nach dem Erkenntnis), VwGH 2009/16/0083, 2007/16/0064, 2001/14/0225, Ra 2021/16/0057 | `verhandlung_oder_verkuendung`, `finstrg_beschwerdefrist_beispiele`, `finstrg_anmeldung_beispiele`, `finstrg_haft_nach_erkenntnis_beispiele`, `finstrg_haftbescheid_beispiele`

namespace AustrianLawLean.FinStrG.Erkenntnis

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)

/-! ## Einstellung oder Schuldspruch (§ 136) -/

/-- Womit das Verfahren in erster Instanz endet. -/
inductive Ausgang where
  | einstellung
  | schuldUndStrafe
  /-- Das ordentliche Verfahren ist wegen dieser Sache nicht eingeleitet; ein Schuldspruch ist nicht erlaubt. -/
  | keinSchuldspruch
  | offen
  deriving DecidableEq, Repr

/-- § 136 Abs 1 und § 25 Abs 1 mit VwGH 2009/16/0083 und 91/13/0210. Annahme: ordentliches Verfahren; die Ausnahmen, in denen es keine Einleitung braucht (§ 143 Abs 1 letzter Satz, § 146), sind nicht erfasst. `nichtErwiesen`: Die Tat kann nicht erwiesen werden, auch wenn nur Zweifel bleiben; `geringfuegig`: geringfügiges Verschulden und höchstens unbedeutende Folgen (wie in `Untersuchungsverfahren.einstellen`); `p`: die Gründe des § 82 Abs 3; `eingeleitet`: Das Verfahren wurde wegen derselben Sache eingeleitet. -/
def ausgang (nichtErwiesen geringfuegig : Wertung) (p : Einleitung.Pruefung) (eingeleitet : Bool) : Ausgang :=
  match Untersuchungsverfahren.einstellen nichtErwiesen geringfuegig p with
  | .ja => .einstellung
  | .offen => .offen
  | .nein => if eingeleitet then .schuldUndStrafe else .keinSchuldspruch

/-- Beispiele zu jedem Ausgang. -/
theorem finstrg_ausgang_beispiele :
    let p := Einleitung.musterPruefung
    ausgang .nein .nein p true = .schuldUndStrafe ∧ ausgang .nein .ja p true = .einstellung ∧ ausgang .nein .offen p true = .offen ∧ ausgang .ja .nein p true = .einstellung ∧ ausgang .offen .nein p true = .offen ∧ ausgang .nein .nein p false = .keinSchuldspruch ∧ ausgang .nein .nein { p with verfolgungshindernis := .ja } true = .einstellung ∧ ausgang .nein .nein { p with selbstanzeige := .ja } true = .einstellung := by
  decide

/-- § 136 Abs 2: Darf im Erkenntnis der elektronisch überwachte Hausarrest ausgeschlossen werden? `none` vor 1. August 2013. `o`: das erkennende Organ; `freiheitsstrafe`: Es hat eine Freiheitsstrafe verhängt; `rueckfall`: Der Hausarrest würde den Bestraften nicht von weiteren Taten abhalten; `andere`: Ausnahmsweise braucht es die Anstalt, um andere abzuhalten. -/
def hausarrestAusschluss (tag : Datum) (o : Zustaendigkeit.Organ) (freiheitsstrafe : Bool) (rueckfall andere : Wertung) : Option Wertung :=
  if !seit .uebersetzung2013 tag then none
  else some (Wertung.und (Wertung.ofBool (decide (o = .spruchsenatWertbetrag) && freiheitsstrafe)) (Wertung.oder rueckfall andere))

/-- Beispiele zu jeder Voraussetzung und Grenztag 1. August 2013. -/
theorem finstrg_hausarrest_beispiele :
    let h := hausarrestAusschluss ⟨2026, 12, 23⟩
    h .spruchsenatWertbetrag true .ja .nein = some .ja ∧ h .spruchsenatWertbetrag true .nein .ja = some .ja ∧ h .spruchsenatWertbetrag true .nein .nein = some .nein ∧ h .spruchsenatWertbetrag false .ja .ja = some .nein ∧ h .spruchsenatAufAntrag true .ja .nein = some .nein ∧
    h .finanzstrafbehoerde true .ja .nein = some .nein ∧ h .spruchsenatWertbetrag true .offen .nein = some .offen ∧ hausarrestAusschluss ⟨2013, 7, 31⟩ .spruchsenatWertbetrag true .ja .nein = none ∧ hausarrestAusschluss ⟨2013, 8, 1⟩ .spruchsenatWertbetrag true .ja .nein = some .ja := by
  decide +kernel

/-! ## Verkündung (§ 134) -/

/-- § 134 Satz 2: Werden die Entscheidungsgründe des Spruchsenates ohne Öffentlichkeit bekanntgegeben? `warAusgeschlossen`: Die Verhandlung war nicht öffentlich; `geheimnis`: Bei den Gründen kommen Umstände nach § 48a BAO zur Sprache; `jugendinteresse`: Der Ausschluss ist im Interesse eines jugendlichen Beschuldigten geboten (siehe Auslegung). Der Spruch selbst ist immer öffentlich zu verkünden. -/
def gruendeNichtOeffentlich (warAusgeschlossen : Bool) (geheimnis jugendinteresse : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool warAusgeschlossen) (Wertung.oder geheimnis (Wertung.und jugendinteresse .offen))

/-- Beispiele zu jeder Voraussetzung. -/
theorem finstrg_gruende_beispiele :
    gruendeNichtOeffentlich true .ja .nein = .ja ∧ gruendeNichtOeffentlich false .ja .nein = .nein ∧ gruendeNichtOeffentlich true .nein .nein = .nein ∧ gruendeNichtOeffentlich true .nein .ja = .offen ∧ gruendeNichtOeffentlich true .offen .nein = .offen := by
  decide

/-! ## Bestandteile und Spruch (§§ 137, 138) -/

/-- Bestandteile des Erkenntnisses (§ 137). -/
inductive Bestandteil where
  | behoerde
  | verhandlungsleiterUndSchriftfuehrer
  /-- Namen der Senatsmitglieder und des Amtsbeauftragten. -/
  | senatsnamen
  /-- Bezeichnung des erkennenden Spruchsenates. -/
  | senatsbezeichnung
  | personalien
  | spruch
  | begruendung
  | rechtsmittelbelehrung
  | zahlungsaufforderung
  | unterschrift
  | datum
  deriving DecidableEq, Repr

/-- § 137, § 141 Abs 3 Satz 2: Muss das Erkenntnis den Teil enthalten? `senat`: Ein Spruchsenat hat entschieden; `verhandlung`: Es gab eine mündliche Verhandlung; `vereinfacht`: Es ergeht eine vereinfachte Ausfertigung. -/
def erkenntnisBraucht (tag : Datum) (senat verhandlung vereinfacht : Bool) : Bestandteil → Bool
  | .behoerde | .personalien | .spruch | .rechtsmittelbelehrung | .zahlungsaufforderung | .unterschrift | .datum => true
  | .verhandlungsleiterUndSchriftfuehrer => verhandlung
  | .senatsnamen => senat
  | .senatsbezeichnung => senat && seit .zuschlag2026 tag
  | .begruendung => !vereinfacht

/-- Beispiele und Grenztag 1. Jänner 2026. -/
theorem finstrg_bestandteile_beispiele :
    let teile : List Bestandteil := [.behoerde, .verhandlungsleiterUndSchriftfuehrer, .senatsnamen, .senatsbezeichnung, .personalien, .spruch, .begruendung, .rechtsmittelbelehrung, .zahlungsaufforderung, .unterschrift, .datum]
    teile.map (erkenntnisBraucht ⟨2026, 12, 23⟩ true true false) = [true, true, true, true, true, true, true, true, true, true, true] ∧ teile.map (erkenntnisBraucht ⟨2026, 12, 23⟩ false false false) = [true, false, false, false, true, true, true, true, true, true, true] ∧
    erkenntnisBraucht ⟨2026, 12, 23⟩ true true true .begruendung = false ∧ erkenntnisBraucht ⟨2025, 12, 31⟩ true true false .senatsbezeichnung = false ∧ erkenntnisBraucht ⟨2026, 1, 1⟩ true true false .senatsbezeichnung = true := by
  decide +kernel

/-- Wer das Erkenntnis unterschreibt (§ 137 lit f). -/
inductive Unterschrift where
  | vorsitzender
  | verhandlungsleiter
  /-- Der Vorstand der Finanzstrafbehörde oder das von ihm betraute Amtsorgan. -/
  | vorstandOderBetrauter
  deriving DecidableEq, Repr

/-- § 137 lit f: Wer unterschreibt? -/
def unterschreibt (senat verhandlung : Bool) : Unterschrift := if senat then .vorsitzender else if verhandlung then .verhandlungsleiter else .vorstandOderBetrauter

/-- Ausgewiesen (alle Fälle). -/
theorem finstrg_unterschrift_faelle : unterschreibt true true = .vorsitzender ∧ unterschreibt true false = .vorsitzender ∧ unterschreibt false true = .verhandlungsleiter ∧ unterschreibt false false = .vorstandOderBetrauter := by
  decide

/-- Was im Fall über Tat und Strafe hinaus zu entscheiden ist. -/
structure Anlaesse where
  /-- Vorläufige Verwahrung, Untersuchungshaft oder eine im Ausland verbüßte Strafe. -/
  vorhaft : Bool
  /-- Ein Teil der Strafe wird nach § 24 Abs 2 aufgeschoben. -/
  aufschub : Bool
  /-- Bestimmte Personen müssen den Verfall gegen sich gelten lassen. -/
  verfallGegenAndere : Bool
  /-- Pfand- oder Zurückbehaltungsrechte an verfallenen Gegenständen. -/
  pfandrechte : Bool
  /-- Haftung nach § 28. -/
  haftung : Bool
  /-- Über Nebenbeteiligte wird abgesondert entschieden (§ 122 Abs 2). -/
  vorbehalt : Bool
  deriving DecidableEq, Repr

/-- Teile des Spruches (§ 138). -/
inductive Spruchteil where
  | tat
  /-- Anordnung, dass das Strafverfahren eingestellt wird (Abs 1). -/
  | einstellung
  | strafvorschrift
  | strafe
  | aufschub
  | anrechnung
  | kosten
  | verfall
  | pfandrechte
  | haftung
  | vorbehalt
  deriving DecidableEq, Repr

/-- § 138: Muss der Spruch den Teil enthalten? `eingestellt`: Er lautet auf Einstellung. -/
def spruchBraucht (eingestellt : Bool) (a : Anlaesse) : Spruchteil → Bool
  | .tat => true
  | .einstellung => eingestellt
  | .strafvorschrift | .strafe | .kosten => !eingestellt
  | .aufschub => !eingestellt && a.aufschub
  | .anrechnung => !eingestellt && a.vorhaft
  | .verfall => !eingestellt && a.verfallGegenAndere
  | .pfandrechte => !eingestellt && a.pfandrechte
  | .haftung => !eingestellt && a.haftung
  | .vorbehalt => !eingestellt && a.vorbehalt

/-- Beispiele: Einstellung, einfacher Schuldspruch und ein Schuldspruch mit allen Anlässen. -/
theorem finstrg_spruch_beispiele :
    let teile : List Spruchteil := [.tat, .einstellung, .strafvorschrift, .strafe, .aufschub, .anrechnung, .kosten, .verfall, .pfandrechte, .haftung, .vorbehalt]
    teile.map (spruchBraucht true ⟨true, true, true, true, true, true⟩) = [true, true, false, false, false, false, false, false, false, false, false] ∧ teile.map (spruchBraucht false ⟨false, false, false, false, false, false⟩) = [true, false, true, true, false, false, true, false, false, false, false] ∧
    teile.map (spruchBraucht false ⟨true, true, true, true, true, true⟩) = [true, false, true, true, true, true, true, true, true, true, true] ∧ spruchBraucht false ⟨true, false, false, false, false, false⟩ .anrechnung = true ∧ spruchBraucht false ⟨true, false, false, false, false, false⟩ .aufschub = false := by
  decide

/-! ## Rechtsmittelbelehrung und Beschwerdefrist (§ 140, § 150 Abs 2 und 3) -/

/-- Was das Erkenntnis über das Rechtsmittel und seine Frist sagt. -/
inductive Belehrung where
  | fehlt
  /-- Sie nennt keine Frist. -/
  | ohneFrist
  /-- Sie erklärt die Beschwerde zu Unrecht für unzulässig. -/
  | zuUnrechtUnzulaessig
  | nenntFrist (f : BAO.Fristen.Frist)

/-- § 140 Abs 2 und 3, § 150 Abs 2: Letzter Tag für die Beschwerde gegen ein Erkenntnis; `none`: Die Frist hat nicht zu laufen begonnen. -/
def beschwerdefristEnde (k : AVG.Fristen.Kalender) (zustellung : Datum) : Belehrung → Option Datum
  | .fehlt | .ohneFrist | .zuUnrechtUnzulaessig => none
  | .nenntFrist f => some (Datum.ofTag (max (BAO.Fristen.fristEnde k (.monate 1) zustellung) (BAO.Fristen.fristEnde k f zustellung)))

/-- Beispiele: Zustellung am 16. November 2026. Richtig belehrt endet die Frist am 16. Dezember; nennt das Erkenntnis sechs Wochen, am 28. Dezember; nennt es zwei Wochen, bleibt es beim Monat. -/
theorem finstrg_beschwerdefrist_beispiele :
    let e := beschwerdefristEnde AVG.Fristen.kalender2026 ⟨2026, 11, 16⟩
    e (.nenntFrist (.monate 1)) = some ⟨2026, 12, 16⟩ ∧ e (.nenntFrist (.wochen 6)) = some ⟨2026, 12, 28⟩ ∧ e (.nenntFrist (.wochen 2)) = some ⟨2026, 12, 16⟩ ∧ e .fehlt = none ∧ e .ohneFrist = none ∧ e .zuUnrechtUnzulaessig = none := by
  decide +kernel

/-- Wo die Beschwerde eingebracht wurde. -/
inductive Einbringung where
  /-- Bei der Behörde, die das Erkenntnis erlassen hat. -/
  | erkenntnisbehoerde
  | bundesfinanzgericht
  /-- Bei einer anderen Behörde, die das Erkenntnis irrig als Einbringungsstelle nennt. -/
  | falschAngegebene
  /-- Bei einer anderen Stelle; `rechtzeitigWeitergeleitet`: Die Beschwerde kam noch in der Frist zur zuständigen Behörde oder zum Bundesfinanzgericht. -/
  | andere (rechtzeitigWeitergeleitet : Bool)
  deriving DecidableEq, Repr

/-- § 140 Abs 4, § 150 Abs 3: Zählt eine in der Frist eingebrachte Beschwerde als rechtzeitig? -/
def stelleRichtig : Einbringung → Bool
  | .erkenntnisbehoerde | .bundesfinanzgericht | .falschAngegebene => true
  | .andere w => w

/-- Ausgewiesen (alle Fälle). -/
theorem finstrg_einbringungsstelle : stelleRichtig .erkenntnisbehoerde = true ∧ stelleRichtig .bundesfinanzgericht = true ∧ stelleRichtig .falschAngegebene = true ∧ stelleRichtig (.andere true) = true ∧ stelleRichtig (.andere false) = false := by
  decide

/-! ## Anmeldung und vereinfachte Ausfertigung (§ 141 Abs 3, § 150 Abs 4) -/

/-- § 150 Abs 4: Letzter Tag, um die Beschwerde nach mündlicher Verkündung anzumelden. -/
def anmeldefristEnde (k : AVG.Fristen.Kalender) (verkuendung : Datum) : Datum := Datum.ofTag (BAO.Fristen.fristEnde k (.wochen 1) verkuendung)

/-- § 150 Abs 4: Scheitert die Beschwerde nicht an der Anmeldung? `beiVerhandlung`, `beiVerkuendung`: Der Beschwerdeführer war dabei anwesend oder vertreten; bis Ende 2013 kam es auf die Verkündung an, seither auf die Verhandlung. Ob er über die Anmeldung belehrt wurde, ändert hier nichts (VwGH Ra 2021/16/0057); dann bleibt die Wiedereinsetzung. `none` vor 2011. -/
def anmeldungGenuegt (k : AVG.Fristen.Kalender) (verkuendung : Datum) (angemeldet : Option Datum) (beiVerhandlung beiVerkuendung : Bool) : Option Bool :=
  if !seit .novelle2011 verkuendung then none
  else some <| !(if seit .bundesfinanzgericht2014 verkuendung then beiVerhandlung else beiVerkuendung) || match angemeldet with
    | none => false
    | some a => !Datum.lt (anmeldefristEnde k verkuendung) a

/-- Beispiele: Verkündung am 9. Dezember 2026, anmelden bis 16. Dezember; nach einer Verkündung am 17. Dezember wegen der Feiertage bis 28. Dezember. Grenztage 1. Jänner 2011 und 1. Jänner 2014. -/
theorem finstrg_anmeldung_beispiele :
    let k := AVG.Fristen.kalender2026
    let v : Datum := ⟨2026, 12, 9⟩
    anmeldefristEnde k v = ⟨2026, 12, 16⟩ ∧ anmeldefristEnde k ⟨2026, 12, 17⟩ = ⟨2026, 12, 28⟩ ∧ anmeldungGenuegt k v (some ⟨2026, 12, 16⟩) true true = some true ∧ anmeldungGenuegt k v (some ⟨2026, 12, 17⟩) true true = some false ∧ anmeldungGenuegt k v none true true = some false ∧ anmeldungGenuegt k v none false false = some true ∧
    anmeldungGenuegt k ⟨2010, 12, 31⟩ none true true = none ∧ anmeldungGenuegt k ⟨2011, 1, 1⟩ none true true = some false ∧ anmeldungGenuegt k ⟨2013, 12, 31⟩ none true false = some true ∧ anmeldungGenuegt k ⟨2014, 1, 1⟩ none true false = some false := by
  decide +kernel

/-- § 141 Abs 3: Darf das Erkenntnis ohne Begründung ausgefertigt werden? `alleBeiVerkuendung`: Alle zur Beschwerde Berechtigten waren bei der Verkündung anwesend oder vertreten; `angemeldet`: Jemand hat fristgerecht angemeldet. `none` vor 2011. -/
def vereinfachteAusfertigung (tag : Datum) (alleBeiVerkuendung angemeldet : Bool) : Option Bool := if !seit .novelle2011 tag then none else some (alleBeiVerkuendung && !angemeldet)

/-- Beispiele und Grenztag 1. Jänner 2011. -/
theorem finstrg_vereinfachte_ausfertigung_beispiele :
    vereinfachteAusfertigung ⟨2026, 12, 23⟩ true false = some true ∧ vereinfachteAusfertigung ⟨2026, 12, 23⟩ true true = some false ∧ vereinfachteAusfertigung ⟨2026, 12, 23⟩ false false = some false ∧ vereinfachteAusfertigung ⟨2010, 12, 31⟩ true false = none ∧ vereinfachteAusfertigung ⟨2011, 1, 1⟩ true false = some true := by
  decide +kernel

/-- **Befund:** Der Beschuldigte war in der Verhandlung, ging aber vor der Verkündung und meldete nichts an. Seine Beschwerde scheitert, obwohl das Erkenntnis ihm mit voller Begründung zugestellt werden muss. -/
theorem verhandlung_oder_verkuendung :
    anmeldungGenuegt AVG.Fristen.kalender2026 ⟨2026, 12, 9⟩ none true false = some false ∧ vereinfachteAusfertigung ⟨2026, 12, 9⟩ false false = some false := by
  decide +kernel

/-! ## Haft nach dem Erkenntnis (§ 142) -/

/-- Lage nach einem Erkenntnis. -/
structure Haftfall where
  /-- Im Erkenntnis verhängte Freiheitsstrafe in Monaten; `none`: keine. -/
  strafeMonate : Option Nat
  gruende : Untersuchungshaft.Haftgruende
  /-- Gelindere Mittel nach § 88 Abs 1 genügen. -/
  gelindereMittel : Wertung
  /-- Der Beschuldigte verlangt es, leistet die festgesetzte Sicherheit und legt die Gelöbnisse ab (§ 88 Abs 2). -/
  sicherheit : Bool
  /-- Trotz Sicherheit: Er trifft Anstalten zur Flucht, oder neue Umstände erfordern die Festnahme (§ 88 Abs 6). -/
  trotzSicherheit : Wertung
  /-- Die Haft ist im Verhältnis zur Strafe offenbar unangemessen (§ 87 Abs 4). -/
  unangemessen : Wertung
  deriving DecidableEq, Repr

/-- § 142 Abs 1 und 3: Darf der Verhandlungsleiter die Haft verhängen? Verdunkelungsgefahr genügt hier nicht. Die Sicherheit wirkt wie bei der Untersuchungshaft (`Untersuchungshaft.sicherheitWirkt`). Dazu muss ein Bescheid ergehen (`haftbescheidKorrekt`). -/
def haftZulaessig (h : Haftfall) : Wertung :=
  let sicherheitWirkt : Wertung := Wertung.und (Wertung.ofBool h.sicherheit) (Wertung.nicht h.trotzSicherheit)
  Wertung.und (Wertung.und (Wertung.ofBool h.strafeMonate.isSome) (Wertung.nicht sicherheitWirkt)) <|
    Wertung.und (Untersuchungshaft.fluchtgefahrFestnahme h.gruende) (Wertung.nicht (Wertung.oder h.gelindereMittel h.unangemessen))

/-- Der Bescheid, mit dem die Haft verhängt wird (§ 87 Abs 1 über § 142 Abs 3). -/
structure Haftbescheid where
  /-- Die Begründung nennt die Tatsachen, aus denen sich die Fluchtgefahr ergibt. -/
  tatsachenBegruendet : Bool
  /-- Samt Begründung sofort mündlich bekanntgegeben. -/
  sofortBekanntgegeben : Bool
  verhaengt : PersFrBVG.Festnahme.Zeitpunkt
  /-- Schriftliche Zustellung. -/
  zugestellt : PersFrBVG.Festnahme.Zeitpunkt

/-- § 87 Abs 1: Entspricht der Haftbescheid dem Gesetz? Er muss „binnen 24 Stunden auch schriftlich“ zugestellt sein; gleiche Rechnung wie beim Festnahmebescheid. -/
def haftbescheidKorrekt (b : Haftbescheid) : Bool := b.tatsachenBegruendet && b.sofortBekanntgegeben && Untersuchungshaft.bescheidRechtzeitig b.verhaengt b.zugestellt

/-- Beispiele zu jeder Voraussetzung: Haft verhängt am 9. Dezember 2026 um 14 Uhr. -/
theorem finstrg_haftbescheid_beispiele :
    let b : Haftbescheid := ⟨true, true, .um ⟨2026, 12, 9⟩ 14 0, .um ⟨2026, 12, 10⟩ 14 0⟩
    haftbescheidKorrekt b = true ∧ haftbescheidKorrekt { b with tatsachenBegruendet := false } = false ∧ haftbescheidKorrekt { b with sofortBekanntgegeben := false } = false ∧ haftbescheidKorrekt { b with zugestellt := .um ⟨2026, 12, 10⟩ 14 1 } = false := by
  decide +kernel

/-- § 142 Abs 1 und 3, § 87 Abs 4: Darf die am Tag `beginn` verhängte Haft am Tag `heute` noch dauern, wenn sonst alles vorliegt? `rechtskraft`: Tag der Rechtskraft, wenn sie schon eingetreten ist. Vor dem Beginn `nein`. Nach zwei Monaten `offen` (siehe Auslegung). -/
def haftDauertNoch (strafeMonate : Nat) (beginn heute : Datum) (rechtskraft : Option Datum) : Wertung :=
  let rechtskraeftig := match rechtskraft with
    | none => false
    | some r => !Datum.lt heute r
  if Datum.lt heute beginn || rechtskraeftig || !Datum.lt heute (Datum.plusMonate beginn strafeMonate) then .nein
  else if Datum.lt heute (Datum.plusMonate beginn 2) then .ja else .offen

/-- Musterfall: ein Monat Freiheitsstrafe und Fluchtgefahr. -/
def musterHaftfall : Haftfall := ⟨some 1, { Untersuchungshaft.ohneGrund with flucht := .ja }, .nein, false, .nein, .nein⟩

/-- Beispiele zu jeder Voraussetzung und zur Dauer: Haft ab 9. Dezember 2026. -/
theorem finstrg_haft_nach_erkenntnis_beispiele :
    let h := musterHaftfall
    let b : Datum := ⟨2026, 12, 9⟩
    haftZulaessig h = .ja ∧ haftZulaessig { h with strafeMonate := none } = .nein ∧ haftZulaessig { h with gruende := { Untersuchungshaft.ohneGrund with verdunkelung := .ja } } = .nein ∧ haftZulaessig { h with gruende := { Untersuchungshaft.ohneGrund with flucht := .ja, geordnetMitWohnsitz := true } } = .offen ∧
    haftZulaessig { h with gelindereMittel := .ja } = .nein ∧ haftZulaessig { h with sicherheit := true } = .nein ∧ haftZulaessig { h with sicherheit := true, trotzSicherheit := .ja } = .ja ∧ haftZulaessig { h with sicherheit := true, trotzSicherheit := .offen } = .offen ∧ haftZulaessig { h with trotzSicherheit := .ja } = .ja ∧ haftZulaessig { h with unangemessen := .ja } = .nein ∧
    haftDauertNoch 1 b ⟨2026, 12, 8⟩ none = .nein ∧ haftDauertNoch 1 b b none = .ja ∧ haftDauertNoch 1 b ⟨2027, 1, 8⟩ none = .ja ∧ haftDauertNoch 1 b ⟨2027, 1, 9⟩ none = .nein ∧ haftDauertNoch 3 b ⟨2027, 2, 8⟩ none = .ja ∧ haftDauertNoch 3 b ⟨2027, 2, 9⟩ none = .offen ∧ haftDauertNoch 3 b ⟨2027, 3, 9⟩ none = .nein ∧
    haftDauertNoch 3 b ⟨2027, 1, 15⟩ (some ⟨2027, 1, 16⟩) = .ja ∧ haftDauertNoch 3 b ⟨2027, 1, 16⟩ (some ⟨2027, 1, 16⟩) = .nein := by
  decide +kernel

end AustrianLawLean.FinStrG.Erkenntnis
