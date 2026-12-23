import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.TGVG.Geltung

/-!
# Tiroler Grundverkehr: Fristen (§ 11 Abs 2, § 14, § 16, § 23 Abs 1 TGVG 1996)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, Tiroler Grundverkehrsgesetz 1996, Gesetzesnummer `20000005`:
§ 11 (`LTI40053274`, in Kraft seit 14. Oktober 2025), § 14 (`LTI40051959`, seit 1. Jänner 2026), § 16 (`LTI40038842`, seit 1. Oktober 2016),
§ 23 (`LTI40050736`, seit 2. Juli 2024).

Zitate (gekürzt mit „[…]“):
* **§ 11 Abs 2 TGVG:** „Ein unbebautes Baugrundstück ist innerhalb folgender Fristen dem der Flächenwidmung entsprechenden Verwendungszweck
  zuzuführen: a) wenn der Rechtserwerb an einem unbebauten Baugrundstück im Gewerbe- und Industriegebiet im Sinn des § 39 des Tiroler
  Raumordnungsgesetzes 2022 oder in jenen Teilen von Mischgebieten, für die eine Festlegung nach § 40 Abs. 6 des Tiroler
  Raumordnungsgesetzes 2022 vorliegt, zum Zweck der Erweiterung einer gewerblichen oder industriellen Anlage erfolgt und das Grundstück
  hierfür geeignet ist, eine hierfür angemessene Fläche aufweist und an ein Grundstück im Eigentum des Erwerbers unmittelbar angrenzt
  oder zumindest in der unmittelbaren Nähe zu diesem liegt, innerhalb von 20 Jahren, b) wenn der Rechtserwerb an einem unbebauten
  Baugrundstück durch eine als gemeinnützig anerkannte Bauvereinigung erfolgt, innerhalb von 20 Jahren, c) in allen anderen Fällen
  innerhalb von zehn Jahren. Die Fristen nach lit. a, b und c beginnen ab dem Eingang der Anzeige nach § 23 Abs. 1 bei der
  Grundverkehrsbehörde zu laufen, im Fall des Rechtserwerbs an Grundstücken, die innerhalb der im örtlichen Raumordnungskonzept nach § 31
  Abs. 1 lit. d und e des Tiroler Raumordnungsgesetzes 2022 […] festgelegten baulichen Entwicklungsbereiche liegen, jedoch erst mit dem
  Vorliegen der entsprechenden Flächenwidmung. Zeiträume, in denen es aufgrund raumordnungsrechtlicher Bestimmungen nicht zulässig ist, das
  Grundstück dem der Flächenwidmung entsprechenden Verwendungszweck zuzuführen, sind in diese Fristen nicht einzurechnen. Ist das Grundstück
  nach der entsprechenden Flächenwidmung mit einem Gebäude zu bebauen, so gilt die Errichtung eines Gebäudes von untergeordneter Bedeutung
  im Sinn des § 2 Abs. 3 zweiter Satz nicht als Bebauung.“
* **§ 14 Abs 2 TGVG:** „Soweit im Abs. 2a nichts anderes bestimmt ist, sind Gemeinden jedenfalls zu Vorbehaltsgemeinden zu erklären,
  wenn a) im örtlichen Raumordnungskonzept zu Gunsten der Vorsorge für den geförderten Wohnbau eine Festlegung nach § 31a Abs. 1 erster
  Satz des Tiroler Raumordnungsgesetzes 2022 besteht oder eine solche Festlegung ausschließlich deshalb unterblieben ist, weil Grundflächen,
  die als Vorbehaltsflächen für den geförderten Wohnbau in Betracht kommen, nicht zur Verfügung stehen oder b) der Anteil der sich aus dem Verzeichnis der Freizeitwohnsitze nach § 14 Abs. 1 des Tiroler Raumordnungsgesetzes 2022 ergebenden
  Freizeitwohnsitze zuzüglich der Anzahl jener Freizeitwohnsitze, die darüber hinaus aufgrund einer Festlegung im Flächenwidmungsplan nach
  § 13 Abs. 3 zweiter Satz des Tiroler Raumordnungsgesetzes 2022 neu geschaffen werden dürfen, an der Gesamtzahl der Wohnungen entsprechend
  dem endgültigen Ergebnis der jeweils letzten Gebäude- und Wohnungszählung 8 v. H. übersteigt.“ **Abs 2a:** „Nicht zu Vorbehaltsgemeinden zu
  erklären sind Gemeinden, die nach § 31d Abs. 4 des Tiroler Raumordnungsgesetzes 2022 von der Verpflichtung zur (weiteren) Fortschreibung des
  örtlichen Raumordnungskonzepts befreit wurden, auch wenn a) in der betreffenden Gemeinde die Voraussetzungen nach Abs. 2 lit. b vorliegen
  oder b) deren Nebenwohnsitzquote über dem Landesdurchschnitt liegt.“ **Abs 5:** „Die Landesregierung hat eine Verordnung nach Abs. 1
  periodisch, im Abstand von höchstens drei Jahren, zu evaluieren und bei Bedarf entsprechend zu ändern. Änderungen sind zum 1. Jänner eines
  Jahres in Kraft zu setzen.“
