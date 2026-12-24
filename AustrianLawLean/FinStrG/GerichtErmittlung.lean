import AustrianLawLean.FinStrG.Verfahrensgrundsaetze
import AustrianLawLean.StPO.AntragFortfuehrung

/-!
# Gerichtliches Finanzstrafverfahren: Einstellung, Diversion, Fortführung (§§ 201 bis 205 FinStrG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 201 `NOR40267250`, § 202 `NOR40218696`, § 202a `NOR40088735`, § 203 `NOR40178612`, § 205 `NOR40267251`. § 204 ist seit 2008 aufgehoben.
Früher: § 201 `NOR40088733` (2008 bis 2024), § 202 `NOR40088734` (2008 bis 2010) und `NOR40123264` (2011 bis 22. Oktober 2019), § 205 `NOR40088798` (2008 bis 14. Dezember 2012) und `NOR40143698` (bis 2024).

* **§ 201:** „Ein Antrag auf Einstellung gemäß § 108 Abs. 2 Z 2 StPO darf frühestens sechs Monate ab dem ersten an die Staatsanwaltschaft erstatteten Bericht (§ 100 Abs. 2 StPO) gestellt werden.“
* **§ 202 Abs 1:** Die Staatsanwaltschaft stellt „insoweit“ ein, „als eine Zuständigkeit der Gerichte im Hauptverfahren nicht gegeben wäre (§ 53)“, und zwar „ohne Rücksicht darauf […], ob auch aus anderen Gründen von der Verfolgung abzusehen wäre“.
* **§ 202 Abs 2:** „Die Finanzstrafbehörde ist hiervon zu verständigen (§ 194 StPO).“
* **§ 202a:** „Vor einer Mitteilung nach den §§ 200 Abs. 4, 201 Abs. 4 oder 203 Abs. 3 StPO“ ist die Finanzstrafbehörde „zu hören“.
* **§ 203:** „Ein Vorgehen nach §§ 198 bis 209 StPO und nach § 19 VbVG ist in Finanzstrafsachen vorbehaltlich der Sonderbestimmungen für Jugendstrafsachen (§ 24) nicht zulässig.“
* **§ 205 Satz 1:** Sieht die Staatsanwaltschaft von der Einleitung ab, ist die Finanzstrafbehörde „hiervon zu verständigen und berechtigt, einen Antrag auf Verfolgung nach § 197c StPO zu stellen“.
* **§ 205 Satz 2 und 3:** Nach einer Einstellung kann sie „die Fortführung des Ermittlungsverfahrens nach § 195 StPO“ beantragen. „Ein Pauschalkostenbeitrag nach § 196 Abs. 2 StPO ist ihr in keinem Fall aufzuerlegen.“

## Rechtsprechung

Abfragen am 24. Dezember 2026 nach Norm (Justiz/VwGH/VfGH): § 201 (0/0/0), § 202 (2/6/0), § 202a (0/0/0), § 203 (0/0/2), § 205 (0/0/0). Die Zahlen zählen Rechtssätze und Entscheidungstexte zusammen; gelesen sind die Rechtssätze. Entscheidungen des Bundesfinanzgerichts (Findok) sind nicht abgefragt.

* **VfGH G 241/2017:** Der Ausschluss der Diversion in Finanzstrafsachen (§ 203) wurde nicht aufgehoben; der Antrag des Landesgerichts Klagenfurt ist abgewiesen.
* **VwGH Ra 2023/13/0118:** Die Einstellung durch die Staatsanwaltschaft bindet das Bundesfinanzgericht nicht, wenn es im Abgabenverfahren die verlängerte Verjährung wegen Hinterziehung prüft.
* **VwGH 92/15/0097:** Nach der Unzuständigkeitsentscheidung führt die Finanzstrafbehörde ihr Verfahren fort; ein neuer Bescheid über die Einleitung ist »verfehlt« (zur Fassung bis 2007).

**Materialien** (Auslegungshilfe):

