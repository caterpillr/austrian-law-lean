import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Volksrechtegesetz: Volksbegehren, Eintragungsfrist, Volksabstimmung auf Antrag und Ergebnis

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Volksrechtegesetz (Gesetzesnummer 20000542), Gesamtfassung in Kraft am 29. Dezember 2026, abgerufen am
28. Dezember 2026, CC BY 4.0. Fassung je Bestimmung: § 14 `LST40008983`, § 16 `LST40008985`, § 18 `LST40008987`, § 20 `LST40008989`,
§ 22 `LST40008991`, § 40 `LST40009009`, § 42 `LST40009011`, § 52 `LST40017350`, § 55 `LST40009024`, § 58 `LST40009027`, § 59 `LST40017351`,
§ 61 `LST40009029`, § 63 `LST40009031`, § 66 `LST40009034`, § 70 `LST40009038`, § 81 `LST40009049`, § 190 `LST40009153`. Dazu Art 72 Stmk. L-VG 2010 `LST40017342`.

Wortlaut (Auszug):

* § 14 Abs 3: „Ein Volksbegehren liegt vor, wenn es von mindestens 17.000 der für die Wahl zum Landtag Stimmberechtigten gestellt wird.“
* § 18 Abs 1: „Die Landesregierung hat mit Bescheid innerhalb von vier Wochen zu entscheiden, ob der Antrag den Voraussetzungen der §§ 14 Abs. 1
  und 2, 15 Abs. 1 und 2, 16 und 17 entspricht.“
* § 20: „Als Eintragungsfrist ist eine Frist von acht Tagen festzusetzen, die mit einem Samstag beginnen muß. Sie darf frühestens vier Wochen nach
  der Kundmachung der Verordnung gemäß § 19 beginnen und muß spätestens vier Monate nach diesem Zeitpunkt enden.“
* § 40: „Ist ein Volksbegehren von mindestens 50.000 der für die Wahl zum Landtag Stimmberechtigten gestellt worden und faßt der Landtag innerhalb
  eines Jahres keinen dem Volksbegehren entsprechenden Gesetzesbeschluß, so ist das Volksbegehren einer Volksabstimmung zu unterziehen, wenn es der
  Zustellungsbevollmächtigte des Volksbegehrens innerhalb von drei Wochen nach Ablauf der Jahresfrist oder nach der Beschlußfassung verlangt.“
* § 52 Abs 1: „In der Volksabstimmung entscheidet die unbedingte Mehrheit der abgegebenen gültigen Stimmen.“
* § 52 Abs 2: „… binnen sechs Wochen nach Fassung des Gesetzesbeschlusses verlangt wird a) von mindestens 50.000 der für die Wahl zum Landtag
  Stimmberechtigten oder b) von mindestens 50 Gemeinden des Landes Steiermark auf Grund gleich lautender Gemeinderatsbeschlüsse.“
* § 55 Abs 1: „Der Antrag auf Durchführung einer Volksabstimmung muss von mindestens 50.000 der für die Wahl zum Landtag Stimmberechtigten
  unterzeichnet sein.“
* § 63 Abs 1: „Der Tag der Volksabstimmung muß ein Sonntag oder ein gesetzlicher Feiertag innerhalb von drei Monaten nach Kundmachung der
  Verordnung (§ 61) sein.“
* § 63 Abs 2: „Als Tag der Volksabstimmung darf kein Tag festgesetzt werden, an dem eine Wahl zu einem allgemeinen Vertretungskörper oder die Wahl
  des Bundespräsidenten stattfindet.“
* § 70 Abs 1: „Der Stimmzettel ist gültig, wenn ein amtlicher Stimmzettel verwendet wurde, und aus diesem eindeutig hervorgeht, ob der Abstimmende
  mit ja oder nein gestimmt hat.“

* § 190: „Soweit nicht anderes bestimmt ist, gelten für die Berechnung von Fristen die §§ 32 und 33 des Allgemeinen
  Verwaltungsverfahrensgesetzes 1991 – AVG, BGBl. Nr. 51, in der Fassung BGBl. I Nr. 10/2004.“
* Art 72 Abs 7 Stmk. L-VG: „Gesetzesbeschlüsse, die nicht abgelehnt wurden, sind unter Berufung auf das Ergebnis der Volksabstimmung
  kundzumachen.“

## Geltungsbeginn