* **§ 16 Abs 1 und 2 TGVG:** „(1) Ein Erbe, der durch Einantwortung ein zum Nachlass gehörendes Grundstück oder Recht an einem Grundstück erwirbt, hat
  binnen sechs Monaten ab Rechtskraft der Einantwortung a) dem Verlassenschaftsgericht die Entscheidung über die Feststellung, dass der
  Rechtserwerb keiner grundverkehrsbehördlichen Genehmigung bedarf (§ 24 Abs. 1), oder die Entscheidung über die Erteilung der
  grundverkehrsbehördlichen Genehmigung für den Rechtserwerb (§ 25 Abs. 1) oder die grundverkehrsbehördliche Bestätigung, dass der Rechtserwerb
  nicht der Erklärungspflicht unterliegt (§ 25a Abs. 1), oder die grundverkehrsbehördliche Bestätigung des Eingangs der Anzeige des
  Rechtserwerbes (§ 25a Abs. 2) vorzulegen oder b) […]. (2) Ist sechs Monate nach Rechtskraft der Einantwortung das Verfahren über den nach § 23
  angezeigten Rechtserwerb noch vor der Grundverkehrsbehörde anhängig, so endet die Frist zur Vorlage der im Abs. 1 genannten Entscheidungen oder
  Bestätigungen nicht vor dem Ablauf eines Monats ab dem rechtskräftigen Abschluss dieses Verfahrens.“
* **§ 23 Abs 1 TGVG:** „Jedes Rechtsgeschäft und jeder Rechtsvorgang, das (der) nach den §§ 4, 9, 12 Abs. 1 und 14a Abs. 1 der
  Genehmigungspflicht bzw. der Erklärungspflicht unterliegt, ist vom Rechtserwerber binnen acht Wochen nach Abschluss des betreffenden
  Rechtsgeschäftes oder Rechtsvorganges der Grundverkehrsbehörde, in deren Sprengel das betreffende Grundstück liegt, schriftlich anzuzeigen;
  dies gilt nicht im Fall des § 15 erster Satz. Die Anzeige kann auch durch den Veräußerer erfolgen. Bei Rechtserwerben, die eines Notariatsaktes
  bedürfen, obliegt die Anzeigepflicht dem Notar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026 (`ris.py judikatur "GVG Tir 1996 §11" --gericht Vwgh --text`, 30 Treffer; die Rechtssätze zu Ra 2024/11/0039 gelesen;
`"GVG Tir 1996 §16"` und `"GVG Tir 1996 §14"` beim VwGH: je 0 Treffer; `"GVG Tir 1996 §23"` beim VwGH: 9 Treffer, darunter Ra 2024/11/0039 (ECLI …L11, § 23 Abs 2 lit f
mit § 11; der Rechtssatz …L11 ist nicht gelesen), zur Frist des § 23 Abs 1 selbst nichts gelesen).

* **VwGH 27. 5. 2025, Ra 2024/11/0039** (ECLI:AT:VWGH:2025:RA2024110039.L06, Normen §§ 9, 11 TGVG): »Ebenso wenig wie die ausnahmsweise Erklärungsfreiheit eines
  nachfolgenden Rechtserwerbs eine bestehende Bebauungsverpflichtung und die bezüglich dieser Verpflichtung bereits laufende Frist gemäß § 11 TGVG unmittelbar
  berührt, kann eine gemäß § 9 Abs. 1 TGVG bestehende Erklärungspflicht eines nachfolgenden Rechtserwerbs, der nicht der Ausnahmebestimmung des § 10 TGVG
  unterliegt, Einfluss auf eine bereits bestehende Bebauungsverpflichtung und den betreffenden Fristenlauf haben.« Und (ECLI …L07): Dem Gesetz kann nicht entnommen
  werden, »dass im Fall von mehreren „parallelen“ Verpflichtungserklärungen durch die jeweils zeitlich letzte Erklärung ein Neubeginn aller Fristen im Sinn von § 11
  TGVG erfolgen würde.« Das Modell rechnet deshalb die Frist je Verpflichtung aus ihren eigenen Daten und kennt keine Wechselwirkung
  zwischen zwei Verpflichtungen (Bauart, kein eigener Satz).

## Befunde

* **Zehn Jahre, zwanzig bei Gewerbeerweiterung und gemeinnütziger Bauvereinigung (`frist_jahre_beispiele`):** Ist offen, ob die
  Voraussetzungen der lit a vorliegen (Eignung, Fläche, Nähe), steht die Dauer nicht fest; rechtzeitig ist eine Bebauung dann
  innerhalb von zehn und zu spät nach 20 Jahren; `gewerbe_offen` zeigt das an drei Daten.
* **Beginn mit der Anzeige, im Entwicklungsbereich erst mit der Widmung (`beginn_entwicklungsbereich`):** Liegt ein Grundstück im
  Entwicklungsbereich und fehlt die Widmung, läuft die Frist nicht (`none`); ist die Widmung früher als die Anzeige, zählt die Anzeige.
* **Ein freier Tag am Fristende macht die Antwort nicht einfach:** Endet die Anzeigefrist an einem Sonntag, ist der Montag nach § 33
  Abs 2 AVG wie nach Art 5 EuFrÜb noch rechtzeitig (`anzeige_grenze_tgvg`). Bei der Bebauungs- und der Vorlagefrist sagt das Gesetz nichts
  zur Verschiebung: Der Montag bleibt dort offen (`bebauungsfrist_sonntag_offen`, `vorlage_sonntag_offen`).
* **Vorlagefrist des Erben (`vorlage_grenze_tgvg`, `vorlage_verlaengert`):** Sechs Monate ab Rechtskraft; war das Verfahren zu diesem
  Zeitpunkt noch anhängig, endet die Frist nicht vor einem Monat nach seinem Abschluss und läuft nicht ab, solange es offen ist.
* **Vorbehaltsgemeinde (`vorbehaltsgemeinde_8_prozent`, `vorbehaltsgemeinde_ausnahme`):** Mehr als 8 v. H. Freizeitwohnsitze führen
  zwingend zur Erklärung (8 von 100 Wohnungen noch nicht, 9 von 100 ja), ebenso die Festlegung nach lit a, aber nicht, wenn die Gemeinde
  nach Abs 2a befreit ist.

