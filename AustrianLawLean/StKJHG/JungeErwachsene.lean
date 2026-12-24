import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WKJHG.JungeErwachsene
import AustrianLawLean.TKJHG.JungeErwachsene

/-!
# Steiermärkisches Kinder- und Jugendhilfegesetz (StKJHG): Hilfen für junge Erwachsene (§ 3 Z 2, § 31) und Kostenersatz (§ 44)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 24. Dezember 2026. Gesetzesnummer 20001012 (Kinder- und Jugendhilfegesetz, Steiermark).
Dokumentnummern: § 3 `LST40014789`, § 31 `LST40014817`, § 42 `LST40031540`, § 44 `LST40014830`; zur Zuständigkeit § 4
`LST40014790` und § 5 `LST40022780`. Kostenersatzverfahren: § 43 B-KJHG 2013 (`NOR40149678`, Gesetzesnummer 20008375). Der RIS-Kopf nennt die Änderungen
LGBl. Nr. 12/2018, 63/2018, 88/2023, 110/2023, 68/2025, 19/2026 und 43/2026 (Stammfassung LGBl. Nr. 138/2013). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
Modelliert ist die Fassung, wie das RIS sie am 24. 12. 2026 ausgibt; seit wann sie gilt, steht unter `## Geltungsbeginn`.

## Wortlaut

§ 3 Z 2: „junge Erwachsene: Personen, die das 18., aber noch nicht das 21. Lebensjahr vollendet haben“.

§ 31 Abs 1 und 2: „(1) Jungen Erwachsenen können mobile oder ambulante Hilfen und Hilfen durch Betreuung in sozialpädagogischen
Einrichtungen oder bei Pflegepersonen gewährt werden, wenn zum Zeitpunkt der Vollendung des 18. Lebensjahres bereits
Erziehungshilfen gewährt wurden und dies zur Erreichung der im Hilfeplan definierten Ziele dringend notwendig ist. (2) Die Hilfe
kann nur mit Zustimmung der jungen Erwachsenen und nur solange gewährt werden, als dies aufgrund der individuellen
Lebenssituation notwendig ist. Die Hilfen enden jedenfalls mit der Vollendung des 21. Lebensjahres.“

§ 44 Abs 1 (Auszug): „Die vorläufig gemäß § 42 Abs. 2 übernommenen Kosten sind, soweit dadurch der Unterhalt tatsächlich geleistet
wurde, von den zivilrechtlich zum Unterhalt Verpflichteten zu ersetzen, soweit sie nach ihren Lebensverhältnissen dazu imstande
sind oder zum Zeitpunkt der Gewährung der Erziehungshilfe dazu imstande waren.“

## Rechtsprechung

* VwGH Ra 2024/11/0149 (22. 10. 2025), ECLI:AT:VWGH:2025:RA2024110149.L00, Entscheidungstext Rz 24, zu § 31: »Voraussetzung dafür ist, dass zum Zeitpunkt der Vollendung des 18. Lebensjahres bereits Erziehungshilfen gewährt wurden und solche Hilfen zur Erreichung der im Hilfeplan (vgl. § 26 StKJHG) definierten Ziele dringend notwendig sind.« Rz 24 gibt das Gesetz wieder und entscheidet nicht tragend: Gegenstand war ein Sonderbedarf nach § 34. Rz 30: die Gewährung ist eine Ermessensentscheidung.
* Die Erläuterungen zur Stammfassung (XVI. GPStLT RV EZ 2050/1), wiedergegeben in VwGH Ra 2024/11/0149 Rz 17 und Rz 30, nennen als Voraussetzung ‚die Gewährung von Erziehungshilfen zum Zeitpunkt der Vollendung des 18. Lebensjahres und die dringende Notwendigkeit zur Erreichung der im Hilfeplan definierten Ziele‘ und verneinen einen Rechtsanspruch auf die Hilfen.
* RS0135490, OGH 8 Ob 147/24m (12. 8. 2025), ECLI:AT:OGH0002:2025:RS0135490, nennt StKJHG § 44: »Leistungen, die für erbrachte Arbeitstätigkeiten im Rahmen einer Tageswerkstätte erbracht werden, sind selbst dann in die Unterhaltsbemessungsgrundlage einzubeziehen, wenn auf diese Leistungen kein Rechtsanspruch des Unterhaltspflichtigen besteht.« Der Satz betrifft die Unterhaltsbemessung und nicht die Leistungsfähigkeit nach § 44 selbst; er ist deshalb hier nicht modelliert.
* RS0134319, OGH 1 Ob 263/22s (28. 2. 2023), ECLI:AT:OGH0002:2023:RS0134319, nennt StKJHG § 44 neben § 43 B-KJHG: »Das Verfahren über den Ersatz von Kosten der vollen Erziehung und der Betreuung von jungen Erwachsenen nach § 43 B-KJHG fällt als Unterhaltsverfahren in die Zuständigkeit der Rechtspfleger.« Der Satz betrifft das Verfahren (Zuständigkeit) und nicht den Inhalt von § 44; nicht modelliert.
* OGH 5 Ob 187/23w (27. 6. 2024), ECLI:AT:OGH0002:2024:0050OB00187.23W.0627.000 (Entscheidungstext, Rz 15), gibt § 44 Abs 1 so
  wieder: Zu ersetzen sind die nach § 42 Abs 2 zunächst vom Sozialhilfeträger übernommenen Kosten der vollen Erziehung (§ 28) und
  der Betreuung von jungen Erwachsenen (§ 31). Das stützt die Annahme `volleErziehungOderBetreuung`.
