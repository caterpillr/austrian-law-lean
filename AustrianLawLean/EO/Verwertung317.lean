import AustrianLawLean.EO.Papiere320
import AustrianLawLean.EO.Verkauf264
import AustrianLawLean.EO.Abbruch277b
import AustrianLawLean.EO.Durchfuehrung276

/-!
# Anderweitige Verwertung gepfändeter Forderungen (§§ 317–319 EO)

Wann der Verwalter eine gepfändete Forderung auf eine andere Art verwerten darf (§ 317 Abs 1 Z 1 bis 3), wann das Gericht nach einer Überweisung auf Antrag eine andere Verwertung anordnet, wen es vorher einvernimmt und wann der Überweisungsbeschluss aufzuheben ist (§ 317 Abs 2 und 3); wie eine Forderung verkauft wird (§ 318: Verweis auf die Bestimmungen über den Verkauf beweglicher Sachen, Nennwert als Ausrufspreis, Übergabe der Urkunden, Übertragungserklärung) und wann sie nicht öffentlich versteigert werden darf (§ 319 Abs 1). Der Verweis des § 318 Satz 1 wird über `Verkauf264.freihand268`, `Durchfuehrung276.vadium276` und `Abbruch277b.uebergabe278` gerechnet, die Übertragungserklärung über `Papiere320.erklaerung323`, die Papiere und die bücherliche Sicherstellung über `Papiere320.Papier321`, `Papiere320.liegenschaft320` und `Zwangsverwaltung97.buecherlich97`, was für Vollstreckungsorgan und Verwalter gilt über `Fahrnis249.regel249b`. Das halbe Jahr der Z 2 ist ein Zeitablauf (`Grundlagen.Fristende.Fristfunktion.zeitablauf`). Ob die Gegenleistung der Z 1 nach § 309 zu beschaffen ist, ist hier eine Eingabe; `Zahlung309` verbindet sie mit § 309.

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 317 (`NOR40233837`), § 318 (`NOR40233838`), § 319 (`NOR40233839`).

Zitierte Normen außerhalb der Fassung: EO § 268 Abs 1 (`NOR40233769`, in `Verkauf264`, über `Verkauf264.freihand268`), § 276 Abs 3 (`NOR40233775`, in `Durchfuehrung276`, über `Durchfuehrung276.vadium276`), § 278 Abs 2 Satz 1 (`NOR40233780`, in `Abbruch277b`, über `Abbruch277b.uebergabe278`), § 320 Abs 1 (`NOR40233840`) und § 323 Abs 1 Satz 2 (`NOR40233843`, beide in `Papiere320`, über `Papiere320.liegenschaft320` und `Papiere320.erklaerung323`), § 321 Abs 1 (`NOR40233841`, in `Papiere320`, über `Papiere320.papier321`), § 249b Abs 1 (`NOR40233809`, in `Fahrnis249`, über `Fahrnis249.regel249b`); ZPO § 126 Abs 2 (`NOR40138482`, nur zum Vergleich in `spaeterFaellig317_feiertag`); ABGB § 902 Abs 2 (`NOR12018626`, nur im Docstring von `Zaehlung317`); frühere Fassung § 319 (`NOR12021268`), am 1. Juni 2021 abgefragt.

Zitate:
* **§ 317 EO:**
  * § 317 Abs 1 Satz 1: „Der Verwalter kann die gepfändete Forderung auf eine andere Art verwerten:“
  * § 317 Abs 1 Z 1: „wenn die Einziehung der gepfändeten Forderung wegen ihrer Abhängigkeit von einer, im Wege der Exekutionsführung nach § 309 nicht zu beschaffenden Gegenleistung des Verpflichteten mit Schwierigkeiten verbunden ist;“
  * § 317 Abs 1 Z 2: „wenn die Fälligkeit der gepfändeten Forderung durch eine dem Drittschuldner zustehende Kündigung bedingt oder für die dem Verpflichteten vorbehaltene Kündigung eine mehr als halbjährige Kündigungsfrist vereinbart ist oder überhaupt die Forderung erst nach Ablauf eines halben Jahres von der Pfändung an fällig wird;“
  * § 317 Abs 1 Z 3: „wenn nach erfolgter Überweisung zur Einziehung der Versuch der Einziehung der Forderung aus anderen Gründen als wegen Zahlungsunfähigkeit des Drittschuldners, wegen rechtskräftiger gerichtlicher Aberkennung der Forderung oder wegen Verzichtleistung des zur Einziehung ermächtigten Gläubigers (§ 311) nicht zum Ziele geführt hat, oder wenn sich einer der in Z 1 und 2 angeführten Umstände erst nach erfolgter Überweisung ergibt.“
  * § 317 Abs 2: „Wurde die Forderung einem Gläubiger überwiesen, so kann das Exekutionsgericht auf Antrag eines Gläubigers, zu dessen Gunsten die Forderung gepfändet wurde, eine andere Art der Verwertung anordnen.“
  * § 317 Abs 3 Satz 1: „Vor Beschlussfassung über den Antrag sind die übrigen Gläubiger, welche an der Forderung ein Pfandrecht erworben haben, und, wenn es ohne erhebliche Verzögerung geschehen kann, der Verpflichtete einzuvernehmen.“
  * § 317 Abs 3 Satz 2: „Wird dem Antrag Folge gegeben, so ist ein früher ergangener Überweisungsbeschluss unter Verständigung des Drittschuldners und sämtlicher übrigen Beteiligten aufzuheben.“
* **§ 318 EO:**
  * § 318 Satz 1: „Der Verkauf einer gepfändeten Forderung ist unter sinngemäßer Anwendung der Bestimmungen über den Verkauf gepfändeter beweglicher Sachen (§§ 264 bis 276, 278, 281 und 282) zu vollziehen.“
  * § 318 Satz 2: „Dabei hat der Nennwert der Forderung den Ausrufspreis zu bilden.“
  * § 318 Satz 3: „Die über die verkaufte Forderung vorhandenen Urkunden sind dem Käufer bei Erlag des Kaufpreises vom Verwalter oder von dem Vollstreckungsorgan zu übergeben.“
  * § 318 Satz 4: „Betreffs der erforderlichen schriftlichen Übertragungserklärungen haben die Bestimmungen des § 323 Abs. 1, sinngemäße Anwendung zu finden.“
