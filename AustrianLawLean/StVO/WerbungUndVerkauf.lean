import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Werbung, Verkaufsstand, Auto ohne Kennzeichen: Bewilligung und Verbote (§§ 82 bis 85 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 82 (`NOR12155433`) in Kraft ab 1. Oktober 1994, § 83 (`NOR40193330`) in Kraft ab 9. Juni 2017, § 84 (`NOR40175089`) in Kraft ab 6. Oktober 2015, § 85 (`NOR12146680`) in Kraft ab 1. Jänner 1961.

* **Auto ohne Kennzeichen:** Wer es auf der Straße abstellt, braucht eine Bewilligung.
* **Tafeln, Markisen, Schilder:** Sie müssen über dem Gehsteig mindestens 2,20 m hoch hängen, über der Fahrbahn 4,50 m.
* **Werbung an der Freilandstraße** ist bis 100 m neben der Fahrbahn verboten. Die Behörde kann Ausnahmen bewilligen.
* **Wann überhaupt eine Bewilligung nötig ist,** etwa für Infostand oder Flugblätter, steht in `StVO.Verkehrsfremd`.

## Rechtsprechung

Gesucht in der Judikatur des OGH und des VwGH nach §§ 82 bis 85 StVO, die meistzitierten und die neuesten Rechtssätze gelesen; zu § 85 gibt es keine.

* **OGH 2Ob56/12t** (`ECLI:AT:OGH0002:2012:RS0127924`): Ein Wohnmobil ohne Kennzeichen, »ansonsten aber ordnungsgemäß auf einer Straße abgestellt«, begründet »für sich allein keine Besitzstörung«. Die fehlende Bewilligung ist Sache der Verwaltungsbehörde.
* **VwGH Ra 2020/02/0223** (`ECLI:AT:VWGH:2022:RA2020020223.L01`): Die 60 cm Abstand zur Fahrbahn allein entscheiden nicht. »Demnach müssen die Behinderung des Fußgängerverkehrs und die Entfernung von weniger als 60 cm von der Fahrbahn kumulativ vorliegen.«
* **VwGH Ra 2023/02/0116** (`ECLI:AT:VWGH:2023:RA2023020116.L02`): Für die Versagung genügt es, »wenn entweder die Sicherheit oder die Leichtigkeit oder die Flüssigkeit des Verkehrs wesentlich beeinträchtigt wird«.
* **VwGH 97/02/0466** (Dokumentnummer `JWR_1997020466_19991126X02`): Der Schanigarten »gehört unmittelbar zum Betrieb dieses Cafes« und ist kein Gewerbe, das seinem Wesen nach auf der Straße ausgeübt wird. Er braucht daher eine Bewilligung.
* **VwGH 2009/02/0233** (Dokumentnummer `JWR_2009020233_20091016X01`): Die Aufzählung in § 83 Abs 1 ist »nicht erschöpfend«. Auch die Ablenkung durch bewegte Werbung kann der Bewilligung entgegenstehen.
* **VwGH Ra 2022/02/0208** (`ECLI:AT:VWGH:2023:RA2022020208.L02`): Eine Ausnahme vom Werbeverbot braucht einen der drei Gründe des § 84 Abs 3; außerdem darf keine Beeinträchtigung des Verkehrs zu erwarten sein.
* **VwGH Ra 2024/02/0202** (`ECLI:AT:VWGH:2024:RA2024020202.L01`): »Es genügt demnach bereits die Möglichkeit einer solchen Beeinträchtigung.«
* **VwGH Ra 2020/02/0117** (`ECLI:AT:VWGH:2020:RA2020020117.L01`): Das Verbot erfasst »lediglich die Werbungen und Ankündigungen selbst, nicht jedoch die Werbeträger«. Die Behörde muss jedes Plakat mit seinem Inhalt kennen.

## Befunde

* **Reifen wechseln vor der Werkstatt** (`stvo_ausnahme`): Kleine Arbeiten brauchen keine Bewilligung, wenn die Werkstatt dazu befugt ist und man dort halten und parken darf.
* **Schild 2,10 m über dem Gehsteig** (`stvo_hoehe`): zu niedrig. In einer Fußgängerzone ohne Gehsteig gilt die kleinere Höhe nur für die ersten 1,5 m vor der Häuserfront.
* **Werbung 100 m neben der Freilandstraße** (`stvo_werbung`): verboten; bei 101 m nicht mehr. Im Ortsgebiet gilt § 84 nicht.
* **Bauland genügt** (`stvo_werbung`): Seit 2015 kann eine Tafel im Bauland bewilligt werden, auch wenn sie den Autofahrern nichts nützt. Den Verkehr darf sie nicht beeinträchtigen.
* **Kisten auf dem Parkplatz** (`stvo_parkflaeche`): Mit Kisten, Brettern oder Tafeln darf niemand einen Parkplatz freihalten.

## Auslegung

* **Das „oder“ in § 82 Abs 5:** Nach dem Wortlaut genügt es, dass entweder der Verkehr nicht wesentlich beeinträchtigt wird oder kein großer Lärm zu erwarten ist. § 83 Abs 1 sagt aber, dass eine wesentliche Beeinträchtigung des Verkehrs die Bewilligung ausschließt. Das Modell folgt § 83 und VwGH Ra 2023/02/0116. Ist nur großer Lärm zu erwarten, ist das Ergebnis `offen`.
* **§ 85 Abs 1** ist sprachlich mehrdeutig. Sicher verboten ist der Verkauf im Umherziehen, wenn der Verkehr stark ist oder laut geworben wird **und** das in der Nähe der genannten Orte geschieht. Trifft nur das eine oder das andere zu, ist das Ergebnis `offen`.
* **Tankstellen und Werkstätten** (§ 84 Abs 1): Das Gesetz nennt hier keine Entfernung; die Ausnahme des Abs 3 bezieht sich nur auf Abs 2.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder.

## Nicht modelliert

* @nicht-modelliert p82/abs1/satz1, p82/abs1/satz2: siehe `StVO.Verkehrsfremd`; wann eine Tätigkeit verkehrsfremd ist.
* @nicht-modelliert p82/abs3/lite: Musizieren bei Umzügen; siehe `StVO.Verkehrsfremd`.
* @nicht-modelliert p83/abs1/satz1: Pflicht der Behörde zur Prüfung; ihr Ergebnis ist Eingabe.
* @nicht-modelliert p83/abs3/satz1, p83/abs3/satz3: Verständigung der Sicherheitsbehörden und Dauer ihrer Stellungnahme.
* @nicht-modelliert p84/abs1/satz2, p84/abs4/satz2: Kosten der Zeichen und der Entfernung.
* @nicht-modelliert p84/abs3/s1/satz2: Auflagen und Widerruf wie bei § 82 Abs 5.
* @nicht-modelliert p85/abs3: Platz für Bettelmusik; Entscheidung der Behörde.
* Umzüge (§ 86): siehe `StVO.Verkehrsfremd`. Zustimmung des Straßeneigentümers, § 25 Bundesstraßengesetz, Landesrecht. Strafen: siehe `StVO.Verkehrsfremd` und `StVO.Strafkatalog`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 82 Abs 2 bis 7, 83, 84, 85 StVO, VwGH Ra 2020/02/0223, Ra 2022/02/0208, Ra 2024/02/0202, OGH 2Ob56/12t | `stvo_ausnahme`, `stvo_hoehe`, `stvo_bewilligung`, `stvo_versagung`, `stvo_parkflaeche`, `stvo_werbung`, `stvo_verkauf`

namespace AustrianLawLean.StVO.WerbungUndVerkauf

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Bewilligung oder nicht (§ 82 Abs 2 bis 4) -/

/-- Wofür die Straße benützt wird, ohne dass es um Verkehr geht. -/
inductive Benuetzung where
  /-- Auto oder Anhänger ohne Kennzeichentafeln abstellen (Abs 2). -/
  | ohneKennzeichen
  /-- Gewerbe auf Gehsteig oder Gehweg; ob mit festem Standplatz (Abs 3 lit a). -/
  | gewerbeAmGehsteig (festerStandplatz : Bool)
  /-- Ein liegengebliebenes Fahrzeug wegschaffen (Abs 3 lit b). -/
  | pannenfahrzeugWegschaffen
  /-- Es an Ort und Stelle richten: ob das einfacher ist als Wegschaffen und ob der fließende Verkehr behindert wird (Abs 3 lit b). -/
  | pannenfahrzeugRichten (einfacher behindert : Bool)
  /-- Gewerbe, das seinem Wesen nach auf der Straße ausgeübt wird; ob die Betriebsanlage genehmigt ist (Abs 3 lit c). -/
  | wesensgemaessAufDerStrasse (anlageGenehmigt : Bool)
  /-- Material für Bau, Pflege oder Reinigung der Straße (Abs 3 lit d). -/
  | strassenbaumaterial
  /-- Werbung auf der Rückseite von Zeichen gegen Falschfahrer an Autobahnabfahrten: ob sie den Verkehr nicht stört, die Behörde zustimmt und der Unternehmer alle Kosten trägt (Abs 3 lit f). -/
  | werbungFalschfahrertafel (stoertNicht zustimmung zahltAlles : Bool)
  /-- Kleine Arbeit an einem Fahrzeug, etwa Reifenwechsel, vor der Werkstatt: ob der Betrieb befugt ist und Halten und Parken dort erlaubt sind (Abs 4). -/
  | kleineReparaturVorWerkstatt (befugt haltenUndParkenErlaubt : Bool)
  /-- Anderes Verkehrsfremdes, etwa ein Verkaufsstand auf der Fahrbahn. -/
  | andere
  deriving DecidableEq, Repr

/-- § 82 Abs 2 bis 4: Braucht man dafür eine Bewilligung? Vorausgesetzt ist, dass die Benützung unter § 82 fällt.
    * @key p82/abs2
    * @key p82/abs3/satz1
    * @key p82/abs3/lita
    * @key p82/abs3/litb
    * @key p82/abs3/litc
    * @key p82/abs3/litd
    * @key p82/abs3/litf
    * @key p82/abs4 -/
def bewilligungNoetig : Benuetzung → Bool
  | .ohneKennzeichen | .andere => true
  | .gewerbeAmGehsteig fest => fest
  | .pannenfahrzeugWegschaffen | .strassenbaumaterial => false
  | .pannenfahrzeugRichten einfacher behindert => !(einfacher && !behindert)
  | .wesensgemaessAufDerStrasse genehmigt => !genehmigt
  | .werbungFalschfahrertafel a b c => !(a && b && c)
  | .kleineReparaturVorWerkstatt befugt erlaubt => !(befugt && erlaubt)

/-- Befund: Das abgemeldete Auto braucht eine Bewilligung, der Reifenwechsel vor der Werkstatt nicht. -/
theorem stvo_ausnahme :
    bewilligungNoetig .ohneKennzeichen = true ∧ bewilligungNoetig .andere = true ∧ bewilligungNoetig (.gewerbeAmGehsteig false) = false ∧ bewilligungNoetig (.gewerbeAmGehsteig true) = true ∧ bewilligungNoetig .pannenfahrzeugWegschaffen = false ∧ bewilligungNoetig .strassenbaumaterial = false ∧
    bewilligungNoetig (.pannenfahrzeugRichten true false) = false ∧ bewilligungNoetig (.pannenfahrzeugRichten true true) = true ∧ bewilligungNoetig (.pannenfahrzeugRichten false false) = true ∧ bewilligungNoetig (.wesensgemaessAufDerStrasse true) = false ∧ bewilligungNoetig (.wesensgemaessAufDerStrasse false) = true ∧
    bewilligungNoetig (.werbungFalschfahrertafel true true true) = false ∧ bewilligungNoetig (.werbungFalschfahrertafel false true true) = true ∧ bewilligungNoetig (.werbungFalschfahrertafel true false true) = true ∧ bewilligungNoetig (.werbungFalschfahrertafel true true false) = true ∧
    bewilligungNoetig (.kleineReparaturVorWerkstatt true true) = false ∧ bewilligungNoetig (.kleineReparaturVorWerkstatt false true) = true ∧ bewilligungNoetig (.kleineReparaturVorWerkstatt true false) = true := by
  decide

/-- § 82 Abs 7: Darf man Kisten, Bretter oder Tafeln auf eine Parkfläche stellen? Nein.
    * @key p82/abs7 -/
def gegenstandErlaubt (aufParkflaeche kisteBrettOderTafel : Bool) : Bool := !(aufParkflaeche && kisteBrettOderTafel)

/-- Befund: Den Parkplatz mit einer Kiste freihalten ist verboten. -/
theorem stvo_parkflaeche : gegenstandErlaubt true true = false ∧ gegenstandErlaubt false true = true ∧ gegenstandErlaubt true false = true := by decide

/-! ## Wann die Behörde bewilligt (§§ 82 Abs 5, 83) -/

/-- Wo ein Gegenstand über der Straße hängt. -/
inductive Darueber where
  | gehsteig
  | fahrbahn
  /-- Zone ohne Gehsteig (Fußgängerzone, Wohnstraße, Begegnungszone); Abstand von der Häuserfront in cm. -/
  | zoneOhneGehsteig (cmVonHaeuserfront : Nat)
  deriving DecidableEq, Repr

/-- § 83 Abs 1 lit c, Abs 2: Mindesthöhe in cm.
    * @key p83/abs1/litc
    * @key p83/abs2 -/
def mindesthoehe : Darueber → Nat
  | .gehsteig => 220
  | .fahrbahn => 450
  | .zoneOhneGehsteig cm => if cm ≤ 150 then 220 else 450

/-- Befund: 2,20 m über dem Gehsteig, 4,50 m über der Fahrbahn; in der Fußgängerzone zählt der Abstand zum Haus. -/
theorem stvo_hoehe :
    mindesthoehe .gehsteig = 220 ∧ mindesthoehe .fahrbahn = 450 ∧ mindesthoehe (.zoneOhneGehsteig 150) = 220 ∧ mindesthoehe (.zoneOhneGehsteig 151) = 450 := by
  decide

/-- Das Vorhaben, wie es die Behörde prüft. -/
structure Vorhaben where
  strasseBeschaedigt : Bool
  beleuchtungOderTafelnVerdeckt : Bool
  /-- Teile über der Straße: Ort und Höhe in cm. -/
  darueber : List (Darueber × Nat)
  behindertFussgaenger : Bool
  /-- Abstand der Gegenstände von der Fahrbahn in cm. -/
  cmVonFahrbahn : Nat
  /-- Der Verkehr ist aus einem anderen Grund wesentlich beeinträchtigt, etwa durch Ablenkung. -/
  sonstWesentlichBeeintraechtigt : Wertung
  /-- Ungewöhnlich großer Lärm ist zu erwarten. -/
  laerm : Wertung
  /-- Die Landespolizeidirektion hat erklärt, das Vorhaben gefährde die öffentliche Ordnung oder Sicherheit. -/
  polizeiErklaertGefahr : Bool
  deriving Repr

/-- § 83 Abs 1 lit a bis d: Ist der Verkehr wesentlich beeinträchtigt? Die Aufzählung ist nicht abschließend (VwGH 2009/02/0233).
    * @key p83/abs1/satz2
    * @key p83/abs1/lita
    * @key p83/abs1/litb
    * @key p83/abs1/litd -/
def wesentlichBeeintraechtigt (v : Vorhaben) : Wertung :=
  oder (ofBool (v.strasseBeschaedigt || v.beleuchtungOderTafelnVerdeckt || v.darueber.any (fun d => decide (d.2 < mindesthoehe d.1)) || (v.behindertFussgaenger && decide (v.cmVonFahrbahn < 60)))) v.sonstWesentlichBeeintraechtigt

/-- § 82 Abs 5 Satz 1, § 83 Abs 1 und Abs 3 Satz 2: Muss die Behörde bewilligen? Ist nur großer Lärm zu erwarten, ist das `offen`.
    * @key p82/abs5/satz1
    * @key p83/abs3/satz2 -/
def bewilligen (v : Vorhaben) : Wertung :=
  und (ofBool (!v.polizeiErklaertGefahr)) (und (nicht (wesentlichBeeintraechtigt v)) (oder (nicht v.laerm) offen))

/-- Was einer bewilligten Tätigkeit droht. -/
inductive Eingriff where
  /-- Widerrufen oder untersagt: Sie darf nicht weitergehen. -/
  | beendet
  /-- Die Behörde muss die Bewilligung widerrufen. Bis dahin gilt sie. -/
  | behoerdeMussWiderrufen
  /-- Die Polizei darf die Tätigkeit vorübergehend untersagen. Bis dahin darf sie weitergehen. -/
  | polizeiDarfUntersagen
  | keiner
  | offen
  deriving DecidableEq, Repr

/-- § 82 Abs 5 Satz 2 und Abs 6: Was gilt für eine bewilligte Tätigkeit? Sie endet erst mit dem Widerruf der Behörde oder mit der Untersagung durch die Polizei. Die Behörde muss widerrufen, wenn die Voraussetzungen weggefallen sind. Die Polizei darf vorübergehend untersagen, wenn es die Verkehrssicherheit erfordert; das kann zum Widerruf dazukommen.
    * @key p82/abs5/satz2
    * @key p82/abs6 -/
def eingriff (widerrufenOderUntersagt : Bool) (voraussetzungenWeggefallen verkehrssicherheitErfordertEs : Wertung) : Eingriff :=
  if widerrufenOderUntersagt then .beendet else
    match voraussetzungenWeggefallen, verkehrssicherheitErfordertEs with
    | .ja, _ => .behoerdeMussWiderrufen
    | _, .ja => .polizeiDarfUntersagen
    | .nein, .nein => .keiner
    | _, _ => .offen

/-- Beispiel: Tafel 2,30 m über dem Gehsteig, stört niemanden. -/
def tafel : Vorhaben := ⟨false, false, [(.gehsteig, 230)], false, 30, nein, nein, false⟩

/-- Befund: Die harmlose Tafel ist zu bewilligen, auch 30 cm neben der Fahrbahn. Hängt sie zu tief oder zwingt sie Fußgänger zum Ausweichen, nicht. -/
theorem stvo_bewilligung :
    bewilligen tafel = ja ∧ bewilligen { tafel with darueber := [(.gehsteig, 219)] } = nein ∧ bewilligen { tafel with darueber := [(.gehsteig, 220)] } = ja ∧ bewilligen { tafel with behindertFussgaenger := true } = nein ∧ bewilligen { tafel with behindertFussgaenger := true, cmVonFahrbahn := 59 } = nein ∧ bewilligen { tafel with behindertFussgaenger := true, cmVonFahrbahn := 60 } = ja := by
  decide

/-- Befund: Auch Schäden, verdeckte Tafeln, Ablenkung oder eine Erklärung der Polizei verhindern die Bewilligung; beim Lärm ist es offen. Fallen die Voraussetzungen später weg, muss die Behörde widerrufen; erst damit ist Schluss. -/
theorem stvo_versagung :
    bewilligen { tafel with strasseBeschaedigt := true } = nein ∧ bewilligen { tafel with beleuchtungOderTafelnVerdeckt := true } = nein ∧ bewilligen { tafel with sonstWesentlichBeeintraechtigt := ja } = nein ∧ bewilligen { tafel with laerm := ja } = offen ∧ bewilligen { tafel with polizeiErklaertGefahr := true } = nein ∧
    eingriff true nein nein = .beendet ∧ eingriff false ja nein = .behoerdeMussWiderrufen ∧ eingriff false nein ja = .polizeiDarfUntersagen ∧ eingriff false offen ja = .polizeiDarfUntersagen ∧ eingriff false nein nein = .keiner ∧ eingriff false nein offen = .offen ∧ eingriff false offen nein = .offen := by
  decide

/-! ## Werbung neben der Straße (§ 84) -/

/-- Was angekündigt wird. -/
inductive Ankuendigung where
  /-- Werkstatt, Tankstelle oder Radiosender mit Verkehrsfunk; ob mit dem Hinweiszeichen der StVO. -/
  | werkstattTankstelleVerkehrsfunk (mitHinweiszeichen : Bool)
  /-- Werbung auf der Rückseite einer Tafel gegen Falschfahrer nach § 82 Abs 3 lit f. -/
  | falschfahrertafel
  | andere
  deriving DecidableEq, Repr

/-- § 84 Abs 1 und 2: Ist die Werbung ohne Ausnahmebewilligung verboten? Entfernung vom Fahrbahnrand in Metern.
    * @key p84/abs1/satz1
    * @key p84/abs2/satz1
    * @key p84/abs2/satz2 -/
def werbungVerboten (ortsgebiet : Bool) (a : Ankuendigung) (meter : Nat) : Bool :=
  !ortsgebiet && match a with
    | .werkstattTankstelleVerkehrsfunk zeichen => !zeichen
    | .falschfahrertafel => false
    | .andere => decide (meter ≤ 100)

/-- § 84 Abs 3: Muss die Behörde eine Ausnahme von Abs 2 bewilligen? Es braucht einen der drei Gründe, und eine Beeinträchtigung des Verkehrs darf nicht zu erwarten sein; schon ihre Möglichkeit schadet (VwGH Ra 2024/02/0202).
    * @key p84/abs3/satz1
    * @key p84/abs3/z1
    * @key p84/abs3/z2
    * @key p84/abs3/z3
    * @key p84/abs3/s1/satz1 -/
def ausnahmeBewilligen (dringlichesBeduerfnis erheblichesInteresse : Wertung) (bauland : Bool) (beeintraechtigungMoeglich : Wertung) : Wertung :=
  und (oder (oder dringlichesBeduerfnis erheblichesInteresse) (ofBool bauland)) (nicht beeintraechtigungMoeglich)

/-- § 84 Abs 4 Satz 1: Muss die Behörde die Werbung ohne weiteres Verfahren entfernen lassen? Nur Werbung, die gegen Abs 2 verstößt.
    * @key p84/abs4/satz1 -/
def entfernen (ortsgebiet : Bool) (meter : Nat) (bewilligt : Bool) : Bool := werbungVerboten ortsgebiet .andere meter && !bewilligt

/-- Befund: Bis 100 m neben der Freilandstraße ist Werbung verboten, im Ortsgebiet nicht. Im Bauland ist eine Ausnahme möglich. -/
theorem stvo_werbung :
    werbungVerboten false .andere 100 = true ∧ werbungVerboten false .andere 101 = false ∧ werbungVerboten true .andere 5 = false ∧ werbungVerboten false (.werkstattTankstelleVerkehrsfunk true) 5 = false ∧ werbungVerboten false (.werkstattTankstelleVerkehrsfunk false) 150 = true ∧ werbungVerboten false .falschfahrertafel 1 = false ∧
    ausnahmeBewilligen nein nein true nein = ja ∧ ausnahmeBewilligen nein nein false nein = nein ∧ ausnahmeBewilligen nein ja false nein = ja ∧ ausnahmeBewilligen ja nein false nein = ja ∧ ausnahmeBewilligen ja ja true ja = nein ∧ ausnahmeBewilligen nein nein true offen = offen ∧
    entfernen false 50 false = true ∧ entfernen false 50 true = false ∧ entfernen true 50 false = false := by
  decide

/-! ## Verkauf im Umherziehen (§ 85) -/

/-- § 85 Abs 1: Ist der Verkauf im Umherziehen hier verboten? `nahe`: in der Nähe von Krankenhaus, Schule, Theater, Kino, Markt und Ähnlichem während der Betriebszeit oder vor einer Kirche während des Gottesdienstes.
    * @key p85/abs1 -/
def umherziehenVerboten (starkerVerkehr laermendeWerbung nahe : Wertung) : Wertung :=
  let anlass := oder starkerVerkehr laermendeWerbung
  oder (und anlass nahe) (und (oder anlass nahe) offen)

/-- § 85 Abs 2: Darf die Auslage von der Straße aus geordnet werden?
    * @key p85/abs2 -/
def auslageOrdnen (schwacherVerkehr behindert : Wertung) : Wertung := und schwacherVerkehr (nicht behindert)

/-- Befund: Laut werbender Verkauf vor der Schule ist während des Unterrichts verboten. Ohne Lärm, bei wenig Verkehr und fern solcher Orte nicht. -/
theorem stvo_verkauf :
    umherziehenVerboten nein ja ja = ja ∧ umherziehenVerboten ja nein ja = ja ∧ umherziehenVerboten nein nein nein = nein ∧ umherziehenVerboten ja nein nein = offen ∧ umherziehenVerboten nein nein ja = offen ∧
    auslageOrdnen ja nein = ja ∧ auslageOrdnen nein nein = nein ∧ auslageOrdnen ja ja = nein := by
  decide

end AustrianLawLean.StVO.WerbungUndVerkauf
