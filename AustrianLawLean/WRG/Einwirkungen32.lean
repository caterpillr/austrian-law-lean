import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WRG.Anlagen

/-!
# Wasserrechtsgesetz 1959: Einwirkungen auf Gewässer, Verbote, Indirekteinleiter, Reinhaltungspflicht (§§ 32 bis 33)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Wasserrechtsgesetz 1959 (WRG, BGBl. Nr. 215/1959, Gesetzesnummer `10010290`): § 32 (`NOR40127546`),
§ 32a (`NOR40127547`), § 32b (`NOR40151484`), § 33 (`NOR40044106`). 

Zum Verweis in § 32 Abs 1 dazu die frühere Fassung `NOR40080276` (historisch) und das BGBl. I Nr. 14/2011. §§ 32 und 32a gelten in dieser Fassung seit 31. März 2011,
§ 32b seit 19. Juni 2013, § 33 seit 23. Dezember 2012; für frühere Tage liefert das Modell keine Antwort.

Zitate:
* **§ 32 WRG:**
  * § 32 Abs 1 Satz 1: „Einwirkungen auf Gewässer, die unmittelbar oder mittelbar deren Beschaffenheit (§ 30 Abs. 3) beeinträchtigen, sind nur nach wasserrechtlicher Bewilligung zulässig.“
  * § 32 Abs 1 Satz 2: „Bloß geringfügige Einwirkungen, insbesondere der Gemeingebrauch (§ 8) sowie die ordnungsgemäße land- und forstwirtschaftliche Bodennutzung (Abs. 8), gelten bis zum Beweis des Gegenteils nicht als Beeinträchtigung.“
  * § 32 Abs 2 Satz 1: „Nach Maßgabe des Abs. 1 bedürfen einer Bewilligung insbesondere“
  * § 32 Abs 2 lit a: „die Einbringung von Stoffen in festem, flüssigem oder gasförmigem Zustand in Gewässer (Einbringungen) mit den dafür erforderlichen Anlagen,“
  * § 32 Abs 2 lit b: „Einwirkungen auf Gewässer durch ionisierende Strahlung oder Temperaturänderung,“
  * § 32 Abs 2 lit c: „Maßnahmen, die zur Folge haben, daß durch Eindringen (Versickern) von Stoffen in den Boden das Grundwasser verunreinigt wird,“
  * § 32 Abs 2 lit d: „die Reinigung von gewerblichen oder städtischen Abwässern durch Verrieselung oder Verregnung,“
  * § 32 Abs 2 lit e: „eine erhebliche Änderung von Menge oder Beschaffenheit der bewilligten Einwirkung.“
  * § 32 Abs 2 lit f: „das Ausbringen von Handelsdünger, Klärschlamm, Kompost oder anderen zur Düngung ausgebrachten Abfällen, ausgenommen auf Gartenbauflächen, soweit die Düngergabe auf landwirtschaftlichen Nutzflächen ohne Gründeckung 175 kg Stickstoff je Hektar und Jahr, auf landwirtschaftlichen Nutzflächen mit Gründeckung einschließlich Dauergrünland oder mit stickstoffzehrenden Fruchtfolgen 210 kg Stickstoff je Hektar und Jahr übersteigt.“
  * § 32 Abs 3: „Einer Bewilligung bedarf auch die ohne Zusammenhang mit einer bestimmten Einwirkung geplante Errichtung oder Änderung von Anlagen zur Reinigung öffentlicher Gewässer oder Verwertung fremder Abwässer.“
  * § 32 Abs 4: „Einer Bewilligung bedarf auch die künstliche Anreicherung von Grundwasser für Zwecke der öffentlichen Grundwasserbewirtschaftung.“
  * § 32 Abs 5: „Auf Einwirkungen, Maßnahmen und Anlagen, die nach Abs. 1 bis 4 bewilligt werden, finden die für Wasserbenutzungen (Wasserbenutzungsanlagen) geltenden Bestimmungen dieses Bundesgesetzes sinngemäß Anwendung.“
  * § 32 Abs 6: „Genehmigungen oder Bewilligungen nach anderen Rechtsvorschriften befreien nicht von der Verpflichtung, die nach diesem Bundesgesetz zur Reinhaltung erforderlichen Vorkehrungen und die von der Wasserrechtsbehörde vorgeschriebenen Maßnahmen durchzuführen.“
  * § 32 Abs 7: „Als ordnungsgemäß (Abs. 1) gilt die land- und forstwirtschaftliche Bodennutzung, wenn sie unter Einhaltung der bezughabenden Rechtsvorschriften, insbesondere betreffend Chemikalien, Pflanzenschutz- und Düngemittel, Klärschlamm, Bodenschutz und Waldbehandlung, sowie besonderer wasserrechtlicher Anordnungen erfolgt.“