* Abfrage `StKJHG §31` (Justiz; Lvwg): 0 Treffer. Zu § 31 stützt sich das Modell auf den Wortlaut und die oben genannte
  Entscheidung des VwGH.

## Lesarten

* **Rückwirkung des Kostenersatzes (§ 44 Abs 2).** „Die Geltendmachung von Kostenersatz kann für drei Jahre rückwirkend
  erfolgen.“ `kostenersatzStmkRueckwirkend` verbindet die Ersatzpflicht für die Kosten eines Leistungstages mit dem
  Zeitfenster `WKJHG.rueckwirkendMoeglich` (dort die drei Lesarten der Zählung; dass höchstens drei Jahre gemeint sind, ist
  eine **Lesart**). Die Fassung wird nach dem Leistungstag gewählt (**Lesart**).

* **Voraussetzungen des § 31 Abs 1.** Beide Bedingungen sind notwendig; fehlt eine, ist die Antwort ‚nein‘. So liest es der
  VwGH (siehe Rechtsprechung). ‚ja‘ heißt nur, dass die Hilfe gewährt werden kann: Die Gewährung ist Ermessen.
* **Feststehende Ausschlüsse.** Ohne Zustimmung (Abs 2 „nur mit Zustimmung“) und ab Vollendung des 21. Lebensjahres steht ‚nein‘ fest.
* **Zeitpunkt der Erziehungshilfe.** Ob eine vor dem 18. Geburtstag beendete Erziehungshilfe genügt, sagt der Text nicht genau. Die
  Eingabe `erziehungshilfeBei18` ist daher ein Tatbestand, den der Anwender setzt; das Modell entscheidet es nicht.
* **Kostenersatz: Zeitpunkt der Leistungsfähigkeit.** § 44 Abs 1 stellt auf die Leistungsfähigkeit ‚jetzt‘ oder „zum Zeitpunkt der
  Gewährung“ ab (oder-Verknüpfung). Das Modell führt beide als getrennte Wertungen.

## Geltungsbeginn

Das RIS nennt für § 3, § 31 und § 44 den Geltungsbeginn 31. 12. 2013; § 51a nennt keine Änderung dieser drei Paragraphen.
`hilfeMoeglichAm` gibt für einen Stichtag davor `offen`; `kostenersatzStmkAm` gibt vor dem 1. Jänner 2024 `offen`, weil § 44
Abs 1 auf § 42 Abs 2 verweist, dessen heutige Fassung erst seit diesem Tag gilt. § 51 Abs 1: Das Gesetz trat mit 31. Dezember 2013 in Kraft. § 50 Abs 1: Hilfen zur Erziehung nach dem StJWG 1991 sind als
Erziehungshilfen weiterzuführen; sie zählen daher zu `erziehungshilfeBei18`. § 42 Abs 2 gilt in der heutigen Fassung seit
1. Jänner 2024 (§ 51a Abs 5, LGBl. Nr. 110/2023); seine frühere Fassung wurde nicht gelesen.

## Nicht modelliert