**Annahmen (Lesarten):** (1) Das rechnerische Ende einer Frist von `n` Jahren, Monaten oder Wochen liegt am Tag der gleichen Zahl
(`Datum.plusJahre`, `plusMonate`, `plusTage` mit der Klemmregel der Grundlagen). Ob es an einem freien Tag weiterrückt, rechnet das
Modell mit den Bausteinen aus `Grundlagen/Fristende.lean`: Bei der **Anzeige** (§ 23 Abs 1, eine Handlung gegenüber der Behörde) ist
offen, ob § 33 Abs 2 AVG oder Art 5 EuFrÜb gilt; beide verschieben ein Ende am Wochenende, am 24. Dezember gehen sie auseinander
(`rechtzeitigAvgOderArt5`). Bei **Bebauungs-, Vorlage- und Evaluierungsfrist** ist offen, ob überhaupt verschoben wird
(`rechtzeitigMitOderOhneVerschiebung`: bis zum rechnerischen Ende `ja`, nach dem verschobenen `nein`, dazwischen `offen`). (2) Die nicht
eingerechneten Zeiträume des § 11 Abs 2 verlängern die Frist um ihre Gesamtzahl an Tagen (`plusTage`); der Wortlaut sagt nur „nicht
einzurechnen“. (3) § 16 Abs 2: ‚sechs Monate nach Rechtskraft … noch anhängig‘ heißt im Modell: Die Anzeige liegt nicht nach und der
Abschluss nicht vor dem rechnerischen Ende der sechs Monate (ein Abschluss genau an diesem Tag verlängert, `vorlage_grenze_tgvg`). (4) § 14 Abs 2 lit b: „8 v. H.
übersteigt“ ist echt größer (`100 * (fws + neu) > 8 * wohnungen`); Zahlen sind Eingaben der Zählung und der Verordnung.

## Übergangsrecht und Stichtag

Die Funktionen nehmen den Tag der Anzeige, der Rechtskraft, der Evaluierung oder den Stichtag und antworten erst ab dem 2. Juli 2024
(`TGVG/Geltung.lean`, mit den Inkrafttretensbestimmungen der Novellen LGBl. Nr. 33/2024, 6/2025 und 72/2025 im Wortlaut). Die lit b des
§ 11 Abs 2 gibt es seit 14. Oktober 2025; ob sie für einen früheren Erwerb einer gemeinnützigen Bauvereinigung gilt, sagt die Novelle
nicht (`fristJahre` dann ohne Dauer: innerhalb von zehn Jahren `ja`, nach 20 `nein`, dazwischen `offen`). § 14 Abs 2a gilt seit
1. Jänner 2026. § 40 TGVG (`LTI40050742`) betrifft Altfälle: Abs 1 bis 3 verlängern am 1. Oktober 2016 noch offene Fünfjahresfristen
des § 11 Abs 3 in der früheren Fassung auf zehn (auf Antrag bis 20) Jahre (nicht modelliert).

## Nicht modelliert

* Die Gebäude von untergeordneter Bedeutung (§ 11 Abs 2 letzter Satz, § 2 Abs 3 zweiter Satz) und die Ausnahme der nicht zugänglichen
  Grundstücke (§ 11 Abs 1): nicht geprüft (das Modell fragt nur, ob die Zuführung am Tag `tag` liegt).
* Die Zwangsversteigerung bei Fristablauf (§ 11 Abs 3, Härteklausel), die Frist für Auftrag und Versteigerung bei Freizeitwohnsitzen
  (§ 14a Abs 3 bis 5), die Anhörung (§ 14 Abs 3), die Mitteilung an die Grundbuchsgerichte (§ 14 Abs 4) und die Kriterien des § 14 Abs 1
  und 1a (Wohnungsmarkt; Ergebnis `offen`).
* Die Frist für den Antrag auf Eintragung in das Grundbuch (§ 16 Abs 3 mit § 182 Abs 2 AußStrG), der Fall des § 16 Abs 1 lit b
  (Überlassung durch Vertrag) und § 15 erster Satz (keine Anzeige).
* Ob überhaupt eine Anzeigepflicht besteht (Genehmigungs- oder Erklärungspflicht, `TGVG/Pflichten.lean`): `anzeigeEnde` setzt sie voraus.
* Die Übergangsbestimmungen des § 40 Abs 1 bis 3.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 14, 16, 23 TGVG, VwGH Ra 2024/11/0039 | `bebauungsfrist_grenze`, `bebauungsfrist_sonntag_offen`, `vorlage_grenze_tgvg`

namespace AustrianLawLean.TGVG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## § 11 Abs 2: Bebauungsfrist -/

/-- Der Fall des § 11 Abs 2: lit a (Gewerbe- und Industriegebiet, Erweiterung einer Anlage), lit b (gemeinnützige Bauvereinigung) oder lit c (alle anderen).
    Ob die Voraussetzungen der lit a erfüllt sind (geeignet, angemessene Fläche, angrenzend oder in unmittelbarer Nähe), enthält
    unbestimmte Begriffe: eine `Wertung`. -/
inductive Bebauungsfall where
  /-- lit a: Erweiterung einer gewerblichen oder industriellen Anlage; `voraussetzungen`: alle Bedingungen der lit a erfüllt (Wertung). -/
  | gewerbeerweiterung (voraussetzungen : Wertung)
  /-- lit b: Erwerb durch eine als gemeinnützig anerkannte Bauvereinigung. -/
  | gemeinnuetzigeBauvereinigung
  /-- lit c: alle anderen Fälle. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 11 Abs 2: Die Frist in Jahren: 20 bei lit a (wenn alle Voraussetzungen vorliegen) und lit b, sonst zehn (lit c); `none`, solange
    die Voraussetzungen der lit a offen sind. -/
def fristJahreRegel : Bebauungsfall → Option Nat
  | .gewerbeerweiterung .ja => some 20
  | .gewerbeerweiterung .nein => some 10
  | .gewerbeerweiterung .offen => none
  | .gemeinnuetzigeBauvereinigung => some 20
  | .sonstige => some 10