* **§ 319 EO:**
  * § 319 Abs 1 Satz 1: „Eine Forderung darf nicht öffentlich versteigert werden:“
  * § 319 Abs 1 Z 1: „wenn für die Forderung ein genügende Deckung bietendes Handpfand bestellt ist;“
  * § 319 Abs 1 Z 2: „wenn die Forderung dem Verpflichteten gegen den betreibenden Gläubiger selbst zusteht und mit dem zu vollstreckenden Anspruche kompensiert werden kann;“
  * § 319 Abs 1 Z 3: „wenn die Forderung den Bezug jährlicher Renten, Unterhaltsgelder oder anderer wiederkehrender Zahlungen zum Gegenstande hat;“
  * § 319 Abs 1 Z 4: „wenn sich die Forderung auf eine Sparurkunde gründet;“
  * § 319 Abs 1 Z 5: „wenn die auf eines der im § 321 bezeichneten Papiere sich gründende Forderung einen Börsenpreis hat;“
  * § 319 Abs 1 Z 6: „wenn der Betrag der Forderung nicht mit Bestimmtheit angegeben oder der Bestand der Forderung nicht glaubhaft gemacht werden kann,“
  * § 319 Abs 1 Z 7: „wenn sie bücherlich sichergestellt ist.“
  * § 319 Abs 2: „Die Zwangsverwaltung von Forderungen ist nach § 332 durchzuführen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 317 (0 Treffer), § 318 (0 Treffer), § 319 (1 Treffer, gelesen). 0 Treffer heißt nur, dass unter dieser Abfrage nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den Treffern: keine. Rechtssätze im Wortlaut:
* § 319, OGH **RS0061782** (`ECLI:AT:OGH0002:1995:RS0061782`, 3Ob191/94; 1995-05-10): »Die Pfändung einer Geldforderung, die dem Verpflichteten gegen den betreibenden Gläubiger zusteht, durch Zweitverbot, führt noch nicht zur Tilgung der Schuld durch Aufrechnung; diese ist erst nach Überweisung der gepfändeten Geldforderung möglich.« Einordnung: Zur früheren Fassung des § 319 (`NOR12021268`), deren Abs 1 Z 2 gleich lautete. Er betrifft die Tilgung durch Aufrechnung nach der Überweisung, nicht den Ausschluss der Versteigerung; ob die Forderung ‚kompensiert werden kann‘, ist in `Forderung319` eine Wertung. Nicht als eigene Sicht modelliert.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung: Zu §§ 317 und 318 gibt es keinen Treffer, der Rechtssatz zu § 319 betrifft eine andere Frage (siehe Einordnung).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚kann … eine andere Art der Verwertung anordnen‘ (§ 317 Abs 2):** Ob das Gericht dafür einen Grund des Abs 1 Z 1 bis 3 braucht, sagt der Text nicht: `Lesart317`; `anordnung317` gibt offen, wo die Lesarten abweichen (`anordnung317_lesarten`).
* **‚nach Ablauf eines halben Jahres von der Pfändung an‘ (§ 317 Abs 1 Z 2):** Zählweise mit oder ohne den Tag der Pfändung (`Zaehlung317`), am Grenztag offen; als Zeitablauf ohne Verschiebung (`spaeterFaellig317_feiertag`). ‚mehr als halbjährige Kündigungsfrist‘ in Tagen: zwischen 182 und 184 Tagen offen (`halbjaehrig317_beispiele`).
* **‚oder wenn sich einer der in Z 1 und 2 angeführten Umstände erst nach erfolgter Überweisung ergibt‘ (§ 317 Abs 1 Z 3):** Z 1 und 2 sind an keinen Zeitpunkt gebunden; die Alternative ändert am Ergebnis von `grund317` nichts und ist keine eigene Eingabe.
* **‚§§ 264 bis 276‘ (§ 318 Satz 1):** Die eingefügten Paragraphen mit Buchstaben (264a, 272a, 274a bis 274g, 275a) liegen im Bereich und gelten mit; §§ 277, 277a (Versteigerung im Internet), 278a, 281a und 282a nennt Satz 1 nicht (`verweis318_beispiele`).
* **‚bücherlich sichergestellt‘ (§ 319 Abs 1 Z 7):** am Superädifikat nicht (Urkundenhinterlegung), am Baurecht schon (`buecherlich319`).

## Befunde

* **§ 317 Abs 2 (`anordnung317_nur_auf_antrag`):** Für alle Lesarten und Gründe ordnet das Gericht nach Überweisung ohne Antrag eines Pfandgläubigers nie eine andere Verwertung an.
* **§ 318 Satz 1 (`freihand318_wie268`, `vadium318_kein`):** Der freihändige Verkauf rechnet für alle Sachen genau wie § 268; ein Vadium ist nicht zu erlegen.
* **§ 318 Satz 3 (`urkunden318_erst_nach_erlag`):** Für alle Eingaben sind die Urkunden nur nach Erlag des ganzen Kaufpreises zu übergeben (über § 278 Abs 2 Satz 1).
* **§ 319 Abs 1 Z 5 (`boersenpreis319_freihand`):** Für alle Forderungen aus Papieren nach § 321 mit Börsenpreis ist die Versteigerung ausgeschlossen, der freihändige Verkauf nach § 268 aber geboten.
* **§ 319 Abs 1 Z 7 (`buecherlich319_wie320`):** Jede Forderung im Bereich des § 320 Abs 1 ist bücherlich sichergestellt.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Befugnis oder Rechtsfolge = ‚besteht‘; ‚auf Antrag‘ = notwendige Bedingung; ‚darf nicht‘ = ausgeschlossen; ‚kann … wenn‘ = Befugnis ohne Umkehrschluss (‚nicht geregelt‘). Bei `verwalter317` und `anordnungNach317` heißt ‚besteht‘ Befugnis, sonst Pflicht.
* Bestellung des Verwalters, Abhängigkeit von einer Gegenleistung, Kündigung, Fristen, Tage, Überweisung, Grund des Scheiterns, Antrag, Pfandrecht, Paragraph, Beträge in Cent, Urkunden und die Umstände des § 319 Abs 1 Z 2 bis 7 außer Kompensierbarkeit und Glaubhaftmachung sind Tatsachen; Beschaffbarkeit nach § 309, Schwierigkeiten, Verzögerung, genügende Deckung, Kompensierbarkeit, Glaubhaftmachung und die Erforderlichkeit der Übertragungserklärung sind Wertungen.
* Unmögliche Eingaben ergeben none: ein Nennwert oder Kaufpreis von null Cent und mehr erlegt als der Kaufpreis.

## Mutationstest