* ErläutRV 874 BlgNR XXIV. GP, Zu Z 56: Seit 2011 stellt die Staatsanwaltschaft selbst ein, statt das Gericht über die Zuständigkeit entscheiden zu lassen; das entspreche ihrer ‚Stellung […] als Leiterin des Ermittlungsverfahrens‘.
* ErläutRV 1960 BlgNR XXIV. GP, Zu Z 20: Die Finanzstrafbehörde sei ‚dem Wesen nach neben dem Staatsanwalt Anklägerin‘; daher soll sie keinen Pauschalkostenbeitrag zahlen.
* ErläutRV 896 BlgNR XXV. GP, Zu Z 10 und 11: Ohne § 203 wären seit 2016 die meisten gerichtlichen Finanzvergehen ‚der Diversion zugänglich‘, weil deren Grenze auf fünf Jahre Freiheitsstrafe stieg.
* AB 16 BlgNR XXVIII. GP, Zu Artikel 4 Z 2 und 3: § 201 folgt der neuen Zählung des § 108 StPO. Verständigt werden soll die Finanzstrafbehörde auch, wenn kein Anfangsverdacht gesehen wird, ‚um über die allfällige weitere Vorgehensweise entscheiden zu können‘.

## Befunde

* **Die Sperre von sechs Monaten beginnt mit dem ersten Bericht, nicht mit den Ermittlungen** (`einstellungsantrag_sperre_beispiele`). Der Antrag nach § 108 Abs 2 Z 1 StPO (keine gerichtlich strafbare Tat) ist nicht gesperrt.
* **Die Unzuständigkeit geht jedem anderen Einstellungsgrund vor, und das ist für den Beschuldigten nicht immer besser** (`einstellung_wegen_unzustaendigkeit_fuehrt_weiter`): Nach ihr hat die Finanzstrafbehörde ihr Verfahren fortzusetzen (§ 54 Abs 5).
* **Zum Tatausgleich ist die Behörde nicht zu hören, weil es ihn hier nicht gibt** (`anhoerung_deckt_zulaessige_diversion`): § 24 Abs 1 nimmt § 204 StPO aus, § 202a nennt die drei übrigen Formen.

## Auslegung

* **Der Tag, an dem die sechs Monate ablaufen (§ 201):** „frühestens sechs Monate ab“ dem Bericht. An dem Tag, der dem Tag des Berichts entspricht, `offen`; ab dem nächsten Tag `ja`.
* **Noch kein Bericht an die Staatsanwaltschaft (§ 201):** `offen`. Lesart 1: „frühestens sechs Monate ab dem ersten […] Bericht“ setzt einen Bericht voraus; vorher ist der Antrag gesperrt. Lesart 2: Der Text regelt nur, wie lange nach einem Bericht zu warten ist; ermittelt die Staatsanwaltschaft ohne Bericht, etwa selbst, gilt nur § 108 StPO. Wessen Bericht es ist, sagt § 201 nicht; er verweist auf § 100 Abs 2 StPO, also auf Berichte der Kriminalpolizei, deren Aufgaben hier die Finanzstrafbehörde wahrnimmt.
* **Antrag auf Verfolgung, wenn die Staatsanwaltschaft keinen Anfangsverdacht sah:** `offen`. Lesart 1: § 205 Satz 1 berechtigt nach jedem Absehen. Lesart 2: § 197c StPO, auf den er verweist, kennt den Antrag nur beim Absehen aus rechtlichen Gründen (§ 197a Abs 1 erster Fall StPO). Der Ausschussbericht entscheidet das nicht: Er nennt im zweiten Fall die Verständigung, danach aber allgemein das Recht der Behörden, einen Antrag auf Verfolgung ‚zu stellen‘, und will ‚auch in diesen Fällen‘ keinen Pauschalkostenbeitrag.
* **Frist für den Antrag der Behörde:** § 205 nennt keine. Das Modell rechnet wie beim Opfer (§ 195 Abs 2 StPO, 14 Tage ab der Verständigung), weil beide Anträge „nach § 195 StPO“ und „nach § 197c StPO“ zu stellen sind.
* **Jugendstrafsachen:** Der Vorbehalt gilt nur für Jugendstraftaten nach § 24. Für junge Erwachsene gilt er nicht: § 24 nennt sie nicht, und § 46a JGG zählt die §§ 7 und 8 JGG, die Regeln über die Diversion, nicht auf.
* **Unzuständigkeit und ein anderer Grund vor dem 23. Oktober 2019:** Das Gesetz sagte nicht, welcher vorgeht (`nichtGereiht`).

