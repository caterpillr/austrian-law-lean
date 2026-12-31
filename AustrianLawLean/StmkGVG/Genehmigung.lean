import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lesarten
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Grundverkehrsgesetz (StGVG): Genehmigungspflicht, Ausnahmen und Voraussetzungen (§§ 4 bis 8 und 10)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Steiermärkisches Grundverkehrsgesetz, Gesetzesnummer 20000924, Fassung vom 22. Dezember 2026 (CC BY 4.0).
Dokumentnummern: § 2 (`LST40031119`), § 3 (`LST40018864`), § 4 (`LST40031120`), § 5 (`LST40031121`), § 6 (`LST40031122`), § 7 (`LST40031123`),
§ 8 (`LST40031124`), § 8a (`LST40031125`), § 10 (`LST40031127`). Die Fassungen tragen die Änderungen LGBl. Nr. 47/2015 und LGBl. Nr. 79/2023.
Dieses Modul behandelt den ersten Abschnitt (land- und forstwirtschaftliche Grundstücke).

Zitate (wörtlich, RIS):
* **§ 4 Abs 1:** „Die Bestimmungen dieses Abschnittes gelten für Inländer.“
* **§ 5 Abs 1 (Einleitung):** „Folgende Rechtsgeschäfte sind genehmigungspflichtig:“
* **§ 5 Abs 1 Z 4:** „die Verpachtung, wenn das land- und forstwirtschaftliche Grundstück das Ausmaß von zwei Hektar übersteigt
  und die Pachtdauer mehr als 20 Jahre beträgt“
* **§ 5 Abs 2:** „Bei der Bestimmung des Ausmaßes des Grundstückes (Abs. 1 Z 4) sind allenfalls mehrere, im räumlichen
  Zusammenhang stehende Pachtverträge zu berücksichtigen.“
* **§ 6 Abs 1 Z 5 (Einleitung und lit a):** „übertragen werden: a) zwischen Ehegatten, zwischen Lebensgefährtinnen/Lebensgefährten
  oder eingetragenen Partnerinnen/Partnern;“
* **§ 6 Abs 1 Z 5 lit b und c (Auszug):** „zwischen Verwandten in gerader Linie“; „zwischen Verwandten zweiten und dritten Grades
  in der Seitenlinie“
* **§ 6 Abs 1 Z 7:** „ein Gesamtausmaß von 3.000 m² nicht überschreiten. Bei der Feststellung des Gesamtausmaßes sind
  unmittelbar an dieses Grundstück angrenzende, in den letzten 7 Jahren von derselben Käuferin/vom selben Käufer erworbene
  Grundstücke miteinzubeziehen.“
* **§ 7 Abs 1 (Auszug):** „hat die Genehmigung binnen einem Monat ab Vertragsabschluss bei der Grundverkehrsbehörde zu beantragen“
* **§ 8 Abs 1 (Einleitung):** „Die Genehmigung ist zu erteilen, wenn“
* **§ 8 Abs 1 Z 1 (Auszug):** „die Erwerberin/der Erwerber Landwirtin/Landwirt ist, sie/er glaubhaft macht, dass das Grundstück
  ordnungsgemäß bewirtschaftet wird“
* **§ 8 Abs 1 Z 2 (Auszug):** „sich im Rahmen des Kundmachungsverfahrens (§ 8a) keine Landwirtin/kein Landwirt meldet“
* **§ 8a Abs 3 Satz 2:** „Erfolgt mit der Mitteilung der Nachweis, dass sie/er zum Rechtserwerb in der Lage ist, hat die
  Grundverkehrsbehörde dem Rechtsgeschäft durch die Nichtlandwirtin/den Nichtlandwirt die Genehmigung zu versagen.“
* **§ 8 Abs 4 (Einleitung):** „ist ein Rechtsgeschäft dennoch zu genehmigen, wenn“
* **§ 8 Abs 5 (Auszug):** „wenn diese eine Fläche von mindestens 2 Hektar umfassen und […] mehr als 1/3 jener landwirtschaftlicher
  Flächen darstellen“
* **§ 10 (Einleitung):** „Eine Genehmigung ist jedenfalls zu versagen, wenn zu erwarten ist, dass“

## Rechtsprechung

Abgefragt im RIS mit dem Kurztitel ‚GVG Stmk 1993‘ (22. Dezember 2026) bei VwGH (57 Treffer), VfGH (2), Lvwg (39) und OGH (0),
dazu Volltextsuche ‚Grundverkehrsgesetz Steiermark‘ bei allen vier. Gelesen wurden die nachstehenden Entscheidungen; die übrigen
Treffer (VfGH G63/95 und G174/94 zum Baugrundverkehr, ältere VwGH-, LVwG- und OGH-Treffer) nur als Liste.

* VwGH 26. 2. 2026, Ra 2024/11/0100 (ECLI:AT:VWGH:2026:RA2024110100.L02, Rechtssatz und Begründung gelesen): »Der Beurteilung der
  Genehmigungspflicht ist nach dem Wortlaut der §§ 5 Abs. 1 und 6 Abs. 1 Stmk GVG "das Rechtsgeschäft" zu Grunde zu legen.« Dass
  damit das Rechtsgeschäft als Ganzes gemeint ist, zeigt sich laut Gericht auch an den Ausmaßgrenzen der §§ 5 Abs 1 Z 4 und Abs 2
  und 6 Abs 1 Z 7. L01: Verpachtung und Miete sind wie im ABGB zu verstehen. L03: Gilt § 9, ist ohne Prüfung nach § 8 und ohne
  Verfahren nach § 8a zu genehmigen.
* VwGH 24. 4. 2023, Ra 2023/11/0051 (ECLI:AT:VWGH:2023:RA2023110051.L01, zur Fassung vor LGBl. Nr. 79/2023): § 8a Abs 3 »ordnet
  für den Fall der Erfüllung seiner Tatbestandsvoraussetzungen - zwingend - die Versagung der Genehmigung des von einem
  Nichtlandwirt abgeschlossenen Rechtsgeschäftes an«.