`tools/mutiere.py` mit `-j 1`. Erster Lauf: 130 Mutanten, 119 gültig, 103 getötet, 16 überlebt, 11 ungültig. Gegen die Überlebenden: die Grenzen der Kündigungsfrist in Tagen stehen jetzt in einem Baustein (`tageHalbjaehrig317`), den Wochen und Tage teilen (sieben Mutanten an der Wochengrenze waren gleichwertig, weil nur Vielfache von sieben vorkommen), mit Beispielen für 182 und 184 Tage; ein Beispiel ohne Kündigungsfrist und mit früher Fälligkeit in `z2_317_beispiele`. Zweiter voller Lauf: 118 Mutanten, 107 gültig, 99 getötet, 8 überlebt, 11 ungültig. Die acht Überlebenden sind gleichwertig:
* `z1_317`, `grund317`, `versteigerung319` (fünf Mutanten), `anordnung317`: vertauschte Argumente von `Wertung.und`, `Wertung.oder` und `Zustaendigkeit5b.beide5b`: symmetrisch.
* `freihand318`, Paragraph 268 gegen 267 und 269: alle drei liegen im Bereich des Verweises, `anwenden318` gibt für sie denselben Ausgang (`freihand318_wie268`).

`muster319` (Beispielwert) wird vom Werkzeug nicht mutiert; jedes seiner Felder ändert ein Beispiel in `versteigerung319_beispiele`.

## Nicht modelliert

* @nicht-modelliert p319/abs2: Verweis auf § 332 (Zwangsverwaltung von Forderungen); § 332 ist nicht modelliert, der Satz bestimmt nur das Verfahren und hat ohne dessen Modell keine rechenbare Folge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 317, 318, 319 EO | `anordnung317_lesarten`, `spaeterFaellig317_feiertag`, `freihand318_wie268`, `urkunden318_erst_nach_erlag`, `boersenpreis319_freihand`

namespace AustrianLawLean.EO.Verwertung317

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion Ende argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt Par)
open AustrianLawLean.EO.Zustaendigkeit5b (beide5b)
open AustrianLawLean.EO.Zwangsverwaltung97 (Gegenstand97)
open AustrianLawLean.EO.Fahrnis249 (Vollzieher249b regel249b)
open AustrianLawLean.EO.Papiere320 (Papier321 Erklaerender323)

/-! ## Gründe der anderweitigen Verwertung (§ 317 Abs 1) -/

/-- **§ 317 Abs 1 Z 1:** Ist die Einziehung wegen der Abhängigkeit von einer nicht zu beschaffenden Gegenleistung mit Schwierigkeiten verbunden? Hängt die Forderung von einer Gegenleistung des Verpflichteten ab (Tatsache), ist diese im Wege der Exekution nach § 309 zu beschaffen (Wertung, was § 309 ergibt) und ist die Einziehung darum schwierig (Wertung): `Wertung.und` aus Abhängigkeit, nicht Beschaffbarkeit und Schwierigkeiten.
    * @key p317/abs1/z1 -/
def z1_317 (abhaengig : Bool) (beschaffbar309 schwierigkeiten : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool abhaengig) (Wertung.und (Wertung.nicht beschaffbar309) schwierigkeiten)

/-- Eine Kündigungsfrist (§ 317 Abs 1 Z 2). -/
inductive Kuendigungsfrist317 where
  /-- In Monaten. -/
  | monate (n : Nat)
  /-- In Wochen. -/
  | wochen (n : Nat)
  /-- In Tagen. -/
  | tage (n : Nat)
  deriving DecidableEq, Repr

/-- **§ 317 Abs 1 Z 2 (Kündigungsfrist in Tagen):** Ist eine Frist von so vielen Tagen ‚mehr als halbjährig‘? Ein halbes Jahr hat je nach Lage 181 bis 184 Tage: bis 181 Tage `nein`, ab 185 Tagen `ja`, dazwischen `offen`. -/
def tageHalbjaehrig317 (n : Nat) : Wertung :=
  if n ≤ 181 then .nein else if 185 ≤ n then .ja else .offen

/-- **§ 317 Abs 1 Z 2 (Kündigungsfrist):** Ist die Frist ‚mehr als halbjährig‘? In Monaten: mehr als sechs. In Wochen zu sieben Tagen und in Tagen nach `tageHalbjaehrig317`. -/
def mehrAlsHalbjaehrig317 : Kuendigungsfrist317 → Wertung
  | .monate n => Wertung.ofBool (6 < n)
  | .wochen n => tageHalbjaehrig317 (7 * n)
  | .tage n => tageHalbjaehrig317 n

/-- Wie das halbe Jahr ‚von der Pfändung an‘ zu zählen ist (Wortlautfrage). -/
inductive Zaehlung317 where
  /-- Ohne den Tag der Pfändung: das halbe Jahr endet mit dem Tag, der nach seiner Zahl dem Tag der Pfändung entspricht (wie § 902 Abs 2 ABGB). -/
  | ohnePfaendungstag
  /-- Mit dem Tag der Pfändung: es endet einen Tag früher. -/
  | mitPfaendungstag
  deriving DecidableEq, Repr

/-- **§ 317 Abs 1 Z 2 (Ende des halben Jahres, eine Zählweise):** Sechs Monate nach dem Tag der Pfändung (`Datum.plusMonate`, im kürzeren Monat der letzte Tag), bei Zählung mit dem Pfändungstag einen Tag früher. Es ist ein Zeitablauf, keine Frist für eine Handlung: keine Verschiebung an Samstagen, Sonntagen und Feiertagen (`Grundlagen.Fristende.Fristfunktion.zeitablauf`). -/
def halbjahrEnde317 (z : Zaehlung317) (pfaendung : KalenderTag) : Ende :=
  let e := (pfaendung.val.plusMonate 6).toTag
  Fristfunktion.zeitablauf.ende argKalender (match z with
    | .ohnePfaendungstag => e
    | .mitPfaendungstag => e - 1)

/-- **§ 317 Abs 1 Z 2 (Fälligkeit nach einem halben Jahr, beide Zählweisen):** Wird die Forderung ‚erst nach Ablauf eines halben Jahres von der Pfändung an fällig‘? Fällig nach dem Ende (`halbjahrEnde317`): `ja`, am Ende oder davor `nein`; weichen die Zählweisen ab, `offen`. Ohne bestimmten Fälligkeitstag (`none`) `nein`. -/
def spaeterFaellig317 (pfaendung : KalenderTag) (faelligkeit : Option KalenderTag) : Wertung :=
  match faelligkeit with
  | none => .nein
  | some f =>
    let a := Wertung.nicht ((halbjahrEnde317 .ohnePfaendungstag pfaendung).rechtzeitig f.val.toTag)
    let b := Wertung.nicht ((halbjahrEnde317 .mitPfaendungstag pfaendung).rechtzeitig f.val.toTag)
    if a = b then a else .offen