* **§ 32a WRG:**
  * § 32a Abs 1 Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft kann zum Schutz der Gewässer (§ 30), insbesondere zur Erreichung der gemäß §§ 30a, c und d festgelegten Umweltziele mit Verordnung sowohl die Einbringung bestimmter Stoffe in Oberflächenwasserkörper oder Kanalisationen als auch die direkt (ohne Bodenpassage) vorgenommene Einbringung in Grundwasserkörper im allgemeinen Interesse an der Reinhaltung der Gewässer sowie in Erfüllung gemeinschaftsrechtlicher Verpflichtungen verbieten.“
  * § 32a Abs 1 Satz 2: „Solche Verbote gelten nicht für“
  * § 32a Abs 1 lit a: „Haushaltsabwässer aus Einzelobjekte in Streulage außerhalb von Schutz- und Schongebieten (§§ 34, 35, 54),“
  * § 32a Abs 1 lit b: „Stoffe nach Satz 1 in so geringer Menge und Konzentration, dass jede gegenwärtige oder künftige Gefahr einer Beeinträchtigung des Grundwassers ausgeschlossen ist, insbesondere die Einbringung geringfügiger Mengen von Stoffen für wissenschaftliche Zwecke zum Studium, zum Schutz oder zur Sanierung der Oberflächenwasser- oder Grundwasserkörper.“
  * § 32a Abs 1 lit b Satz 2: „Diese Mengen müssen auf das zu diesen Zwecken unbedingt erforderliche Mindestmaß beschränkt bleiben.“
  * § 32a Abs 1 lit b Satz 3: „Derartige Einbringungen dürfen das Erreichen der für den betreffenden Oberflächenwasser- oder Grundwasserkörper festgelegten Umweltziele nicht gefährden.“
  * § 32a Abs 2: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft kann ferner im allgemeinen Interesse an der Reinhaltung des Grundwassers sowie in Erfüllung gemeinschaftsrechtlicher Verpflichtungen durch Verordnung Beschränkungen für die Bewilligung der Einbringung bestimmter Stoffe in das Grundwasser verfügen.“
  * § 32a Abs 3 Satz 1: „Anläßlich des Wiedereinleitens von“
  * § 32a Abs 3 lit a: „Wasser, das im Rahmen geothermischer Verfahren verwendet wird,“
  * § 32a Abs 3 lit b: „Grubenwasser aus Bergwerken oder Steinbrüchen, einschließlich Tiefengrundwasser aus dem Bohrlochbergbau,“
  * § 32a Abs 3 lit c: „Wasser, das für bestimmte Bauarbeiten abgepumpt wird,“
  * § 32a Abs 3 Schluss: „in dieselbe Grundwasserschicht kann die Ableitung auch solcher Stoffe, die in einer Verordnung nach Abs. 1 oder 2 angeführt sind, bewilligt werden, sofern dies die wasserwirtschaftlichen Verhältnisse grundsätzlich zulassen und dies in den Fällen der lit. b darüber hinaus aus bergbautechnischen Gründen notwendig ist.“
  * § 32a Abs 4: „Die Einleitung von Klärschlamm in Oberflächengewässer, insbesondere von Schiffen oder durch Leitungssysteme, ist verboten.“
  * § 32a Abs 5: „Durch die Abs. 1 bis 4 werden die sonstigen Bestimmungen dieses Bundesgesetzes, insbesondere die Reinhaltungsverpflichtungen, nicht berührt.“
* **§ 32b WRG:**
  * § 32b Abs 1 Satz 1: „Wer Einleitungen in eine wasserrechtlich bewilligte Kanalisationsanlage eines anderen vornimmt, hat die gemäß § 33b Abs. 3 vom Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft erlassenen Emissionsbegrenzungen einzuhalten.“
  * § 32b Abs 1 Satz 2: „Abweichungen von diesen Anforderungen können vom Kanalisationsunternehmen zugelassen werden, soweit dieses sein bewilligtes Maß der Wasserbenutzung einhält.“
  * § 32b Abs 1 Satz 3: „Einleitungen bedürfen der Zustimmung des Kanalisationsunternehmens.“
  * § 32b Abs 2 Satz 1: „Wer mit Zustimmung des Kanalisationsunternehmens Abwasser, dessen Beschaffenheit nicht nur geringfügig von der des häuslichen abweicht, in eine wasserrechtlich bewilligte Kanalisation einbringt, hat vor Beginn der Ableitung dem Kanalisationsunternehmen die einzubringenden Stoffe, die Frachten, die Abwassermenge sowie andere Einleitungs- und Überwachungsgegebenheiten mitzuteilen.“
  * § 32b Abs 2 Satz 2: „Eine wasserrechtliche Bewilligung ist nicht erforderlich.“
  * § 32b Abs 2 Satz 3: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft kann durch Verordnung jene erforderlichen Daten festlegen, die eine Mitteilung an das Kanalisationsunternehmen zu beinhalten hat.“
  * § 32b Abs 3 Satz 1: „Der Indirekteinleiter hat dem Kanalisationsunternehmen in Abständen von längstens zwei Jahren einen Nachweis über die Beschaffenheit der Abwässer durch einen Befugten zu erbringen.“
  * § 32b Abs 3 Satz 2: „Das Kanalisationsunternehmen bleibt dafür verantwortlich, daß seine wasserrechtliche Bewilligung zur Einbringung in den Vorfluter nicht überschritten wird.“
  * § 32b Abs 4 Satz 1: „Das Kanalisationsunternehmen hat ein Verzeichnis der gemäß Abs. 2 mitgeteilten Einleiter zu führen und dieses in jährlichen Intervallen zu aktualisieren.“
  * § 32b Abs 4 Satz 2: „Darüber ist der Wasserrechtsbehörde zu berichten.“
  * § 32b Abs 5 Satz 1: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft hat durch Verordnung jene Herkunftsbereiche für Abwasser sowie Mengenschwellen festzulegen, für die auf Grund ihrer Gefährlichkeit, des Abwasseranfalles oder auf Grund gemeinschaftsrechtlicher Bestimmungen ein Verfahren (§ 114) erforderlich ist.“
  * § 32b Abs 5 Satz 2: „In dieser Verordnung ist auch eine Mitteilungspflicht an das Kanalisationsunternehmen im Sinne des Abs. 2 festzulegen.“
  * § 32b Abs 6: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft kann ferner durch Verordnung nähere Festlegungen über die Überwachung der Emissionsbegrenzungen für Einleitungen gemäß Abs. 1 und 5 treffen.“