* VwGH 6. 10. 2023, Ro 2023/11/0013 (ECLI:AT:VWGH:2023:RO2023110013.J01 und J05): Die ordnungsgemäße Bewirtschaftung kann auch durch
  andere befähigte Personen erfolgen; fünf Jahre glaubhaft gemachter Bewirtschaftung sind zu kurz.
* VwGH 19. 10. 2001, 98/02/0379 (ECLI:AT:VWGH:2001:1998020379.X04): Ein Fruchtnießungsrecht am Anteilsrecht einer
  Agrargemeinschaft ist genehmigungspflichtig.
* VwGH 23. 3. 1999, 98/02/0303 (ECLI:AT:VWGH:1999:1998020303.X01): Verpachtete, nicht im Rahmen eines Betriebs genutzte Flächen sind
  keine land- und forstwirtschaftlichen Grundstücke. Das ändert kein Modellergebnis (Eingabe `landForstlich`).

## Unionsrecht

Zum Vorarlberger Grundverkehrsgesetz hat der EuGH (23. 9. 2003, C-452/01, Ospelt) die Genehmigungspflicht beim Erwerb
landwirtschaftlicher Grundstücke grundsätzlich zugelassen, aber nicht die Versagung in jedem Fall fehlender
Selbstbewirtschaftung. Das Modell prüft die Vereinbarkeit mit Unionsrecht nicht; Ergebnisse zur Landwirteigenschaft (§ 8 Abs 1
Z 1, § 8a) stehen unter diesem Vorbehalt.

## Befunde

* `interessent_versagt`: Meldet sich eine Landwirtin mit Nachweis (§ 8a Abs 3), ist einem Nichtlandwirt die Genehmigung zu
  versagen, außer im Pachtfall des § 8 Abs 4 oder im Verfahren nach § 9.
* `nichtlandwirt_nur_ohne_interessenten`: Wer nicht Landwirt ist, bekommt die Genehmigung nach § 8 nur, wenn sich im
  Kundmachungsverfahren kein Landwirt meldet (Abs 1 Z 2) oder der Pachtfall des Abs 4 vorliegt. §§ 9 und 11 sind nicht modelliert.

Kein Befund, nur Entfaltung der Definitionen: `verpachtung_pflicht_gdw`, `verpachtung_pflicht_im_geltungsbereich`,
`freistellung_schliesst_pflicht_aus`, `versagung_geht_vor`, `pachtfall_traegt`, `genehmigung_nicht_geregelt`, `z1_ohne_landwirt_nein`.

## Lesarten

* **Lesart (Z 1 und Z 2 des § 8 Abs 1 als Alternativen):** „wenn 1. … 2. …“ wird als Alternative gelesen (`abs1`).
* **Offen gelassen (§ 8 Abs 1 Z 1, zwei Interessen):** „dem … Bauernstandes oder dem … Grundbesitzes nicht widerspricht“
  kann heißen, dass eines von beiden nicht widersprochen sein muss, oder keines. Das Modell rechnet beide und gibt bei
  Abweichung `offen` (`beispiel_zwei_interessen`).
* **Lesart (§ 8 Abs 1 Z 1, zweiter Halbsatz):** Der Widerspruch bei Auftreten eines geeigneten Landwirts betrifft nur
  Nichtlandwirte, die Z 1 ohnehin nicht erfüllen; das Modell führt ihn deshalb nicht eigens.
* **Lesart (Familienausnahme):** „übertragen werden“ erfasst die Übertragung des Eigentums, nicht die Verpachtung. Für
  Fruchtnießung, Bauwerk auf fremdem Grund und sonstige Überlassung bleibt die Ausnahme `offen`.
* **Offen gelassen (unbefristete Pacht):** Ob sie „mehr als 20 Jahre“ dauert, sagt § 5 Abs 1 Z 4 nicht. Bis zur Novelle
  LGBl. Nr. 79/2023 lautete Z 4 (`LST40018866`): „und die Pachtdauer mehr als 20 Jahre beträgt oder der Pachtvertrag auf
  unbestimmte Zeit abgeschlossen wird“; der zweite Teil wurde gestrichen. Materialien nicht gelesen.
* **Lesart (§ 6 Abs 1 Z 7 bei Teilverträgen):** Z 7 misst die Grundstücke, die „das Rechtsgeschäft“ betrifft, samt
  angrenzenden Vorerwerben; die Zusammenrechnung mit anderen Pachtverträgen nennt § 5 Abs 2 nur für Abs 1 Z 4. Das Modell
  folgt diesem Wortlaut (`beispiel_teilpacht`). Ob Z 7 auch dann freistellt, wenn die Verträge zusammen über 2 ha liegen, ist
  keiner gelesenen Entscheidung zu entnehmen.
* **Lesart (Antragsfrist „binnen einem Monat“):** Die Frist endet am gleichen Tag des Folgemonats (`Datum.plusMonate`, bei
  kürzerem Monat an dessen letztem Tag). Ob § 33 AVG für diese Frist gilt (Verschiebung eines freien Endtags nach Abs 2,
  Postlauf nach Abs 3), ist offen: § 33 Abs 3 AVG gilt nach der VwGH-Rechtsprechung nicht für materiellrechtliche Fristen, und ob
  § 7 Abs 1 eine solche Frist ist, hat keine gefundene Entscheidung gesagt. Das Modell rechnet beide Fragen gleich: `ja` nur, wenn der
  Antrag auch ohne § 33 rechtzeitig einlangt, `nein` nur, wenn auch die Aufgabe nach dem verschobenen Ende liegt, sonst `offen`.

## Nicht modelliert

* § 3 (Katastralgemeinden, Verordnung), § 4 (persönlicher Geltungsbereich) und § 4a (Begriffe): Eingaben
  `imGeltungsbereich`, `inlaenderOderGleichgestellt` und `landForstlich`. Außerhalb des Geltungsbereichs gibt das Modell
  kein Ergebnis; die Regeln für andere Ausländer und für Erwerbe von Todes wegen sind nicht modelliert. Jedes `Geschaeft`
  ist ein Rechtsgeschäft unter Lebenden.