* § 3 Z 1, 3 bis 7 (Begriffe „Kinder und Jugendliche“, „Eltern“ usw.): nur Z 2 als Altersspanne.
* § 31: die Art der Hilfe (mobil, ambulant, Betreuung) und die Hilfeplanung: nicht modelliert.
* § 44 Abs 3 (Forderungsübergang): nicht modelliert.
* Zuständigkeit (§ 5 Abs 5: die Bezirksverwaltungsbehörden für alle übrigen Aufgaben): nicht modelliert.
* Verfahren über den Kostenersatz: Kommt keine Vereinbarung zustande, entscheidet auf Antrag des Kinder- und
  Jugendhilfeträgers das Pflegschaftsgericht (§ 43 B-KJHG 2013; OGH 1 Ob 263/22s, 28. 2. 2023, Rz 13): nicht modelliert.
* Die Vereinbarung von Bund und Ländern nach Art 15a B-VG zur Kinder- und Jugendhilfe: nicht gelesen und nicht modelliert.
* § 42 Abs 2: § 44 Abs 1 spricht von „vorläufig gemäß § 42 Abs. 2 übernommenen Kosten“. § 42 Abs 2 in der heutigen Fassung
  nennt keine vorläufige Übernahme, sondern ordnet an, dass „zu den Kosten der vollen Erziehung (§ 28) und der Betreuung von
  jungen Erwachsenen (§ 31)“ die Unterhaltspflichtigen „einen Kostenrückersatz nach den Bestimmungen des § 44 zu leisten“ haben.
  Die Eingabe `vorlaeufigUebernommen` folgt dem Wortlaut des § 44 Abs 1.
* Volle Erziehung oder Betreuung junger Erwachsener: `volleErziehungOderBetreuung` folgt dem Titel des § 44 und § 42 Abs 2; der Wortlaut von § 44 Abs 1 nennt sie nicht selbst.
* Die Höhe des Kostenersatzes: nicht modelliert; `ja` heißt Ersatzpflicht dem Grunde nach.
* Die Annahme, die Person ist in der Steiermark wohnhaft (§ 4 Abs 1), wird nicht geprüft.
* Übrige Übergangs- und Schlussbestimmungen (§ 50 Abs 2 ff., § 52): ohne Wirkung auf die modellierten Fragen.
-/

-- Modultabelle: §§ 3 Z 2, 31, 44 StKJHG | `stkjhg_grenze_21`, `stmk_tirol_grosseltern_unterschied`

namespace AustrianLawLean.StKJHG.JungeErwachsene

open AustrianLawLean.Grundlagen

/-- Junger Erwachsener nach § 3 Z 2 StKJHG: vollendetes 18. und noch nicht vollendetes 21. Lebensjahr. -/
def jungerErwachsener (alter : Nat) : Bool := 18 ≤ alter && alter < 21

/-- Tatsachen (Pflichtfelder) und Wertungen für eine Hilfe nach § 31 StKJHG. -/
structure HilfeLage where
  /-- Vollendete Lebensjahre (ganze Jahre; Vollendungen 18 und 21 sind exakt). -/
  alter : Nat
  /-- § 31 Abs 1: Erziehungshilfen waren bei Vollendung des 18. Lebensjahres bereits gewährt (Tatsache). -/
  erziehungshilfeBei18 : Bool
  /-- § 31 Abs 2: Zustimmung der jungen Erwachsenen (Tatsache). -/
  zustimmung : Bool
  /-- § 31 Abs 1: „dringend notwendig“ zur Erreichung der Hilfeplan-Ziele (Wertung). -/
  dringendNotwendig : Wertung.Wertung
  /-- § 31 Abs 2: „solange … notwendig“ (Wertung; notwendige Bedingung). -/
  weiterNotwendig : Wertung.Wertung

/-- § 31 Abs 1 und 2 StKJHG. `none`: die Vorschrift betrifft die Person nicht (unter 18). Feststehend ‚nein‘: Alter ab 21,
fehlende Zustimmung, keine Erziehungshilfe bei Vollendung des 18. Lebensjahres. Sonst: ‚dringend notwendig‘ (Abs 1) und die
fortdauernde Notwendigkeit (Abs 2) nach Kleene. `ja` heißt: die Hilfe kann gewährt werden (Ermessen). -/
def hilfeMoeglich (l : HilfeLage) : Option Wertung.Wertung :=
  if l.alter < 18 then none
  else if !jungerErwachsener l.alter then some .nein
  else if !l.zustimmung then some .nein
  else if !l.erziehungshilfeBei18 then some .nein
  else some (Wertung.Wertung.und l.dringendNotwendig l.weiterNotwendig)