/-- **§ 317 Abs 1 Z 2:** Liegt der Grund vor? Die Fälligkeit ist durch eine dem Drittschuldner zustehende Kündigung bedingt (Tatsache), oder für die dem Verpflichteten vorbehaltene Kündigung (`none`: keine) ist eine mehr als halbjährige Frist vereinbart (`mehrAlsHalbjaehrig317`), oder die Forderung wird erst nach Ablauf eines halben Jahres von der Pfändung an fällig (`spaeterFaellig317`): `Wertung.oder`.
    * @key p317/abs1/z2 -/
def z2_317 (kuendigungDrittschuldner : Bool) (frist : Option Kuendigungsfrist317) (pfaendung : KalenderTag)
    (faelligkeit : Option KalenderTag) : Wertung :=
  Wertung.oder (Wertung.ofBool kuendigungDrittschuldner)
    (Wertung.oder (match frist with
      | none => .nein
      | some f => mehrAlsHalbjaehrig317 f) (spaeterFaellig317 pfaendung faelligkeit))

/-- Warum der Versuch der Einziehung nicht zum Ziel geführt hat (§ 317 Abs 1 Z 3). -/
inductive Scheitern317 where
  /-- Zahlungsunfähigkeit des Drittschuldners. -/
  | zahlungsunfaehigkeit
  /-- Rechtskräftige gerichtliche Aberkennung der Forderung. -/
  | aberkennung
  /-- Verzicht des zur Einziehung ermächtigten Gläubigers (§ 311). -/
  | verzicht
  /-- Ein anderer Grund. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- **§ 317 Abs 1 Z 3:** Liegt der Grund vor? Nach erfolgter Überweisung zur Einziehung (Tatsache) hat der Versuch der Einziehung aus einem anderen Grund als Zahlungsunfähigkeit, Aberkennung oder Verzicht nicht zum Ziel geführt (`none`: nicht gescheitert): `ja`, sonst `nein`. Die zweite Alternative (ein Umstand der Z 1 oder 2 ergibt sich erst nach der Überweisung) ist schon in `z1_317` und `z2_317` enthalten, die an keinen Zeitpunkt gebunden sind (`grund317`).
    * @key p317/abs1/z3 -/
def z3_317 (ueberwiesen : Bool) (scheitern : Option Scheitern317) : Wertung :=
  Wertung.ofBool (ueberwiesen && scheitern == some .andererGrund)

/-- **§ 317 Abs 1 Z 1 bis 3:** Liegt einer der Gründe vor? `Wertung.oder` der drei Ziffern. -/
def grund317 (z1 z2 z3 : Wertung) : Wertung :=
  Wertung.oder z1 (Wertung.oder z2 z3)

/-- **§ 317 Abs 1 Satz 1:** Darf der Verwalter die gepfändete Forderung auf eine andere Art verwerten? Ist ein Verwalter bestellt (Tatsache) und liegt ein Grund der Z 1 bis 3 vor (`grund317`): Befugnis (‚kann‘, `folgeWenn`). Sonst sagt Satz 1 nichts.
    * @key p317/abs1/satz1 -/
def verwalter317 (verwalterBestellt : Bool) (grund : Wertung) : Ausgang :=
  if verwalterBestellt then folgeWenn grund else .nichtGeregelt

/-! ## Anordnung durch das Gericht (§ 317 Abs 2 und 3) -/

/-- Wer den Antrag nach § 317 Abs 2 stellt. -/
inductive Antragsteller317 where
  /-- Ein Gläubiger, zu dessen Gunsten die Forderung gepfändet wurde. -/
  | pfandglaeubiger
  /-- Ein anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- Ob die Anordnung nach § 317 Abs 2 einen Grund nach Abs 1 Z 1 bis 3 voraussetzt (Wortlautfrage). -/
inductive Lesart317 where
  /-- Nur aus einem Grund des Abs 1. -/
  | mitGrund
  /-- Ohne Bindung an die Gründe des Abs 1 (Abs 2 nennt keine). -/
  | ohneGrund
  deriving DecidableEq, Repr

/-- **§ 317 Abs 2 (je Lesart):** Darf das Exekutionsgericht eine andere Art der Verwertung anordnen? Wurde die Forderung einem Gläubiger überwiesen (Tatsache), ‚auf Antrag eines Gläubigers, zu dessen Gunsten die Forderung gepfändet wurde‘ (notwendige Bedingung): ohne Antrag (`none`) oder auf Antrag eines anderen `ausgeschlossen`. Auf Antrag eines Pfandgläubigers Befugnis (‚kann‘): ohne Bindung an Abs 1 `besteht`, sonst nur aus einem Grund (`grund317`, notwendige Bedingung: ohne Grund `ausgeschlossen`). Ohne Überweisung sagt Abs 2 nichts.
    * @key p317/abs2 -/
def anordnungNach317 (l : Lesart317) (ueberwiesen : Bool) (antrag : Option Antragsteller317) (grund : Wertung) : Ausgang :=
  if !ueberwiesen then .nichtGeregelt
  else match antrag with
    | some .pfandglaeubiger =>
      match l with
      | .ohneGrund => .besteht
      | .mitGrund => match grund with
        | .ja => .besteht
        | .nein => .ausgeschlossen
        | .offen => .offen
    | _ => .ausgeschlossen

/-- **§ 317 Abs 2 (beide Lesarten):** Gleich, dann dieser Ausgang; sonst `offen`.
    * @key p317/abs2 -/
def anordnung317 (ueberwiesen : Bool) (antrag : Option Antragsteller317) (grund : Wertung) : Ausgang :=
  beide5b (anordnungNach317 .mitGrund ueberwiesen antrag grund) (anordnungNach317 .ohneGrund ueberwiesen antrag grund)

/-- Wen das Gericht vor der Beschlussfassung einvernimmt (§ 317 Abs 3 Satz 1). -/
inductive Person317 where
  /-- Ein übriger Gläubiger; ob er an der Forderung ein Pfandrecht erworben hat (Tatsache). -/
  | glaeubiger (pfandrecht : Bool)
  /-- Der Verpflichtete; ob es ohne erhebliche Verzögerung geschehen kann (Wertung). -/
  | verpflichteter (ohneVerzoegerung : Wertung)
  deriving DecidableEq, Repr

/-- **§ 317 Abs 3 Satz 1:** Ist die Person vor der Beschlussfassung über den Antrag nach Abs 2 (Tatsache) einzuvernehmen? Die übrigen Gläubiger mit Pfandrecht an der Forderung: `besteht`; der Verpflichtete, ‚wenn es ohne erhebliche Verzögerung geschehen kann‘ (`folgeWenn`). Sonst sagt Satz 1 nichts.
    * @key p317/abs3/satz1 -/