/-- § 11 Abs 2 Satz 2: Der Beginn der Frist. `eingang`: Eingang der Anzeige nach § 23 Abs 1 bei der Grundverkehrsbehörde. `entwicklungsbereich`: Das Grundstück liegt im baulichen
    Entwicklungsbereich nach dem örtlichen Raumordnungskonzept; dann beginnt die Frist erst mit dem Vorliegen der Flächenwidmung (`widmung`). `none` heißt: Die Frist hat
    nicht begonnen (die Widmung liegt noch nicht vor). Liegt die Widmung vor der Anzeige, beginnt die Frist mit der Anzeige (Lesart: „erst mit dem Vorliegen“ heißt nicht früher als die Anzeige). -/
def fristBeginn (eingang : Datum) (entwicklungsbereich : Bool) (widmung : Option Datum) : Option Datum :=
  if entwicklungsbereich then
    match widmung with
    | none => none
    | some w => if Datum.le eingang w then some w else some eingang
  else some eingang

/-- § 11 Abs 2: Der rechnerisch letzte Tag einer Frist von `jahre` Jahren. `nichtEingerechneteTage`: die Zahl der Tage, in denen es aus
    raumordnungsrechtlichen Gründen nicht zulässig war, das Grundstück dem Verwendungszweck zuzuführen (Lesart: Sie verlängern die
    Frist um ihre Tage). -/
def bebauungsfristEnde (jahre : Nat) (beginn : Datum) (nichtEingerechneteTage : Nat) : Datum :=
  Datum.plusTage (Datum.plusJahre beginn jahre) nichtEingerechneteTage

/-- Ist eine Bebauung am Tag `tag` innerhalb einer Frist von `jahre` Jahren? Ob ein Ende an einem freien Tag weiterrückt, ist offen
    (Annahme 1). -/
def rechtzeitigNachJahren (jahre : Nat) (beginn : Datum) (nichtEingerechneteTage : Nat) (tag : Datum) : Wertung :=
  Fristende.rechtzeitigMitOderOhneVerschiebung (bebauungsfristEnde jahre beginn nichtEingerechneteTage) tag

/-- Ist eine Zuführung (Bebauung) am Tag `tag` noch innerhalb der Frist des Falls? Steht die Dauer nicht fest (lit a offen), gilt das
    Ergebnis beider Fristen, wenn es übereinstimmt, sonst `offen`. -/
def rechtzeitigBebautRegel (dauer : Option Nat) (beginn : Datum) (nichtEingerechneteTage : Nat) (tag : Datum) : Wertung :=
  match dauer with
  | some j => rechtzeitigNachJahren j beginn nichtEingerechneteTage tag
  | none =>
      if rechtzeitigNachJahren 10 beginn nichtEingerechneteTage tag = rechtzeitigNachJahren 20 beginn nichtEingerechneteTage tag
      then rechtzeitigNachJahren 10 beginn nichtEingerechneteTage tag
      else .offen

/-- § 11 Abs 2: Die Frist in Jahren für eine Anzeige am Tag `eingang`: vor dem 2. Juli 2024 keine Antwort; die lit b gibt es erst seit
    dem 14. Oktober 2025, für frühere Erwerbe einer gemeinnützigen Bauvereinigung ist offen, welche Frist gilt. -/
def fristJahre (eingang : Datum) (fall : Bebauungsfall) : Option Nat :=
  match Geltung.regime eingang with
  | none => none
  | some r => match fall, r.bauvereinigungLitB with
    | .gemeinnuetzigeBauvereinigung, false => none
    | f, _ => fristJahreRegel f

/-- Ist eine Zuführung (Bebauung) am Tag `tag` noch innerhalb der Frist? `eingang`: Eingang der Anzeige nach § 23 Abs 1; ein
    Eingang vor dem 2. Juli 2024 gibt keine Antwort (`offen`). -/
def rechtzeitigBebaut (eingang : Datum) (fall : Bebauungsfall) (beginn : Datum) (nichtEingerechneteTage : Nat) (tag : Datum) : Wertung :=
  if Geltung.seit2024 eingang then rechtzeitigBebautRegel (fristJahre eingang fall) beginn nichtEingerechneteTage tag else .offen

/-! ## § 16: Vorlagefrist des Erben -/

/-- § 16 Abs 1: Das rechnerische Ende der sechs Monate ab Rechtskraft der Einantwortung. -/
def vorlageEnde6 (rechtskraft : Datum) : Datum := Datum.plusMonate rechtskraft 6

/-- Das Verfahren über den nach § 23 angezeigten Rechtserwerb (§ 16 Abs 2): keines, anhängig seit `seit` (Anzeige) oder seit `seit`
    anhängig und am Tag `a` rechtskräftig abgeschlossen. -/
inductive Verfahren where
  | keines
  | anhaengig (seit : Datum)
  | abgeschlossen (seit a : Datum)
  deriving DecidableEq, Repr

/-- War das Verfahren nach den sechs Monaten noch anhängig (Beginn nicht nach, Abschluss nicht vor deren Ende)? -/
def anhaengigNachSechs (ende6 : Datum) : Verfahren → Bool
  | .keines => false
  | .anhaengig seit => Datum.le seit ende6
  | .abgeschlossen seit a => Datum.le seit ende6 && Datum.le ende6 a

/-- § 16 Abs 1 und 2: Das rechnerische Ende der Vorlagefrist. Ohne ein nach den sechs Monaten anhängiges Verfahren enden sie nach sechs
    Monaten; war es anhängig und ist rechtskräftig abgeschlossen, endet die Frist nicht vor einem Monat nach dem Abschluss; läuft es
    noch, ist das Ende nicht bestimmt (`none`). `none` auch bei Rechtskraft vor dem 2. Juli 2024 oder Abschluss vor Beginn. -/