* § 6 Abs 1 Z 1, 2 und 4: nur als Tatsachen; § 6 Abs 2 und 3 (Bestätigung der Behörde, Antrag): nicht modelliert.
* § 7 Abs 2 und 3 (Inhalt des Antrags, Bewirtschaftungskonzept): nicht modelliert.
* § 8 Abs 1 (Begriff Landwirt, allgemeine Interessen, Glaubhaftmachung): Wertungen.
* § 8 Abs 2 und 3 (Vermutungen ordnungsgemäßer Bewirtschaftung): nicht modelliert. Abs 4 nennt auch diese Absätze als
  nicht vorliegend; das Modell verlangt für Abs 4 nur die Merkmale des Abs 4.
* § 8a (Kundmachungsverfahren): Ablauf und Fristen (Abs 1, 2, 6) nicht modelliert; Abs 3 Satz 2 ist die Eingabe
  `interessentNachgewiesen`. Abs 3 setzt das Kundmachungsverfahren voraus (Abs 1: mehr als 3 000 m²).
* § 9 (Genehmigung ohne Prüfung nach § 8, etwa für gewerbliche Zwecke oder Bauland) und § 11 (Unabwendbarkeit der
  Veräußerung): nur die Frage, ob ein Fall des § 9 vorliegt, ist Eingabe (`vereinfachtesVerfahren9`, sie sperrt § 8a); die
  Genehmigung nach § 9 oder § 11 selbst rechnet das Modell nicht, und `none` heißt hier nicht, dass nicht zu genehmigen wäre.
* § 29 (zivilrechtliche Wirkung: ohne Genehmigung darf das Rechtsgeschäft nicht durchgeführt werden, mit der Versagung wird
  es rückwirkend unwirksam) und § 31: nicht modelliert. Nach § 54 Abs 1 Z 1 ist die nicht fristgerechte Einbringung eines
  Antrags nach § 7 Abs 1 eine Verwaltungsübertretung, § 29 Abs 2 kennt die Unwirksamkeit, wenn das Ansuchen nicht binnen zwei Jahren nach Ablauf
  der Monatsfrist des § 31 Abs 2 (nach einem Bescheid über ein schon verbüchertes Geschäft) nachgeholt wird; auch das
  rechnet das Modell nicht. Ein `nein` von `antragsfrist` heißt nur, dass die Frist versäumt ist.
* §§ 12 bis 57 im Übrigen (Baugrundstücke, Ausländer, Grundbuch, Versteigerung, Erbschaft, Behörden): nicht modelliert.
* § 10 Z 1 bis 7: eine gemeinsame Wertung `versagung10`, nicht zerlegt.
* Übergangsrecht (§§ 58 bis 58f, gelesen): Die genannte Fassung gilt für Verträge ab dem 27. Juli 2023 (Inkrafttreten der
  Novelle LGBl. Nr. 79/2023). Für bei ihrem Inkrafttreten anhängige Verfahren gilt nach § 58f das frühere Recht; für
  Rechtsgeschäfte vor dem 1. Jänner 1994 und vor den Novellen LGBl. Nr. 44/2009 und 81/2010 ebenfalls. Das frühere Recht weicht
  deutlich ab: Vor der Novelle 2023 verlangte § 8 Abs 1 keine Landwirteigenschaft, und § 5 Abs 1 Z 4 erfasste auch die
  unbefristete Pacht. Das Modell hat dafür keine Eingabe und rechnet nur die genannte Fassung.
-/
-- Modultabelle: §§ 4 bis 8a und 10 StGVG (Genehmigungspflicht, Ausnahmen, Voraussetzungen, Versagung) | `interessent_versagt`, `nichtlandwirt_nur_ohne_interessenten`

namespace AustrianLawLean.StmkGVG.Genehmigung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Lesarten (zusammen)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Art des Rechtsgeschäfts (§ 5 Abs 1 Z 1 bis 5). -/
inductive Art where
  /-- Z 1: die Übertragung des Eigentums. -/
  | eigentum
  /-- Z 2: die Einräumung des Fruchtnießungsrechtes. -/
  | fruchtniessung
  /-- Z 3: Recht oder Zustimmung, auf fremdem Grund ein Bauwerk zu errichten. -/
  | bauwerk
  /-- Z 4: die Verpachtung. -/
  | verpachtung
  /-- Z 5: jede sonstige Überlassung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Dauer einer Pacht: befristet in vollen Jahren und restlichen Tagen, oder unbefristet. -/
inductive Pachtdauer where
  /-- Befristet: volle Jahre und zusätzliche Tage (weniger als ein Jahr). -/
  | befristet (jahre tage : Nat)
  /-- Auf unbestimmte Zeit. -/
  | unbefristet
  deriving DecidableEq, Repr

/-- „mehr als 20 Jahre“ (§ 5 Abs 1 Z 4). Bei unbefristeter Pacht sagt der Text nicht, wie zu rechnen ist. -/
def Pachtdauer.mehrAls20Jahre : Pachtdauer → Wertung
  | .befristet j t => ofBool (decide (j > 20) || (decide (j = 20) && decide (t > 0)))
  | .unbefristet => offen

/-- Verhältnis zwischen Veräußerer und Erwerber (§ 6 Abs 1 Z 5). -/
inductive Verhaeltnis where
  /-- lit a: Ehegatten, Lebensgefährten, eingetragene Partner. -/
  | ehePartner
  /-- lit b: Verwandte in gerader Linie und die dort genannten Personen. -/
  | geradeLinie
  /-- lit c: Verwandte zweiten und dritten Grades in der Seitenlinie. -/
  | seitenlinie
  /-- Kein solches Verhältnis. -/
  | keines
  deriving DecidableEq, Repr

