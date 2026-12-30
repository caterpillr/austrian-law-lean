import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oberösterreichisches Bautechnikgesetz 2013: Mindestabstand zu den Grenzen (§ 40, § 41 Abs 1 und 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Fassung am 30. Dezember 2026 (Gesetzesnummer 20000726). § 40 (`LOO40022295`) und
§ 41 (`LOO40022296`) gelten in dieser Fassung ab dem 1. September 2021. Die früheren Fassungen (1. Juli 2013 bis 31. August 2021,
und die Zwischenfassungen von 2018 und 2021) sind nicht gelesen: vor dem 1. September 2021 ist jede
Antwort `offen`. Im Modell gilt § 40 Z 1 ab dem Zeitpunkt des Vorhabens, nicht der Baubeginn.

Zitate (wörtlich):
* **§ 40 Z 1 Satz 1:** „Beim Neu- und Zubau von Gebäuden ist, sofern sich aus den folgenden Ziffern nichts anderes ergibt, zu den
  Bauplatz- oder Nachbargrundgrenzen ein Mindestabstand, gemessen von der fertigen Außenwand, von 3 m einzuhalten.“
* **§ 40 Z 1 Satz 2:** „Bei Gebäudeteilen, die höher als 9 m sind, muss der Abstand wenigstens ein Drittel ihrer Höhe betragen.“
* **§ 40 Z 3:** „Bei Gebäuden mit einem Fluchtniveau von mehr als 22 m oder einer allseitigen Traufenhöhe von mehr als 25 m über dem
  angrenzenden künftigen Gelände muss der Abstand die Hälfte ihrer Höhe betragen.“
* **§ 40 Z 6 Satz 1:** „Die Höhe des jeweiligen Bauwerksteils ist vom jeweils nächstgelegenen Punkt des natürlichen Geländes an der
  dem jeweiligen Abstand zugeordneten Bauplatz- oder Nachbargrundgrenze zu messen.“
* **§ 41 Abs 1 Z 5 lit c:** „darf 15 m nicht überschreiten“; **lit e:** „darf 7 m nicht überschreiten“; **lit d:** „darf 3 m über dem
  Erdgeschoßfußboden nicht überschreiten“.

## Annahmen und Lesarten

1. **Z 3 und die 3 m der Z 1.** Der Wortlaut von Z 1 beginnt mit „sofern sich aus den folgenden Ziffern nichts anderes ergibt“. Ist der
   Tatbestand von Z 3 erfüllt, muss der Abstand die Hälfte der Höhe betragen; die 3 m der Z 1 bleiben als Untergrenze stehen (Lesart: Z 3
   ergibt nichts anderes zu den 3 m, sie hebt nur das Maß an). „ihrer Höhe“ in Z 3 kann die Höhe des Gebäudes oder des Gebäudeteils meinen.
   Darum sind beide Höhen Eingaben (`gebaeudeHoeheCm`, `hoeheCm`); gehen die Lesarten auseinander oder ist der Teil höher als das Gebäude
   (unmögliche Eingabe), ist das Ergebnis `offen`.
2. **Fluchtniveau.** Das Gesetz erklärt den Begriff „Fluchtniveau“ nicht. Der Tatbestand ist eine Tatsache, die der Eingabe
   `hochhausTatbestand` zugrunde liegt (nach den Plänen), nicht eine Auslegung.
3. **Höhe und Abstand** sind in cm eingegeben (ganze Zahlen). Die Grenze liegt bei höher als 9 m (900 cm nicht erreicht, 901 cm
   erreicht). Ein Drittel der Höhe steht als Ungleichung `3 · Abstand ≥ Höhe` und wird nicht gerundet.
3a. **Vorhabensart.** Z 1 gilt nur beim Neu- und Zubau. Andere Änderungen sind `offen`, nicht `unterschritten` (Eingabe `neuOderZubau`).
3b. **Schutzdach und weitere Ausnahmen.** Schutzdächer (§ 40 Z 2, eigener Abstand 2 m) und die Ausnahmen des § 41 Abs 1 Z 4 (Gewässer) und
   Z 4a (Alm) sind nicht modelliert: liegt eines davon vor (Eingabe), ist das Ergebnis `offen`, wenn der Abstand nicht reicht.
3c. **Größerer Abstand aus Brandschutz (§ 40 Z 4).** Z 4 ist keine Ausnahme: Die Baubehörde kann auf Grund von Gutachten größere Abstände
   vorschreiben. Ist das geschehen (Eingabe `groessererAbstandVorgeschrieben`), sagt das Modell weder `eingehalten` noch
   `keinAbstandNoetig`, sondern `offen`, weil es den vorgeschriebenen Wert nicht kennt.
3d. **Bauerleichterungen (§ 53 Abs 3).** Bei Zubauten und Änderungen von Anlagen, die am 1. Juli 2013 schon bestanden, kann die Baubehörde
   im Einzelfall weitere Ausnahmen zulassen. Das Modell kennt diese Bescheide nicht; `unterschritten` gilt vorbehaltlich einer solchen
   Ausnahme.
3e. **Geltungsbereich (§ 1 Abs 3).** Vorausgesetzt ist, dass für das Vorhaben auch die Oö. Bauordnung 1994 gilt.
4. **Bebauungsplan.** Legt er etwas anderes fest, ist das Ergebnis `offen` (`bebauungsplanRegelt`), auch wenn die Zahlen des Gesetzes
   reichen würden: der Plan kann mehr verlangen (Z 4 und Festlegung nach § 40).
5. **Unterschreitungen nach § 41 Abs 2** (Keller, Außenwandverputz, Erker, Balkone, Vordächer) und die Aufstockung nach § 41 Abs 1 Z 6
   sind nicht modelliert. Liegt ein solcher Bauteil im Abstand oder ist die Aufstockung gegeben, bleibt das Ergebnis `offen`, sofern
   der Abstand nicht schon reicht.
6. **Abstand zu öffentlichen Verkehrsflächen und Bahnanlagen** (Z 5, Z 5a) ist nicht modelliert: das Modell beantwortet nur den
   Abstand zu Bauplatz- und Nachbargrundgrenzen.
7. **Grundteilung** (§ 40 Z 7) ist nicht modelliert.

## Geltungsbeginn

Das Gesetz trat am 1. Juli 2013 in Kraft (§ 88 Abs 1) und löste das Oö. Bautechnikgesetz 1994 ab. Auf Sachverhalte, die sich vor
diesem Tag ereignet haben, bleibt das alte Gesetz anzuwenden (§ 88 Abs 2); für sie antwortet das Modell `offen`. § 40 trägt die
Anmerkung LGBl. Nr. 56/2021, § 41 die Anmerkungen LGBl. Nr. 32/2018, 125/2020 und 56/2021. Die Übergangsbestimmungen dieser Novellen
stehen nicht im Gesetzestext und sind nicht gelesen; darum gilt die Antwort erst ab dem 1. September 2021 (`fassungBeginn`). Der
Stichtag ist der Tag, an dem das Vorhaben beurteilt wird; die Frage, ob bei einem Verfahren der Tag der Einreichung oder der
Bewilligung zählt, ist nicht entschieden (Lesart: der Aufrufer wählt den Tag).

## Rechtsprechung

Abfrage im RIS am 29. Dezember 2026 nach dem Stichwort ‚Bautechnikgesetz‘ bei VwGH und LVwG, in Rechtssätzen und in Entscheidungstexten:
je 0 Treffer; Rechtssätze zu ‚Oö. Bautechnikgesetz 2013 Abstand‘ ebenfalls 0. Im Zwischenspeicher liegen Entscheidungen zur Oö.
Bauordnung 1994 (§ 31 Abs 4 zur Gebäudehöhe, §§ 24 und 25 zu Antennen); sie betreffen dieses Gesetz nicht und sind nicht übertragen.

## Befunde

* Eine Ausnahme nach § 41 Abs 1 Z 5 hängt an sechs Voraussetzungen zugleich. Schon eine nicht erfüllte Voraussetzung nimmt die
  Ausnahme weg; dann gilt die Regel des § 40 (`z5Erfuellt`), andere Ausnahmen bleiben davon unberührt.
* Die Ausnahmen nach Z 1 (geschlossen bebautes Gebiet) und Z 2 (widmungsneutral) sind Wertungen; fehlt die Feststellung, ist das
  Ergebnis `offen` und nicht `unterschritten` (`ausnahme`).

## Nicht modelliert

* § 41 Abs 1 Z 4 und Z 4a (Gewässer, Almgebäude; Eingabe `weitereAusnahmen`, Ergebnis offen), Z 6 (Aufstockung: eigene Eingabe,
  Ergebnis offen); § 41 Abs 2 (Unterschreitungen für Bauteile); § 41 Abs 3 bis 7 (Bebauungsplan, Vorbauten, Überbauung von Verkehrsflächen).
* § 40 Z 2 (Schutzdächer, eigener Mindestabstand 2 m; Eingabe `schutzdach`, Ergebnis offen), Z 5, Z 5a, Z 7; die Höhe eines nach Z 4
  vorgeschriebenen größeren Abstands.
* § 53 Abs 1 bis 4 (Bauerleichterungen, siehe Annahme 3d).
-/

namespace AustrianLawLean.OoeBauTG.Abstaende

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Fassung von § 40 und § 41 (1. September 2021). Davor antwortet das Modell `offen`. -/
def fassungBeginn : Datum := ⟨2021, 9, 1⟩

/-- Ergebnis der Abstandsfrage zu den Bauplatz- und Nachbargrundgrenzen. -/
inductive Ergebnis where
  /-- Der Mindestabstand nach § 40 Z 1 oder Z 3 wird eingehalten. -/
  | eingehalten
  /-- Der Mindestabstand wird unterschritten, und keine Ausnahme nach § 41 Abs 1 ist gegeben (bei feststehenden Tatsachen). -/
  | unterschritten
  /-- Eine Ausnahme nach § 41 Abs 1 greift, das Gebäude ist nicht an den Mindestabstand gebunden. -/
  | keinAbstandNoetig
  /-- Die Antwort ist offen, siehe die Lesarten im Dateikopf. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Tatsachen eines Vorhabens für die Abstandsfrage. Jedes Feld ist eine Eingabe ohne Voreinstellung. -/
structure Vorhaben where
  /-- Stichtag: Tag, an dem das Vorhaben beurteilt wird (Lesart: der Aufrufer wählt den Tag, siehe „Geltungsbeginn“). -/
  stichtag : Datum
  /-- Ein Bebauungsplan legt etwas anderes fest (§ 40 und § 41 Abs 1: „Soweit der Bebauungsplan nichts anderes festlegt“). -/
  bebauungsplanRegelt : Bool
  /-- Neubau oder Zubau (§ 40 Z 1: „Beim Neu- und Zubau“); bei anderen Änderungen `false`. -/
  neuOderZubau : Bool
  /-- Ein Schutzdach ist betroffen (§ 40 Z 2, eigener Mindestabstand 2 m; nicht modelliert). -/
  schutzdach : Bool
  /-- Weitere Ausnahmen nach § 41 Abs 1 Z 4 und 4a (Gewässer, Alm) liegen vor (nicht modelliert). -/
  weitereAusnahmen : Bool
  /-- Die Baubehörde hat nach § 40 Z 4 (Brandschutz) einen größeren Abstand vorgeschrieben. -/
  groessererAbstandVorgeschrieben : Bool
  /-- Höhe des Gebäudeteils in cm, nach § 40 Z 6 gemessen (Ausgangspunkt: nächster Punkt des natürlichen Geländes an der Grenze). -/
  hoeheCm : Nat
  /-- Abstand der fertigen Außenwand zur Nachbargrundgrenze in cm (§ 40 Z 1). -/
  abstandCm : Nat
  /-- Fluchtniveau über 22 m oder allseitige Traufenhöhe über 25 m (§ 40 Z 3), nach den Plänen festgestellt. -/
  hochhausTatbestand : Bool
  /-- Höhe des ganzen Gebäudes in cm, nach § 40 Z 6 gemessen; wird nur bei `hochhausTatbestand` gelesen (Z 3 „ihrer Höhe“). -/
  gebaeudeHoeheCm : Nat
  /-- Ein Bauteil nach § 41 Abs 2 (Keller, Verputz, Erker, Balkon und dergleichen) liegt im Abstand. -/
  unterschreitungAbs2 : Bool
  /-- Aufstockung eines Altbestands nach § 41 Abs 1 Z 6. -/
  aufstockung : Bool
  /-- Gebäude innerhalb eines geschlossen bebauten Gebiets (§ 41 Abs 1 Z 1, § 2 Z 13). -/
  geschlossenBebaut : Wertung
  /-- Gebäude gegenüber öffentlichen Erholungsflächen (§ 41 Abs 1 Z 3). -/
  gegenErholungsflaeche : Bool
  /-- Widmungsneutral im Sinn des § 37a ROG 1994 (§ 41 Abs 1 Z 2). -/
  widmungsneutral : Wertung
  /-- Bebaute Fläche in cm² (§ 41 Abs 1 Z 2: bis 50 m²). -/
  flaecheCm2 : Nat
  /-- Länge der dem Nachbargrundstück zugewandten Seite in cm, einschließlich Dachvorsprünge (§ 41 Abs 1 Z 2: 15 m). -/
  seiteCm : Nat
  /-- Die Räume im Abstand dienen betrieblichen Zwecken oder der Tierhaltung (§ 41 Abs 1 Z 5 lit a). -/
  betriebOderTiere : Bool
  /-- Tür, Fenster oder Verglasung in einer Außenwand unter 2 m Abstand zur Nachbargrenze, ohne Gewächshäuser (§ 41 Abs 1 Z 5 lit b). -/
  oeffnungUnter2m : Bool
  /-- Tür oder Fenster in einer anschließenden Außenwand unter 1 m Abstand, ohne Einfahrten, Garagentore und Loggien (§ 41 Abs 1 Z 5 lit b). -/
  anschlussOeffnungUnter1m : Bool
  /-- Summe der den Nachbargrundstücken zugewandten Längen im Abstand in cm, über alle Nachbarseiten (§ 41 Abs 1 Z 5 lit c). -/
  laengeSummeCm : Nat
  /-- Traufenhöhe über dem Erdgeschoßfußboden in cm (§ 41 Abs 1 Z 5 lit d; liegt der einzige Fußboden unter dem künftigen Gelände, über dem
  höchsten angeschnittenen künftigen Gelände gemessen). -/
  traufeCm : Nat
  /-- Gesamthöhe in cm (§ 41 Abs 1 Z 5 lit e; § 40 Z 6 gilt sinngemäß). -/
  gesamthoeheCm : Nat
  /-- Mansarddach im Abstand (§ 41 Abs 1 Z 5 lit e: unzulässig). -/
  mansarddach : Bool
  /-- Höhe des dem Nachbargrundstück zugewandten Firstes eines Pultdachs in cm (§ 41 Abs 1 Z 5 lit f); `none`, wenn kein solches
  Pultdach besteht. -/
  pultdachFirstCm : Option Nat

/-- § 40 Z 3 für eine Höhe: die Hälfte der Höhe und mindestens 3 m.

@key 20000726/p40/z3 -/
def hochhausReichtBei (abstandCm hoeheCm : Nat) : Bool :=
  decide (300 ≤ abstandCm) && decide (hoeheCm ≤ 2 * abstandCm)

/-- § 40 Z 1 und Z 3: reicht der Abstand, ohne Ausnahme? Im Hochhauszweig werden beide Lesarten von „ihrer Höhe“ (Gebäude oder Teil)
    gerechnet; gehen sie auseinander oder ist der Teil höher als das Gebäude, ist die Antwort `offen`.

@key 20000726/p40/z1/satz1
@key 20000726/p40/z1/satz2 -/
def mindestabstandReicht (v : Vorhaben) : Wertung :=
  if v.hochhausTatbestand then
    if v.gebaeudeHoeheCm < v.hoeheCm then .offen
    else if hochhausReichtBei v.abstandCm v.hoeheCm = hochhausReichtBei v.abstandCm v.gebaeudeHoeheCm then
      Wertung.ofBool (hochhausReichtBei v.abstandCm v.hoeheCm)
    else .offen
  else
    Wertung.ofBool (decide (300 ≤ v.abstandCm) && (decide (v.hoeheCm ≤ 900) || decide (v.hoeheCm ≤ 3 * v.abstandCm)))

/-- § 41 Abs 1 Z 5 lit a bis f: alle Voraussetzungen zugleich („unter folgenden Voraussetzungen“, Schlussteil).

@key 20000726/p41/abs1/z5 -/
def z5Erfuellt (v : Vorhaben) : Bool :=
  decide (0 < v.laengeSummeCm) && !v.betriebOderTiere && !v.oeffnungUnter2m && !v.anschlussOeffnungUnter1m
    && decide (v.laengeSummeCm ≤ 1500) && decide (v.traufeCm ≤ 300)
    && decide (v.gesamthoeheCm ≤ 700) && !v.mansarddach
    && (match v.pultdachFirstCm with
        | none => true
        | some f => decide (f ≤ 300))

/-- § 41 Abs 1 Z 2: die Maße müssen stimmen; sonst hilft die Wertung nicht.

@key 20000726/p41/abs1/z2 -/
def widmungsneutralMasse (v : Vorhaben) : Wertung :=
  if decide (v.flaecheCm2 ≤ 500000) && decide (v.seiteCm ≤ 1500) then v.widmungsneutral else .nein

/-- Die Ausnahmen nach § 41 Abs 1 (Z 1, Z 2, Z 3, Z 5) zusammen. Ein sicheres „ja“ genügt; ein `offen` bleibt `offen`, wenn kein
    „ja“ gesichert ist.

@key 20000726/p41/abs1/z1
@key 20000726/p41/abs1/z3 -/
def ausnahme (v : Vorhaben) : Wertung :=
  if v.gegenErholungsflaeche || z5Erfuellt v then .ja
  else Wertung.oder v.geschlossenBebaut (widmungsneutralMasse v)

/-- Das Ergebnis für den Abstand zu den Bauplatz- und Nachbargrenzen.

    Reihenfolge: Fassung vor dem 1. September 2021 und ein Bebauungsplan geben `offen`. Reicht der Abstand nach § 40 Z 1 und Z 3,
    ist das Ergebnis `eingehalten`. Sonst entscheiden die Ausnahmen: ein `ja` gibt `keinAbstandNoetig`, ein `nein` gibt
    `unterschritten`, und ein `offen` (oder ein Bauteil nach § 41 Abs 2, eine Aufstockung) gibt `offen`. Ein nach § 40 Z 4
    vorgeschriebener größerer Abstand lässt weder `eingehalten` noch `keinAbstandNoetig` zu.

@key 20000726/p40/t1/satz1
@key 20000726/p40/z4/satz1
@key 20000726/p41/abs1/satz1
@nicht-modelliert 20000726/p40/z2: Schutzdächer haben einen eigenen Abstand (2 m, Höhenregel); die Eingabe `schutzdach` gibt `offen`
@nicht-modelliert 20000726/p40/z4/satz2: Gutachten als Voraussetzung der Vorschreibung prüft das Modell nicht; die Vorschreibung ist Eingabe
@nicht-modelliert 20000726/p40/z5, 20000726/p40/z5a: Abstände zu Verkehrsflächen und Bahnanlagen folgen aus Straßen-, Eisenbahn- und Seilbahnrecht
@nicht-modelliert 20000726/p40/z6: Messung der Höhe vom Gelände ist Sachverhalt; die gemessene Höhe ist Eingabe
@nicht-modelliert 20000726/p40/z7: Grundteilung nach § 9 Oö. BauO 1994 hängt am künftigen Grundstückszuschnitt, nicht an der Lage des Vorhabens
@nicht-modelliert 20000726/p40/s1: nur die Anmerkung zur Kundmachung
@nicht-modelliert 20000726/p41/abs1/z4, 20000726/p41/abs1/z4a: Gewässerbauten und Almgebäude als Eingabe `weitereAusnahmen` (Ergebnis `offen`)
@nicht-modelliert 20000726/p41/abs1/z6: Aufstockung von Altbestand hängt an der Rechtslage vor 1976; Eingabe `aufstockung` (Ergebnis `offen`)
@nicht-modelliert 20000726/p41/abs1/s1: nur die Anmerkung zur Kundmachung
@nicht-modelliert 20000726/p41/abs2: Unterschreitungen durch Bauteile; Eingabe `unterschreitungAbs2` (Ergebnis `offen`)
@nicht-modelliert 20000726/p41/abs3, 20000726/p41/abs4: Bebauungsplanabstände und Vorbauten über Fluchtlinien betreffen andere Grenzen als die hier gefragten
@nicht-modelliert 20000726/p41/abs5, 20000726/p41/abs6, 20000726/p41/abs7, 20000726/p41/abs8: Überbauung von Verkehrsflächen und Gewässern, keine Frage des Abstands zur Nachbargrenze -/
def ergebnis (v : Vorhaben) : Ergebnis :=
  if v.stichtag.lt fassungBeginn then .offen
  else if v.bebauungsplanRegelt then .offen
  else if !v.neuOderZubau || v.schutzdach then .offen
  else if mindestabstandReicht v = .ja then (if v.groessererAbstandVorgeschrieben then .offen else .eingehalten)
  else if v.unterschreitungAbs2 || v.aufstockung || v.weitereAusnahmen then .offen
  else match ausnahme v with
    | .ja => if v.groessererAbstandVorgeschrieben then .offen else .keinAbstandNoetig
    | .nein => if mindestabstandReicht v = .offen then .offen else .unterschritten
    | .offen => .offen

/-- Muster: ein freistehendes Wohnhaus, Tag im Geltungsbereich, kein Bebauungsplan, keine Ausnahme. Die Werte sind nur Beispiele. -/
def muster : Vorhaben :=
  { stichtag := ⟨2026, 6, 1⟩, bebauungsplanRegelt := false, neuOderZubau := true, schutzdach := false,
    weitereAusnahmen := false, groessererAbstandVorgeschrieben := false, hoeheCm := 800, abstandCm := 300, hochhausTatbestand := false,
    gebaeudeHoeheCm := 800, unterschreitungAbs2 := false, aufstockung := false, geschlossenBebaut := .nein, gegenErholungsflaeche := false,
    widmungsneutral := .nein, flaecheCm2 := 0, seiteCm := 0, betriebOderTiere := false, oeffnungUnter2m := false,
    anschlussOeffnungUnter1m := false, laengeSummeCm := 0, traufeCm := 0, gesamthoeheCm := 0, mansarddach := false,
    pultdachFirstCm := none }

example : hochhausReichtBei 300 600 = true ∧ hochhausReichtBei 299 500 = false := by decide

/-! ## Sätze -/

/-- **Nicht-Leerheit (§ 40 Z 4):** Hat die Behörde einen größeren Abstand vorgeschrieben, genügen 3 m nicht sicher. -/
example : ergebnis { muster with groessererAbstandVorgeschrieben := true } = .offen := by decide

/-- **Satz (Drittelregel):** Über 9 m Höhe reicht der Abstand genau dann, wenn er ein Drittel der Höhe erreicht (Z 1 Satz 2). -/
theorem ooe_drittel_genau (v : Vorhaben) (h : v.hochhausTatbestand = false) (hoch : 900 < v.hoeheCm) (ab : 300 ≤ v.abstandCm) :
    mindestabstandReicht v = .ja ↔ v.hoeheCm ≤ 3 * v.abstandCm := by
  have hn : ¬ v.hoeheCm ≤ 900 := by omega
  by_cases hx : v.hoeheCm ≤ 3 * v.abstandCm <;> simp [mindestabstandReicht, h, ab, hn, hx, Wertung.ofBool]

/-- **Satz (Grenze 9 m):** Bis 9 m Höhe genügt der Mindestabstand von 3 m allein (ein Drittel von höchstens 9 m ist höchstens 3 m). -/
theorem bis_neun_meter_drei_meter (v : Vorhaben) (h : v.hochhausTatbestand = false) (hoch : v.hoeheCm ≤ 900)
    (ab : 300 ≤ v.abstandCm) : mindestabstandReicht v = .ja := by
  simp [mindestabstandReicht, h, ab, hoch, Wertung.ofBool]

/-- **Satz (Vor dem Stichtag):** Vor dem 1. September 2021 gibt das Modell `offen`. -/
theorem ooe_vor_fassung_offen (v : Vorhaben) (h : v.stichtag.lt fassungBeginn = true) : ergebnis v = .offen := by
  simp [ergebnis, h]

/-- **Satz (Ausnahme Z 5 bricht bei der Gesamthöhe):** Eine Gesamthöhe über 7 m nimmt die Ausnahme nach Z 5 lit e weg. -/
theorem z5_gesamthoehe_grenze (v : Vorhaben) (h : 700 < v.gesamthoeheCm) : z5Erfuellt v = false := by
  have hn : ¬ v.gesamthoeheCm ≤ 700 := by omega
  simp [z5Erfuellt, hn]

/-- **Nicht-Leerheit (Beispiele):** Ein 8 m hohes Haus mit 3 m Abstand hält den Mindestabstand; mit 2,90 m nicht, und keine
    Ausnahme greift. -/
example : ergebnis muster = .eingehalten := by decide
example : ergebnis { muster with abstandCm := 290 } = .unterschritten := by decide

/-- **Nicht-Leerheit (Drittelregel):** Ein 10 m hohes Gebäude braucht 3,34 m (3 · 334 ≥ 1000), 3,33 m reichen nicht. -/
example : ergebnis { muster with hoeheCm := 1000, abstandCm := 334 } = .eingehalten := by decide
example : ergebnis { muster with hoeheCm := 1000, abstandCm := 333 } = .unterschritten := by decide

/-- **Nicht-Leerheit (Fluchtniveau):** Bei einem 10 m hohen Gebäude mit mehr als 22 m Fluchtniveau-Tatbestand braucht der Abstand die
    Hälfte der Höhe, also 5 m. -/
example : ergebnis { muster with hoeheCm := 1000, gebaeudeHoeheCm := 1000, abstandCm := 400, hochhausTatbestand := true } = .unterschritten := by
  decide
example : ergebnis { muster with hoeheCm := 1000, gebaeudeHoeheCm := 1000, abstandCm := 500, hochhausTatbestand := true } = .eingehalten := by
  decide

/-- **Die 3 m gelten auch im Hochhauszweig:** Ein 4 m hoher Teil eines Gebäudes mit 2 m Abstand hält den Mindestabstand nicht, obwohl 4 m
    das Doppelte von 2 m ist. -/
theorem hochhaus_vier_meter_teil_zwei_meter_abstand :
    ergebnis { muster with hoeheCm := 400, gebaeudeHoeheCm := 3000, abstandCm := 200, hochhausTatbestand := true } = .unterschritten := by
  decide

/-- **Die Lesarten von „ihrer Höhe“ gehen auseinander:** Der Teil (4 m) verlangt 3 m, das ganze Gebäude (30 m) 15 m. Bei 4 m Abstand ist
    die Antwort offen, ab 15 m eingehalten. -/
theorem hochhaus_lesarten :
    ergebnis { muster with hoeheCm := 400, gebaeudeHoeheCm := 3000, abstandCm := 400, hochhausTatbestand := true } = .offen ∧
    ergebnis { muster with hoeheCm := 400, gebaeudeHoeheCm := 3000, abstandCm := 1499, hochhausTatbestand := true } = .offen ∧
    ergebnis { muster with hoeheCm := 400, gebaeudeHoeheCm := 3000, abstandCm := 1500, hochhausTatbestand := true } = .eingehalten := by
  decide

/-- Ein Teil, der höher als das Gebäude wäre, ist unmöglich: offen. -/
example : mindestabstandReicht { muster with hoeheCm := 1000, gebaeudeHoeheCm := 900, abstandCm := 600, hochhausTatbestand := true } = .offen := by
  decide

/-- **Nicht-Leerheit (Ausnahme Erholungsfläche):** Gegenüber einer öffentlichen Erholungsfläche ist kein Abstand nötig (Z 3 des
    § 41 Abs 1). -/
example : ergebnis { muster with abstandCm := 100, gegenErholungsflaeche := true } = .keinAbstandNoetig := by decide

/-- **Nicht-Leerheit (Ausnahme Z 5 mit allen Voraussetzungen):** Ein Gebäudeteil im Abstand mit 15 m Länge, 3 m Traufe und 7 m
    Gesamthöhe fällt unter Z 5, wenn er keine Öffnungen nahe der Grenze hat. -/
example : ergebnis { muster with abstandCm := 100, laengeSummeCm := 1500, traufeCm := 300, gesamthoeheCm := 700 } =
    .keinAbstandNoetig := by decide

/-- **Nicht-Leerheit (Z 5 scheitert an einer Voraussetzung):** Mit 15,01 m Länge gilt der Abstand. -/
example : ergebnis { muster with abstandCm := 100, laengeSummeCm := 1501, traufeCm := 300, gesamthoeheCm := 700 } =
    .unterschritten := by decide

/-- **Nicht-Leerheit (offene Lesart):** Ist das geschlossen bebaute Gebiet eine offene Wertung, bleibt das Ergebnis offen. -/
example : ergebnis { muster with abstandCm := 100, geschlossenBebaut := .offen } = .offen := by decide

/-- Jede Sperre für sich gibt `offen`: kein Neu- oder Zubau, ein Schutzdach, ein Bauteil im Abstand, eine Aufstockung. -/
example : ergebnis { muster with neuOderZubau := false } = .offen ∧ ergebnis { muster with schutzdach := true } = .offen ∧
    ergebnis { muster with abstandCm := 290, unterschreitungAbs2 := true } = .offen ∧
    ergebnis { muster with abstandCm := 290, aufstockung := true } = .offen ∧
    ergebnis { muster with abstandCm := 290, weitereAusnahmen := true } = .offen := by decide

end AustrianLawLean.OoeBauTG.Abstaende