* **§ 33 WRG:**
  * § 33 Abs 1 Satz 1: „Wer zur Einwirkung auf die Beschaffenheit von Gewässern berechtigt ist, hat die ihm obliegenden Reinhaltungsverpflichtungen durchzuführen.“
  * § 33 Abs 1 Satz 2: „Wer eine solche Bewilligung anstrebt, hat im Sinne der §§ 12, 12a, 30 und 31 die zur Reinhaltung der Gewässer und zur Vermeidung von Schäden erforderlichen Maßnahmen vorzusehen; in der Bewilligung ist auf die technischen und wasserwirtschaftlichen Verhältnisse, insbesondere auch auf das Selbstreinigungsvermögen des Gewässers oder Bodens, entsprechend Bedacht zu nehmen.“
  * § 33 Abs 3: „Soweit notwendig, kann dem Wasserberechtigten (§ 32) durch Bescheid die Bestellung einer für die Abwässerreinigung verantwortlichen Person, ferner die Duldung, Durchführung oder Vorlage von zweckdienlichen Untersuchungen, Messungen und Beobachtungen über die aus dem Betrieb anfallenden Abwässer oder Stoffe, die das Gewässer verunreinigen können, aufgetragen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Indirekteinleiterverordnung (BGBl. II Nr. 222/1998, seither geändert) ist nur genannt, nicht ausgewertet.

## Rechtsprechung

Abgefragt am 26. 12. 2026: Justiz `WRG §32` (16 Treffer, zehn gelesen); VwGH `WRG 1959 §32` mit ‚geringfügige Einwirkung‘ (zehn gelesen, nicht alle Treffer), `§32b` (einige gelesen), `§32a` (0 Treffer), `§33` (46 Treffer, nur Kopfzeilen angesehen). VfGH und LVwG für diese Paragrafen nicht abgefragt.

* **§ 32 Abs 2 lit c, VwGH 98/07/0091** (25. 11. 1999, `ECLI:AT:VWGH:1999:1998070091.X03`): »Ergibt sich die Bewilligungspflicht einer Maßnahme bereits aus § 32 Abs 2 lit c WRG, ist nicht mehr näher zu untersuchen, ob eine bloß geringfügige Einwirkung im Sinne des § 32 Abs 1 WRG vorliegt.« So im Modell: lit c gilt ohne Geringfügigkeitsprüfung. Nach demselben Erkenntnis (X02) gilt das für die Gefahrenlage auch bei ordnungsgemäßer Bodennutzung.
* **§ 32 Abs 1, OGH RS0082542** (`ECLI:AT:OGH0002:1991:RS0082542`): »Die Bewilligungspflicht tritt ein, wenn es unter den jeweils gegebenen Verhältnissen regelmäßig und typisch zu einer Gewässerverunreinigung kommen kann.« Die Beeinträchtigung ist eine Wertung.
* **§ 32 Abs 2 lit a, VwGH 93/07/0082** (25. 4. 1996, `ECLI:AT:VWGH:1996:1993070082.X05`): Zur Verrieselung von Straßenwässern als nicht geringfügige Einwirkung.
* **§ 32b, VwGH 2005/07/0031** (23. 1. 2008, `ECLI:AT:VWGH:2008:2005070031.X01`): Die Zustimmung des Kanalisationsunternehmens ist ein privatrechtlicher Akt und kann auch schlüssig erteilt werden. Die Zustimmung ist eine Eingabe.
* **§ 32b Abs 5, VwGH Ra 2021/07/0090** (21. 6. 2022, `ECLI:AT:VWGH:2022:RA2021070090.L02`): Zur Bewilligungspflicht nach der Indirekteinleiterverordnung; die Verordnung ist nicht ausgewertet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 32 Abs 2 lit e: braucht eine unerhebliche Änderung einer bewilligten Einwirkung eine Bewilligung?** Abs 1 verlangt sie für jede Beeinträchtigung, lit e nennt nur die erhebliche Änderung, und Abs 2 zählt nur beispielhaft auf („insbesondere“). Bei unerheblicher Änderung mit Beeinträchtigung gibt das Modell offen aus.
* **§ 32a Abs 1 lit b Satz 2: gilt das Mindestmaß auch ohne wissenschaftlichen Zweck?** Siehe Annahmen.