/-- Das Rechtsgeschäft nach §§ 5 und 6. -/
structure Geschaeft where
  /-- Art (§ 5 Abs 1). -/
  art : Art
  /-- Ausmaß der Grundstücke dieses Rechtsgeschäfts in Quadratmetern (§ 5 Abs 1 Z 4, § 6 Abs 1 Z 7). -/
  flaecheM2 : Nat
  /-- § 5 Abs 2: Ausmaß anderer, im räumlichen Zusammenhang stehender Pachtverträge in Quadratmetern; nur für Abs 1 Z 4. -/
  weiterePachtFlaecheM2 : Nat
  /-- Pachtdauer (§ 5 Abs 1 Z 4). -/
  pachtdauer : Pachtdauer
  /-- Land- oder forstwirtschaftliches Grundstück (§ 4a Z 1). -/
  landForstlich : Bool
  /-- Abschnitt anwendbar, insbesondere keine ausgenommene Katastralgemeinde (§ 3). -/
  imGeltungsbereich : Bool
  /-- § 4: Inländerin oder gleichgestellte Ausländerin (Rechte aus AEUV oder EWR-Abkommen). -/
  inlaenderOderGleichgestellt : Bool
  /-- § 5 Abs 1 Z 5: die Nutzung beeinträchtigt die land- und forstwirtschaftliche Nutzung oder schließt sie aus. -/
  nutzungBeeintraechtigt : Wertung
  /-- § 6 Abs 1 Z 1: für Zwecke der öffentlichen Verwaltung oder des öffentlichen Verkehrs bestimmt. -/
  verwaltungOderVerkehr : Bool
  /-- § 6 Abs 1 Z 2: Bodenreform, vor der Agrarbezirksbehörde abgeschlossen oder durch sie genehmigt. -/
  bodenreform : Bool
  /-- § 6 Abs 1 Z 4: Übertragung nach dem Verfahren der §§ 13 oder 15 bis 22 Liegenschaftsteilungsgesetz. -/
  trennstueckOderAnlage : Bool
  /-- Verhältnis der Parteien (§ 6 Abs 1 Z 5). -/
  verhaeltnis : Verhaeltnis
  /-- Unmittelbar angrenzende Vorerwerbe derselben Käuferin in den letzten sieben Jahren, in Quadratmetern (§ 6 Abs 1 Z 7). -/
  vorerwerbeM2 : Nat

/-- Ausmaß nach § 5 Abs 1 Z 4 mit Abs 2: dieses Rechtsgeschäft samt den zusammenhängenden Pachtverträgen. -/
def pachtAusmass (g : Geschaeft) : Nat :=
  g.flaecheM2 + g.weiterePachtFlaecheM2

/-- Tatbestand des § 5 Abs 1. -/
def genehmigungspflichtTatbestand (g : Geschaeft) : Wertung :=
  und (ofBool g.landForstlich) <| match g.art with
    | .eigentum | .fruchtniessung | .bauwerk => ja
    | .verpachtung => und (ofBool (decide (pachtAusmass g > 20000))) g.pachtdauer.mehrAls20Jahre
    | .sonstige => g.nutzungBeeintraechtigt

/-- Familienausnahme (§ 6 Abs 1 Z 5 „übertragen werden“): beim Eigentum ja, bei der Verpachtung nein (Lesart), sonst offen. -/
def familienausnahme (g : Geschaeft) : Wertung :=
  if g.verhaeltnis = .keines then nein else match g.art with
    | .eigentum => ja
    | .verpachtung => nein
    | _ => offen

/-- § 6 Abs 1 Z 7: Gesamtausmaß dieses Rechtsgeschäfts samt angrenzender Vorerwerbe bis einschließlich 3 000 m²
    (nicht die anderen Pachtverträge des § 5 Abs 2; Lesart, siehe Dateikopf). -/
def kleinflaechenausnahme (g : Geschaeft) : Bool :=
  decide (g.flaecheM2 + g.vorerwerbeM2 ≤ 3000)

/-- Die aus Tatsachen entschiedenen Fälle des § 6 Abs 1 (Z 1, 2, 4, 7). -/
def freistellung (g : Geschaeft) : Bool :=
  g.verwaltungOderVerkehr || g.bodenreform || g.trennstueckOderAnlage || kleinflaechenausnahme g

/-- Genehmigungspflicht: Tatbestand des § 5 ohne die Ausnahmen des § 6 Abs 1. `none`, wenn der Abschnitt nicht gilt
    (§§ 3 und 4): dann sagt das Modell nichts. -/
def genehmigungspflicht (g : Geschaeft) : Option Wertung :=
  if g.imGeltungsbereich && g.inlaenderOderGleichgestellt then
    some (und (genehmigungspflichtTatbestand g) (und (nicht (familienausnahme g)) (ofBool (!freistellung g))))
  else none

/-- Wesentliche Bedeutung (§ 8 Abs 5): mindestens 2 ha und mehr als ein Drittel der zuletzt bewirtschafteten
    landwirtschaftlichen Flächen ohne Almflächen. -/
def wesentlich (grundstueckM2 betriebM2 : Nat) : Bool :=
  decide (grundstueckM2 ≥ 20000) && decide (3 * grundstueckM2 > betriebM2)