Modelliert ist die Fassung vom 29. Dezember 2026. Seit 1. Jänner 1987 (RIS „ab“) gelten § 14, § 18, § 20, § 42, § 58, § 63 und § 70, seit
14. Oktober 2005 § 16, § 22, § 40, § 55, § 61 und § 66, seit 1. Jänner 2015 § 52 und § 59 in dieser Form. Frühere Fassungen sind nicht verglichen.
Nur die mit `…Ab` gekennzeichneten Funktionen geben vor dem Datum `none`; die übrigen rechnen nach der heutigen Fassung, auch für ältere Verfahren (Lücke, nicht geprüft).

## Lesarten

* **Fristen (§ 190):** §§ 32 und 33 AVG in der Fassung von 2004: Der Tag des Ereignisses zählt nicht mit; ein Ende an einem Samstag, Sonntag,
  Feiertag oder Karfreitag rückt auf den nächsten Werktag (`fristende`; der 24. Dezember kam erst 2013 ins AVG und zählt nicht). Die Tage
  des Postenlaufes werden nicht eingerechnet (§ 33 Abs 3 AVG): Die Eingabe ist der Tag der Postaufgabe oder Abgabe.
* **Frühjahr 2020:** Ob die Fristen dieses Gesetzes unter das COVID-19-Verwaltungsrechtliche Begleitgesetz fielen (verfahrenseinleitende
  Anträge, Entscheidungsfristen, anhängige Verfahren), ist nicht entschieden: Lief eine Frist über den 22. März bis 30. April 2020, wird
  aus `nein` bis zum verlängerten Ende `offen`, `ja` bleibt.
* **Sechs Wochen nach Fassung (§ 52 Abs 2):** Das rechnerische Ende ist der 42. Tag danach.
* **„Frühestens vier Wochen“ (§ 20):** Lesart: der 28. Tag nach der Kundmachung ist der früheste Tag des Beginns; der Beginn am 28. Tag selbst ist erlaubt.
* **Ende der Eintragungsfrist (§ 20):** Acht Tage ab dem Samstag: der Beginn zählt mit, der achte Tag ist ein Samstag (Beginn + 7 Tage). Das Ende
  muss bis zum Ablauf von vier Monaten nach dem frühesten Beginn liegen (Monatsrechnung nach `Datum.plusMonate`). „Diesem Zeitpunkt“ kann die Kundmachung oder der früheste Beginn sein: beide Lesarten werden gerechnet; gehen sie verschieden aus, ist das Ergebnis `offen`.
* **‚Drei Monate nach Kundmachung‘ (§ 63 Abs 1):** Monatsrechnung; der Tag des Ablaufs ist noch zulässig (Lesart: „innerhalb“), der Tag der
  Kundmachung nicht. Zwischen dem rechnerischen und dem verschobenen Ende ist offen, ob § 190 das Fenster verlängert.
* **„Unbedingte Mehrheit der abgegebenen gültigen Stimmen“ (§ 52 Abs 1):** angenommen bei mehr „ja“ als „nein“, abgelehnt bei mehr „nein“,
  bei Gleichstand keines von beiden (Lesart). Maßstab sind die abgegebenen gültigen Stimmen, nicht die Stimmberechtigten.
* **Wahltag (§ 63 Abs 2):** Ob an dem Tag eine Wahl stattfindet, ist eine Tatsache und Eingabe.
* **Feiertag (§ 63 Abs 1):** Für einen Tag, der nicht Sonntag ist, entscheidet der gesetzliche Feiertag; das Modell übergibt ihn als Eingabe
  (ohne Voreinstellung; die Aufrufer geben `offen` ein).

## Rechtsprechung

Abgefragt am 28. Dezember 2026: Suchworte ‚Volksbegehren Eintragungsfrist Steiermark‘ bei Vwgh (Rechtssätze): null Treffer;
‚Volksabstimmung Steiermark Landesregierung Verordnung‘ bei Vfgh (Rechtssätze): null Treffer. Aus der Fundstellenliste desselben
Rechtsbereichs stammen die Entscheidungen zu § 156 Abs 2 (Volksbefragung, Antrag mit zwei Fragen: VwGH Ra 2023/01/0248, ECLI:AT:VWGH:2023:RA2023010248.L01;
VwGH Ra 2017/01/0118; VwGH 2013/01/0126; LVwG 41.16-113/2023, ECLI:AT:LVWGST:2023:LVwG.41.16.113.2023, und weitere). Sie betreffen die
Abschnitte XI der Gemeindeebene und sind nicht Gegenstand dieses Moduls.
Für die modellierten Bestimmungen liegt damit keine Rechtsprechung vor, die eine Lesart entscheidet. Die Abfrage bei Justiz entfällt.