def einvernehmung317 (antrag : Bool) : Person317 → Ausgang
  | .glaeubiger pfandrecht => if antrag && pfandrecht then .besteht else .nichtGeregelt
  | .verpflichteter w => if antrag then folgeWenn w else .nichtGeregelt

/-- **§ 317 Abs 3 Satz 2:** Ist ein früher ergangener Überweisungsbeschluss unter Verständigung des Drittschuldners und sämtlicher übrigen Beteiligten aufzuheben? Wird dem Antrag Folge gegeben und ist ein Überweisungsbeschluss ergangen (Tatsachen): `besteht`. Sonst sagt Satz 2 nichts.
    * @key p317/abs3/satz2 -/
def aufhebung317 (stattgegeben ueberweisungsbeschluss : Bool) : Ausgang :=
  if stattgegeben && ueberweisungsbeschluss then .besteht else .nichtGeregelt

/-! ## Verkauf (§ 318) -/

/-- **§ 318 Satz 1:** Ist die Bestimmung über den Verkauf beweglicher Sachen beim Verkauf einer gepfändeten Forderung sinngemäß anzuwenden? ‚§§ 264 bis 276, 278, 281 und 282‘: die Paragraphen 264 bis 276 samt den eingefügten mit Buchstaben bis 275a (`Par.le`), dazu 278, 281 und 282 ohne Buchstaben: `besteht`. Andere (etwa §§ 277, 277a, 278a, 281a, 282a) nennt Satz 1 nicht.
    * @key p318/t1/satz1 -/
def verweis318 (p : Par) : Ausgang :=
  if (Par.le ⟨264, ""⟩ p && Par.le p ⟨276, ""⟩) || p == ⟨278, ""⟩ || p == ⟨281, ""⟩ || p == ⟨282, ""⟩ then .besteht
  else .nichtGeregelt

/-- Der Ausgang einer Bestimmung (Paragraph als Eingabe) beim Verkauf einer Forderung: wenn § 318 Satz 1 auf sie verweist (`verweis318`), dieser Ausgang; sonst sagt § 318 nichts. -/
def anwenden318 (p : Par) (x : Ausgang) : Ausgang :=
  if verweis318 p = .besteht then x else .nichtGeregelt

/-- **§ 318 Satz 1 mit § 268 Abs 1:** Ist die Forderung (als Sache des § 268 gesehen) aus freier Hand zu verkaufen? Über `Verkauf264.freihand268`: mit Börsenpreis und als Wertpapier `besteht`.
    * @key p318/t1/satz1 -/
def freihand318 (s : Verkauf264.Sache268) : Ausgang :=
  anwenden318 ⟨268, ""⟩ (Verkauf264.freihand268 s)

/-- **§ 318 Satz 2:** Ist der Ausrufspreis (Cent) richtig bestimmt? ‚hat der Nennwert der Forderung den Ausrufspreis zu bilden‘: gleich dem Nennwert `besteht`, sonst `ausgeschlossen`. Ein Nennwert von null Cent ist keine Forderung (`none`).
    * @key p318/t1/satz2 -/
def ausrufspreis318 (nennwert ausrufspreis : Nat) : Option Ausgang :=
  if nennwert = 0 then none
  else if ausrufspreis = nennwert then some .besteht else some .ausgeschlossen

/-- **§ 318 Satz 3 mit § 278 Abs 2 Satz 1:** Hat der Vollziehende dem Käufer die über die verkaufte Forderung vorhandenen Urkunden (Tatsache) zu übergeben? ‚bei Erlag des Kaufpreises‘: Ist der Kaufpreis (Cent) erlegt, Pflicht (`besteht`) für den Verwalter und das Vollstreckungsorgan (dieses über `Fahrnis249.regel249b`); vorher nicht (über § 278 Abs 2 Satz 1, `Abbruch277b.uebergabe278`: `ausgeschlossen`). Ohne Urkunden sagt Satz 3 nichts. Unmöglich (`none`) wie in `Abbruch277b.uebergabe278`: Kaufpreis null oder mehr erlegt als der Kaufpreis.
    * @key p318/t1/satz3 -/
def urkunden318 (kaufpreis erlegt : Nat) (vorhanden : Bool) (v : Vollzieher249b) : Option Ausgang :=
  match Abbruch277b.uebergabe278 kaufpreis erlegt with
  | none => none
  | some x =>
    if !vorhanden then some .nichtGeregelt
    else if anwenden318 ⟨278, ""⟩ x = .ausgeschlossen then some .ausgeschlossen
    else match v with
      | .verwalter _ => some .besteht
      | .organ .. => some (regel249b v .besteht)

/-- **§ 318 Satz 4 mit § 323 Abs 1 Satz 2:** Ist die Übertragungserklärung zur verkauften Forderung von diesem abzugeben? Ist eine schriftliche Übertragungserklärung erforderlich (Wertung), gilt § 323 Abs 1 sinngemäß: abzugeben vom Exekutionsgericht oder vom Vollstreckungsorgan (`Papiere320.erklaerung323`). Ist keine erforderlich, sagt Satz 4 nichts; ist das offen, `offen`, außer § 323 Abs 1 nennt den Erklärenden nicht.
    * @key p318/t1/satz4 -/
def erklaerung318 (e : Erklaerender323) (erforderlich : Wertung) : Ausgang :=
  let x := Papiere320.erklaerung323 e
  match erforderlich with
  | .ja => x
  | .nein => .nichtGeregelt
  | .offen => if x = .nichtGeregelt then .nichtGeregelt else .offen

/-! ## Ausschluss der Versteigerung (§ 319) -/

/-- Was § 319 Abs 1 über die Forderung wissen will. -/
structure Forderung319 where
  /-- Z 1: ein bestelltes Handpfand bietet genügende Deckung (Wertung; ohne Handpfand `nein`). -/
  handpfandGenuegend : Wertung
  /-- Z 2: die Forderung steht dem Verpflichteten gegen den betreibenden Gläubiger selbst zu (Tatsache). -/
  gegenGlaeubiger : Bool
  /-- Z 2: sie kann mit dem zu vollstreckenden Anspruch kompensiert werden (Wertung). -/
  kompensierbar : Wertung
  /-- Z 3: sie hat den Bezug jährlicher Renten, Unterhaltsgelder oder anderer wiederkehrender Zahlungen zum Gegenstand (Tatsache). -/
  wiederkehrend : Bool
  /-- Z 4 und 5: das Papier, auf das sie sich gründet (`Papiere320.Papier321`). -/
  papier : Papier321
  /-- Z 5: sie hat einen Börsenpreis (Tatsache). -/
  boersenpreis : Bool
  /-- Z 6: ihr Betrag ist mit Bestimmtheit angegeben (Tatsache). -/
  betragBestimmt : Bool
  /-- Z 6: ihr Bestand kann glaubhaft gemacht werden (Wertung). -/
  bestandGlaubhaft : Wertung
  /-- Z 7: worauf sie bücherlich sichergestellt ist (`none`: nicht). -/
  sicherstellung : Option Gegenstand97
  deriving DecidableEq, Repr