def vorlageEnde (rechtskraft : Datum) (v : Verfahren) : Option Datum :=
  if !Geltung.seit2024 rechtskraft then none else
  match v with
  | .keines => some (vorlageEnde6 rechtskraft)
  | .anhaengig seit => if anhaengigNachSechs (vorlageEnde6 rechtskraft) v then none else
      if Datum.lt (vorlageEnde6 rechtskraft) seit then some (vorlageEnde6 rechtskraft) else none
  | .abgeschlossen seit a => if Datum.lt a seit then none else
      if anhaengigNachSechs (vorlageEnde6 rechtskraft) v && Datum.le (vorlageEnde6 rechtskraft) a
      then some (Datum.plusMonate a 1) else some (vorlageEnde6 rechtskraft)

/-- Ist die Vorlage am Tag `tag` rechtzeitig? War das Verfahren nach den sechs Monaten anhängig und ist es noch nicht rechtskräftig
    abgeschlossen, läuft die Frist noch nicht ab (`ja`). `none` bei Rechtskraft vor dem 2. Juli 2024 oder widersprüchlichen Daten; ob
    ein Ende an einem freien Tag weiterrückt, ist offen (Annahme 1). -/
def vorlageRechtzeitig (rechtskraft : Datum) (v : Verfahren) (tag : Datum) : Option Wertung :=
  if !Geltung.seit2024 rechtskraft then none else
  match v with
  | .anhaengig seit =>
      if Datum.le seit (vorlageEnde6 rechtskraft) then some .ja
      else some (Fristende.rechtzeitigMitOderOhneVerschiebung (vorlageEnde6 rechtskraft) tag)
  | _ => (vorlageEnde rechtskraft v).map (fun e => Fristende.rechtzeitigMitOderOhneVerschiebung e tag)

/-! ## § 23 Abs 1: Anzeige binnen acht Wochen -/

/-- § 23 Abs 1: Der rechnerisch letzte Tag: acht Wochen (56 Tage) nach Abschluss des Rechtsgeschäfts. Setzt voraus, dass eine
    Anzeigepflicht besteht. -/
def anzeigeEnde (abschluss : Datum) : Datum := Datum.plusTage abschluss 56

/-- Ist die Anzeige am Tag `tag` noch rechtzeitig? Offen, ob § 33 Abs 2 AVG oder Art 5 EuFrÜb gilt (Annahme 1). **Annahme:** Der Tag der Anzeige ist der Tag des
    Einlangens oder, bei Postaufgabe, der Aufgabetag (§ 33 Abs 3 AVG rechnet den Postlauf nicht ein). -/
def anzeigeRechtzeitig (abschluss tag : Datum) : Wertung :=
  if Geltung.seit2024 abschluss then Fristende.rechtzeitigAvgOderArt5 (anzeigeEnde abschluss) tag else .offen

/-! ## § 14: Vorbehaltsgemeinden -/

/-- § 14 Abs 2 lit b: Der Anteil der Freizeitwohnsitze (aus dem Verzeichnis `fws` zuzüglich der darüber hinaus aufgrund einer Festlegung im Flächenwidmungsplan neu zulässigen `neu`) an der
    Gesamtzahl der Wohnungen `wohnungen` übersteigt 8 v. H.: `100 * (fws + neu) > 8 * wohnungen`. -/
def uebersteigtAchtProzent (fws neu wohnungen : Nat) : Bool :=
  decide (0 < wohnungen) && decide (8 * wohnungen < 100 * (fws + neu))

/-- § 14 Abs 2 und 2a: Ist die Gemeinde „jedenfalls“ zur Vorbehaltsgemeinde zu erklären? `ja` bei lit a (`festlegungFoerderbau`: Festlegung nach § 31a Abs 1 erster Satz ROG oder deren Unterbleiben ausschließlich mangels verfügbarer Flächen, Tatsache) oder lit b ohne Befreiung nach Abs 2a; `nein` bei Befreiung nach Abs 2a
    (auch bei lit b); sonst `offen`: dann entscheiden die Kriterien des Abs 1 und 1a (Wertung, nicht modelliert). -/
def jedenfallsVorbehaltsgemeinde (am : Datum) (festlegungFoerderbau : Bool) (fws neu wohnungen : Nat) (befreitNach2a : Bool) : Wertung :=
  match Geltung.regime am with
  | none => .offen
  | some r =>
    if r.abs2a && befreitNach2a then .nein
    else if festlegungFoerderbau || uebersteigtAchtProzent fws neu wohnungen then .ja
    else .offen

/-- § 14 Abs 5: Änderungen sind zum 1. Jänner eines Jahres in Kraft zu setzen. -/
def inkrafttretenOk (d : Datum) : Bool := decide (d.monat = 1 ∧ d.tag = 1)

/-- § 14 Abs 5: Die nächste Evaluierung ist „höchstens“ drei Jahre nach der letzten fällig; ob ein Ende an einem freien Tag weiterrückt,
    ist offen (Höchstfrist, Annahme 1). -/
def evaluierungRechtzeitig (letzte naechste : Datum) : Wertung :=
  if Geltung.seit2024 letzte then Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre letzte 3) naechste else .offen

/-! ## Sätze -/

/-- § 11 Abs 2: 20 Jahre bei der gemeinnützigen Bauvereinigung und bei der Gewerbeerweiterung mit allen Voraussetzungen, sonst zehn;
    offen, solange die Voraussetzungen offen sind. -/