/-- Die Merkmale nach § 8 Abs 1 und Abs 4. -/
structure Pruefung where
  /-- § 10: ein Versagungsgrund der Z 1 bis 7 ist zu erwarten. -/
  versagung10 : Wertung := offen
  /-- § 8 Abs 1 Z 1: die Erwerberin ist Landwirtin. -/
  landwirt : Wertung := offen
  /-- § 8 Abs 1: die ordnungsgemäße Bewirtschaftung ist glaubhaft gemacht. -/
  ordnungsgemaess : Wertung := offen
  /-- § 8 Abs 1 Z 1: kein Widerspruch zum allgemeinen Interesse am leistungsfähigen Bauernstand. -/
  bauernstandNichtWidersprochen : Wertung := offen
  /-- § 8 Abs 1 Z 1 und Z 2: kein Widerspruch zum allgemeinen Interesse am wirtschaftlich gesunden Grundbesitz. -/
  grundbesitzNichtWidersprochen : Wertung := offen
  /-- § 8 Abs 1 Z 2: im Kundmachungsverfahren meldet sich keine Landwirtin und kein Landwirt. -/
  keinLandwirtMeldet : Wertung := offen
  /-- § 8 Abs 4: in den letzten 10 Jahren im Rahmen desselben Betriebs in Pacht bewirtschaftet. -/
  zehnJahrePacht : Wertung := offen
  /-- § 8 Abs 4: es sind landwirtschaftliche Grundstücke eines landwirtschaftlichen Betriebs (nicht etwa Wald). -/
  landwirtschaftlicheGrundstuecke : Bool
  /-- § 8a Abs 3: im Kundmachungsverfahren hat eine Landwirtin oder ein Landwirt schriftlich mitgeteilt, zum gleichen Geschäft
      zum ortsüblichen Preis bereit zu sein, und nachgewiesen, dazu in der Lage zu sein. -/
  interessentNachgewiesen : Wertung
  /-- § 9: ein Fall des vereinfachten Verfahrens (ohne Verfahren nach § 8a). -/
  vereinfachtesVerfahren9 : Wertung
  /-- § 8 Abs 4 und 5: Fläche der Grundstücke in Quadratmetern (Almflächen zählen beim Drittel nicht mit). -/
  pachtflaecheM2 : Nat
  /-- § 8 Abs 5: zuletzt bewirtschaftete landwirtschaftliche Flächen des Pächterbetriebs ohne Almflächen. -/
  betriebM2 : Nat
  /-- § 8 Abs 4: verbindliche schriftliche Zusicherung der Weiterbewirtschaftung unter Nennung der wesentlichen Vertragspunkte. -/
  zusicherung : Wertung := offen
  /-- § 8 Abs 4: zugesicherte Dauer in vollen Jahren. -/
  zusicherungJahre : Nat
  /-- § 8 Abs 4: die Pächterin erklärt, die Grundstücke auch künftig in Pacht zu bewirtschaften. -/
  paechterErklaert : Wertung := offen

/-- § 8 Abs 1 Z 1, mit beiden Lesarten der zwei Interessen (`offen`, wenn sie abweichen). -/
def abs1Z1 (p : Pruefung) : Wertung :=
  zusammen
    (und (und p.landwirt p.ordnungsgemaess) (oder p.bauernstandNichtWidersprochen p.grundbesitzNichtWidersprochen))
    (und (und p.landwirt p.ordnungsgemaess) (und p.bauernstandNichtWidersprochen p.grundbesitzNichtWidersprochen))

/-- § 8 Abs 1 Z 2. -/
def abs1Z2 (p : Pruefung) : Wertung :=
  und (und p.keinLandwirtMeldet p.grundbesitzNichtWidersprochen) p.ordnungsgemaess

/-- § 8 Abs 1 (Lesart: Z 1 oder Z 2). -/
def abs1 (p : Pruefung) : Wertung :=
  oder (abs1Z1 p) (abs1Z2 p)

/-- Die Merkmale des § 8 Abs 4 mit Abs 5. -/
def pachtfall (p : Pruefung) : Wertung :=
  und (und (und (und (und (ofBool p.landwirtschaftlicheGrundstuecke) p.zehnJahrePacht) (ofBool (wesentlich p.pachtflaecheM2 p.betriebM2))) p.zusicherung)
    (ofBool (decide (p.zusicherungJahre ≥ 10)))) p.paechterErklaert

/-- § 8a Abs 3: Versagungsgrund für die Nichtlandwirtin, wenn sich eine Landwirtin mit Nachweis gemeldet hat; nicht im
    Pachtfall des § 8 Abs 4 (§ 8a Abs 1a) und nicht im Verfahren nach § 9. -/
def versagung8a (p : Pruefung) : Wertung :=
  und p.interessentNachgewiesen (und (nicht p.landwirt) (und (nicht (pachtfall p)) (nicht p.vereinfachtesVerfahren9)))

/-- Ob nach §§ 8, 8a und 10 zu genehmigen ist. Ein feststehender Grund des § 10 („jedenfalls“) oder des § 8a Abs 3 führt
    zur Versagung. § 8 nennt nur Gründe für die Genehmigung: liegt keiner vor und steht kein Versagungsgrund fest, ist das
    Ergebnis `none` (nicht geregelt), nicht „zu versagen“. -/
def genehmigung (p : Pruefung) : Option Wertung :=
  match p.versagung10, versagung8a p, oder (abs1 p) (pachtfall p) with
  | .ja, _, _ => some nein
  | _, .ja, _ => some nein
  | _, .offen, _ => some offen
  | _, .nein, .nein => none
  | .nein, .nein, .ja => some ja
  | _, _, _ => some offen

/-- Antragsfrist des § 7 Abs 1. `aufgabe` ist der Tag, an dem der Antrag aufgegeben oder persönlich eingebracht wird,
    `postlaufTage` die Tage bis zum Einlangen (persönlich: 0). Ob § 33 AVG gilt, ist offen (siehe Lesarten im Dateikopf):
    `ja` nur, wenn der Antrag auch ohne § 33 AVG rechtzeitig einlangt, `nein` nur, wenn auch die Aufgabe nach dem
    verschobenen Ende liegt. -/
def antragsfrist (vertrag aufgabe : Datum) (postlaufTage : Nat) : Wertung :=
  match rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate vertrag 1) (aufgabe.plusTage postlaufTage),
    rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate vertrag 1) aufgabe with
  | .ja, _ => ja
  | _, .nein => nein
  | _, _ => offen

/-! ## Sätze -/

/-- Pacht: genau dann nach dem Tatbestand genehmigungspflichtig, wenn alle drei Voraussetzungen vorliegen (ausgewiesen). -/
theorem verpachtung_pflicht_gdw (g : Geschaeft) (h : g.art = .verpachtung) :
    genehmigungspflichtTatbestand g = ja ↔
      g.landForstlich = true ∧ 20000 < pachtAusmass g ∧ g.pachtdauer.mehrAls20Jahre = ja := by
  unfold genehmigungspflichtTatbestand
  rw [h]
  dsimp only
  cases g.landForstlich <;> cases g.pachtdauer.mehrAls20Jahre <;>
    by_cases hf : 20000 < pachtAusmass g <;> simp [und, ofBool, hf]