## Annahmen

* § 32 Abs 1 Satz 2 verweist auf „(Abs. 8)“; seit dem BGBl. I Nr. 14/2011 heißt der frühere Abs 8 aber Abs 7. Das Modell liest Abs 7 (mutmaßlicher Verweisfehler, siehe die Seite „Fehler“).
* „Bis zum Beweis des Gegenteils“: Geringfügigkeit, Gemeingebrauch oder ordnungsgemäße Bodennutzung verneinen die Beeinträchtigung nur, solange das Gegenteil nicht bewiesen ist (eigene Eingabe).
* § 32 Abs 2 lit f rechnet `WRG.Anlagen.duengerErgebnis`; dessen Ergebnis ‚nicht von lit f erfasst‘ sagt nichts über Abs 1 und lit c. Die unionsrechtlich begründeten Verbotsverordnungen nach § 32a sind nicht ausgewertet: ob ein Stoff verboten ist, ist Eingabe.
* Beim Nachweis nach § 32b Abs 3 gilt der zweite Jahrestag des letzten Nachweises als spätester Tag. Fällt er auf ein Wochenende oder einen Feiertag, ist ein Nachweis bis zum nächsten Werktag offen.
* § 32a Abs 1 lit b Satz 2 spricht von den Mengen „zu diesen Zwecken“. Für wissenschaftliche Zwecke müssen die Mengen auf das Mindestmaß beschränkt sein. Für andere Zwecke rechnet das Modell beide Lesarten (Mindestmaß gilt oder gilt nicht) und entscheidet nur, wenn sie übereinstimmen.

## Befunde

* **Versickern immer bewilligungspflichtig (`wrg_versickern_ohne_geringfuegigkeit`):** Wird das Grundwasser durch Versickern verunreinigt, braucht es die Bewilligung auch, wenn die Einwirkung sonst geringfügig wäre.
* **Beispiele sind nicht alles (`wrg_versickern_ohne_geringfuegigkeit`):** Auch wenn kein Fall der Liste zutrifft, braucht jede Beeinträchtigung der Wasserbeschaffenheit eine Bewilligung.
* **Klärschlamm in Flüsse und Seen ist ohne Ausnahme verboten (`wrg_klaerschlamm_verboten`).**
* **Indirekteinleiter brauchen die Zustimmung, aber grundsätzlich keine Wasserrechtsbewilligung (`wrg_indirekteinleiter_faelle`).**

## Nicht modelliert

* Das Bewilligungsverfahren, Auflagen, die Verordnungen nach §§ 32a und 32b, die Entscheidung der Behörde nach Abs 2 lit a bis e im Einzelnen.
* @nicht-modelliert p32/abs2/satz1: Einleitungssatz
* @nicht-modelliert p32/abs2/litf/satz1: Stickstoffschwellen, gerechnet in `WRG.Anlagen`
* @nicht-modelliert p32/abs2/litf/satz2: Anrechnung von Wirtschaftsdünger, gerechnet in `WRG.Anlagen`
* @nicht-modelliert p32/abs2/litf/satz3: Anmerkung über eine aufgehobene Litera
* @nicht-modelliert p32/abs5: sinngemäße Anwendung der Bestimmungen über Wasserbenutzungen
* @nicht-modelliert p32/abs6: Pflicht zur Durchführung der Vorkehrungen trotz anderer Bewilligungen
* @nicht-modelliert p32a/abs1/satz1: Verordnungsermächtigung
* @nicht-modelliert p32a/abs1/satz2: Einleitungssatz
* @nicht-modelliert p32a/abs2: Verordnungsermächtigung für Beschränkungen
* @nicht-modelliert p32a/abs3/satz1: Einleitungssatz
* @nicht-modelliert p32a/abs5: sonstige Bestimmungen bleiben unberührt
* @nicht-modelliert p32b/abs1/satz1: Emissionsbegrenzungen nach § 33b Abs 3 liegen in Verordnungen
* @nicht-modelliert p32b/abs1/satz2: Abweichungen, die das Kanalisationsunternehmen zulässt
* @nicht-modelliert p32b/abs2/satz3: Verordnungsermächtigung
* @nicht-modelliert p32b/abs3/satz2: Verantwortung des Kanalisationsunternehmens
* @nicht-modelliert p32b/abs4/satz1: Verzeichnis des Kanalisationsunternehmens
* @nicht-modelliert p32b/abs4/satz2: Bericht an die Behörde
* @nicht-modelliert p32b/abs4/satz3: Wasserinformationssystem
* @nicht-modelliert p32b/abs4/satz4: Verordnungsauftrag
* @nicht-modelliert p32b/abs5/satz2: Verordnungsauftrag zur Mitteilungspflicht
* @nicht-modelliert p32b/abs5/satz3: sinngemäße Anwendung
* @nicht-modelliert p32b/abs6: Verordnungsermächtigung
* @nicht-modelliert p33/abs1/satz1: Pflicht, die eigenen Reinhaltungsverpflichtungen durchzuführen, ohne Inhalt
* @nicht-modelliert p33/abs1/satz2: Planungs- und Bedachtnahmepflichten
* @nicht-modelliert p33/abs1/satz3: Anmerkung über den aufgehobenen Abs 2

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 32 bis 33 WRG: Geringfügigkeit, Bewilligungstatbestände, Verbote und Ausnahmen, Indirekteinleiter, verantwortliche Person, VwGH 98/07/0091, OGH RS0082542 | `wrg_versickern_ohne_geringfuegigkeit`, `wrg_indirekteinleiter_faelle`, `wrg_klaerschlamm_verboten`