## Befunde

* **Eintragungsbeginn (`eintragungsbeginnZulaessig`):** Der Samstag muss mindestens 28 Tage nach der Kundmachung liegen, und sein Ende bleibt
  innerhalb der Vier-Monats-Grenze. Grenzen beidseitig (`eintragung_ende_grenze`): der 24. April 2027 ist zulässig, der 1. Mai 2027 offen (Lesart „diesem Zeitpunkt“), der 29. Mai 2027 nicht.
* **Abstimmungstag (`abstimmungstagStmk`):** Drei Monate nach der Kundmachung ist der Sonntag 4. April 2027 noch zulässig, der 11. April 2027
  nicht (`abstimmungstag_frist_grenze`). Am Feiertag ist es eine Eingabe.
* **Gleichstand (`gleichstand_offen_stmk_volksrechte`):** Bei gleich vielen gültigen „ja“ und „nein“ ist das Gesetz nicht angenommen und nicht abgelehnt; ob es
  kundzumachen ist, bleibt offen (siehe Wortlautfragen).
* **Schwellen:** 17.000 für ein Volksbegehren (§ 14 Abs 3), 50.000 für Antrag und Abstimmung (§ 40, § 52 Abs 2, § 55), 50 Gemeinden (§ 52 Abs 2 lit b, § 59).
  Für 17.000 und 50.000 sind die Grenzen beidseitig gesichert (`volksbegehren_grenze`, `antrag_grenze_stmk_volksrechte`); die 50 Gemeinden sind nur über `gemeindenAntragGenugAb` geprüft.

## Wortlautfragen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 81 ordnet die Kundmachung des angenommenen Beschlusses an, Art 72 Abs 7 L-VG die aller nicht abgelehnten. Bei Gleichstand ist der
  Beschluss nicht angenommen; ob er abgelehnt ist, sagt keine der beiden Bestimmungen.

## Nicht modelliert

* § 15 Abs 3 (Initiativrecht, 85.000 Unterstützer), § 14 Abs 1 und 2 (Ausschlüsse, Form), § 16 Abs 1 (1.700 Unterschriften und Nachreichfrist des § 18 Abs 3), § 16 Abs 2, §§ 46 bis 51 (Initiative, Gemeindeinitiative: gleiche Mechanik, nicht gesondert modelliert).
* § 16 Abs 1 bis 6 (Form des Einleitungsantrags, Stimmrechtsbestätigung), § 17 (Antragslisten), § 19 (Verordnung), § 21 bis § 39 (Eintragungsverfahren,
  Zulassung, Einspruch, Ermittlung, Vorlage an den Landtag): Verfahrensregeln ohne eigene Rechtsfolge im Modell, mit Ausnahme der Frist und der Schwelle.
* § 22 (Stimmrecht zur Eintragung, Stichtag am letzten Tag der Eintragungsfrist; Abs 2: Unterstützung des Einleitungsantrags zählt als
  Eintragung): Eingabe, nicht modelliert.
* § 57 (Unterschriften mehrerer Anträge werden zusammengezählt): nicht modelliert, die Eingabe ist die Summe.
* §§ 41, 43 bis 45 (Antrag, Verordnung und Verfahren nach dem Volksbegehren; § 40 ist modelliert), §§ 53, 54, 56, 57 (Information, Antrag, Mehrfachanträge), § 61 bis § 62 (Verordnung, Auflage),
  § 64 (Bundesregierung: Einspruch oder Zustimmung; die Anordnung wird zurückgestellt oder unterbleibt), §§ 65 bis 77 ohne § 67 Abs 2 (`auflageRechtzeitig`) und § 70 (`gueltig`): Abstimmungsverfahren, Ermittlung, Feststellung. Ausnahme nach Art 72 Abs 2 und 3 L-VG (§ 52 Abs 2) ist keine Eingabe; nichtamtliche Zettel nicht modelliert.
* §§ 78 bis 80 (Ergebnis, Einspruch binnen vier Wochen mit mindestens 200 Stimmberechtigten, Entscheidung) und von § 81 alles außer der
  Frage, welcher Beschluss kundzumachen ist (`kundzumachen`): nicht modelliert.