/-- **§ 319 Abs 1 Z 7:** Ist die Forderung bücherlich sichergestellt? Ohne Sicherstellung `nein`; an Liegenschaft, Anteil und Baurecht `ja` (öffentliches Buch, `Zwangsverwaltung97.buecherlich97`); am Superädifikat nicht (Urkundenhinterlegung). -/
def buecherlich319 : Option Gegenstand97 → Wertung
  | none => .nein
  | some g => Wertung.ofBool (Zwangsverwaltung97.buecherlich97 g)

/-- **§ 319 Abs 1 Satz 1 und Z 1 bis 7:** Darf die Forderung öffentlich versteigert werden? ‚darf nicht‘: liegt einer der Fälle vor (`Wertung.oder`), `ausgeschlossen` (`ausschlussWenn`); sonst sagt Abs 1 nichts. Z 4: Sparurkunde (`Papier321.besitzgebunden` als Sparurkunde); Z 5: Papier nach § 321 mit Börsenpreis; Z 6: Betrag nicht bestimmt oder Bestand nicht glaubhaft.
    * @key p319/abs1/satz1
    * @key p319/abs1/z1
    * @key p319/abs1/z2
    * @key p319/abs1/z3
    * @key p319/abs1/z4
    * @key p319/abs1/z5
    * @key p319/abs1/z6
    * @key p319/abs1/z7 -/
def versteigerung319 (f : Forderung319) : Ausgang :=
  let z2 := Wertung.und (Wertung.ofBool f.gegenGlaeubiger) f.kompensierbar
  let z4 := Wertung.ofBool (f.papier == .besitzgebunden true)
  let z5 := Wertung.ofBool (Papiere320.papier321 f.papier && f.boersenpreis)
  let z6 := Wertung.oder (Wertung.ofBool !f.betragBestimmt) (Wertung.nicht f.bestandGlaubhaft)
  ausschlussWenn (Wertung.oder f.handpfandGenuegend (Wertung.oder z2 (Wertung.oder (Wertung.ofBool f.wiederkehrend)
    (Wertung.oder z4 (Wertung.oder z5 (Wertung.oder z6 (buecherlich319 f.sicherstellung)))))))

/-! ## Sätze -/

/-- **§ 317 Abs 1 Z 1 (Beispiele):** Abhängig von einer nach § 309 nicht zu beschaffenden Gegenleistung und schwierig: Grund; beschaffbar oder nicht abhängig: kein Grund; offene Beschaffbarkeit: offen. -/
theorem z1_317_beispiele :
    z1_317 true .nein .ja = .ja ∧ z1_317 true .ja .ja = .nein ∧ z1_317 false .nein .ja = .nein ∧
    z1_317 true .offen .ja = .offen ∧ z1_317 true .nein .nein = .nein := by decide

/-- **§ 317 Abs 1 Z 2 (Kündigungsfrist, Beispiele):** Sechs Monate nicht mehr als halbjährig, sieben schon; 181 Tage nein, 182 bis 184 offen, 185 ja; 26 Wochen (182 Tage) offen, 27 Wochen ja. -/
theorem halbjaehrig317_beispiele :
    mehrAlsHalbjaehrig317 (.monate 6) = .nein ∧ mehrAlsHalbjaehrig317 (.monate 7) = .ja ∧
    mehrAlsHalbjaehrig317 (.tage 181) = .nein ∧ mehrAlsHalbjaehrig317 (.tage 182) = .offen ∧
    mehrAlsHalbjaehrig317 (.tage 184) = .offen ∧
    mehrAlsHalbjaehrig317 (.tage 185) = .ja ∧ mehrAlsHalbjaehrig317 (.wochen 25) = .nein ∧
    mehrAlsHalbjaehrig317 (.wochen 26) = .offen ∧ mehrAlsHalbjaehrig317 (.wochen 27) = .ja := by decide

/-- **§ 317 Abs 1 Z 2 (halbes Jahr, Feiertag):** Pfändung am 8. 6. 2026: Das halbe Jahr endet am 8. 12. 2026 (Feiertag) oder, mit dem Pfändungstag gezählt, am 7. 12.; als Zeitablauf verschiebt es sich nicht. Eine Frist für eine Handlung, die an diesem Tag endet, verschöbe sich nach § 126 Abs 2 ZPO auf den 9. 12. Fällig am 9. 12.: später fällig; am 8. 12.: offen (Zählweise); am 7. 12.: nicht. Pfändung am 31. 8. 2026: Ende am 28. 2. 2027 (kürzerer Monat), fällig am 1. 3. 2027: später fällig. -/
theorem spaeterFaellig317_feiertag :
    halbjahrEnde317 .ohnePfaendungstag (kt 2026 6 8) = .am (AVG.Fristen.tagNr 2026 12 8) ∧
    halbjahrEnde317 .mitPfaendungstag (kt 2026 6 8) = .am (AVG.Fristen.tagNr 2026 12 7) ∧
    Grundlagen.Fristende.Fristfunktion.ende (.handlung .zpo126) Grundlagen.Fristende.kalender2026 (AVG.Fristen.tagNr 2026 12 8) =
      .am (AVG.Fristen.tagNr 2026 12 9) ∧
    spaeterFaellig317 (kt 2026 6 8) (some (kt 2026 12 9)) = .ja ∧
    spaeterFaellig317 (kt 2026 6 8) (some (kt 2026 12 8)) = .offen ∧
    spaeterFaellig317 (kt 2026 6 8) (some (kt 2026 12 7)) = .nein ∧
    spaeterFaellig317 (kt 2026 6 8) none = .nein ∧
    halbjahrEnde317 .ohnePfaendungstag (kt 2026 8 31) = .am (AVG.Fristen.tagNr 2027 2 28) ∧
    spaeterFaellig317 (kt 2026 8 31) (some (kt 2027 3 1)) = .ja := by decide +kernel