namespace AustrianLawLean.WRG.Einwirkungen32

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ab diesem Tag gelten §§ 32 und 32a in der gelesenen Fassung. -/
def stand : Datum := ⟨2011, 3, 31⟩
/-- Ab diesem Tag gilt § 32b in der gelesenen Fassung. -/
def stand32b : Datum := ⟨2013, 6, 19⟩
/-- Ab diesem Tag gilt § 33 in der gelesenen Fassung. -/
def stand33 : Datum := ⟨2012, 12, 23⟩

/-- Ob eine Bewilligung erforderlich ist. -/
inductive Bewilligung where
  | erforderlich
  /-- Nach diesen Bestimmungen nicht erforderlich; andere Bewilligungen bleiben möglich. -/
  | nachDiesenNichtErforderlich
  | offen
  deriving DecidableEq, Repr

/-- Aus einer Wertung das Ergebnis. -/
def ausWertung : Wertung → Bewilligung
  | .ja => .erforderlich
  | .nein => .nachDiesenNichtErforderlich
  | .offen => .offen

/-- § 32 Abs 7 WRG: ordnungsgemäß ist die Bodennutzung unter Einhaltung der Rechtsvorschriften und besonderer wasserrechtlicher Anordnungen (beides).
    @key p32/abs7 -/
def bodennutzungOrdnungsgemaess (rechtsvorschriftenEingehalten anordnungenEingehalten : Wertung) : Wertung :=
  rechtsvorschriftenEingehalten.und anordnungenEingehalten

/-- § 32 Abs 1 WRG: Beeinträchtigt die Einwirkung die Beschaffenheit? Eine geringfügige Einwirkung, Gemeingebrauch und ordnungsgemäße Bodennutzung gelten bis zum Beweis des Gegenteils nicht als
    Beeinträchtigung.
    @key p32/abs1/satz1
    @key p32/abs1/satz2 -/
def beeintraechtigt (objektivBeeintraechtigend geringfuegigGemeingebrauchOderOrdnungsgemaess gegenteilBewiesen : Wertung) : Wertung :=
  objektivBeeintraechtigend.und ((geringfuegigGemeingebrauchOderOrdnungsgemaess.nicht).oder gegenteilBewiesen)

/-- Die Art der Maßnahme nach § 32 Abs 2. -/
inductive Massnahme where
  /-- lit a: Einbringung von Stoffen in Gewässer. -/
  | einbringung
  /-- lit b: ionisierende Strahlung oder Temperaturänderung. -/
  | strahlungOderTemperatur
  /-- lit c: Versickern, das das Grundwasser verunreinigt. -/
  | versickern (grundwasserWirdVerunreinigt : Wertung)
  /-- lit d: Reinigung gewerblicher oder städtischer Abwässer durch Verrieselung oder Verregnung. -/
  | verrieselungAbwasser
  /-- lit e: erhebliche Änderung einer bewilligten Einwirkung. -/
  | aenderungBewilligter (erheblich : Wertung)

/-- § 32 Abs 2 lit a bis e WRG mit Abs 1. Die Liste ist beispielhaft („insbesondere“): Trifft lit c nicht zu, bleibt Abs 1 (Beeinträchtigung). lit c gilt ohne Geringfügigkeitsprüfung (VwGH 98/07/0091). Bei lit e ist eine
    unerhebliche Änderung mit Beeinträchtigung offen.
    @key p32/abs2/lita
    @key p32/abs2/litb
    @key p32/abs2/litc
    @key p32/abs2/litd
    @key p32/abs2/lite -/