* §§ 82 bis 195 (Volksbefragung, Gemeindeebene, Kosten, Strafen): nicht modelliert, ausgenommen die Fristregel des § 190.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14, 18, 20, 40, 42, 52, 55, 58, 59, 63, 67, 70, 81, 190 Stmk VolksrechteG, keine eigenen Rechtssätze | `eintragung_ende_grenze`, `abstimmungstag_frist_grenze`, `gleichstand_offen_stmk_volksrechte`

namespace AustrianLawLean.StmkVolksrechteG

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (offenBis beruehrt2020 verlaengertAntrag verlaengertEntscheidung spaeter)

/-! ## Fristende -/

/-- § 190 mit § 33 Abs 2 AVG (Fassung BGBl. I Nr. 10/2004): Fällt das rechnerische Ende auf einen Samstag, Sonntag, Feiertag oder den Karfreitag, ist der nächste Werktag der letzte Tag;
der 24. Dezember zählt nicht dazu. Diese freien Tage sind dieselben wie in § 126 Abs 2 ZPO, daher die Regel `zpo126`. -/
def fristende (rechnerisch : AustrianLawLean.Grundlagen.Datum) : AustrianLawLean.Grundlagen.Datum :=
  if rechnerisch.jahr < 2000 then rechnerisch  -- die Tageszählung beginnt 2000; `binnen` gibt davor `offen`
  else AustrianLawLean.Grundlagen.Datum.ofTag (Regel.zpo126.verschiebe (argKalender .offen) true rechnerisch.toTag)

/-- Frühjahr 2020: ein `nein` für eine Frist, die am `ab` begann und über den 22. März bis 30. April 2020 lief, wird `offen`, solange
`tag` nicht nach dem spätesten verlängerten Ende liegt (`GrundverkehrFrist.offenBis`). `verlaengert` ist das nach § 2 Abs 1
COVID-19-VwBG verlängerte Ende; dazu kommt der Neubeginn am 1. Mai 2020 nach § 1 Abs 1. Vor dem Ereignis bleibt es `nein`. -/
def mitFruehjahr2020 (ab : AustrianLawLean.Grundlagen.Datum) (tage : Nat) (verlaengert tag : AustrianLawLean.Grundlagen.Datum)
    (w : Wertung) : Wertung :=
  let ende := AustrianLawLean.Grundlagen.Datum.plusTage ab tage
  if AustrianLawLean.Grundlagen.Datum.lt tag ab then w
  else offenBis w (beruehrt2020 ab ende)
    (AustrianLawLean.Grundlagen.GrundverkehrFrist.endeAvgOderArt5
      (spaeter verlaengert (AustrianLawLean.Grundlagen.Datum.plusTage ⟨2020, 5, 1⟩ tage))) tag