theorem frist_jahre_beispiele :
    fristJahre ⟨2026, 3, 16⟩ (.gewerbeerweiterung .ja) = some 20 ∧
    fristJahre ⟨2026, 3, 16⟩ .gemeinnuetzigeBauvereinigung = some 20 ∧
    fristJahre ⟨2025, 10, 14⟩ .gemeinnuetzigeBauvereinigung = some 20 ∧ fristJahre ⟨2025, 10, 13⟩ .gemeinnuetzigeBauvereinigung = none ∧
    fristJahre ⟨2025, 10, 13⟩ .sonstige = some 10 ∧ fristJahre ⟨2024, 7, 1⟩ .sonstige = none ∧
    fristJahre ⟨2026, 3, 16⟩ (.gewerbeerweiterung .nein) = some 10 ∧ fristJahre ⟨2026, 3, 16⟩ (.gewerbeerweiterung .offen) = none ∧
    fristJahre ⟨2026, 3, 16⟩ .sonstige = some 10 := by decide

/-- Voraussetzungen der lit a offen, Anzeige am 16. 3. 2026: Am 1. 3. 2030 steht die Rechtzeitigkeit trotzdem fest (beide Fristen
    laufen), am 1. 3. 2040 ist sie offen, am 1. 3. 2047 sind beide abgelaufen. -/
theorem gewerbe_offen :
    rechtzeitigBebaut ⟨2026, 3, 16⟩ (.gewerbeerweiterung .offen) ⟨2026, 3, 16⟩ 0 ⟨2030, 3, 1⟩ = .ja ∧
    rechtzeitigBebaut ⟨2026, 3, 16⟩ (.gewerbeerweiterung .offen) ⟨2026, 3, 16⟩ 0 ⟨2040, 3, 1⟩ = .offen ∧
    rechtzeitigBebaut ⟨2026, 3, 16⟩ (.gewerbeerweiterung .offen) ⟨2026, 3, 16⟩ 0 ⟨2047, 3, 1⟩ = .nein := by decide +kernel

/-- § 11 Abs 2 Satz 2: Im Entwicklungsbereich ohne Widmung läuft die Frist nicht; mit späterer Widmung beginnt sie mit dieser, mit früherer Widmung mit der Anzeige; außerhalb des
    Entwicklungsbereichs immer mit der Anzeige. -/
theorem beginn_entwicklungsbereich :
    fristBeginn ⟨2024, 3, 15⟩ true none = none ∧
    fristBeginn ⟨2024, 3, 15⟩ true (some ⟨2025, 1, 10⟩) = some ⟨2025, 1, 10⟩ ∧
    fristBeginn ⟨2024, 3, 15⟩ true (some ⟨2023, 12, 1⟩) = some ⟨2024, 3, 15⟩ ∧
    fristBeginn ⟨2024, 3, 15⟩ false none = some ⟨2024, 3, 15⟩ := by decide

/-- § 11 Abs 2 lit c: Anzeige am 16. November 2025: Das Ende der Zehnjahresfrist ist Freitag, der 16. November 2035; an diesem Tag ist
    die Bebauung rechtzeitig, am 17. November nicht mehr. -/
theorem bebauungsfrist_grenze :
    bebauungsfristEnde 10 ⟨2025, 11, 16⟩ 0 = ⟨2035, 11, 16⟩ ∧
    rechtzeitigBebaut ⟨2025, 11, 16⟩ .sonstige ⟨2025, 11, 16⟩ 0 ⟨2035, 11, 16⟩ = .ja ∧
    rechtzeitigBebaut ⟨2025, 11, 16⟩ .sonstige ⟨2025, 11, 16⟩ 0 ⟨2035, 11, 17⟩ = .nein := by decide +kernel

/-- Anzeige am 16. März 2026: Das rechnerische Ende, der 16. März 2036, ist ein Sonntag. Am Montag, dem 17. März, ist offen, ob die
    Bebauung noch rechtzeitig ist; am 18. März ist sie es nach keiner Lesart. -/
theorem bebauungsfrist_sonntag_offen :
    rechtzeitigBebaut ⟨2026, 3, 16⟩ .sonstige ⟨2026, 3, 16⟩ 0 ⟨2036, 3, 16⟩ = .ja ∧
    rechtzeitigBebaut ⟨2026, 3, 16⟩ .sonstige ⟨2026, 3, 16⟩ 0 ⟨2036, 3, 17⟩ = .offen ∧
    rechtzeitigBebaut ⟨2026, 3, 16⟩ .sonstige ⟨2026, 3, 16⟩ 0 ⟨2036, 3, 18⟩ = .nein := by decide +kernel

/-- § 11 Abs 2 lit b: Eine gemeinnützige Bauvereinigung hat 20 Jahre (Ende Donnerstag, 16. November 2045). -/
theorem bebauungsfrist_bauvereinigung :
    rechtzeitigBebaut ⟨2025, 11, 16⟩ .gemeinnuetzigeBauvereinigung ⟨2025, 11, 16⟩ 0 ⟨2045, 11, 16⟩ = .ja ∧
    rechtzeitigBebaut ⟨2025, 11, 16⟩ .gemeinnuetzigeBauvereinigung ⟨2025, 11, 16⟩ 0 ⟨2045, 11, 17⟩ = .nein := by decide +kernel

/-- § 11 Abs 2 Satz 3 (Lesart: Verlängerung um die nicht eingerechneten Tage): 30 Tage verschieben das rechnerische Ende vom
    16. November 2035 auf Sonntag, den 16. Dezember 2035; der 17. Dezember ist offen. -/
theorem verlaengerung_ende :
    bebauungsfristEnde 10 ⟨2025, 11, 16⟩ 30 = ⟨2035, 12, 16⟩ ∧
    rechtzeitigBebaut ⟨2025, 11, 16⟩ .sonstige ⟨2025, 11, 16⟩ 30 ⟨2035, 12, 16⟩ = .ja ∧
    rechtzeitigBebaut ⟨2025, 11, 16⟩ .sonstige ⟨2025, 11, 16⟩ 30 ⟨2035, 12, 17⟩ = .offen := by decide +kernel