## Zeitlicher Bereich

* § 201 seit 2008; bis 2024 hieß der Verweis § 108 Abs 1 Z 2 StPO, der Inhalt ist derselbe.
* § 202: Von 2008 bis 2010 entschied das Gericht über die Zuständigkeit (`gerichtEntscheidet`), seit 2011 die Staatsanwaltschaft; der Vorrang gilt seit 23. Oktober 2019.
* § 203 in dieser Fassung seit 1. Jänner 2016. Von 2008 bis 2015 schloss § 198 Abs 2 Z 1 StPO (`NOR40092943`, `NOR40153722`) die Diversion aus, wenn die Tat „in die Zuständigkeit des Landesgerichts als Schöffen- oder Geschworenengericht fällt“, und das tun nach § 196a alle gerichtlichen Finanzvergehen. Für Jugendstrafsachen vor 2016 `offen`.
* § 205: Fortführung seit 2008, Verfolgung seit 1. Jänner 2025, kein Pauschalkostenbeitrag seit 15. Dezember 2012. Den Beitrag selbst gibt es seit 2011.
* Vor dem 1. Jänner 2008 gibt das Modell keine Antwort (`none`).

## Nicht modelliert

* Die Prüfung des Antrags auf Einstellung (Höchstdauer, Dringlichkeit und Gewicht des Verdachts) in `StPO.AntragEinstellung`, die Gründe für die Fortführung in `StPO.AntragFortfuehrung`.
* Die Frist der Behörde, wenn sie nicht verständigt wurde oder eine Begründung verlangt (`StPO.AntragFortfuehrung.opferFristEnde`).
* Welche Diversion bei Jugendlichen im Einzelfall passt (§§ 7 und 8 JGG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 201 bis 205 FinStrG (Sperrfrist für den Einstellungsantrag, Einstellung wegen Unzuständigkeit, Diversion, Fortführung und Verfolgung auf Antrag der Finanzstrafbehörde), VfGH G 241/2017, VwGH Ra 2023/13/0118 | `einstellungsantrag_sperre_beispiele`, `einstellung_wegen_unzustaendigkeit_fuehrt_weiter`, `anhoerung_deckt_zulaessige_diversion`

namespace AustrianLawLean.FinStrG.GerichtErmittlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open Geltung (nurSeit2008 seit)

/-! ## Antrag des Beschuldigten auf Einstellung (§ 201) -/

/-- Grund des Antrags nach § 108 Abs 2 StPO. -/
inductive Antragsgrund where
  /-- Z 1: Die Tat ist nicht gerichtlich strafbar oder die Verfolgung rechtlich unzulässig. -/
  | z1
  /-- Z 2: Der Verdacht rechtfertigt die Fortsetzung nach der bisherigen Dauer nicht mehr. -/
  | z2
  deriving DecidableEq, Repr

/-- § 201: Ist der Antrag am Tag `heute` nicht mehr gesperrt? `ersterBericht`: Tag des ersten Berichts nach § 100 Abs 2 StPO an die Staatsanwaltschaft; `none`: noch keiner. Ergebnis `none`: vor 2008. -/
def antragNichtGesperrt (g : Antragsgrund) (ersterBericht : Option Datum) (heute : Datum) : Option Wertung :=
  nurSeit2008 heute <| match g, ersterBericht with
  | .z1, _ => .ja
  | .z2, none => .offen
  | .z2, some b =>
    let ende := b.plusMonate 6
    if Datum.lt heute ende then .nein else if Datum.lt ende heute then .ja else .offen

/-- **Befund:** Bericht am 24. Juni und am 31. August 2026; ohne Bericht; Z 1 ohne Sperre; Grenztag 1. Jänner 2008. -/
theorem einstellungsantrag_sperre_beispiele :
    let b : Option Datum := some ⟨2026, 6, 24⟩
    let f := antragNichtGesperrt
    f .z2 b ⟨2026, 12, 23⟩ = some .nein ∧ f .z2 b ⟨2026, 12, 24⟩ = some .offen ∧ f .z2 b ⟨2026, 12, 25⟩ = some .ja ∧ f .z1 b ⟨2026, 7, 1⟩ = some .ja ∧ f .z2 (some ⟨2026, 8, 31⟩) ⟨2027, 2, 28⟩ = some .offen ∧ f .z2 (some ⟨2026, 8, 31⟩) ⟨2027, 3, 1⟩ = some .ja ∧
    f .z2 none ⟨2026, 12, 23⟩ = some .offen ∧ f .z1 none ⟨2026, 12, 23⟩ = some .ja ∧ f .z1 none ⟨2008, 1, 1⟩ = some .ja ∧ f .z1 none ⟨2007, 12, 31⟩ = none := by
  decide

/-! ## Einstellung wegen Unzuständigkeit (§ 202) -/

/-- Was die Staatsanwaltschaft im Ermittlungsverfahren zu tun hat. -/
inductive Einstellung where
  | keine
  /-- Einstellung, weil die Gerichte nicht zuständig wären. -/
  | wegenUnzustaendigkeit
  | ausAnderemGrund
  /-- Beide Gründe liegen vor und das Gesetz reiht sie nicht (2011 bis 22. Oktober 2019). -/
  | nichtGereiht
  /-- Sie holt die Entscheidung des Gerichts über die Zuständigkeit ein (bis 2010). -/
  | gerichtEntscheidet
  deriving DecidableEq, Repr

/-- § 202 Abs 1 (`none`: vor 2008): `o` ist das nach § 53 zuständige Organ (`Zustaendigkeit.organ`), `andererGrund` ein anderer Einstellungsgrund nach § 190 StPO. -/
def einstellung (tag : Datum) (o : Zustaendigkeit.Organ) (andererGrund : Bool) : Option Einstellung :=
  nurSeit2008 tag <| if o = .gericht then (if andererGrund then .ausAnderemGrund else .keine)
  else if !seit .novelle2011 tag then .gerichtEntscheidet
  else if andererGrund && !seit .datenschutzbeschwerde2019 tag then .nichtGereiht
  else .wegenUnzustaendigkeit

/-- Beispiele und Grenztage 1. Jänner 2008, 1. Jänner 2011 und 23. Oktober 2019. -/
theorem finstrg_einstellung202_beispiele :
    let t : Datum := ⟨2026, 12, 24⟩
    einstellung t .gericht false = some .keine ∧ einstellung t .gericht true = some .ausAnderemGrund ∧ einstellung t .spruchsenatWertbetrag false = some .wegenUnzustaendigkeit ∧ einstellung t .spruchsenatWertbetrag true = some .wegenUnzustaendigkeit ∧
    einstellung ⟨2019, 10, 23⟩ .spruchsenatWertbetrag true = some .wegenUnzustaendigkeit ∧ einstellung ⟨2019, 10, 22⟩ .spruchsenatWertbetrag true = some .nichtGereiht ∧ einstellung ⟨2019, 10, 22⟩ .spruchsenatWertbetrag false = some .wegenUnzustaendigkeit ∧ einstellung ⟨2011, 1, 1⟩ .spruchsenatWertbetrag false = some .wegenUnzustaendigkeit ∧ einstellung ⟨2010, 12, 31⟩ .spruchsenatWertbetrag true = some .gerichtEntscheidet ∧
    einstellung ⟨2008, 1, 1⟩ .spruchsenatWertbetrag false = some .gerichtEntscheidet ∧ einstellung ⟨2007, 12, 31⟩ .spruchsenatWertbetrag false = none := by
  decide

/-- **Befund:** 140 000 Euro hinterzogene Umsatzsteuer: Das Gericht ist nicht zuständig. Auch wenn der Verdacht nicht reicht, wird wegen Unzuständigkeit eingestellt, und die Finanzstrafbehörde setzt fort. Bei 160 000 Euro und demselben Verdacht wird aus dem anderen Grund eingestellt; was dann für die Behörde gilt, nennt § 54 nicht. -/
theorem einstellung_wegen_unzustaendigkeit_fuehrt_weiter :
    let v : Zustaendigkeit.Vergehen := ⟨14000000, true, .sonstige, false, true, false⟩
    einstellung ⟨2026, 12, 24⟩ (Zustaendigkeit.organ v [v] true false) true = some .wegenUnzustaendigkeit ∧ Verfahrensgrundsaetze.folgeFuerBehoerde .einstellung202 = .fortzusetzen ∧
    einstellung ⟨2026, 12, 24⟩ (Zustaendigkeit.organ { v with wertCent := 16000000 } [{ v with wertCent := 16000000 }] true false) true = some .ausAnderemGrund ∧ Verfahrensgrundsaetze.folgeFuerBehoerde .andereEinstellungStaatsanwaltschaft = .offen := by
  decide

/-! ## Diversion (§§ 202a, 203) -/

/-- Formen der Diversion nach der StPO. -/
inductive Diversionsart where
  /-- § 200 StPO. -/
  | geldbetrag
  /-- § 201 StPO. -/
  | gemeinnuetzigeLeistungen
  /-- § 203 StPO. -/
  | probezeit
  /-- § 204 StPO. -/
  | tatausgleich
  deriving DecidableEq, Repr

/-- §§ 203 und 24 Abs 1, vor 2016 § 198 Abs 2 Z 1 StPO mit § 196a: Kommt diese Diversion in Betracht? `ja` heißt nur, dass sie nicht von vornherein ausgeschlossen ist; die Voraussetzungen stehen im JGG und in der StPO. Jugendstrafsachen vor 2016 `offen`. `none`: vor 2008. -/
def diversionOffen (tag : Datum) (jugendstrafsache : Bool) (a : Diversionsart) : Option Wertung :=
  nurSeit2008 tag <| if !jugendstrafsache then .nein else if seit .grobeFahrlaessigkeit2016 tag then Wertung.ofBool (decide (a ≠ .tatausgleich)) else .offen

/-- § 202a: Ist die Finanzstrafbehörde vor der Mitteilung an den Beschuldigten zu hören? -/
def anzuhoeren : Diversionsart → Bool
  | .geldbetrag | .gemeinnuetzigeLeistungen | .probezeit => true
  | .tatausgleich => false

/-- Beispiele und Grenztage 1. Jänner 2008 und 2016. -/
theorem finstrg_diversion_beispiele :
    let t : Datum := ⟨2026, 12, 24⟩
    diversionOffen t false .geldbetrag = some .nein ∧ diversionOffen t true .geldbetrag = some .ja ∧ diversionOffen t true .tatausgleich = some .nein ∧ diversionOffen t true .probezeit = some .ja ∧ diversionOffen ⟨2015, 12, 31⟩ false .probezeit = some .nein ∧
    diversionOffen ⟨2016, 1, 1⟩ true .probezeit = some .ja ∧ diversionOffen ⟨2015, 12, 31⟩ true .probezeit = some .offen ∧ diversionOffen ⟨2008, 1, 1⟩ false .probezeit = some .nein ∧ diversionOffen ⟨2007, 12, 31⟩ false .probezeit = none := by
  decide

/-- **Befund:** Die Behörde ist genau zu den Formen zu hören, die in Jugendstrafsachen möglich sind. -/
theorem anhoerung_deckt_zulaessige_diversion (a : Diversionsart) : (diversionOffen ⟨2026, 12, 24⟩ true a = some .ja) ↔ anzuhoeren a = true := by
  cases a <;> decide

/-! ## Antrag der Finanzstrafbehörde (§ 205) -/

/-- Wie die Staatsanwaltschaft die Sache beendet hat. -/
inductive Erledigung where
  /-- Sie hat aus rechtlichen Gründen kein Ermittlungsverfahren eingeleitet (§ 197a Abs 1 erster Fall StPO). -/
  | absehenRechtlich
  /-- Sie hat keinen Anfangsverdacht gesehen (§ 197a Abs 1 zweiter Fall StPO). -/
  | absehenOhneAnfangsverdacht
  /-- Sie hat das Ermittlungsverfahren eingestellt. -/
  | eingestellt
  deriving DecidableEq, Repr

/-- Anträge der Finanzstrafbehörde. -/
inductive Antrag where
  /-- § 197c StPO. -/
  | verfolgung
  /-- § 195 StPO. -/
  | fortfuehrung
  deriving DecidableEq, Repr

/-- § 205 Satz 1 und 2: Kann die Finanzstrafbehörde diesen Antrag stellen? Den Antrag auf Verfolgung gibt es seit 1. Jänner 2025. `none`: vor 2008. -/
def antragsberechtigt (tag : Datum) (e : Erledigung) (a : Antrag) : Option Wertung :=
  nurSeit2008 tag <| match e, a with
  | .eingestellt, .fortfuehrung => .ja
  | .absehenRechtlich, .verfolgung => Wertung.ofBool (seit .sprachbehindert2025 tag)
  | .absehenOhneAnfangsverdacht, .verfolgung => if seit .sprachbehindert2025 tag then .offen else .nein
  | _, _ => .nein

/-- Letzter Tag für den Antrag nach der Verständigung: 14 Tage, wie beim Opfer (§ 195 Abs 2 und § 84 Abs 1 Z 5 StPO). `none`: vor 2008. -/
def antragBis (k : Fristkalender) (verstaendigt : Datum) : Option Datum := nurSeit2008 verstaendigt <| Datum.ofTag (StPO.Fristberechnung84.fristende k verstaendigt.toTag 14)

/-- Seit 2008 ist der letzte Tag derselbe, den die StPO für das verständigte Opfer ergibt. -/
theorem antragBis_wie_opfer (k : Fristkalender) (v e : { d : Datum // d.gueltig = true }) (h : seit .auslieferung2008 v.val = true) :
    (StPO.AntragFortfuehrung.opferFristEnde k (.verstaendigung v) e).map (fun x => Datum.ofTag x.frueh) = antragBis k v.val := by
  simp only [antragBis, nurSeit2008, h]; rfl

/-- § 205 Satz 3: Pauschalkostenbeitrag in Cent, wenn der Antrag zurück- oder abgewiesen wird. `none`: vor 2011. -/
def pauschalkostenbeitrag (tag : Datum) (finanzstrafbehoerde : Bool) : Option Nat :=
  if !seit .novelle2011 tag then none
  else some (if finanzstrafbehoerde && seit .novelle2012 tag then 0 else StPO.AntragFortfuehrung.pauschalkostenbeitragCent .abweisung .opfer false)

/-- Beispiele zu jeder Erledigung und jedem Antrag, Grenztage, Frist über Weihnachten. -/
theorem finanzstrafbehoerde_antrag_beispiele :
    let t : Datum := ⟨2026, 12, 24⟩
    antragsberechtigt t .eingestellt .fortfuehrung = some .ja ∧ antragsberechtigt t .eingestellt .verfolgung = some .nein ∧ antragsberechtigt t .absehenRechtlich .verfolgung = some .ja ∧ antragsberechtigt t .absehenRechtlich .fortfuehrung = some .nein ∧ antragsberechtigt t .absehenOhneAnfangsverdacht .verfolgung = some .offen ∧
    antragsberechtigt t .absehenOhneAnfangsverdacht .fortfuehrung = some .nein ∧ antragsberechtigt ⟨2025, 1, 1⟩ .absehenRechtlich .verfolgung = some .ja ∧ antragsberechtigt ⟨2024, 12, 31⟩ .absehenRechtlich .verfolgung = some .nein ∧ antragsberechtigt ⟨2024, 12, 31⟩ .absehenOhneAnfangsverdacht .verfolgung = some .nein ∧
    antragsberechtigt ⟨2007, 12, 31⟩ .eingestellt .fortfuehrung = none ∧ antragBis kalender2026 ⟨2026, 12, 9⟩ = some ⟨2026, 12, 23⟩ ∧ antragBis kalender2026 ⟨2026, 12, 11⟩ = some ⟨2026, 12, 28⟩ ∧ antragBis kalender2026 ⟨2007, 12, 31⟩ = none ∧
    pauschalkostenbeitrag t true = some 0 ∧ pauschalkostenbeitrag t false = some 9000 ∧ pauschalkostenbeitrag ⟨2012, 12, 15⟩ true = some 0 ∧ pauschalkostenbeitrag ⟨2012, 12, 14⟩ true = some 9000 ∧ pauschalkostenbeitrag ⟨2011, 1, 1⟩ true = some 9000 ∧ pauschalkostenbeitrag ⟨2010, 12, 31⟩ true = none := by
  decide +kernel

end AustrianLawLean.FinStrG.GerichtErmittlung