/-- Die Rechnung ohne das Frühjahr 2020: rechtzeitig zwischen dem Ereignis `ab` (einschließlich) und dem verschobenen Ende. -/
def binnenRechnerisch (ab : AustrianLawLean.Grundlagen.Datum) (tage : Nat) (tag : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  Wertung.ofBool (AustrianLawLean.Grundlagen.Datum.le ab tag &&
    AustrianLawLean.Grundlagen.Datum.le tag (fristende (AustrianLawLean.Grundlagen.Datum.plusTage ab tage)))

/-- Frist für ein Anbringen: Rechtzeitig zwischen dem Ereignis und dem verschobenen Ende; im Frühjahr 2020 statt `nein` `offen`
bis zum verlängerten Ende. Für Ereignisse vor 2000 rechnet das Modell nicht (`offen`). -/
def binnen (ab : AustrianLawLean.Grundlagen.Datum) (tage : Nat) (tag : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  if ab.jahr < 2000 then .offen
  else mitFruehjahr2020 ab tage (verlaengertAntrag ab (AustrianLawLean.Grundlagen.Datum.plusTage ab tage)) tag (binnenRechnerisch ab tage tag)

/-- Wie `binnen` für eine Frist der Behörde (Entscheidung, Auflage): im Frühjahr 2020 nach § 2 Abs 1 Z 2 verlängert. -/
def binnenBehoerde (ab : AustrianLawLean.Grundlagen.Datum) (tage : Nat) (tag : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  if ab.jahr < 2000 then .offen
  else mitFruehjahr2020 ab tage (verlaengertEntscheidung ab (AustrianLawLean.Grundlagen.Datum.plusTage ab tage)) tag
    (binnenRechnerisch ab tage tag)

/-- § 14 Abs 3: ein Volksbegehren liegt vor bei mindestens 17.000 Stimmberechtigten (Unterstützer sind Eingabe). -/
def volksbegehrenSchwelle : Nat := 17000

/-- § 40 und § 52 Abs 2 lit a sowie § 55 Abs 1: mindestens 50.000 Stimmberechtigte. -/
def antragSchwelle : Nat := 50000

/-- § 52 Abs 2 lit b und § 59 Abs 1: mindestens 50 Gemeinden. -/
def gemeindenSchwelle : Nat := 50

/-- § 14 Abs 3: ein Volksbegehren liegt vor (Unterstützer als Eingabe). -/
def volksbegehrenVorliegt (unterstuetzer : Nat) : Bool := decide (volksbegehrenSchwelle ≤ unterstuetzer)

/-- § 55 Abs 1: der Antrag auf Volksabstimmung ist von mindestens 50.000 Stimmberechtigten unterzeichnet (Lesart: die Unterschriften sind gültig). -/
def antragAufAbstimmungGenug (unterschriften : Nat) : Bool := decide (antragSchwelle ≤ unterschriften)

/-- § 18 Abs 1, § 42 Abs 1 und § 58 Abs 1: Entscheidung über den Antrag innerhalb von vier Wochen (Ende nach `fristende`, nie vor dem
    Eingang). -/
def entscheidungRechtzeitig (eingang entscheid : AustrianLawLean.Grundlagen.Datum) : Wertung := binnenBehoerde eingang 28 entscheid

/-- § 52 Abs 2: Das Verlangen auf Volksabstimmung ist binnen sechs Wochen nach der Fassung des Gesetzesbeschlusses zu stellen
    (Annahme: ein Verlangen am Tag der Fassung folgt dem Beschluss). -/
def verlangenRechtzeitig (fassung einreichung : AustrianLawLean.Grundlagen.Datum) : Wertung := binnen fassung 42 einreichung

/-- § 20: Die Eintragungsfrist beginnt an einem Samstag (Wochentag 5), frühestens 28 Tage nach der Kundmachung der Verordnung (§ 19)
    und endet am achten Tag (Beginn + 7 Tage, ein Samstag). Das Ende muss spätestens vier Monate nach dem frühesten Beginn liegen (Monatsrechnung).
    Lesart „diesem Zeitpunkt“: `ja`, wenn das Ende auch in der engeren Frist ab der Kundmachung liegt; `offen`, wenn nur in der Frist ab
    dem frühesten Beginn; sonst (auch ohne Samstag oder bei zu frühem Beginn) `nein`. -/
def eintragungsbeginnZulaessig (kundmachung beginn : AustrianLawLean.Grundlagen.Datum) : Wertung :=
  let frueh := AustrianLawLean.Grundlagen.Datum.plusTage kundmachung 28
  let spaetA := AustrianLawLean.Grundlagen.Datum.plusMonate frueh 4
  let spaetB := AustrianLawLean.Grundlagen.Datum.plusMonate kundmachung 4
  let ende := AustrianLawLean.Grundlagen.Datum.plusTage beginn 7
  if !(decide (beginn.wochentag = 5) && AustrianLawLean.Grundlagen.Datum.le frueh beginn) then .nein
  else if AustrianLawLean.Grundlagen.Datum.le ende spaetB then .ja
  else if AustrianLawLean.Grundlagen.Datum.le ende spaetA then .offen
  else .nein

/-- § 40: Volksabstimmung auf Antrag des Zustellungsbevollmächtigten, wenn der Landtag innerhalb eines Jahres nicht entsprechend beschließt.
    Er ist binnen drei Wochen nach Ablauf der Jahresfrist oder nach der Beschlussfassung zu stellen (der Text nennt beide ohne Vorrang, das
    Ereignis ist eine Eingabe); ein Verlangen davor ist `nein`. -/
def antragNachJahresfristRechtzeitig (ereignis einreichung : AustrianLawLean.Grundlagen.Datum) : Wertung := binnen ereignis 21 einreichung

/-- Ergebnis der Volksabstimmung nach § 52 Abs 1. -/
inductive Ergebnis where
  | angenommen
  | abgelehnt
  | weder
  deriving DecidableEq, Repr

/-- § 52 Abs 1: „unbedingte Mehrheit der abgegebenen gültigen Stimmen“. -/
def ergebnis (ja nein : Nat) : Ergebnis :=
  if nein < ja then .angenommen else if ja < nein then .abgelehnt else .weder

/-- § 81 und Art 72 Abs 7 L-VG: kundzumachen ist der angenommene Beschluss, nicht der abgelehnte; bei Gleichstand `offen`. -/
def kundzumachen (ja nein : Nat) : Wertung :=
  match ergebnis ja nein with
  | .angenommen => .ja
  | .abgelehnt => .nein
  | .weder => .offen

/-- § 63 Abs 1 und Abs 2: Der Abstimmungstag ist ein Sonntag (Wochentag 6) oder ein gesetzlicher Feiertag (Eingabe `feiertag`), innerhalb von drei
    Monaten nach der Kundmachung der Verordnung, und kein Wahltag (Eingabe `wahltag`; dazu die Bundespräsidentenwahl, § 63 Abs 2). -/
def abstimmungstagStmk (kundmachung tag : AustrianLawLean.Grundlagen.Datum) (feiertag wahltag : Wertung) : Wertung :=
  let ende := AustrianLawLean.Grundlagen.Datum.plusMonate kundmachung 3
  let innerhalb : Wertung :=
    if !(AustrianLawLean.Grundlagen.Datum.lt kundmachung tag) then .nein
    else if AustrianLawLean.Grundlagen.Datum.le tag ende then .ja
    else if AustrianLawLean.Grundlagen.Datum.le tag (fristende ende) then .offen
    else .nein
  Wertung.und innerhalb
    (Wertung.und (if tag.wochentag = 6 then .ja else feiertag) (Wertung.nicht wahltag))

/-- § 67 Abs 2: die Stimmlisten liegen spätestens am 21. Tag nach der Kundmachung der Verordnung auf (Ende nach `fristende`). -/
def auflageRechtzeitig (kundmachung auflage : AustrianLawLean.Grundlagen.Datum) : Wertung := binnenBehoerde kundmachung 21 auflage

/-- § 70 Abs 1: die Kategorien eines Stimmzettels (`nichtamtlich` ist ein anderer als der amtliche Stimmzettel, `unklar` fasst die Fälle zusammen, in denen nicht eindeutig erkennbar ist, ob „ja“ oder
    „nein“ gestimmt wurde). -/
inductive Stimmzettel where
  | ja
  | nein
  | beides
  | unbekennzeichnet
  | unklar
  | nichtamtlich
  deriving DecidableEq, Repr

/-- § 70 Abs 1: gültig ist der Zettel nur, wenn er eindeutig mit „ja“ oder „nein“ beantwortet ist. -/
def gueltig : Stimmzettel → Bool
  | .ja => true
  | .nein => true
  | _ => false

/-! ## Fassungsgrenzen: Stichtag des Verfahrens -/

/-- Die modellierte Fassung gilt für Verfahren ab dem Datum `fassung`. Vor diesem Datum gibt es keine Antwort (`none`). -/
def mitFassung {α : Type} (fassung stichtag : AustrianLawLean.Grundlagen.Datum) (x : α) : Option α :=
  if AustrianLawLean.Grundlagen.Datum.le fassung stichtag then some x else none

/-- § 55 Abs 1 (Fassung seit 14. Oktober 2005). -/
def antragAufAbstimmungGenugAb (stichtag : AustrianLawLean.Grundlagen.Datum) (unterschriften : Nat) : Option Bool :=
  mitFassung ⟨2005, 10, 14⟩ stichtag (antragAufAbstimmungGenug unterschriften)

/-- § 40 Abs 1 (Fassung seit 14. Oktober 2005): Antrag nach Jahresfrist. -/
def antragNachJahresfristAb (stichtag ereignis einreichung : AustrianLawLean.Grundlagen.Datum) : Option Wertung :=
  mitFassung ⟨2005, 10, 14⟩ stichtag (antragNachJahresfristRechtzeitig ereignis einreichung)

/-- § 52 Abs 1 (Fassung seit 1. Jänner 2015). -/
def ergebnisAb (stichtag : AustrianLawLean.Grundlagen.Datum) (ja nein : Nat) : Option Ergebnis :=
  mitFassung ⟨2015, 1, 1⟩ stichtag (ergebnis ja nein)

/-- § 52 Abs 2 (Fassung seit 1. Jänner 2015): sechs Wochen nach der Fassung. -/
def verlangenRechtzeitigAb (stichtag fassung einreichung : AustrianLawLean.Grundlagen.Datum) : Option Wertung :=
  mitFassung ⟨2015, 1, 1⟩ stichtag (verlangenRechtzeitig fassung einreichung)

/-- § 59 Abs 1 (Fassung seit 1. Jänner 2015): 50 Gemeinden. -/
def gemeindenAntragGenugAb (stichtag : AustrianLawLean.Grundlagen.Datum) (gemeinden : Nat) : Option Bool :=
  mitFassung ⟨2015, 1, 1⟩ stichtag (decide (gemeindenSchwelle ≤ gemeinden))

/-- Beispiele der Fassungsgrenze: ein Verfahren im Jahr 2014 hat für § 52 keine Antwort, ab dem 1. Jänner 2015 schon. -/
theorem fassung_grenze_stmk_volksrechte :
    ergebnisAb ⟨2014, 12, 31⟩ 51 50 = none ∧ ergebnisAb ⟨2015, 1, 1⟩ 51 50 = some .angenommen := by
  decide +kernel

/-! ## Beispiele und Sätze -/

/-- Grenze der Volksbegehren-Schwelle: 17.000 reichen, 16.999 nicht. -/
theorem volksbegehren_grenze : volksbegehrenVorliegt 17000 = true ∧ volksbegehrenVorliegt 16999 = false := by decide

/-- Grenze der Antrags-Schwelle: 50.000 reichen, 49.999 nicht. -/
theorem antrag_grenze_stmk_volksrechte : antragAufAbstimmungGenug 50000 = true ∧ antragAufAbstimmungGenug 49999 = false := by decide

/-- § 52 Abs 1: Gleichstand (50 zu 50) ist weder Annahme noch Ablehnung, die Kundmachung offen. -/
theorem gleichstand_offen_stmk_volksrechte :
    ergebnis 50 50 = .weder ∧ kundzumachen 50 50 = .offen ∧ kundzumachen 51 50 = .ja ∧ kundzumachen 50 51 = .nein := by decide

/-- § 20 bei Kundmachung am 4. Jänner 2027: Beginn am Samstag 24. April `ja`, am 1. Mai `offen` (die beiden Lesarten gehen auseinander),
    am 29. Mai `nein` (Ende 5. Juni). -/
theorem eintragung_ende_grenze :
    eintragungsbeginnZulaessig ⟨2027, 1, 4⟩ ⟨2027, 4, 24⟩ = .ja ∧ eintragungsbeginnZulaessig ⟨2027, 1, 4⟩ ⟨2027, 5, 1⟩ = .offen ∧
      eintragungsbeginnZulaessig ⟨2027, 1, 4⟩ ⟨2027, 5, 29⟩ = .nein := by
  decide +kernel

/-- § 20: Zu früh ist der Samstag 30. Jänner 2027 (vor dem 1. Februar), der Samstag 6. Februar 2027 ist der erste zulässige. -/
theorem eintragung_frueh_grenze :
    eintragungsbeginnZulaessig ⟨2027, 1, 4⟩ ⟨2027, 1, 30⟩ = .nein ∧ eintragungsbeginnZulaessig ⟨2027, 1, 4⟩ ⟨2027, 2, 6⟩ = .ja := by
  decide +kernel

/-- § 63: Drei Monate nach der Kundmachung am 4. Jänner 2027 endet die Frist am 4. April 2027 (Sonntag, zulässig), am 11. April nicht mehr. -/
theorem abstimmungstag_frist_grenze :
    abstimmungstagStmk ⟨2027, 1, 4⟩ ⟨2027, 4, 4⟩ .offen .nein = .ja ∧ abstimmungstagStmk ⟨2027, 1, 4⟩ ⟨2027, 4, 11⟩ .offen .nein = .nein := by
  decide +kernel

/-- § 63 Abs 2: an einem Wahltag ist die Abstimmung ausgeschlossen. -/
theorem wahltag_ausgeschlossen_stmk_volksrechte : abstimmungstagStmk ⟨2027, 1, 4⟩ ⟨2027, 4, 4⟩ .offen .ja = .nein := by decide +kernel

/-- § 40: Antrag am 21. Tag nach dem Ereignis ist noch rechtzeitig, am 22. Tag nicht mehr (Montag 1. Februar 2027 ist 21 Tage nach dem
    Montag 11. Jänner 2027); vor dem Ereignis `nein`. -/
theorem antrag_drei_wochen :
    antragNachJahresfristRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 2, 1⟩ = .ja ∧ antragNachJahresfristRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 2, 2⟩ = .nein ∧
      antragNachJahresfristRechtzeitig ⟨2027, 1, 11⟩ ⟨2026, 1, 1⟩ = .nein := by
  decide +kernel

/-- Frühjahr 2020: Gesetzesbeschluss am 16. März 2020, rechnerisches Ende der sechs Wochen am 27. April: ein Verlangen am 30. April ist
    `offen`, am 31. Juli 2020 `nein`, am Tag vor dem Beschluss `nein`. -/
theorem verlangen_fruehjahr2020 :
    verlangenRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 4, 30⟩ = .offen ∧ verlangenRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 7, 31⟩ = .nein ∧
    verlangenRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 3, 15⟩ = .nein ∧ entscheidungRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 4, 15⟩ = .offen ∧
    antragNachJahresfristRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 4, 7⟩ = .offen := by
  decide +kernel

/-- § 70 Abs 1: eindeutig beantwortete Zettel sind gültig, der Zettel mit beiden Kreuzen nicht. -/
theorem gueltig_grenze_stmk_volksrechte : gueltig .ja = true ∧ gueltig .beides = false := by decide

/-- § 52 Abs 2 (42 Tage): Fassung am 4. Jänner 2027, Verlangen am Montag 15. Februar 2027 ja, am 16. Februar nein. -/
theorem verlangen_grenze :
    verlangenRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 15⟩ = .ja ∧ verlangenRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 16⟩ = .nein := by
  decide +kernel

/-- § 18 Abs 1 (28 Tage): Eingang am 4. Jänner 2027, Entscheidung am 1. Februar ja, am 2. Februar nein. -/
theorem entscheidung_grenze_stmk_volksrechte :
    entscheidungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = .ja ∧ entscheidungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ = .nein := by
  decide +kernel

/-- § 190: Zum Gesetzesbeschluss vom 25. März 2027 ist der 42. Tag Christi Himmelfahrt (6. Mai), das Verlangen am 7. Mai noch rechtzeitig,
    am 10. Mai nicht; vor dem Beschluss `nein`. -/
theorem verlangen_feiertag :
    verlangenRechtzeitig ⟨2027, 3, 25⟩ ⟨2027, 5, 7⟩ = .ja ∧ verlangenRechtzeitig ⟨2027, 3, 25⟩ ⟨2027, 5, 10⟩ = .nein ∧
    verlangenRechtzeitig ⟨2027, 3, 25⟩ ⟨2027, 3, 24⟩ = .nein := by
  decide +kernel

/-- § 59 Abs 1: 50 Gemeinden reichen, 49 nicht (Fassung ab 1. Jänner 2015). -/
theorem gemeinden_grenze :
    gemeindenAntragGenugAb ⟨2015, 1, 1⟩ 50 = some true ∧ gemeindenAntragGenugAb ⟨2015, 1, 1⟩ 49 = some false := by
  decide +kernel

/-- Ränder: am Tag des Ereignisses rechtzeitig, vor 2000 `offen`; Auflage am 21. Tag; im Frühjahr 2020 reicht das `offen` beim
    Verlangen bis 12. Juni, bei der Entscheidung bis 22. Juni 2020 (40 Tage und Verlängerung um 28 Tage). -/
theorem frist_raender_stmk :
    verlangenRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ = .ja ∧ verlangenRechtzeitig ⟨1999, 12, 31⟩ ⟨2000, 1, 5⟩ = .offen ∧
    verlangenRechtzeitig ⟨2000, 1, 3⟩ ⟨2000, 1, 4⟩ = .ja ∧ entscheidungRechtzeitig ⟨1999, 12, 31⟩ ⟨2000, 1, 5⟩ = .offen ∧
    entscheidungRechtzeitig ⟨2000, 1, 3⟩ ⟨2000, 1, 3⟩ = .ja ∧
    auflageRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ = .ja ∧ auflageRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 26⟩ = .nein ∧
    verlangenRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 6, 12⟩ = .offen ∧ verlangenRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 6, 13⟩ = .nein ∧
    entscheidungRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 6, 22⟩ = .offen ∧ entscheidungRechtzeitig ⟨2020, 3, 16⟩ ⟨2020, 6, 23⟩ = .nein ∧
    auflageRechtzeitig ⟨2027, 1, 5⟩ ⟨2027, 1, 26⟩ = .ja ∧ auflageRechtzeitig ⟨2027, 1, 5⟩ ⟨2027, 1, 27⟩ = .nein ∧
    entscheidungRechtzeitig ⟨2020, 4, 15⟩ ⟨2020, 6, 8⟩ = .offen ∧ auflageRechtzeitig ⟨2020, 4, 15⟩ ⟨2020, 5, 27⟩ = .offen := by
  decide +kernel

end AustrianLawLean.StmkVolksrechteG