/-- **Pacht im Geltungsbereich** (ausgewiesen): Die Verwandtschaft (Lesart zu § 6 Abs 1 Z 5) ändert die Pflicht nicht; es
    zählen der Tatbestand des § 5 Abs 1 Z 4, die Fälle der Z 1, 2 und 4 und die Kleinflächenausnahme der Z 7. -/
theorem verpachtung_pflicht_im_geltungsbereich (g : Geschaeft) (h : g.art = .verpachtung)
    (hg : (g.imGeltungsbereich && g.inlaenderOderGleichgestellt) = true) :
    genehmigungspflicht g = some ja ↔
      (g.landForstlich = true ∧ 20000 < pachtAusmass g ∧ g.pachtdauer.mehrAls20Jahre = ja) ∧
        g.verwaltungOderVerkehr = false ∧ g.bodenreform = false ∧ g.trennstueckOderAnlage = false ∧
        3000 < g.flaecheM2 + g.vorerwerbeM2 := by
  have hf : familienausnahme g = nein := by
    unfold familienausnahme
    rw [h]
    split <;> rfl
  rw [← verpachtung_pflicht_gdw g h]
  unfold genehmigungspflicht
  simp only [hg, ite_true, hf, Option.some.injEq]
  by_cases hk : g.flaecheM2 + g.vorerwerbeM2 ≤ 3000
  · have hfr : freistellung g = true := by simp [freistellung, kleinflaechenausnahme, hk]
    have hlt : ¬ 3000 < g.flaecheM2 + g.vorerwerbeM2 := by omega
    simp only [hfr, hlt, and_false, iff_false]
    cases genehmigungspflichtTatbestand g <;> decide
  · have hlt : 3000 < g.flaecheM2 + g.vorerwerbeM2 := by omega
    simp only [freistellung, kleinflaechenausnahme, hk, hlt, and_true]
    cases genehmigungspflichtTatbestand g <;> cases g.verwaltungOderVerkehr <;> cases g.bodenreform <;>
      cases g.trennstueckOderAnlage <;> decide

/-- Die aus Tatsachen entschiedenen Ausnahmen schließen die Pflicht aus (ausgewiesen). -/
theorem freistellung_schliesst_pflicht_aus (g : Geschaeft) (h : freistellung g = true)
    (hg : (g.imGeltungsbereich && g.inlaenderOderGleichgestellt) = true) : genehmigungspflicht g = some nein := by
  unfold genehmigungspflicht
  simp only [hg, ite_true, h]
  cases genehmigungspflichtTatbestand g <;> cases familienausnahme g <;> rfl

/-- § 10 geht vor (ausgewiesen, entfaltet die Definition). -/
theorem versagung_geht_vor (p : Pruefung) (h : p.versagung10 = ja) : genehmigung p = some nein := by
  unfold genehmigung
  rw [h]

/-- Sind die Merkmale des § 8 Abs 4 festgestellt und liegt kein Grund des § 10 vor, ist zu genehmigen (ausgewiesen). -/
theorem pachtfall_traegt (p : Pruefung) (h : pachtfall p = ja) (hv : p.versagung10 = nein) :
    genehmigung p = some ja := by
  have h8 : versagung8a p = nein := by
    unfold versagung8a
    rw [h]
    cases p.interessentNachgewiesen <;> cases p.landwirt <;> cases p.vereinfachtesVerfahren9 <;> rfl
  unfold genehmigung
  rw [hv, h8, h]
  cases abs1 p <;> rfl

/-- **Interessent** (Rechtsprechungssatz): Hat eine Landwirtin den Nachweis erbracht, ist dem Nichtlandwirt außerhalb des
    Pachtfalls und des § 9 die Genehmigung zu versagen. VwGH Ra 2023/11/0051 (ECLI:AT:VWGH:2023:RA2023110051.L01) nennt die
    Versagung nach § 8a Abs 3 zwingend. -/
theorem interessent_versagt (p : Pruefung) (hi : p.interessentNachgewiesen = ja) (hl : p.landwirt = nein)
    (h4 : pachtfall p = nein) (h9 : p.vereinfachtesVerfahren9 = nein) : genehmigung p = some nein := by
  have h8 : versagung8a p = ja := by
    unfold versagung8a
    rw [hi, hl, h4, h9]
    rfl
  unfold genehmigung
  rw [h8]
  cases p.versagung10 <;> rfl

/-- Weder Abs 1 noch Abs 4 noch ein feststehender Grund der §§ 8a oder 10: keine Aussage (ausgewiesen). -/
theorem genehmigung_nicht_geregelt (p : Pruefung) (h1 : abs1 p = nein) (h4 : pachtfall p = nein)
    (hv : p.versagung10 ≠ ja) (h8 : versagung8a p = nein) : genehmigung p = none := by
  unfold genehmigung
  rw [h8, h1, h4]
  revert hv
  cases p.versagung10 <;> simp [oder]

/-- Wer nicht Landwirt ist, erfüllt Z 1 nicht (ausgewiesen). -/
theorem z1_ohne_landwirt_nein (p : Pruefung) (h : p.landwirt = nein) : abs1Z1 p = nein := by
  unfold abs1Z1
  rw [h]
  rfl

/-- **Nichtlandwirt:** Nach § 8 ist nur zu genehmigen, wenn sich kein Landwirt meldet (Abs 1 Z 2) oder der Pachtfall des
    Abs 4 vorliegt. -/