/-- **§ 317 Abs 1 Z 2 (Beispiele):** Kündigung des Drittschuldners genügt; Kündigungsfrist von sieben Monaten genügt; sonst die späte Fälligkeit. -/
theorem z2_317_beispiele :
    z2_317 true none (kt 2026 6 8) none = .ja ∧ z2_317 false (some (.monate 7)) (kt 2026 6 8) none = .ja ∧
    z2_317 false (some (.monate 3)) (kt 2026 6 8) (some (kt 2026 12 9)) = .ja ∧
    z2_317 false (some (.monate 3)) (kt 2026 6 8) (some (kt 2026 7 1)) = .nein ∧
    z2_317 false none (kt 2026 6 8) (some (kt 2026 7 1)) = .nein ∧
    z2_317 false none (kt 2026 6 8) (some (kt 2026 12 8)) = .offen := by decide +kernel

/-- **§ 317 Abs 1 Z 3 und Satz 1 (Beispiele):** Gescheitert aus anderem Grund nach Überweisung: Grund; Verzicht, Zahlungsunfähigkeit, Aberkennung oder ohne Überweisung: nicht. Der Verwalter darf aus einem Grund anders verwerten; ohne Verwalter sagt Satz 1 nichts. -/
theorem z3_317_beispiele :
    z3_317 true (some .andererGrund) = .ja ∧ z3_317 true (some .verzicht) = .nein ∧
    z3_317 true (some .zahlungsunfaehigkeit) = .nein ∧ z3_317 true (some .aberkennung) = .nein ∧
    z3_317 false (some .andererGrund) = .nein ∧ z3_317 true none = .nein ∧
    grund317 .nein .nein .ja = .ja ∧ grund317 .nein .offen .nein = .offen ∧ grund317 .ja .nein .nein = .ja ∧
    grund317 .nein .nein .nein = .nein ∧
    verwalter317 true .ja = .besteht ∧ verwalter317 true .nein = .nichtGeregelt ∧ verwalter317 false .ja = .nichtGeregelt := by
  decide

/-- **§ 317 Abs 2 (Lesarten):** Ohne Grund nach Abs 1 weichen die Lesarten ab (offen); mit Grund ist anzuordnen; ohne Antrag oder auf Antrag eines anderen ausgeschlossen; ohne Überweisung sagt Abs 2 nichts. -/
theorem anordnung317_lesarten :
    anordnungNach317 .mitGrund true (some .pfandglaeubiger) .nein = .ausgeschlossen ∧
    anordnungNach317 .ohneGrund true (some .pfandglaeubiger) .nein = .besteht ∧
    anordnung317 true (some .pfandglaeubiger) .nein = .offen ∧
    anordnung317 true (some .pfandglaeubiger) .ja = .besteht ∧
    anordnung317 true (some .pfandglaeubiger) .offen = .offen ∧
    anordnung317 true none .ja = .ausgeschlossen ∧ anordnung317 true (some .anderer) .ja = .ausgeschlossen ∧
    anordnung317 false (some .pfandglaeubiger) .ja = .nichtGeregelt := by decide

/-- **§ 317 Abs 2 (für alle Lesarten und Gründe):** Ohne Antrag eines Pfandgläubigers ordnet das Gericht nach Überweisung nie eine andere Verwertung an. -/
theorem anordnung317_nur_auf_antrag (l : Lesart317) (a : Option Antragsteller317) (g : Wertung)
    (h : a ≠ some .pfandglaeubiger) : anordnungNach317 l true a g = .ausgeschlossen := by
  cases a with
  | none => rfl
  | some x => cases x <;> simp_all [anordnungNach317]

/-- **§ 317 Abs 3 (Beispiele):** Einzuvernehmen sind die übrigen Gläubiger mit Pfandrecht und der Verpflichtete, wenn es ohne erhebliche Verzögerung geht; Aufhebung des Überweisungsbeschlusses nur, wenn dem Antrag stattgegeben wird und einer ergangen ist. -/
theorem einvernehmung317_beispiele :
    einvernehmung317 true (.glaeubiger true) = .besteht ∧ einvernehmung317 true (.glaeubiger false) = .nichtGeregelt ∧
    einvernehmung317 false (.glaeubiger true) = .nichtGeregelt ∧
    einvernehmung317 true (.verpflichteter .ja) = .besteht ∧ einvernehmung317 true (.verpflichteter .nein) = .nichtGeregelt ∧
    einvernehmung317 false (.verpflichteter .ja) = .nichtGeregelt ∧
    aufhebung317 true true = .besteht ∧ aufhebung317 true false = .nichtGeregelt ∧ aufhebung317 false true = .nichtGeregelt := by
  decide

/-- **§ 318 Satz 1 (Beispiele):** §§ 264, 264a, 272a, 274g, 275a, 276, 278, 281 und 282 sind anzuwenden; §§ 263, 277, 277a, 278a, 279, 281a, 282a nicht. -/
theorem verweis318_beispiele :
    verweis318 ⟨264, ""⟩ = .besteht ∧ verweis318 ⟨264, "a"⟩ = .besteht ∧ verweis318 ⟨272, "a"⟩ = .besteht ∧
    verweis318 ⟨274, "g"⟩ = .besteht ∧ verweis318 ⟨275, "a"⟩ = .besteht ∧ verweis318 ⟨276, ""⟩ = .besteht ∧
    verweis318 ⟨278, ""⟩ = .besteht ∧ verweis318 ⟨281, ""⟩ = .besteht ∧ verweis318 ⟨282, ""⟩ = .besteht ∧
    verweis318 ⟨263, ""⟩ = .nichtGeregelt ∧ verweis318 ⟨277, ""⟩ = .nichtGeregelt ∧
    verweis318 ⟨277, "a"⟩ = .nichtGeregelt ∧ verweis318 ⟨278, "a"⟩ = .nichtGeregelt ∧
    verweis318 ⟨279, ""⟩ = .nichtGeregelt ∧ verweis318 ⟨281, "a"⟩ = .nichtGeregelt ∧
    verweis318 ⟨282, "a"⟩ = .nichtGeregelt := by decide

/-- **§ 318 Satz 1 mit § 268 Abs 1 (Umfang, für alle Sachen):** Der freihändige Verkauf der Forderung rechnet genau wie `Verkauf264.freihand268`. -/
theorem freihand318_wie268 (s : Verkauf264.Sache268) : freihand318 s = Verkauf264.freihand268 s := by
  simp [freihand318, anwenden318, verweis318, Par.le]