def bewilligungNach32 (tag : Datum) (m : Massnahme) (beeintraechtigung : Wertung) : Option Bewilligung :=
  if Datum.lt tag stand then none
  else some (ausWertung (match m with
    | .einbringung | .strahlungOderTemperatur | .verrieselungAbwasser => beeintraechtigung
    | .versickern v => v.oder beeintraechtigung
    | .aenderungBewilligter e => e.oder (beeintraechtigung.und .offen)))

/-- § 32 Abs 3 und 4 WRG: Anlagen zur Reinigung öffentlicher Gewässer oder Verwertung fremder Abwässer ohne bestimmte Einwirkung und künstliche Grundwasseranreicherung.
    @key p32/abs3
    @key p32/abs4 -/
def bewilligungNachAbs3und4 (tag : Datum) (reinigungsOderVerwertungsanlageOhneEinwirkung grundwasseranreicherungOeffentlich : Bool) : Option Bewilligung :=
  if Datum.lt tag stand then none
  else some (ausWertung (Wertung.ofBool (reinigungsOderVerwertungsanlageOhneEinwirkung || grundwasseranreicherungOeffentlich)))

/-- § 32a Abs 1 lit a: Haushaltsabwässer aus Einzelobjekten in Streulage außerhalb von Schutz- und Schongebieten.
    @key p32a/abs1/lita -/
def ausnahmeHaushalt (haushaltsabwasserEinzelobjektStreulage ausserhalbSchutzgebiet : Wertung) : Wertung :=
  haushaltsabwasserEinzelobjektStreulage.und ausserhalbSchutzgebiet

/-- § 32a Abs 1 lit b: so geringe Menge und Konzentration, dass jede Gefahr ausgeschlossen ist, und ohne Gefährdung der Umweltziele; bei wissenschaftlichem Zweck zusätzlich auf das unbedingt erforderliche Mindestmaß beschränkt.
    Ohne wissenschaftlichen Zweck (oder unbekannt) werden beide Lesarten zum Mindestmaß gerechnet und nur bei Übereinstimmung entschieden.
    @key p32a/abs1/litb/satz1
    @key p32a/abs1/litb/satz2
    @key p32a/abs1/litb/satz3 -/
def ausnahmeGeringeMenge (wissenschaftlicherZweck jedeGefahrAusgeschlossen aufMindestmassBeschraenkt umweltzieleNichtGefaehrdet : Wertung) : Wertung :=
  let mitMindestmass := jedeGefahrAusgeschlossen.und (aufMindestmassBeschraenkt.und umweltzieleNichtGefaehrdet)
  let ohneMindestmass := jedeGefahrAusgeschlossen.und umweltzieleNichtGefaehrdet
  if wissenschaftlicherZweck = .ja ∨ mitMindestmass = ohneMindestmass then mitMindestmass else .offen

/-- § 32a Abs 1 Satz 2: Gilt ein Verbot nach einer Verordnung? Nicht für die beiden Ausnahmen. -/
def verbotGilt (tag : Datum) (verboten haushaltsAusnahme geringeMengeAusnahme : Wertung) : Option Wertung :=
  if Datum.lt tag stand then none
  else some (verboten.und (haushaltsAusnahme.oder geringeMengeAusnahme).nicht)

/-- Wasser, das wieder eingeleitet wird. -/
inductive Wiedereinleitung where
  | geothermie
  | grubenwasser
  | bauwasser

/-- § 32a Abs 3 WRG: Kann die Ableitung eines sonst verbotenen Stoffes in dieselbe Grundwasserschicht bewilligt werden? Die wasserwirtschaftlichen Verhältnisse müssen es zulassen; bei Grubenwasser
    zusätzlich bergbautechnisch notwendig. ‚ja‘ heißt: Die Behörde kann bewilligen, sie muss nicht.
    @key p32a/abs3/lita
    @key p32a/abs3/litb
    @key p32a/abs3/litc
    @key p32a/abs3/s1 -/
def bewilligungMoeglichWiedereinleitung (tag : Datum) (art : Wiedereinleitung) (dieselbeSchicht wasserwirtschaftLaesstZu bergbautechnischNotwendig : Wertung) : Option Wertung :=
  if Datum.lt tag stand then none
  else some (dieselbeSchicht.und (wasserwirtschaftLaesstZu.und (match art with | .grubenwasser => bergbautechnischNotwendig | .geothermie | .bauwasser => .ja)))

/-- Ergebnis nach § 32a Abs 4. -/
inductive Klaerschlamm where
  /-- Verboten, ohne Ausnahme. -/
  | verboten
  /-- Abs 4 sagt dazu nichts; die übrigen Bestimmungen bleiben unberührt (Abs 5). -/
  | nachAbs4NichtGeregelt
  deriving DecidableEq, Repr

/-- § 32a Abs 4 WRG: Klärschlamm in Oberflächengewässer ist verboten, ohne Ausnahme.
    @key p32a/abs4 -/
def klaerschlammEinleitungVerboten (tag : Datum) (inOberflaechengewaesser : Bool) : Option Klaerschlamm :=
  if Datum.lt tag stand then none else some (if inOberflaechengewaesser then .verboten else .nachAbs4NichtGeregelt)