theorem nichtlandwirt_nur_ohne_interessenten (p : Pruefung) (h : p.landwirt = nein) (hg : genehmigung p = some ja) :
    p.keinLandwirtMeldet = ja ∨ pachtfall p = ja := by
  revert hg
  unfold genehmigung abs1 abs1Z2
  rw [z1_ohne_landwirt_nein p h]
  cases p.versagung10 <;> cases versagung8a p <;> cases p.keinLandwirtMeldet <;> cases p.grundbesitzNichtWidersprochen <;>
    cases p.ordnungsgemaess <;> cases pachtfall p <;> simp [und, oder]

/-! ## Nicht-Leerheit: Beispiele auf beiden Seiten -/

/-- Eigentum an 6 000 m² zwischen Fremden. -/
def beispielKauf : Geschaeft :=
  { art := .eigentum, flaecheM2 := 6000, weiterePachtFlaecheM2 := 0, pachtdauer := .befristet 0 0, landForstlich := true, imGeltungsbereich := true,
    inlaenderOderGleichgestellt := true,
    nutzungBeeintraechtigt := nein, verwaltungOderVerkehr := false, bodenreform := false, trennstueckOderAnlage := false,
    verhaeltnis := .keines, vorerwerbeM2 := 0 }

/-- Übertragung an ein Kind. -/
def beispielKind : Geschaeft := { beispielKauf with verhaeltnis := .geradeLinie }

/-- Pacht unter Verwandten über 3 ha und 20 Jahre und einen Tag. -/
def beispielVerpachtungVerwandt : Geschaeft :=
  { beispielKauf with art := .verpachtung, flaecheM2 := 30000, pachtdauer := .befristet 20 1, verhaeltnis := .geradeLinie }

/-- Pacht über genau 2 ha für genau 20 Jahre. -/
def beispielPachtGrenze : Geschaeft :=
  { beispielKauf with art := .verpachtung, flaecheM2 := 20000, pachtdauer := .befristet 20 0 }

theorem beispiel_pacht_grenzen :
    genehmigungspflicht beispielPachtGrenze = some nein ∧
    genehmigungspflicht { beispielPachtGrenze with flaecheM2 := 20001 } = some nein ∧
    genehmigungspflicht { beispielPachtGrenze with pachtdauer := .befristet 20 1 } = some nein ∧
    genehmigungspflicht { beispielPachtGrenze with pachtdauer := .befristet 20 1, flaecheM2 := 20001 } = some ja ∧
    genehmigungspflicht { beispielPachtGrenze with pachtdauer := .unbefristet, flaecheM2 := 20001 } = some offen := by
  decide

/-- Ein Pachtvertrag über 2 500 m² für 25 Jahre: mit anderen Verträgen zusammen über 2 ha (§ 5 Abs 2), aber nach Z 7
    freigestellt. -/
def beispielTeilpacht : Geschaeft :=
  { beispielKauf with art := .verpachtung, flaecheM2 := 2500, weiterePachtFlaecheM2 := 18000, pachtdauer := .befristet 25 0 }

theorem beispiel_teilpacht :
    genehmigungspflichtTatbestand beispielTeilpacht = ja ∧ genehmigungspflicht beispielTeilpacht = some nein ∧
    genehmigungspflicht { beispielTeilpacht with flaecheM2 := 3000 } = some nein ∧
    genehmigungspflicht { beispielTeilpacht with flaecheM2 := 3001, weiterePachtFlaecheM2 := 17000 } = some ja ∧
    genehmigungspflicht { beispielTeilpacht with flaecheM2 := 3001, weiterePachtFlaecheM2 := 16999 } = some nein := by decide

theorem beispiel_verpachtung_familie : genehmigungspflicht beispielVerpachtungVerwandt = some ja := by decide

theorem beispiel_kind_frei : genehmigungspflicht beispielKind = some nein := by decide

/-- Fruchtnießung für ein Kind: ob das ein ‚Übertragen‘ ist, bleibt offen. -/
theorem beispiel_kind_fruchtniessung : genehmigungspflicht { beispielKind with art := .fruchtniessung } = some offen := by decide

/-- 3 000 m² Gesamtausmaß sind frei, 3 001 m² nicht. -/
theorem beispiel_gesamtausmass_grenze :
    genehmigungspflicht { beispielKauf with flaecheM2 := 2000, vorerwerbeM2 := 1000 } = some nein ∧
    genehmigungspflicht { beispielKauf with flaecheM2 := 2000, vorerwerbeM2 := 1001 } = some ja := by decide

/-- Genau 2 ha genügen für die wesentliche Bedeutung, genau ein Drittel nicht. -/
theorem beispiel_wesentlich :
    wesentlich 20000 59999 = true ∧ wesentlich 19999 30000 = false ∧ wesentlich 20000 60000 = false := by decide

/-- Eine Landwirtin, die die Merkmale der Z 1 erfüllt; kein Pachtfall. -/
def muster : Pruefung :=
  { versagung10 := nein, landwirt := ja, ordnungsgemaess := ja, bauernstandNichtWidersprochen := ja, grundbesitzNichtWidersprochen := ja,
    keinLandwirtMeldet := nein, zehnJahrePacht := nein, landwirtschaftlicheGrundstuecke := true, pachtflaecheM2 := 30000, betriebM2 := 60000, zusicherung := ja,
    zusicherungJahre := 10, paechterErklaert := ja, interessentNachgewiesen := nein, vereinfachtesVerfahren9 := nein }

/-- Ohne Landwirtin, mit allen Merkmalen des § 8 Abs 4. -/
def pachtVorlage : Pruefung := { muster with landwirt := nein, zehnJahrePacht := ja }

theorem beispiel_abs1_erteilt : genehmigung muster = some ja := by decide

theorem beispiel_landwirt_offen : genehmigung { muster with landwirt := offen } = some offen := by decide

/-- Widerspruch nur zum Bauernstand-Interesse: die beiden Lesarten gehen auseinander. -/
theorem beispiel_zwei_interessen : abs1Z1 { muster with bauernstandNichtWidersprochen := nein } = offen := by decide

theorem beispiel_pachtausnahme : genehmigung pachtVorlage = some ja := pachtfall_traegt _ (by decide) rfl