/-- Tatsachen und Wertungen für den Kostenersatz nach § 44 Abs 1 StKJHG. -/
structure KostenLage where
  /-- Zivilrechtlich zum Unterhalt verpflichtet (Tatsache). -/
  unterhaltspflichtig : Bool
  /-- Kosten sind vorläufig nach § 42 Abs 2 übernommen (Tatsache; sonst gibt es nichts zu ersetzen). -/
  vorlaeufigUebernommen : Bool
  /-- Volle Erziehung oder Betreuung junger Erwachsener (Tatsache; Annahme des Modells, siehe Dateikopf). -/
  volleErziehungOderBetreuung : Bool
  /-- „soweit dadurch der Unterhalt tatsächlich geleistet wurde“ (Tatsache). -/
  unterhaltGeleistet : Bool
  /-- „soweit … nach ihren Lebensverhältnissen dazu imstande sind“ (Wertung). -/
  jetztImstande : Wertung.Wertung
  /-- „… zum Zeitpunkt der Gewährung der Erziehungshilfe dazu imstande waren“ (Wertung). -/
  damalsImstande : Wertung.Wertung

/-- § 44 Abs 1 StKJHG: Ersatzpflicht der Unterhaltspflichtigen. Feststehende Ausschlüsse zuerst (keine Unterhaltspflicht, keine
vorläufige Übernahme, kein tatsächlich geleisteter Unterhalt); sonst ‚jetzt oder damals imstande‘ (oder-Verknüpfung); `ja` heißt Ersatzpflicht dem Grunde nach. Anders als § 15
Abs 3 TKJHG nennt diese Vorschrift keine Großeltern-Ausnahme und keine Härteklausel (siehe Vergleich unten). -/
def kostenersatzStmk (k : KostenLage) : Wertung.Wertung :=
  if !k.unterhaltspflichtig || !k.vorlaeufigUebernommen || !k.volleErziehungOderBetreuung || !k.unterhaltGeleistet then .nein
  else Wertung.Wertung.oder k.jetztImstande k.damalsImstande

/-- Stichtag-Fassung: vor dem 1. Jänner 2024 `offen` (§ 42 Abs 2 in der heutigen Fassung, § 51a Abs 5). -/
def kostenersatzStmkAm (stichtag : Datum) (k : KostenLage) : Wertung.Wertung :=
  if Datum.lt stichtag { jahr := 2024, monat := 1, tag := 1 } then .offen else kostenersatzStmk k

/-- § 44 Abs 1 und 2 StKJHG: Darf der Ersatz der Kosten eines Leistungstages `leistung` am Tag `geltendmachung` noch geltend
gemacht werden? Ersatzpflicht dem Grunde nach (`kostenersatzStmkAm` zum Leistungstag) und Zeitfenster von drei Jahren
(`WKJHG.rueckwirkendMoeglich` mit Kalender `kal` und Verschiebungsregel `r`), nach Kleene. Vor dem 31. 12. 2013 geltend
gemacht: `offen`. -/
def kostenersatzStmkRueckwirkend (kal : Fristende.Fristkalender) (r : Fristende.Regel) (leistung geltendmachung : Datum)
    (k : KostenLage) : Wertung.Wertung :=
  if Datum.lt geltendmachung { jahr := 2013, monat := 12, tag := 31 } then .offen
  else Wertung.Wertung.und (kostenersatzStmkAm leistung k)
    (AustrianLawLean.WKJHG.JungeErwachsene.rueckwirkendMoeglich kal r leistung geltendmachung)

/-! ## Beispiele und Sätze -/

/-- Beispiel: eine 19-Jährige mit Zustimmung, vorheriger Erziehungshilfe und notwendigen Hilfen: ‚ja‘. -/
example : hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true, dringendNotwendig := .ja, weiterNotwendig := .ja } = some .ja := by decide

/-- Beispiel: Ist die Hilfe nicht dringend notwendig oder fehlt die Erziehungshilfe bei 18, ist es „nein“; mit 20 Jahren und
allen Voraussetzungen „ja“, mit 18 ebenso; eine offene Notwendigkeit bleibt „offen“. -/
example :
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true, dringendNotwendig := .nein, weiterNotwendig := .ja } = some .nein ∧
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true, dringendNotwendig := .ja, weiterNotwendig := .nein } = some .nein ∧
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := false, zustimmung := true, dringendNotwendig := .ja, weiterNotwendig := .ja } = some .nein ∧
    hilfeMoeglich { alter := 18, erziehungshilfeBei18 := true, zustimmung := true, dringendNotwendig := .ja, weiterNotwendig := .ja } = some .ja ∧
    hilfeMoeglich { alter := 20, erziehungshilfeBei18 := true, zustimmung := true, dringendNotwendig := .ja, weiterNotwendig := .ja } = some .ja ∧
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true, dringendNotwendig := .offen, weiterNotwendig := .ja } = some .offen := by decide