/-- Die Pflichten eines Indirekteinleiters. -/
structure Indirekteinleiter where
  zustimmungNoetig : Wertung
  mitteilungVorBeginnNoetig : Wertung
  wasserrechtsbewilligung : Bewilligung
  deriving DecidableEq, Repr

/-- § 32b Abs 1 Satz 3, Abs 2 und Abs 5 WRG: Zustimmung immer; Mitteilung vor Beginn, wenn das Abwasser nicht nur geringfügig vom häuslichen abweicht; Bewilligung nur nach der Verordnung
    (Herkunftsbereiche und Schwellen, hier als Eingabe).
    @key p32b/abs1/satz3
    @key p32b/abs2/satz1
    @key p32b/abs2/satz2
    @key p32b/abs5/satz1 -/
def indirekteinleiter (tag : Datum) (mehrAlsGeringfuegigAbweichend vonVerordnungErfasst : Wertung) : Option Indirekteinleiter :=
  if Datum.lt tag stand32b then none
  else some { zustimmungNoetig := .ja, mitteilungVorBeginnNoetig := mehrAlsGeringfuegigAbweichend, wasserrechtsbewilligung := ausWertung vonVerordnungErfasst }

/-- § 32b Abs 3 Satz 1 WRG: Ist der neue Nachweis am Tag `naechster` rechtzeitig (längstens zwei Jahre nach `letzter`)? Ein Ende an einem freien Tag macht den Nachweis bis zum nächsten Werktag offen.
    @key p32b/abs3/satz1 -/
def nachweisRechtzeitig (letzter naechster : Datum) : Option Wertung :=
  if Datum.lt naechster stand32b then none
  else some (AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (letzter.plusJahre 2) naechster)

/-- § 33 Abs 3 WRG: Die Behörde kann dem Wasserberechtigten, soweit notwendig, die verantwortliche Person und Untersuchungen auftragen (Ermessen).
    @key p33/abs3 -/
def auftragMoeglich (tag : Datum) (wasserberechtigt notwendig : Wertung) : Option Wertung :=
  if Datum.lt tag stand33 then none else some (wasserberechtigt.und notwendig)

/-- Versickern mit Grundwasserverunreinigung braucht die Bewilligung auch bei geringfügiger Einwirkung; bei anderen Maßnahmen verneint die Geringfügigkeit, solange das Gegenteil nicht bewiesen ist. -/
theorem wrg_versickern_ohne_geringfuegigkeit :
    beeintraechtigt .ja .ja .nein = .nein ∧ beeintraechtigt .ja .ja .ja = .ja ∧ beeintraechtigt .ja .nein .nein = .ja ∧ beeintraechtigt .nein .nein .nein = .nein ∧
    beeintraechtigt .ja .offen .nein = .offen ∧ bewilligungNach32 stand (.versickern .ja) (beeintraechtigt .ja .ja .nein) = some .erforderlich ∧
    bewilligungNach32 stand .einbringung (beeintraechtigt .ja .ja .nein) = some .nachDiesenNichtErforderlich ∧
    bewilligungNach32 stand (.aenderungBewilligter .nein) .ja = some .offen ∧ bewilligungNach32 stand (.aenderungBewilligter .nein) .nein = some .nachDiesenNichtErforderlich ∧
    bewilligungNach32 stand (.aenderungBewilligter .ja) .nein = some .erforderlich ∧ bewilligungNach32 stand (.aenderungBewilligter .offen) .nein = some .offen ∧
    bewilligungNach32 stand (.versickern .nein) .ja = some .erforderlich ∧ bewilligungNach32 stand (.versickern .nein) .nein = some .nachDiesenNichtErforderlich ∧
    bewilligungNach32 ⟨2011, 3, 30⟩ .einbringung .ja = none ∧ bodennutzungOrdnungsgemaess .ja .ja = .ja ∧ bodennutzungOrdnungsgemaess .ja .nein = .nein := by decide

/-- § 32 Abs 3 und 4. -/
theorem wrg_weitere_tatbestaende :
    bewilligungNachAbs3und4 stand true false = some .erforderlich ∧ bewilligungNachAbs3und4 stand false true = some .erforderlich ∧
    bewilligungNachAbs3und4 stand false false = some .nachDiesenNichtErforderlich := by decide