/-- **§ 318 Satz 1 mit § 276 Abs 3:** Bei der Versteigerung einer Forderung brauchen die Bieter kein Vadium (über `Durchfuehrung276.vadium276`). -/
theorem vadium318_kein : anwenden318 ⟨276, ""⟩ (Durchfuehrung276.vadium276 .fahrnis) = .ausgeschlossen := by decide

/-- **§ 318 Satz 2 bis 4 (Beispiele, Cent):** Ausrufspreis gleich dem Nennwert; Urkunden bei Erlag des ganzen Kaufpreises, vorher nicht; Übertragungserklärung durch Gericht oder Gerichtsvollzieher, wenn erforderlich. -/
theorem verkauf318_beispiele :
    ausrufspreis318 100000 100000 = some .besteht ∧ ausrufspreis318 100000 50000 = some .ausgeschlossen ∧
    ausrufspreis318 0 0 = none ∧
    urkunden318 50000 50000 true (.verwalter .nein) = some .besteht ∧
    urkunden318 50000 50000 true (.organ .gerichtsvollzieher .nein .nein) = some .besteht ∧
    urkunden318 50000 50000 true (.organ .keinGerichtsbediensteter .nein .nein) = some .nichtGeregelt ∧
    urkunden318 50000 30000 true (.verwalter .nein) = some .ausgeschlossen ∧
    urkunden318 50000 50000 false (.verwalter .nein) = some .nichtGeregelt ∧
    urkunden318 50000 60000 true (.verwalter .nein) = none ∧ urkunden318 0 0 true (.verwalter .nein) = none ∧
    erklaerung318 .gericht .ja = .besteht ∧ erklaerung318 .gericht .nein = .nichtGeregelt ∧
    erklaerung318 .gericht .offen = .offen ∧ erklaerung318 .anderer .offen = .nichtGeregelt ∧
    erklaerung318 (.vollzieher (.organ .gerichtsvollzieher .nein .nein)) .ja = .besteht := by decide

/-- **§ 318 Satz 3 (für alle Eingaben):** Die Urkunden sind nur zu übergeben, wenn der ganze Kaufpreis erlegt ist. -/
theorem urkunden318_erst_nach_erlag (k e : Nat) (v : Vollzieher249b) (h : urkunden318 k e true v = some .besteht) : e = k := by
  unfold urkunden318 Abbruch277b.uebergabe278 at h
  by_cases h0 : k = 0 <;> by_cases h1 : k < e <;> by_cases h2 : e = k <;>
    simp_all [anwenden318, verweis318, Par.le, AustrianLawLean.ZPO.Revisionszulaessigkeit502.notwendigeBedingung, Wertung.ofBool]

/-- Eine Forderung ohne die Umstände des § 319 Abs 1 (Beispiel). -/
def muster319 : Forderung319 :=
  { handpfandGenuegend := .nein, gegenGlaeubiger := false, kompensierbar := .nein, wiederkehrend := false,
    papier := .anderes, boersenpreis := false, betragBestimmt := true, bestandGlaubhaft := .ja, sicherstellung := none }

/-- **§ 319 Abs 1 (Beispiele):** Ohne Umstand sagt Abs 1 nichts; jede Ziffer schließt die Versteigerung aus; bei offener Glaubhaftmachung offen. -/
theorem versteigerung319_beispiele :
    versteigerung319 muster319 = .nichtGeregelt ∧
    versteigerung319 { muster319 with handpfandGenuegend := .ja } = .ausgeschlossen ∧
    versteigerung319 { muster319 with gegenGlaeubiger := true, kompensierbar := .ja } = .ausgeschlossen ∧
    versteigerung319 { muster319 with gegenGlaeubiger := true } = .nichtGeregelt ∧
    versteigerung319 { muster319 with kompensierbar := .ja } = .nichtGeregelt ∧
    versteigerung319 { muster319 with wiederkehrend := true } = .ausgeschlossen ∧
    versteigerung319 { muster319 with papier := .besitzgebunden true } = .ausgeschlossen ∧
    versteigerung319 { muster319 with papier := .besitzgebunden false } = .nichtGeregelt ∧
    versteigerung319 { muster319 with papier := .indossabel, boersenpreis := true } = .ausgeschlossen ∧
    versteigerung319 { muster319 with boersenpreis := true } = .nichtGeregelt ∧
    versteigerung319 { muster319 with betragBestimmt := false } = .ausgeschlossen ∧
    versteigerung319 { muster319 with bestandGlaubhaft := .nein } = .ausgeschlossen ∧
    versteigerung319 { muster319 with bestandGlaubhaft := .offen } = .offen ∧
    versteigerung319 { muster319 with sicherstellung := some .liegenschaft } = .ausgeschlossen ∧
    versteigerung319 { muster319 with sicherstellung := some .superaedifikat } = .nichtGeregelt := by decide

/-- **§ 319 Abs 1 Z 5 mit § 318 und § 268 (für alle Forderungen und Sachen):** Eine Forderung aus einem Papier nach § 321 mit Börsenpreis darf nicht versteigert werden; als Sache mit Börsenpreis ist sie aus freier Hand zu verkaufen. -/
theorem boersenpreis319_freihand (f : Forderung319) (s : Verkauf264.Sache268) (hp : Papiere320.papier321 f.papier = true)
    (hb : f.boersenpreis = true) (hs : Verkauf264.hatBoersenpreis268 s = true) :
    versteigerung319 f = .ausgeschlossen ∧ freihand318 s = .besteht := by
  constructor
  · have l1 : ∀ a : Wertung, Wertung.oder .ja a = .ja := by intro a; cases a <;> rfl
    have l2 : ∀ a : Wertung, Wertung.oder a .ja = .ja := by intro a; cases a <;> rfl
    simp [versteigerung319, hp, hb, Wertung.ofBool, l1, l2, ausschlussWenn]
  · cases s <;> simp_all [freihand318, anwenden318, verweis318, Par.le, Verkauf264.freihand268, Verkauf264.hatBoersenpreis268]

/-- **§ 319 Abs 1 Z 7 mit § 320 Abs 1 (für alle Gegenstände):** Jede Forderung, für die § 320 ein auf einer Liegenschaft oder einem Anteil einverleibtes Pfandrecht annimmt, ist bücherlich sichergestellt und darf nicht versteigert werden. -/
theorem buecherlich319_wie320 (g : Option Gegenstand97) (h : Papiere320.liegenschaft320 g = .ja) : buecherlich319 g = .ja := by
  cases g with
  | none => simp [Papiere320.liegenschaft320] at h
  | some x => cases x <;> simp_all [Papiere320.liegenschaft320, buecherlich319, Zwangsverwaltung97.buecherlich97, Wertung.ofBool]

end AustrianLawLean.EO.Verwertung317