/-- **Ausgewiesen (Grenze 21):** Ab Vollendung des 21. Lebensjahres endet die Hilfe („enden jedenfalls mit der Vollendung des 21.“). -/
theorem stkjhg_grenze_21 (l : HilfeLage) (h : 21 ≤ l.alter) : hilfeMoeglich l = some .nein := by
  have h1 : ¬ l.alter < 18 := by omega
  have h2 : jungerErwachsener l.alter = false := by simp [jungerErwachsener]; omega
  unfold hilfeMoeglich
  simp [h1, h2]

/-- **Ausgewiesen (unter 18):** Eine Person unter 18 fällt nicht unter § 31 (`none`). -/
theorem stkjhg_unter_18 (l : HilfeLage) (h : l.alter < 18) : hilfeMoeglich l = none := by
  unfold hilfeMoeglich
  simp [h]

/-- **Ausgewiesen (Zustimmung):** Ohne Zustimmung ist die Hilfe feststehend ausgeschlossen (Abs 2 „nur mit Zustimmung“). -/
theorem stkjhg_ohne_zustimmung (l : HilfeLage) (h : 18 ≤ l.alter) (hu : l.alter < 21)
    (hz : l.zustimmung = false) : hilfeMoeglich l = some .nein := by
  have h1 : ¬ l.alter < 18 := by omega
  have h2 : jungerErwachsener l.alter = true := by simp [jungerErwachsener]; omega
  unfold hilfeMoeglich
  simp [h1, h2, hz]

/-- **Ausgewiesen (Entfaltung der Definition, kein Rechtssatz):** Ohne feststehenden Ausschluss ist das Ergebnis die Oder-Verknüpfung beider Wertungen. -/
theorem stkjhg_kostenersatz_oder (k : KostenLage) (hu : k.unterhaltspflichtig = true)
    (hv : k.vorlaeufigUebernommen = true) (hw : k.volleErziehungOderBetreuung = true) (hg : k.unterhaltGeleistet = true) :
    kostenersatzStmk k = Wertung.Wertung.oder k.jetztImstande k.damalsImstande := by
  unfold kostenersatzStmk
  simp [hu, hv, hw, hg]

/-- Beispiel: Ein Großelternteil zahlt in der Steiermark, wenn er imstande ist. Der Unterschied zu Tirol (§ 15 Abs 3 Satz 2
TKJHG: Großeltern sind ausgenommen): hier fehlt die Ausnahme, also ‚ja‘. -/
example : kostenersatzStmk { unterhaltspflichtig := true, vorlaeufigUebernommen := true, volleErziehungOderBetreuung := true, unterhaltGeleistet := true, jetztImstande := .ja, damalsImstande := .nein } = .ja := by decide

/-- **Vergleich (Großeltern):** Bei entsprechenden Angaben zahlt ein unterhaltspflichtiger Großelternteil in Tirol nicht
(`nein`), in der Steiermark schon (`ja`): § 44 StKJHG fragt nicht nach Großeltern. -/
theorem stmk_tirol_grosseltern_unterschied :
    kostenersatzStmk { unterhaltspflichtig := true, vorlaeufigUebernommen := true, volleErziehungOderBetreuung := true, unterhaltGeleistet := true, jetztImstande := .ja, damalsImstande := .nein } = .ja ∧
    AustrianLawLean.TKJHG.JungeErwachsene.kostenersatzTirol
      { unterhaltspflichtig := true, sozialerDienstOderUnterstuetzung := false, grosseltern := true, leistungsfaehig := .ja, haerte := .nein, volleErziehung := true } = .nein := by
  constructor <;> decide

/-- Stichtag-Fassung (Geltungsbeginn 31. 12. 2013, RIS). Vor diesem Tag gibt das Modell keine Aussage: `offen`. -/
def hilfeMoeglichAm (stichtag : Datum) (l : HilfeLage) : Option Wertung.Wertung :=
  if Datum.lt stichtag { jahr := 2013, monat := 12, tag := 31 } then some .offen else hilfeMoeglich l