/-- § 16 Abs 1: Rechtskraft 10. 1. 2026: Die sechs Monate enden am 10. 7. 2026. Ohne Verfahren oder bei Abschluss vor dem 10. 7. (etwa am 5. 6. 2026) bleibt das Ende; bei Abschluss am 10. 7. 2026
    selbst (genau am Ende der sechs Monate, Lesart) endet die Frist einen Monat danach (10. 8. 2026); noch anhängig: kein Ende feststehend. -/
theorem vorlage_grenze_tgvg :
    vorlageEnde6 ⟨2026, 1, 10⟩ = ⟨2026, 7, 10⟩ ∧
    vorlageEnde ⟨2026, 1, 10⟩ .keines = some ⟨2026, 7, 10⟩ ∧
    vorlageEnde ⟨2026, 1, 10⟩ (.abgeschlossen ⟨2026, 3, 1⟩ ⟨2026, 6, 5⟩) = some ⟨2026, 7, 10⟩ ∧
    vorlageEnde ⟨2026, 1, 10⟩ (.abgeschlossen ⟨2026, 3, 1⟩ ⟨2026, 7, 9⟩) = some ⟨2026, 7, 10⟩ ∧
    vorlageEnde ⟨2026, 1, 10⟩ (.abgeschlossen ⟨2026, 3, 1⟩ ⟨2026, 7, 10⟩) = some ⟨2026, 8, 10⟩ ∧
    vorlageEnde ⟨2026, 1, 10⟩ (.anhaengig ⟨2026, 3, 1⟩) = none ∧
    vorlageEnde ⟨2026, 1, 10⟩ (.anhaengig ⟨2026, 8, 1⟩) = some ⟨2026, 7, 10⟩ ∧
    vorlageEnde ⟨2024, 7, 1⟩ .keines = none ∧ vorlageEnde ⟨2026, 1, 10⟩ (.abgeschlossen ⟨2026, 8, 1⟩ ⟨2026, 7, 1⟩) = none := by decide

/-- § 16 Abs 2: War das Verfahren nach den sechs Monaten noch anhängig (Abschluss am 20. 9. 2026), endet die Frist am 20. 10. 2026; bei Abschluss am 31. 7. 2026 am 31. 8. 2026. -/
theorem vorlage_verlaengert :
    vorlageEnde ⟨2026, 1, 10⟩ (.abgeschlossen ⟨2026, 3, 1⟩ ⟨2026, 9, 20⟩) = some ⟨2026, 10, 20⟩ ∧
    vorlageEnde ⟨2026, 1, 10⟩ (.abgeschlossen ⟨2026, 3, 1⟩ ⟨2026, 7, 31⟩) = some ⟨2026, 8, 31⟩ := by decide

/-- § 16 Abs 1: Rechtskraft am 16. September 2025: Die sechs Monate enden rechnerisch am 16. März 2026 (Montag), rechtzeitig bis dahin,
    danach nicht. War das Verfahren am Ende der sechs Monate anhängig und läuft es noch, ist die Frist nicht abgelaufen; wurde erst
    nach diesem Tag angezeigt, verlängert das nichts. -/
example :
    vorlageRechtzeitig ⟨2025, 9, 16⟩ .keines ⟨2026, 3, 16⟩ = some .ja ∧
    vorlageRechtzeitig ⟨2025, 9, 16⟩ .keines ⟨2026, 3, 17⟩ = some .nein ∧
    vorlageRechtzeitig ⟨2025, 9, 16⟩ (.anhaengig ⟨2025, 10, 1⟩) ⟨2026, 3, 17⟩ = some .ja ∧
    vorlageRechtzeitig ⟨2025, 9, 16⟩ (.anhaengig ⟨2026, 3, 17⟩) ⟨2026, 3, 17⟩ = some .nein ∧
    vorlageRechtzeitig ⟨2024, 7, 1⟩ .keines ⟨2024, 8, 1⟩ = none := by decide +kernel

/-- § 16 Abs 1: Rechtskraft am 15. September 2025: Das rechnerische Ende, der 15. März 2026, ist ein Sonntag; der Montag ist offen. -/
theorem vorlage_sonntag_offen :
    vorlageRechtzeitig ⟨2025, 9, 15⟩ .keines ⟨2026, 3, 15⟩ = some .ja ∧
    vorlageRechtzeitig ⟨2025, 9, 15⟩ .keines ⟨2026, 3, 16⟩ = some .offen ∧
    vorlageRechtzeitig ⟨2025, 9, 15⟩ .keines ⟨2026, 3, 17⟩ = some .nein := by decide +kernel

/-- Klemmregel (Annahme 1): Rechtskraft am 31. 8. 2025: sechs Monate enden rechnerisch am 28. 2. 2026; zehn Jahre ab dem 29. 2. 2028 am
    28. 2. 2038; Widmung genau am Tag der Anzeige: Beginn an diesem Tag. -/
theorem klemmregel :
    bebauungsfristEnde 10 ⟨2028, 2, 29⟩ 0 = ⟨2038, 2, 28⟩ ∧ vorlageEnde6 ⟨2025, 8, 31⟩ = ⟨2026, 2, 28⟩ ∧
    fristBeginn ⟨2026, 3, 16⟩ true (some ⟨2026, 3, 16⟩) = some ⟨2026, 3, 16⟩ := by decide +kernel

/-- § 23 Abs 1: Abschluss am 1. März 2026: Der 56. Tag, der 26. April 2026, ist ein Sonntag. Nach § 33 Abs 2 AVG wie nach Art 5 EuFrÜb
    ist die Anzeige noch am Montag, dem 27. April, rechtzeitig, am 28. nicht mehr. -/
theorem anzeige_grenze_tgvg :
    anzeigeEnde ⟨2026, 3, 1⟩ = ⟨2026, 4, 26⟩ ∧ anzeigeRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 4, 27⟩ = .ja ∧
    anzeigeRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 4, 28⟩ = .nein := by decide +kernel