/-- Die Ausnahmen vom Verbot: lit a braucht beide, lit b alle drei Voraussetzungen; Klärschlamm in Oberflächengewässer hat keine Ausnahme. -/
theorem wrg_klaerschlamm_verboten :
    klaerschlammEinleitungVerboten stand true = some .verboten ∧ klaerschlammEinleitungVerboten stand false = some .nachAbs4NichtGeregelt ∧ klaerschlammEinleitungVerboten ⟨2011, 3, 30⟩ true = none ∧
    ausnahmeHaushalt .ja .ja = .ja ∧ ausnahmeHaushalt .ja .nein = .nein ∧ ausnahmeGeringeMenge .ja .ja .ja .ja = .ja ∧ ausnahmeGeringeMenge .ja .ja .nein .ja = .nein ∧
    ausnahmeGeringeMenge .nein .ja .nein .ja = .offen ∧ ausnahmeGeringeMenge .offen .ja .nein .ja = .offen ∧ ausnahmeGeringeMenge .nein .ja .ja .ja = .ja ∧
    ausnahmeGeringeMenge .nein .nein .nein .ja = .nein ∧ ausnahmeGeringeMenge .nein .ja .nein .nein = .nein ∧
    ausnahmeGeringeMenge .ja .ja .ja .nein = .nein ∧ ausnahmeGeringeMenge .ja .nein .ja .ja = .nein ∧ verbotGilt stand .ja .nein .nein = some .ja ∧
    verbotGilt stand .ja .ja .nein = some .nein ∧ verbotGilt stand .nein .nein .nein = some .nein := by decide

/-- § 32a Abs 3: bei Grubenwasser braucht es zusätzlich die bergbautechnische Notwendigkeit. -/
theorem wrg_wiedereinleitung_faelle :
    bewilligungMoeglichWiedereinleitung stand .geothermie .ja .ja .nein = some .ja ∧ bewilligungMoeglichWiedereinleitung stand .grubenwasser .ja .ja .nein = some .nein ∧
    bewilligungMoeglichWiedereinleitung stand .grubenwasser .ja .ja .ja = some .ja ∧ bewilligungMoeglichWiedereinleitung stand .bauwasser .nein .ja .ja = some .nein ∧
    bewilligungMoeglichWiedereinleitung stand .bauwasser .ja .nein .ja = some .nein ∧ bewilligungMoeglichWiedereinleitung ⟨2011, 3, 30⟩ .bauwasser .ja .ja .ja = none := by decide

/-- Indirekteinleiter: Zustimmung immer, Mitteilung nur bei mehr als geringfügiger Abweichung, Bewilligung nur nach der Verordnung; Nachweis spätestens am zweiten Jahrestag, an einem freien Tag bis zum nächsten Werktag offen. -/
theorem wrg_indirekteinleiter_faelle :
    indirekteinleiter stand32b .ja .nein = some ⟨.ja, .ja, .nachDiesenNichtErforderlich⟩ ∧ indirekteinleiter stand32b .nein .nein = some ⟨.ja, .nein, .nachDiesenNichtErforderlich⟩ ∧
    indirekteinleiter stand32b .ja .ja = some ⟨.ja, .ja, .erforderlich⟩ ∧ indirekteinleiter ⟨2013, 6, 18⟩ .ja .ja = none ∧
    nachweisRechtzeitig ⟨2024, 5, 6⟩ ⟨2026, 5, 6⟩ = some .ja ∧ nachweisRechtzeitig ⟨2024, 5, 6⟩ ⟨2026, 5, 7⟩ = some .nein ∧
    nachweisRechtzeitig ⟨2024, 12, 5⟩ ⟨2026, 12, 5⟩ = some .ja ∧ nachweisRechtzeitig ⟨2024, 12, 5⟩ ⟨2026, 12, 7⟩ = some .offen ∧ nachweisRechtzeitig ⟨2024, 12, 5⟩ ⟨2026, 12, 9⟩ = some .nein ∧
    nachweisRechtzeitig ⟨2011, 1, 3⟩ ⟨2013, 1, 3⟩ = none ∧ nachweisRechtzeitig ⟨2011, 6, 19⟩ ⟨2013, 6, 19⟩ = some .ja ∧ auftragMoeglich stand33 .ja .ja = some .ja ∧
    auftragMoeglich stand33 .ja .nein = some .nein ∧ auftragMoeglich stand33 .nein .ja = some .nein ∧ auftragMoeglich stand33 .offen .ja = some .offen ∧
    auftragMoeglich ⟨2012, 12, 22⟩ .ja .ja = none := by decide +kernel

/-- Die Fassungstage der §§ 32, 32b und 33: am Tag selbst eine Antwort, am Vortag keine. -/
theorem wrg_einwirkungen_fassungstage :
    bewilligungNach32 ⟨2011, 3, 31⟩ .einbringung .ja = some .erforderlich ∧ bewilligungNach32 ⟨2011, 3, 30⟩ .einbringung .ja = none ∧
    bewilligungNachAbs3und4 ⟨2011, 3, 30⟩ true false = none ∧ verbotGilt ⟨2011, 3, 30⟩ .ja .nein .nein = none ∧
    indirekteinleiter ⟨2013, 6, 19⟩ .nein .nein ≠ none ∧ indirekteinleiter ⟨2013, 6, 18⟩ .nein .nein = none ∧
    auftragMoeglich ⟨2012, 12, 23⟩ .ja .ja = some .ja ∧ auftragMoeglich ⟨2012, 12, 22⟩ .ja .ja = none := by decide

end AustrianLawLean.WRG.Einwirkungen32