/-- Grenztage: am 30. 12. 2013 keine Aussage zu § 31, am 31. 12. 2013 die Regel. -/
example :
    hilfeMoeglichAm { jahr := 2013, monat := 12, tag := 30 }
      { alter := 19, erziehungshilfeBei18 := true, zustimmung := true, dringendNotwendig := .ja, weiterNotwendig := .ja } = some .offen ∧
    hilfeMoeglichAm { jahr := 2013, monat := 12, tag := 31 }
      { alter := 19, erziehungshilfeBei18 := true, zustimmung := true, dringendNotwendig := .ja, weiterNotwendig := .ja } = some .ja := by decide

/-- Grenztage des Kostenersatzes und die vier feststehenden Ausschlüsse. -/
example :
    kostenersatzStmkAm { jahr := 2023, monat := 12, tag := 31 } { unterhaltspflichtig := true, vorlaeufigUebernommen := true, volleErziehungOderBetreuung := true, unterhaltGeleistet := true, jetztImstande := .ja, damalsImstande := .nein } = .offen ∧
    kostenersatzStmkAm { jahr := 2024, monat := 1, tag := 1 } { unterhaltspflichtig := true, vorlaeufigUebernommen := true, volleErziehungOderBetreuung := true, unterhaltGeleistet := true, jetztImstande := .ja, damalsImstande := .nein } = .ja ∧
    kostenersatzStmk { unterhaltspflichtig := false, vorlaeufigUebernommen := true, volleErziehungOderBetreuung := true, unterhaltGeleistet := true, jetztImstande := .ja, damalsImstande := .ja } = .nein ∧
    kostenersatzStmk { unterhaltspflichtig := true, vorlaeufigUebernommen := false, volleErziehungOderBetreuung := true, unterhaltGeleistet := true, jetztImstande := .ja, damalsImstande := .ja } = .nein ∧
    kostenersatzStmk { unterhaltspflichtig := true, vorlaeufigUebernommen := true, volleErziehungOderBetreuung := false, unterhaltGeleistet := true, jetztImstande := .ja, damalsImstande := .ja } = .nein ∧
    kostenersatzStmk { unterhaltspflichtig := true, vorlaeufigUebernommen := true, volleErziehungOderBetreuung := true, unterhaltGeleistet := false, jetztImstande := .ja, damalsImstande := .ja } = .nein := by decide

/-- **Ausgewiesen (Rückwirkung, § 44 Abs 2):** Kosten vom 3. März 2024 sind am 3. März 2027 noch geltend zu machen, einen Tag
später nicht mehr; Leistungen vor 2024 sind innerhalb der drei Jahre offen, danach ‚nein‘. -/
theorem stmk_rueckwirkung_drei_jahre :
    let k : KostenLage := { unterhaltspflichtig := true, vorlaeufigUebernommen := true, volleErziehungOderBetreuung := true, unterhaltGeleistet := true, jetztImstande := .ja, damalsImstande := .nein }
    kostenersatzStmkRueckwirkend Fristende.argKalender .keine ⟨2024, 3, 3⟩ ⟨2027, 3, 3⟩ k = .ja ∧
    kostenersatzStmkRueckwirkend Fristende.argKalender .keine ⟨2024, 3, 3⟩ ⟨2027, 3, 4⟩ k = .nein ∧
    kostenersatzStmkRueckwirkend Fristende.argKalender .keine ⟨2023, 3, 3⟩ ⟨2026, 3, 3⟩ k = .offen ∧
    kostenersatzStmkRueckwirkend Fristende.argKalender .keine ⟨2012, 3, 3⟩ ⟨2013, 12, 30⟩ k = .offen ∧
    kostenersatzStmkRueckwirkend Fristende.argKalender .keine ⟨2020, 3, 3⟩ ⟨2026, 3, 3⟩ k = .nein ∧
    kostenersatzStmkRueckwirkend Fristende.argKalender .keine ⟨2010, 3, 3⟩ ⟨2013, 12, 30⟩ k = .offen ∧
    kostenersatzStmkRueckwirkend Fristende.argKalender .keine ⟨2010, 3, 3⟩ ⟨2013, 12, 31⟩ k = .nein := by
  decide +kernel

end AustrianLawLean.StKJHG.JungeErwachsene