/-- § 23 Abs 1: Endet die Frist rechnerisch am 24. Dezember (Abschluss am 29. Oktober 2026), verschiebt § 33 Abs 2 AVG, Art 5 EuFrÜb
    nicht: Am Montag, dem 28. Dezember, ist offen, ob die Anzeige rechtzeitig ist. -/
theorem anzeige_heiligabend_offen :
    anzeigeEnde ⟨2026, 10, 29⟩ = ⟨2026, 12, 24⟩ ∧ anzeigeRechtzeitig ⟨2026, 10, 29⟩ ⟨2026, 12, 28⟩ = .offen := by decide +kernel

/-- § 14 Abs 2 lit b: 8 Freizeitwohnsitze bei 100 Wohnungen übersteigen 8 v. H. nicht, 9 ja; mit den neu zulässigen zusammengerechnet 6 plus 3 ja (9 von 100). -/
theorem vorbehaltsgemeinde_8_prozent :
    uebersteigtAchtProzent 8 0 100 = false ∧ uebersteigtAchtProzent 9 0 100 = true ∧
    uebersteigtAchtProzent 6 3 100 = true ∧ uebersteigtAchtProzent 6 2 100 = false := by decide

/-- Stichtag: Anzeige, Bebauung und Evaluierung vor dem 2. Juli 2024 geben keine Antwort. -/
example : anzeigeRechtzeitig ⟨2024, 7, 1⟩ ⟨2024, 7, 2⟩ = .offen ∧
    rechtzeitigBebaut ⟨2024, 7, 1⟩ .sonstige ⟨2024, 7, 1⟩ 0 ⟨2030, 1, 1⟩ = .offen ∧
    evaluierungRechtzeitig ⟨2023, 6, 1⟩ ⟨2026, 6, 1⟩ = .offen := by decide +kernel

/-- § 14 Abs 2 und 2a: Die Befreiung nach Abs 2a schlägt jede andere Voraussetzung (auch 20 von 100 Freizeitwohnsitzen und eine Festlegung für den geförderten Wohnbau); ohne Befreiung ist die
    Gemeinde mit lit a oder lit b jedenfalls Vorbehaltsgemeinde; sonst bleibt es offen. -/
theorem vorbehaltsgemeinde_ausnahme :
    jedenfallsVorbehaltsgemeinde ⟨2026, 1, 1⟩ true 20 0 100 true = .nein ∧
    jedenfallsVorbehaltsgemeinde ⟨2026, 1, 1⟩ true 20 0 100 false = .ja ∧
    jedenfallsVorbehaltsgemeinde ⟨2026, 1, 1⟩ false 9 0 100 false = .ja ∧
    jedenfallsVorbehaltsgemeinde ⟨2026, 1, 1⟩ false 8 0 100 false = .offen ∧
    jedenfallsVorbehaltsgemeinde ⟨2025, 12, 31⟩ true 20 0 100 true = .ja ∧
    jedenfallsVorbehaltsgemeinde ⟨2024, 7, 1⟩ true 20 0 100 false = .offen := by decide

/-- § 14 Abs 5: Der 1. 1. ist ein zulässiger Tag des Inkrafttretens, der 2. 1. und der 31. 12. nicht; die Evaluierung ist nach genau drei
    Jahren noch rechtzeitig, einen Tag später nicht (1. Juni 2026 ist ein Montag). -/
theorem evaluierung_und_inkrafttreten :
    inkrafttretenOk ⟨2027, 1, 1⟩ = true ∧ inkrafttretenOk ⟨2027, 1, 2⟩ = false ∧ inkrafttretenOk ⟨2026, 12, 31⟩ = false ∧
    evaluierungRechtzeitig ⟨2025, 6, 2⟩ ⟨2028, 6, 2⟩ = .ja ∧ evaluierungRechtzeitig ⟨2025, 6, 2⟩ ⟨2028, 6, 3⟩ = .nein := by decide +kernel

/-! ## Grenzfälle -/

/-- Steht die Dauer nicht fest, gilt nur, was für 10 und 20 Jahre gleich ausfällt. -/
example : rechtzeitigBebautRegel none ⟨2026, 1, 1⟩ 0 ⟨2035, 6, 1⟩ = .ja := by decide
example : rechtzeitigBebautRegel none ⟨2026, 1, 1⟩ 0 ⟨2036, 6, 1⟩ = .offen := by decide
example : rechtzeitigBebautRegel none ⟨2026, 1, 1⟩ 0 ⟨2045, 6, 1⟩ = .offen := by decide
example : rechtzeitigBebautRegel none ⟨2026, 1, 1⟩ 0 ⟨2047, 6, 1⟩ = .nein := by decide
/-- § 16 an den Grenztagen: Einantwortung rechtskräftig am 15. Jänner 2026, sechs Monate bis 15. Juli 2026. -/
example : anhaengigNachSechs ⟨2026, 7, 15⟩ .keines = false := by decide
example : vorlageEnde ⟨2026, 1, 15⟩ (.anhaengig ⟨2026, 7, 15⟩) = none := by decide
example : vorlageRechtzeitig ⟨2026, 1, 15⟩ (.anhaengig ⟨2026, 7, 15⟩) ⟨2027, 1, 1⟩ = some .ja := by decide
example : vorlageEnde ⟨2026, 1, 15⟩ (.abgeschlossen ⟨2026, 7, 15⟩ ⟨2026, 7, 15⟩) = some ⟨2026, 8, 15⟩ := by decide
example : vorlageEnde ⟨2026, 1, 15⟩ (.abgeschlossen ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩) = some ⟨2026, 7, 15⟩ := by decide
example : vorlageEnde ⟨2026, 1, 15⟩ (.abgeschlossen ⟨2026, 8, 3⟩ ⟨2026, 9, 1⟩) = some ⟨2026, 7, 15⟩ := by decide

end AustrianLawLean.TGVG.Fristen