/-- § 10: Ist ein Versagungsgrund zu erwarten, hilft auch die erfüllte Z 1 nicht; bleibt er offen, ist es offen. -/
theorem beispiel_versagung10 :
    genehmigung { muster with versagung10 := ja } = some nein ∧
    genehmigung { pachtVorlage with versagung10 := ja } = some nein ∧
    genehmigung { muster with versagung10 := offen } = some offen := by decide

/-- Verpachteter Wald ist kein Fall des § 8 Abs 4. -/
theorem beispiel_wald : genehmigung { pachtVorlage with landwirtschaftlicheGrundstuecke := false } = none := by decide

/-- Z 2 allein: keine Landwirtin, niemand meldet sich. -/
theorem beispiel_z2 : genehmigung { muster with landwirt := nein, keinLandwirtMeldet := ja } = some ja := by decide

/-- Sonstige Überlassung hängt an der Beeinträchtigung; die Ausnahmen Z 1, 2, 4 schließen die Pflicht aus. -/
theorem beispiel_sonstige_und_freistellungen :
    genehmigungspflicht { beispielKauf with art := .sonstige } = some nein ∧
    genehmigungspflicht { beispielKauf with art := .sonstige, nutzungBeeintraechtigt := ja } = some ja ∧
    genehmigungspflicht { beispielKauf with verwaltungOderVerkehr := true } = some nein ∧
    genehmigungspflicht { beispielKauf with bodenreform := true } = some nein ∧
    genehmigungspflicht { beispielKauf with trennstueckOderAnlage := true } = some nein := by decide

/-- Für andere Ausländer gilt der Abschnitt nicht: keine Aussage. -/
theorem beispiel_auslaender : genehmigungspflicht { beispielKauf with inlaenderOderGleichgestellt := false } = none := by
  decide

/-- Neun Jahre Zusicherung genügen nicht; dann sagt § 8 nichts. -/
theorem beispiel_nicht_geregelt : genehmigung { pachtVorlage with zusicherungJahre := 9 } = none :=
  genehmigung_nicht_geregelt _ (by decide) (by decide) (by decide) (by decide)

/-- § 8 Abs 4: 2 ha aus einem Betrieb von 6 ha sind genau ein Drittel und kein wesentlicher Teil. -/
theorem beispiel_pachtfall_drittel :
    pachtfall { pachtVorlage with pachtflaecheM2 := 20000, betriebM2 := 60000 } = nein ∧
    pachtfall { pachtVorlage with pachtflaecheM2 := 20000, betriebM2 := 59999 } = ja := by decide

/-- § 8a Abs 3: Der Interessent sperrt den Nichtlandwirt, nicht aber die Landwirtin, den Pachtfall oder das Verfahren nach § 9. -/
theorem beispiel_interessent :
    genehmigung { muster with landwirt := nein, keinLandwirtMeldet := nein, interessentNachgewiesen := ja } = some nein ∧
    genehmigung { muster with interessentNachgewiesen := ja } = some ja ∧
    genehmigung { pachtVorlage with interessentNachgewiesen := ja } = some ja ∧
    genehmigung { muster with landwirt := nein, interessentNachgewiesen := ja, vereinfachtesVerfahren9 := ja } = none ∧
    genehmigung { muster with landwirt := nein, interessentNachgewiesen := offen } = some offen := by decide

/-- Vertrag am 10. März 2027: der 10. April ist ein Samstag; persönlich am 9. April ist rechtzeitig. -/
theorem beispiel_antrag_freitag :
    antragsfrist { jahr := 2027, monat := 3, tag := 10 } { jahr := 2027, monat := 4, tag := 9 } 0 = ja := by decide +kernel

/-- Aufgabe am 9. April, Einlangen am 13. April: offen (Postlauf nach § 33 Abs 3 AVG fraglich). -/
theorem beispiel_antrag_postlauf :
    antragsfrist { jahr := 2027, monat := 3, tag := 10 } { jahr := 2027, monat := 4, tag := 9 } 4 = offen := by decide +kernel

/-- Am Sonntag, 11. April: offen. -/
theorem beispiel_antrag_sonntag :
    antragsfrist { jahr := 2027, monat := 3, tag := 10 } { jahr := 2027, monat := 4, tag := 11 } 0 = offen := by decide +kernel

/-- Am 13. April: zu spät, auch bei Aufgabe per Post. -/
theorem beispiel_antrag_zu_spaet :
    antragsfrist { jahr := 2027, monat := 3, tag := 10 } { jahr := 2027, monat := 4, tag := 13 } 0 = nein := by decide +kernel

/-! ## Weitere Grenzfälle und Anwendungen -/

example : genehmigungspflichtTatbestand beispielPachtGrenze ≠ ja := by
  rw [Ne, verpachtung_pflicht_gdw _ rfl]; decide
example : genehmigungspflicht { beispielKauf with verwaltungOderVerkehr := true } = some nein :=
  freistellung_schliesst_pflicht_aus _ (by decide) (by decide)
example : genehmigungspflicht beispielVerpachtungVerwandt = some ja :=
  (verpachtung_pflicht_im_geltungsbereich _ rfl rfl).2 (by decide)
example : pachtVorlage.keinLandwirtMeldet = ja ∨ pachtfall pachtVorlage = ja :=
  nichtlandwirt_nur_ohne_interessenten _ rfl beispiel_pachtausnahme
example : genehmigung { muster with versagung10 := ja } = some nein := versagung_geht_vor _ rfl
example : abs1Z1 { muster with landwirt := nein } = nein := z1_ohne_landwirt_nein _ rfl
example : genehmigungspflicht { beispielKauf with art := .bauwerk } = some ja ∧
    genehmigungspflicht { beispielKind with verhaeltnis := .ehePartner } = some nein ∧
    genehmigungspflicht { beispielKind with verhaeltnis := .seitenlinie } = some nein ∧
    genehmigungspflicht { beispielKauf with imGeltungsbereich := false } = none := by decide

end AustrianLawLean.StmkGVG.Genehmigung
