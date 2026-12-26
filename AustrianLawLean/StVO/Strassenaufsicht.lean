import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Anhalten durch die Polizei, Schülerlotsen, Unfallhäufung, Verkehrsspiegel (§§ 96 bis 98 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 96 (`NOR40276979`) in Kraft ab 24. April 2026, § 97 (`NOR40276995`) in Kraft ab 1. Mai 2026, § 97a (`NOR12155445`) in Kraft ab 1. Oktober 1994, § 98 (`NOR40147698`) in Kraft ab 31. März 2013.

* **Anhalten:** Die Polizei darf Lenker ohne Verdacht zur Kontrolle anhalten. Der Lenker muss stehen bleiben.
* **Anweisungen** der Polizei gehen Verkehrszeichen vor. Gefährdet ihre Befolgung jemanden, darf man sie nicht befolgen.
* **Schülerlotsen** dürfen Fahrzeuge anhalten, aber nur nahe der Schule oder als Begleitung einer Kindergruppe und nicht an einer Ampel.
* **Die Behörde** muss Verkehrszeichen alle fünf Jahre prüfen und bei wiederholten Unfällen handeln.

## Rechtsprechung

Gesucht in der Judikatur des OGH und des VwGH nach §§ 96 bis 98 StVO, die meistzitierten und die neuesten Rechtssätze gelesen; zu § 97a gibt es keine.

* **VwGH 90/03/0172** (Dokumentnummer `JWR_1990030172_19901128X02`): Haltezeichen bei der Verkehrsregelung (§ 37) sind »nicht um individuelle Aufforderungen, sondern um generelle Anordnungen«. Wer sie missachtet, verstößt nicht gegen § 97 Abs 5.
* **VwGH 2001/03/0180** (Dokumentnummer `JWR_2001030180_20031118X03`): Ein Beamter in Zivil muss erklären, dass er im Dienst ist. Dafür genügt es, dass er auf Verlangen den Dienstausweis vorweist.
* **VwGH Ra 2019/02/0132** (`ECLI:AT:VWGH:2020:RA2019020132.L01`): Für den Geschwindigkeitstrichter vor einer Kontrolle »ist ein Aktenvermerk erforderlich«; ohne ihn ist die Beschränkung nicht wirksam.
* **VwGH Ro 2023/02/0013** (Dokumentnummer `JWR_2023020013_20240613J06`): Einen Verkehrsspiegel darf der Straßenerhalter »auch ohne behördlichen Auftrag« anbringen.
* **VwGH Ra 2023/02/0078** (`ECLI:AT:VWGH:2024:RA2023020078.L01`): Auch andere Verkehrsstrafen, die nicht im Verzeichnis nach § 96 Abs 7 stehen, dürfen bei der Strafhöhe zählen. Das Verzeichnis »steht der Berücksichtigung sonstiger Verstöße« »nicht entgegen«.
* **OGH 6Ob503/82** (`ECLI:AT:OGH0002:1982:RS0030105`): Der Straßenerhalter kann Verstöße gegen die StVO nicht selbst vor Gericht abstellen lassen; dafür ist die Behörde da.

## Befunde

* **Kontrolle ohne Verdacht** (`stvo_anhalten`): Schon die bloße Lenker- oder Fahrzeugkontrolle rechtfertigt das Anhalten. Ein Privater darf es nicht.
* **Winkt mich der Polizist über Rot?** (`stvo_anordnung`): Dann gilt seine Anordnung. Wer dabei jemanden gefährden würde, darf ihr nicht folgen.
* **Schülerlotse an der Ampel** (`stvo_lotse`): Er darf dort nicht regeln.
* **Verzeichnis der Strafen** (`stvo_verzeichnis`): Schwere Verstöße stehen fünf Jahre im Verzeichnis der Behörde. Eine gewöhnliche Strafe nach Abs 3 kommt nicht hinein.
* **Lücke seit 2009:** § 96 Abs 7 nennt „§ 99 Abs. 1 bis 2“. Die Absätze 2a bis 2g stehen dahinter; nach dem Wortlaut kommen Strafen für sehr hohe Geschwindigkeit nicht in dieses Verzeichnis.

## Auslegung

* **„§ 99 Abs. 1 bis 2“** in § 96 Abs 7 ist als Abs 1, 1a, 1b und 2 gelesen.
* **„innerhalb der letzten fünf Jahre“** bestraft: gezählt ab dem Tag der Bestrafung, den der Aufrufer wählt.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. Seit 1. Mai 2026 muss die Polizei bei Verstößen aus der Zufahrtskontrolle (§ 98h) nicht helfen, das Strafverfahren einzuleiten.

## Nicht modelliert

* @nicht-modelliert p96/abs1/satz2, p96/abs1a/satz2: Mitteilung an andere Behörden und Aktenvermerk.
* @nicht-modelliert p96/abs3: Zeichen an der Kreuzung zweier Vorrangstraßen; siehe `StVO.Vorrang`.
* @nicht-modelliert p96/abs4, p96/abs5, p96/abs6: Taxistandplätze, Haltestellen und besondere Überwachung; Aufgaben der Behörde.
* @nicht-modelliert p96/abs7/satz2: Meldung an die Behörde des Hauptwohnsitzes.
* @nicht-modelliert p96/abs1a/satz3, p96/abs7/satz3: nur Anmerkungen des RIS zu aufgehobenen Absätzen.
* @nicht-modelliert p97/abs1/lita, p97/abs1/litc: Vorbeugung und Zwang; Aufgaben ohne eigene Bedingung.
* @nicht-modelliert p97/abs1/s1/satz3, p97/abs1/s1/satz4: Ermächtigung von Gemeindewachen.
* @nicht-modelliert p97/abs2: Vereidigung und Dienstabzeichen.
* @nicht-modelliert p97/abs3/satz2, p97/abs3/satz3: Armbinde und Ausweis; Regelung an Straßenbahnhaltestellen.
* @nicht-modelliert p97/abs5a, p97/abs6: Begleitung von Sondertransporten; Sichtbarkeit der Regelnden.
* @nicht-modelliert p97a/abs1, p97a/abs2: Betrauung und Ausrüstung der Schülerlotsen; ob sie vorliegen, ist Eingabe.
* @nicht-modelliert p98/abs1/satz2, p98/abs1/satz3, p98/abs4: Anhörung und Information des Straßenerhalters.
* @nicht-modelliert p98/abs2: Warnkleidung der Straßenarbeiter.
* Zeichen und Ampeln: siehe `StVO.Lichtzeichen`. Atemluftprobe: siehe `StVO.AlkoholKontrolle`. Identitätsfeststellung und Durchsuchung: Sicherheitspolizeigesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 96 bis 98 StVO, VwGH 90/03/0172, 2001/03/0180, Ra 2019/02/0132, Ro 2023/02/0013 | `stvo_anhalten`, `stvo_anordnung`, `stvo_mitwirkung`, `stvo_lotse`, `stvo_behoerde`, `stvo_verzeichnis`, `stvo_strassenerhalter`

namespace AustrianLawLean.StVO.Strassenaufsicht

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Anhalten und Anweisungen (§ 97) -/

/-- Wer auffordert. -/
inductive Person where
  /-- Polizei oder Gemeindewache, erkennbar im Dienst. -/
  | organ
  /-- Zollorgan; ob auf dem Amtsplatz des Zolls. -/
  | zoll (aufAmtsplatz : Bool)
  /-- Beamter in Zivil, der nicht erklärt hat, im Dienst zu sein. -/
  | zivilOhneErklaerung
  /-- Person, die die Behörde bei Gefahr oder im Ausnahmefall mit der Verkehrsregelung betraut hat (Abs 3). -/
  | betraut
  /-- Mitarbeiter der Mauteinhebung; ob im Bereich der Mautstelle. -/
  | mautpersonal (imMautbereich : Bool)
  | privater
  deriving DecidableEq, Repr

/-- § 97 Abs 1a: Handelt die Person als Organ der Straßenaufsicht?
    * @key p97/abs1a/satz1 -/
def Person.istOrgan : Person → Bool
  | .organ => true
  | .zoll amtsplatz => amtsplatz
  | _ => false

/-- Wozu angehalten wird. -/
inductive Anlass where
  /-- Lenker- oder Fahrzeugkontrolle; ein Verdacht ist nicht nötig. -/
  | kontrolle
  /-- Andere Amtshandlung gegen den Lenker oder einen Mitfahrer. -/
  | amtshandlung
  /-- Verkehrszählung und Ähnliches. -/
  | verkehrserhebung
  /-- Etwas anderes, etwa Werbung. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 97 Abs 5 Satz 1 und 2: Muss der Lenker stehen bleiben? Die Aufforderung muss deutlich sichtbar oder hörbar sein.
    * @key p97/abs5/satz1
    * @key p97/abs5/satz2 -/
def mussAnhalten (p : Person) (a : Anlass) (deutlichesZeichen : Wertung) : Wertung := und (ofBool (p.istOrgan && a != .anderes)) deutlichesZeichen

/-- Befund: Die Polizei darf ohne Verdacht kontrollieren. Einem Beamten in Zivil, der sich nicht erklärt, muss niemand folgen. -/
theorem stvo_anhalten :
    mussAnhalten .organ .kontrolle ja = ja ∧ mussAnhalten .organ .verkehrserhebung ja = ja ∧ mussAnhalten .organ .amtshandlung ja = ja ∧ mussAnhalten .organ .anderes ja = nein ∧ mussAnhalten .organ .kontrolle nein = nein ∧ mussAnhalten (.zoll true) .kontrolle ja = ja ∧ mussAnhalten (.zoll false) .kontrolle ja = nein ∧
    mussAnhalten .zivilOhneErklaerung .kontrolle ja = nein ∧ mussAnhalten .privater .kontrolle ja = nein ∧ mussAnhalten .betraut .kontrolle ja = nein := by
  decide

/-- § 97 Abs 5 Satz 3 und 4: Gilt die Beschränkung (Geschwindigkeitstrichter) vor der Kontrollstelle? Sie muss notwendig, durch Zeichen kundgemacht und im Aktenvermerk festgehalten sein.
    * @key p97/abs5/satz3
    * @key p97/abs5/satz4 -/
def trichterGilt (notwendig : Wertung) (zeichenAufgestellt aktenvermerk : Bool) : Wertung := und (ofBool (zeichenAufgestellt && aktenvermerk)) notwendig

/-- Was der Straßenbenützer mit einer Anordnung tun muss. -/
inductive Reaktion where
  | befolgen
  /-- Er darf nicht folgen, weil jemand gefährdet oder etwas beschädigt würde. -/
  | nichtBefolgen
  /-- § 97 gibt der Person diese Befugnis nicht. Ob man eine Anordnung verweigern darf, die ein Polizist ohne Notwendigkeit gibt, ist damit nicht gesagt; das rechnet das Modell nicht. -/
  | keineBefugnis
  | offen
  deriving DecidableEq, Repr

/-- § 97 Abs 1a Satz 2, Abs 3 Satz 1 und Abs 4: Was gilt bei einer Anordnung für den Einzelfall, auch wenn sie von Verkehrszeichen abweicht? Mautpersonal darf im Mautbereich nur den Verkehr mit Arm- oder Lichtzeichen regeln; auch das ist hier als Anordnung behandelt.
    * @key p97/abs1a/satz2
    * @key p97/abs3/satz1
    * @key p97/abs4/satz1
    * @key p97/abs4/satz2
    * @key p97/abs4/lita
    * @key p97/abs4/litb -/
def anordnung (p : Person) (verkehrErfordertEs ohneGefahrMoeglich : Wertung) : Reaktion :=
  let befugt := match p with
    | .organ | .betraut => true
    | .zoll x | .mautpersonal x => x
    | .zivilOhneErklaerung | .privater => false
  if !befugt then .keineBefugnis else
    match ohneGefahrMoeglich, verkehrErfordertEs with
    | .nein, _ => .nichtBefolgen
    | .ja, .ja => .befolgen
    | .ja, .nein => .keineBefugnis
    | _, _ => .offen

/-- Befund: Die Anweisung der Polizei geht vor. Würde sie jemanden gefährden, darf man ihr nicht folgen. -/
theorem stvo_anordnung :
    anordnung .organ ja ja = .befolgen ∧ anordnung .organ ja nein = .nichtBefolgen ∧ anordnung .organ nein ja = .keineBefugnis ∧ anordnung .organ ja offen = .offen ∧ anordnung .organ offen ja = .offen ∧ anordnung .betraut ja ja = .befolgen ∧ anordnung (.zoll true) ja ja = .befolgen ∧ anordnung (.zoll false) ja ja = .keineBefugnis ∧
    anordnung (.mautpersonal true) ja ja = .befolgen ∧ anordnung (.mautpersonal false) ja ja = .keineBefugnis ∧ anordnung .privater ja ja = .keineBefugnis ∧ anordnung .zivilOhneErklaerung ja ja = .keineBefugnis ∧
    trichterGilt ja true true = ja ∧ trichterGilt ja true false = nein ∧ trichterGilt ja false true = nein ∧ trichterGilt nein true true = nein := by
  decide

/-- Wodurch der Verstoß festgestellt wurde. -/
inductive Quelle where
  | zufahrtskontrolle
  /-- Radar der Gemeinde im übertragenen Wirkungsbereich. -/
  | gemeinderadar
  | sonst
  deriving DecidableEq, Repr

/-- § 97 Abs 1 lit b und Satz 2: Muss die Bundespolizei dabei mitwirken, das Strafverfahren einzuleiten? Vorbeugen (lit a) und Zwang anwenden (lit c) muss sie unabhängig davon.
    * @key p97/abs1/satz1
    * @key p97/abs1/litb
    * @key p97/abs1/s1/satz1
    * @key p97/abs1/s1/satz2 -/
def bundespolizeiLeitetStrafverfahrenMitEin (q : Quelle) : Bool := q == .sonst

/-- Befund: Bei Verstößen aus dem Gemeinderadar und der Zufahrtskontrolle muss die Bundespolizei nicht helfen, das Strafverfahren einzuleiten. -/
theorem stvo_mitwirkung : bundespolizeiLeitetStrafverfahrenMitEin .zufahrtskontrolle = false ∧ bundespolizeiLeitetStrafverfahrenMitEin .gemeinderadar = false ∧ bundespolizeiLeitetStrafverfahrenMitEin .sonst = true := by decide

/-! ## Schülerlotsen (§ 97a) -/

/-- § 97a Abs 3 und 4: Muss der Lenker dem Schülerlotsen folgen und anhalten?
    * @key p97a/abs3/satz1
    * @key p97a/abs3/satz2
    * @key p97a/abs3/lita
    * @key p97a/abs3/litb
    * @key p97a/abs4 -/
def lotseBefolgen (betrautUndAusgeruestet deutlichesZeichen ampelRegelt : Bool) (schulwegNaheSchuleOderKindergarten : Wertung) (begleitetGeschlosseneGruppe : Bool) : Wertung :=
  und (ofBool (betrautUndAusgeruestet && deutlichesZeichen && !ampelRegelt)) (oder schulwegNaheSchuleOderKindergarten (ofBool begleitetGeschlosseneGruppe))

/-- Befund: Vor der Schule muss man anhalten; an der Ampel darf der Lotse nicht regeln. -/
theorem stvo_lotse :
    lotseBefolgen true true false ja false = ja ∧ lotseBefolgen true true false nein true = ja ∧ lotseBefolgen true true false nein false = nein ∧ lotseBefolgen true true true ja false = nein ∧ lotseBefolgen false true false ja false = nein ∧ lotseBefolgen true false false ja false = nein := by
  decide

/-! ## Pflichten der Behörde (§ 96) -/

/-- § 96 Abs 1 Satz 1, Abs 1a Satz 1: Muss die Behörde Maßnahmen gegen weitere Unfälle prüfen, und müssen sie verwirklicht werden? Zuerst (prüfen), dann (verwirklichen).
    * @key p96/abs1/satz1
    * @key p96/abs1a/satz1 -/
def unfallhaeufung (wiederholtUnfaelle massnahmeFestgestellt moeglich : Wertung) : Wertung × Wertung := (wiederholtUnfaelle, und massnahmeFestgestellt moeglich)

/-- § 96 Abs 2: Ist die Überprüfung eines Verkehrszeichens an diesem Tag überfällig? Mindestens alle fünf Jahre; nicht mehr nötige Zeichen sind zu entfernen.
    * @key p96/abs2/satz1
    * @key p96/abs2/satz2 -/
def pruefungUeberfaellig (zuletzt heute : Datum) : Bool := (zuletzt.plusJahre 5).lt heute

/-- Befund: Zuletzt am 1. März 2021 geprüft: am 1. März 2026 noch rechtzeitig, am Tag darauf überfällig. -/
theorem stvo_behoerde :
    unfallhaeufung ja nein ja = (ja, nein) ∧ unfallhaeufung ja ja ja = (ja, ja) ∧ unfallhaeufung nein ja nein = (nein, nein) ∧ pruefungUeberfaellig ⟨2021, 3, 1⟩ ⟨2026, 3, 1⟩ = false ∧ pruefungUeberfaellig ⟨2021, 3, 1⟩ ⟨2026, 3, 2⟩ = true := by
  decide

/-- Wofür bestraft wurde. -/
inductive Strafgrund where
  /-- § 99 Abs 1, 1a, 1b oder 2 StVO, etwa Alkohol oder Unfallflucht. -/
  | abs1Bis2
  /-- § 99 Abs 2a bis 2g, etwa sehr hohe Geschwindigkeit. -/
  | abs2aBis2g
  /-- § 37a FSG: 0,5 bis unter 0,8 Promille. -/
  | fsg37a
  /-- § 99 Abs 3 oder 4 StVO. -/
  | abs3Oder4
  deriving DecidableEq, Repr

/-- § 96 Abs 7 Satz 1: Steht die Strafe im Verzeichnis der Behörde des Hauptwohnsitzes?
    * @key p96/abs7/satz1 -/
def imVerzeichnis (g : Strafgrund) (bestraftAm heute : Datum) : Bool :=
  (g == .abs1Bis2 || g == .fsg37a) && heute.le (bestraftAm.plusJahre 5)

/-- Befund: Die Alkoholstrafe bleibt fünf Jahre vorgemerkt; Falschparken nie. -/
theorem stvo_verzeichnis :
    imVerzeichnis .abs1Bis2 ⟨2021, 12, 26⟩ ⟨2026, 12, 26⟩ = true ∧ imVerzeichnis .abs1Bis2 ⟨2021, 12, 25⟩ ⟨2026, 12, 26⟩ = false ∧ imVerzeichnis .fsg37a ⟨2024, 1, 1⟩ ⟨2026, 12, 26⟩ = true ∧ imVerzeichnis .abs3Oder4 ⟨2026, 1, 1⟩ ⟨2026, 12, 26⟩ = false ∧ imVerzeichnis .abs2aBis2g ⟨2026, 1, 1⟩ ⟨2026, 12, 26⟩ = false := by
  decide

/-! ## Der Straßenerhalter (§ 98) -/

/-- Verfahren nach der StVO. -/
inductive Verfahren where
  /-- Lenkverbot (§ 59), Rad für Kinder unter 12 (§ 65), Verkehrsunterricht (§ 101). -/
  | lenkverbotRadausweisUnterricht
  /-- Strafverfahren (§ 99); ob auch über Schäden des Straßenerhalters entschieden wird (§ 100 Abs 6). -/
  | strafe (mitAnspruechenDesErhalters : Bool)
  /-- Jedes andere, etwa eine Bewilligung nach § 82 oder § 90. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 98 Abs 1 Satz 1: Ist der Straßenerhalter Partei?
    * @key p98/abs1/satz1 -/
def erhalterIstPartei : Verfahren → Bool
  | .lenkverbotRadausweisUnterricht => false
  | .strafe mitAnspruechen => mitAnspruechen
  | .anderes => true

/-- § 98 Abs 3: Darf der Straßenerhalter die Einrichtung ohne Auftrag der Behörde anbringen und behalten? Nicht, wenn sie eine Verordnung braucht (§ 44 Abs 1) oder die Behörde die Entfernung verlangt.
    * @key p98/abs3/satz1
    * @key p98/abs3/satz2
    * @key p98/abs3/satz3 -/
def erhalterDarfAnbringen (brauchtVerordnung behoerdeVerlangtEntfernung : Bool) : Bool := !brauchtVerordnung && !behoerdeVerlangtEntfernung

/-- Befund: Den Verkehrsspiegel darf der Straßenerhalter selbst anbringen, die Tempo-30-Tafel nicht. -/
theorem stvo_strassenerhalter :
    erhalterIstPartei .anderes = true ∧ erhalterIstPartei (.strafe false) = false ∧ erhalterIstPartei (.strafe true) = true ∧ erhalterIstPartei .lenkverbotRadausweisUnterricht = false ∧ erhalterDarfAnbringen false false = true ∧ erhalterDarfAnbringen true false = false ∧ erhalterDarfAnbringen false true = false := by
  decide

end AustrianLawLean.StVO.Strassenaufsicht
