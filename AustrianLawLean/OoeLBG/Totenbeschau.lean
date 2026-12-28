import AustrianLawLean.OoeLBG.Grab

/-!
# Oö. Leichenbestattungsgesetz 1985: Todesfallsanzeige, Totenbeschau und Obduktion

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Leichenbestattungsgesetz 1985, Gesetzesnummer 10000224, Fassung vom 27. Dezember 2026, CC BY 4.0. § 2
(`LOO40024393`, in Kraft seit 1. Dezember 2023); §§ 3, 5, 6, 7, 8, 10, 13, 14 (`LOO40024865`, `LOO40024867`, `LOO40024868`,
`LOO40024869`, `LOO40024870`, `LOO40024871`, `LOO40024873`, `LOO40024872`, in Kraft seit 19. April 2024); § 11 (`LOO12002806`,
in Kraft seit 20. April 1985); § 12 (`LOO40003417`, in Kraft seit 1. August 2002).

**§ 3 Abs 2 lit a:** Bei einem Tod am Wohnsitz sind anzeigepflichtig „die Familienangehörigen des Verstorbenen, die mit ihm
im gemeinsamen Haushalt gelebt haben; andere Wohnungsgenossen oder Pflegepersonen des Verstorbenen; der Wohnungsinhaber; der
Hausbesitzer bzw. Hausverwalter; die Anzeigepflicht besteht für jede dieser Personen nur insoweit, als eine in der Reihenfolge
früher genannte Person nicht vorhanden oder zur unverzüglichen Erstattung der Anzeige nicht in der Lage ist;“

**§ 6 Abs 1:** „Die Totenbeschauerin bzw. der Totenbeschauer hat die Totenbeschau binnen 24 Stunden nach Erhalt der
Todesfallanzeige vorzunehmen.“

**§ 10 Abs 3:** „Eine Obduktion darf erst nach erfolgter Totenbeschau vorgenommen werden; sofern es sich nicht um eine
behördlich angeordnete Obduktion handelt, darf sie überdies erst nach Ausstellung des Totenbeschauscheines vorgenommen
werden.“

**§ 10 Abs 5 Satz 3:** „Bei Meinungsverschiedenheiten unter den berufenen Angehörigen gleichen Grades gilt die Einwilligung
als nicht gegeben.“

## Geltungsbeginn

Jede Funktion mit `stichtag` gibt vor dem Inkrafttreten der genannten Fassung `none`. Die Fassungen vor dem 19. April 2024
sind nicht modelliert. Der Text des § 11 enthält Änderungen aus LGBl. Nr. 84/1993 und 59/1995; dass er für 1985 bis 1993 gleich
lautete, ist eine ungeprüfte Annahme.

## Rechnung (Lesarten)

* **§ 6 Abs 1:** ‚binnen 24 Stunden‘ in ganzen Stunden ab Erhalt der Anzeige; die 24. Stunde ist noch rechtzeitig.
* **§ 8 Abs 5:** Der Beginn der zehn Jahre ist nicht genannt. Das Modell rechnet ab der Ausstellung; davor darf der Schein nicht
  vernichtet werden, am zehnten Jahrestag ist das Ergebnis `offen`, danach steht der Vernichtung nach dieser Mindestfrist nichts
  entgegen.
* **§ 10 Abs 4:** Der Wortlaut nennt die letztwillige Anordnung als Grundlage und lässt das Verlangen der Angehörigen zu, wenn
  „eine solche nicht“ vorliegt. Ob eine letztwillige Untersagung die Angehörigen bindet, sagt er nicht: `offen`.
* **§ 10 Abs 2:** Die Bestimmungen über Obduktionen in Krankenanstalten (§ 49 Oö. KAG 1997, `LOO40011355`) und die
  strafprozessualen Obduktionen bleiben unberührt. § 49 Oö. KAG ist nicht modelliert: Bei Verstorbenen einer öffentlichen
  Krankenanstalt sagt `privateObduktion` deshalb nur, ob eine Grundlage nach § 10 Abs 4 feststeht, sonst `none`.
* **§ 10 Abs 5:** Die Rangfolge ist Ehegattin, Ehegatte, Partnerin oder Partner; dann Nachkommen (samt deren Ehegatten und eingetragenen Partnern,
  Stellung `nachkommePartner` im selben Rang) nach dem Grad; dann Vorfahren nach dem Grad; dann Geschwister und deren Kinder. Zwischen einem Geschwister und einem Kind eines
  Geschwisters ordnet der Wortlaut nichts an (verschiedener Grad, eine Gruppe): Widersprechen sie einander, ist das Ergebnis
  `offen`. Verschwägerte haben im Modell keinen Rang: Stimmen sie anders als die übrigen oder untereinander verschieden, ist das
  Ergebnis `offen`.

## Rechtsprechung

Abfragen am 27. Dezember 2026: Suchworte ‚Leichenbestattungsgesetz‘ und ‚Bestattungswesengesetz Burgenland‘ bei Vwgh, Justiz und
Vfgh (Rechtssätze; die Treffer des Vfgh betreffen die Steiermark, Wien und das B-VG) und beim Lvwg (Entscheidungstexte: zwei zu
Tirol, eine zu § 33 Bgld. LBwG, siehe `BgldLBG.Anlagen`); nach Norm bei Vwgh und Lvwg zu §§ 10, 15 und 31 Oö. und §§ 11 und
19 Bgld. (ein Treffer, zu § 31 Oö., siehe `OoeLBG.Anlagen`). Zu den hier modellierten Bestimmungen fand sich keine Entscheidung.

## Nicht modelliert

* § 1 Abs 2 (Zweck), § 2 Abs 2, 3, 6 (Bestellung, Angelobung, kriminalpolizeiliche Leichenbeschau), § 3 Abs 4 und 5, § 4
  (Auskunfts- und Befolgungspflicht), § 6 Abs 2 (Inhalt der Feststellungen), § 7 Abs 3, § 8 Abs 1, 3 und 4 (Inhalt und Verteilung des Scheins),
  § 8 Abs 5 Satz 2 (Einsicht), § 9, § 11 Abs 1 Sätze 1 und 2 (Raum, Person des Obduzenten, Verständigung), Abs 2 Satz 3
  (fremde Einrichtungen), Abs 3 bis 6 (Niederschrift, Verordnung), § 14 Satz 2 (Meldung der Thanatopraxie).
* Was ‚in der Lage‘, ‚Verdacht‘, ‚zwingende Gründe‘, ‚wichtige Gründe‘ und ‚ohne Schaden für das Ergebnis‘ heißen: Eingaben.
* § 49 Oö. KAG 1997 (Obduktion in Krankenanstalten ohne behördliche Anordnung).
* Strafen (§ 39): siehe `OoeLBG.Strafen`.
-/

-- Modultabelle: §§ 2, 3, 5 bis 8, 10 bis 14 Oö. Leichenbestattungsgesetz 1985 | `frueher_genannte_entlasten`, `uneinigkeit_gleichen_grades`, `obduktion_erst_nach_beschau`

namespace AustrianLawLean.OoeLBG.Totenbeschau

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.OoeLBG.Grab (ab inKraft)

/-- Inkrafttreten der Fassung des § 2. -/
def inKraft2 : Datum := ⟨2023, 12, 1⟩

/-- Inkrafttreten der Fassung des § 11. -/
def inKraft11 : Datum := ⟨1985, 4, 20⟩

/-- Inkrafttreten der Fassung des § 12. -/
def inKraft12 : Datum := ⟨2002, 8, 1⟩

/-! ## §§ 2 und 3: Wer beschaut, wer anzeigt -/

/-- Wer zur Totenbeschau berufen ist (§ 2 Abs 1 und 5). -/
inductive Beschauer where
  /-- Ärztliche Leitung oder die von ihr bestimmten Ärzte der öffentlichen Krankenanstalt. -/
  | anstalt
  /-- Gemeindeärzte, Stellvertreter und die von der Gemeinde bestellten Ärzte. -/
  | gemeinde
  /-- § 2 Abs 5: im Ausnahmefall kann der Bürgermeister einen Arzt ohne Bestellung und Angelobung heranziehen (eine
  Befugnis, keine Pflicht). -/
  | herangezogen
  deriving DecidableEq, Repr

/-- § 2 Abs 1 und 5. `verfuegbar`: ob eine Gemeindeärztin, ein Gemeindearzt oder eine bestellte Person zur Verfügung steht. -/
def berufen (stichtag : Datum) (oeffentlicheKrankenanstalt verfuegbar : Bool) : Option Beschauer :=
  ab inKraft2 stichtag <|
    if oeffentlicheKrankenanstalt then .anstalt
    else if verfuegbar then .gemeinde
    else .herangezogen

/-- § 2 Abs 4: Zuständig ist die Totenbeschauerin oder der Totenbeschauer der Sterbegemeinde, bei unklarem Sterbeort der
Fundgemeinde. -/
def zustaendigeGemeinde {G : Type} (stichtag : Datum) (sterbegemeinde : Option G) (fundgemeinde : G) : Option G :=
  ab inKraft2 stichtag (sterbegemeinde.getD fundgemeinde)

/-- Wo der Tod eingetreten ist (§ 3 Abs 2 lit a bis c). -/
inductive Sterbeort where
  | wohnung
  /-- Anstalt oder Heim. -/
  | einrichtung
  | sonst
  deriving DecidableEq, Repr

/-- Die Anzeigepflichtigen. -/
inductive Anzeiger where
  | angehoerigeImHaushalt
  | mitbewohnerOderPflege
  | wohnungsinhaber
  | hausbesitzerOderVerwalter
  | leitungEinrichtung
  | ersterFinder
  | arzt
  | hebamme
  deriving DecidableEq, Repr

/-- Die Reihenfolge des § 3 Abs 2 lit a. -/
def haushaltsReihenfolge : List Anzeiger :=
  [.angehoerigeImHaushalt, .mitbewohnerOderPflege, .wohnungsinhaber, .hausbesitzerOderVerwalter]

/-- § 3 Abs 2. `kann a`: die Person ist vorhanden und zur unverzüglichen Anzeige in der Lage. -/
def anzeigepflichtig (stichtag : Datum) (ort : Sterbeort) (kann : Anzeiger → Bool) : Option (Option Anzeiger) :=
  ab inKraft stichtag <|
    match ort with
    | .einrichtung => some .leitungEinrichtung
    | .wohnung => haushaltsReihenfolge.find? kann
    | .sonst => some .ersterFinder

/-- § 3 Abs 3: Totgeburt. Außerhalb einer Anstalt oder eines Heims zeigt der beigezogene Arzt an, ohne Arzt die Hebamme,
ohne beide gilt Abs 2. -/
def anzeigepflichtigTotgeburt (stichtag : Datum) (ort : Sterbeort) (arztBeigezogen hebammeBeigezogen : Bool)
    (kann : Anzeiger → Bool) : Option (Option Anzeiger) :=
  match ort with
  | .einrichtung => anzeigepflichtig stichtag ort kann
  | _ =>
    if arztBeigezogen then ab inKraft stichtag (some .arzt)
    else if hebammeBeigezogen then ab inKraft stichtag (some .hebamme)
    else anzeigepflichtig stichtag ort kann

/-- § 3 Abs 1: Wo die Anzeige erstattet werden kann. -/
inductive Stelle where
  | totenbeschauer
  | gemeindeamt
  | sicherheitsdienststelle
  deriving DecidableEq, Repr

/-- § 3 Abs 1: die Sicherheitsdienststelle nur beim Auffinden einer Leiche. -/
def anzeigeStelleZulaessig (stichtag : Datum) (stelle : Stelle) (leicheAufgefunden : Bool) : Option Bool :=
  ab inKraft stichtag <|
    match stelle with
    | .totenbeschauer => true
    | .gemeindeamt => true
    | .sicherheitsdienststelle => leicheAufgefunden

/-! ## §§ 5 bis 8: Vor, bei und nach der Totenbeschau -/

/-- § 5 Abs 1 und 3: Darf die Leiche vor der Totenbeschau an einen anderen geeigneten Ort gebracht werden? `bedenken`: Die
den Tod feststellende Person äußert konkrete Bedenken gegen einen natürlichen Tod; `zwingend`: Die Änderung der Lage ist aus
zwingenden Gründen geboten. `beschauerStimmtZu`: Zustimmung ohne Zweifel nach Z 1; `arztBescheinigt`: Todesfeststellung,
keine Zweifel, Zustimmung und Bescheinigung nach Z 2. Ohne Z 1 oder Z 2 nie; bei Bedenken nur, wenn zwingend. -/
def verbringungZulaessig (stichtag : Datum) (beschauerStimmtZu arztBescheinigt bedenken zwingend : Bool) : Option Bool :=
  ab inKraft stichtag ((beschauerStimmtZu || arztBescheinigt) && (!bedenken || zwingend))

/-- § 5 Abs 2 und 3: Reinigen, Umkleiden, Aufbahren, Einsargen vor der Totenbeschau. Bei Bedenken nimmt Abs 3 aus zwingenden
Gründen ausdrücklich nur die Änderung der Lage aus; ob das auch die übrigen Veränderungen deckt, ist `offen`. -/
def veraenderungZulaessig (stichtag : Datum) (zustimmung bedenken zwingend : Bool) : Option Wertung :=
  ab inKraft stichtag <|
    if !zustimmung then .nein else if !bedenken then .ja else if zwingend then .offen else .nein

/-- § 6 Abs 1. `stunden`: vom Erhalt der Todesfallsanzeige bis zur Totenbeschau. -/
def beschauRechtzeitig (stichtag : Datum) (stunden : Nat) : Option Bool :=
  ab inKraft stichtag (decide (stunden ≤ 24))

/-- Die Meldung nach der Beschau (§ 7 Abs 1 und 2). -/
inductive Meldung where
  /-- Unverzügliche Anzeige bei Staatsanwaltschaft oder Kriminalpolizei. -/
  | strafverfolgung
  /-- Anzeige im kürzesten Weg an die Behörde. -/
  | behoerde
  | keine
  deriving DecidableEq, Repr

/-- § 7 Abs 1 und 2. `vermutung`: begründete Vermutung der Todesursache; `andereUmstaende`: andere Umstände, die eine
verwaltungsbehördliche Obduktion erforderlich erscheinen lassen. -/
def meldung (stichtag : Datum) (verdacht ursacheFeststellbar vermutung andereUmstaende : Bool) : Option Meldung :=
  ab inKraft stichtag <|
    if verdacht then .strafverfolgung
    else if (!ursacheFeststellbar && !vermutung) || andereUmstaende then .behoerde
    else .keine

/-- § 8 Abs 2: Steht der Ausstellung des Totenbeschauscheines nichts entgegen? In den Fällen des § 7 Abs 1 und 2 erst, wenn
Gericht oder Behörde erklärt haben, keinen Anlass zum Eingreifen zu haben. -/
def scheinAusstellbar (stichtag : Datum) (m : Meldung) (keinAnlassErklaert : Bool) : Option Bool :=
  ab inKraft stichtag <|
    match m with
    | .keine => true
    | _ => keinAnlassErklaert

/-- § 8 Abs 5: Steht die Mindestaufbewahrung von zehn Jahren der Vernichtung noch entgegen (Lesart im Kopf)? `ja`: vor dem
zehnten Jahrestag; `offen`: am Jahrestag; `nein`: danach. -/
def mussAufbewahren (stichtag ausgestellt tag : Datum) : Option Wertung :=
  ab inKraft stichtag <|
    if Datum.lt tag (ausgestellt.plusJahre 10) then .ja
    else if Datum.lt (ausgestellt.plusJahre 10) tag then .nein
    else .offen

/-! ## §§ 10 bis 14: Obduktion, Eingriffe, Thanatopraxie -/

/-- § 10 Abs 1: Hat die Behörde die Obduktion anzuordnen? `staatsanwaltschaft`: Die Voraussetzungen einer Anordnung durch die
Staatsanwaltschaft sind gegeben (dann gilt dieser Absatz nicht: `none`). -/
def obduktionAnzuordnen (stichtag : Datum) (staatsanwaltschaft wichtigeGruende anderweitigFeststellbar : Bool) :
    Option (Option Bool) :=
  ab inKraft stichtag <|
    if staatsanwaltschaft then none else some (wichtigeGruende && !anderweitigFeststellbar)

/-- § 10 Abs 3: Darf nach dem Stand des Verfahrens schon obduziert werden? Fehlt eine Voraussetzung, `nein`; sonst sind nur
diese notwendigen Bedingungen erfüllt (`offen`). -/
def obduktionBeginnZulaessig (stichtag : Datum) (behoerdlich beschauErfolgt scheinAusgestellt : Bool) : Option Wertung :=
  ab inKraft stichtag (if beschauErfolgt && (behoerdlich || scheinAusgestellt) then .offen else .nein)

/-- Verwandtschaftliche Stellung im Sinn des § 10 Abs 5; der Grad zählt ab 1. -/
inductive Stellung where
  /-- Ehegattin, Ehegatte, eingetragene Partnerin, eingetragener Partner, Lebensgefährtin oder Lebensgefährte. -/
  | partner
  | nachkomme (grad : Nat)
  /-- Ehegattin, Ehegatte, eingetragene Partnerin oder Partner eines Nachkommen vom Grad `grad`. -/
  | nachkommePartner (grad : Nat)
  | vorfahr (grad : Nat)
  | geschwister
  | geschwisterKind
  | verschwaegert
  deriving DecidableEq, Repr

/-- Eine Angehörige oder ein Angehöriger mit ihrer Stimme (`true`: verlangt oder willigt schriftlich ein). -/
structure Angehoeriger where
  stellung : Stellung
  willigtEin : Bool
  deriving DecidableEq, Repr

/-- Rang nach § 10 Abs 5 Satz 2 (kleiner geht vor). -/
def rang : Stellung → Nat × Nat
  | .partner => (0, 0)
  | .nachkomme g => (1, g)
  | .nachkommePartner g => (1, g)
  | .vorfahr g => (2, g)
  | .geschwister => (3, 0)
  | .geschwisterKind => (3, 0)
  | .verschwaegert => (4, 0)

def rangVor (a b : Nat × Nat) : Bool := decide (a.1 < b.1) || (decide (a.1 = b.1) && decide (a.2 < b.2))

/-- Die berufenen Angehörigen: die mit dem vordersten Rang. -/
def berufene (l : List Angehoeriger) : List Angehoeriger :=
  l.filter fun a => l.all fun b => !rangVor (rang b.stellung) (rang a.stellung)

/-- § 10 Abs 4 Satz 2 und Abs 5: Gilt die Einwilligung der nächsten Angehörigen als gegeben? Ohne Angehörige `nein`. -/
def einwilligung (l : List Angehoeriger) : Wertung :=
  let v := l.filter (·.stellung != .verschwaegert)
  let s := l.filter (·.stellung == .verschwaegert)
  if s.isEmpty then ohneRanglose v
  else if v.isEmpty then
    (if s.all (·.willigtEin) then .ja else if s.all (fun a => !a.willigtEin) then .nein else .offen)
  else
    let r := ohneRanglose v
    if (r == .ja && s.all (·.willigtEin)) || (r == .nein && s.all (fun a => !a.willigtEin)) then r else .offen
where
  ohneRanglose (l : List Angehoeriger) : Wertung :=
    let b := berufene l
    if b.isEmpty then .nein
    else if b.all (·.willigtEin) then .ja
    else if b.all (fun a => !a.willigtEin) then .nein
    else if b.any (fun a => a.stellung == .geschwister) && b.any (fun a => a.stellung == .geschwisterKind) then
      -- Verschiedener Grad in einer Gruppe: nur wenn auch ein Grad in sich uneins ist, steht das Nein fest.
      if uneins .geschwister b || uneins .geschwisterKind b then .nein else .offen
    else .nein
  uneins (s : Stellung) (b : List Angehoeriger) : Bool :=
    b.any (fun a => a.stellung == s && a.willigtEin) && b.any (fun a => a.stellung == s && !a.willigtEin)

/-- Was die oder der Verstorbene letztwillig angeordnet hat. -/
inductive Letztwillig where
  | angeordnet
  | untersagt
  | nichts
  deriving DecidableEq, Repr

/-- § 10 Abs 4: Steht eine Grundlage für eine nicht behördlich angeordnete Obduktion fest? `oeffentlicheKrankenanstalt`: Die
Person ist Patientin oder Patient einer öffentlichen Krankenanstalt verstorben. Dort kann § 49 Oö. KAG 1997 die Obduktion auch
ohne diese Grundlage verlangen (§ 10 Abs 2; nicht modelliert): Steht die Grundlage nicht fest, ist das Ergebnis `none`. -/
def privateObduktion (stichtag : Datum) (oeffentlicheKrankenanstalt : Bool) (letztwillig : Letztwillig)
    (angehoerige : List Angehoeriger) : Option Wertung :=
  (ab inKraft stichtag <|
    match letztwillig with
    | .angeordnet => Wertung.ja
    | .nichts => einwilligung angehoerige
    | .untersagt => if einwilligung angehoerige == .nein then .nein else .offen).bind fun r =>
    if oeffentlicheKrankenanstalt && r != .ja then none else some r

/-- § 11 Abs 1 Satz 3: Wer unmittelbar vor dem Tod behandelt hat, darf nicht obduzieren. `true` sagt nur, dass dieses Verbot
nicht greift. -/
def obduzentNichtAusgeschlossen (stichtag : Datum) (unmittelbarVorTodBehandelt : Bool) : Option Bool :=
  ab inKraft11 stichtag (!unmittelbarVorTodBehandelt)

/-- Was die Gemeinde bei einer behördlich angeordneten Obduktion trägt (§ 11 Abs 2). -/
structure Beistellung where
  raumUndHilfskraftUnentgeltlich : Bool
  ueberfuehrungskosten : Bool
  deriving DecidableEq, Repr

/-- § 11 Abs 2. `raumImGemeindegebiet`: Die Gemeinde kann den Obduktionsraum in ihrem Gebiet stellen. -/
def beistellung (stichtag : Datum) (behoerdlich raumImGemeindegebiet : Bool) : Option (Option Beistellung) :=
  ab inKraft11 stichtag <|
    if behoerdlich then some ⟨true, !raumImGemeindegebiet⟩ else none

/-- Was der Obduzent bei neuen Feststellungen tun muss (§ 12). -/
inductive Unterbrechung where
  | weiter
  /-- Gericht oder Behörde verständigen und unterbrechen. -/
  | meldenUndUnterbrechen
  /-- Verständigen; die Unterbrechung würde dem Ergebnis schaden. -/
  | meldenOhneUnterbrechung
  deriving DecidableEq, Repr

/-- § 12: nur bei nicht behördlich angeordneten Obduktionen (`none` für behördliche). -/
def unterbrechung (stichtag : Datum) (behoerdlich anordnungGeboten ohneSchadenMoeglich : Bool) :
    Option (Option Unterbrechung) :=
  ab inKraft12 stichtag <|
    if behoerdlich then none
    else some <|
      if !anordnungGeboten then .weiter
      else if ohneSchadenMoeglich then .meldenUndUnterbrechen
      else .meldenOhneUnterbrechung

/-- Ein Eingriff an der Leiche (§ 13). -/
inductive Eingriff where
  | obduktion
  /-- Eröffnung einzelner Körperhöhlen oder ein einzelner operativer Eingriff. -/
  | teilEingriff
  /-- Entnahme von Material oder Leichenteilen zur Diagnose, Forschung, Lehre oder Heilbehandlung. -/
  | entnahme
  deriving DecidableEq, Repr

/-- § 13: Gelten die Bestimmungen über Obduktionen? -/
def obduktionsrechtGilt (stichtag : Datum) (e : Eingriff) : Option Bool :=
  ab inKraft stichtag <|
    match e with
    | .obduktion => true
    | .teilEingriff => true
    | .entnahme => false

/-- § 14 Satz 1: Thanatopraxie erst nach der Totenbeschau und in geeigneten Räumen: fehlt eines, `nein`; sonst sind nur diese
notwendigen Bedingungen erfüllt (`offen`). -/
def thanatopraxieZulaessig (stichtag : Datum) (beschauErfolgt geeigneterRaum : Bool) : Option Wertung :=
  ab inKraft stichtag (if beschauErfolgt && geeigneterRaum then .offen else .nein)

/-! ## Sätze -/

/-- § 3 Abs 2 lit a: Wer später genannt ist, ist nicht anzeigepflichtig, solange die Angehörigen im Haushalt anzeigen können. -/
theorem frueher_genannte_entlasten (stichtag : Datum) (h : Datum.le inKraft stichtag = true) (kann : Anzeiger → Bool)
    (ha : kann .angehoerigeImHaushalt = true) :
    anzeigepflichtig stichtag .wohnung kann = some (some .angehoerigeImHaushalt) := by
  simp [anzeigepflichtig, ab, h, haushaltsReihenfolge, ha]

example : anzeigepflichtig ⟨2026, 3, 1⟩ .wohnung (fun _ => true) = some (some .angehoerigeImHaushalt) :=
  frueher_genannte_entlasten _ (by decide) _ rfl

/-- Die Reihenfolge im Haushalt, die Einrichtung, der Fundfall und die Totgeburt. -/
theorem anzeiger_faelle :
    anzeigepflichtig ⟨2026, 3, 1⟩ .wohnung (fun a => a != .angehoerigeImHaushalt) = some (some .mitbewohnerOderPflege) ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .wohnung (fun a => a == .wohnungsinhaber || a == .hausbesitzerOderVerwalter)
      = some (some .wohnungsinhaber) ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .wohnung (fun a => a == .hausbesitzerOderVerwalter) = some (some .hausbesitzerOderVerwalter) ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .wohnung (fun _ => false) = some none ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .einrichtung (fun _ => true) = some (some .leitungEinrichtung) ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .sonst (fun _ => true) = some (some .ersterFinder) ∧
    anzeigepflichtigTotgeburt ⟨2026, 3, 1⟩ .wohnung true true (fun _ => true) = some (some .arzt) ∧
    anzeigepflichtigTotgeburt ⟨2026, 3, 1⟩ .wohnung false true (fun _ => true) = some (some .hebamme) ∧
    anzeigepflichtigTotgeburt ⟨2026, 3, 1⟩ .wohnung false false (fun _ => true) = some (some .angehoerigeImHaushalt) ∧
    anzeigepflichtigTotgeburt ⟨2026, 3, 1⟩ .sonst false false (fun _ => true) = some (some .ersterFinder) ∧
    anzeigepflichtigTotgeburt ⟨2026, 3, 1⟩ .einrichtung true false (fun _ => true) = some (some .leitungEinrichtung) ∧
    anzeigepflichtig ⟨2024, 4, 18⟩ .wohnung (fun _ => true) = none := by decide

/-- Berufene, zuständige Gemeinde und Meldestellen. -/
theorem ooe_beschauer_faelle :
    berufen ⟨2026, 1, 1⟩ true true = some .anstalt ∧ berufen ⟨2026, 1, 1⟩ false true = some .gemeinde ∧
    berufen ⟨2026, 1, 1⟩ false false = some .herangezogen ∧ berufen ⟨2023, 11, 30⟩ true true = none ∧
    zustaendigeGemeinde ⟨2026, 1, 1⟩ (some "Wels") "Steyr" = some "Wels" ∧
    zustaendigeGemeinde ⟨2026, 1, 1⟩ (none : Option String) "Steyr" = some "Steyr" ∧
    anzeigeStelleZulaessig ⟨2026, 1, 1⟩ .sicherheitsdienststelle false = some false ∧
    anzeigeStelleZulaessig ⟨2026, 1, 1⟩ .sicherheitsdienststelle true = some true ∧
    anzeigeStelleZulaessig ⟨2026, 1, 1⟩ .gemeindeamt false = some true ∧
    anzeigeStelleZulaessig ⟨2026, 1, 1⟩ .totenbeschauer false = some true := by decide

/-- § 5: Bei Bedenken bleibt die Leiche liegen, außer aus zwingenden Gründen; auch eine Zustimmung erlaubt dann keine
Veränderung. -/
theorem vor_der_beschau :
    verbringungZulaessig ⟨2026, 1, 1⟩ true true true false = some false ∧
    verbringungZulaessig ⟨2026, 1, 1⟩ false false true true = some false ∧
    verbringungZulaessig ⟨2026, 1, 1⟩ false true true true = some true ∧
    verbringungZulaessig ⟨2026, 1, 1⟩ true false false false = some true ∧
    verbringungZulaessig ⟨2026, 1, 1⟩ false true false false = some true ∧
    verbringungZulaessig ⟨2026, 1, 1⟩ false false false false = some false ∧
    veraenderungZulaessig ⟨2026, 1, 1⟩ true false false = some .ja ∧
    veraenderungZulaessig ⟨2026, 1, 1⟩ true true false = some .nein ∧
    veraenderungZulaessig ⟨2026, 1, 1⟩ true true true = some .offen ∧
    veraenderungZulaessig ⟨2026, 1, 1⟩ false false false = some .nein := by decide

/-- § 6 Abs 1 beiderseits der Grenze. -/
theorem beschau_grenze :
    beschauRechtzeitig ⟨2026, 1, 1⟩ 24 = some true ∧ beschauRechtzeitig ⟨2026, 1, 1⟩ 25 = some false ∧
    beschauRechtzeitig ⟨2024, 4, 18⟩ 1 = none := by decide

/-- § 7 und § 8 Abs 2: Mit jeder Meldung wartet der Schein auf die Erklärung. -/
theorem schein_wartet_bei_meldung (stichtag : Datum) (h : Datum.le inKraft stichtag = true) (m : Meldung) (hm : m ≠ .keine) :
    scheinAusstellbar stichtag m false = some false ∧ scheinAusstellbar stichtag m true = some true := by
  cases m <;> simp_all [scheinAusstellbar, ab]

example : scheinAusstellbar ⟨2026, 1, 1⟩ .behoerde false = some false :=
  (schein_wartet_bei_meldung _ (by decide) _ (by decide)).1

theorem ooe_meldung_faelle :
    meldung ⟨2026, 1, 1⟩ true true true true = some .strafverfolgung ∧
    meldung ⟨2026, 1, 1⟩ false false false false = some .behoerde ∧
    meldung ⟨2026, 1, 1⟩ false false true false = some .keine ∧
    meldung ⟨2026, 1, 1⟩ false true false false = some .keine ∧
    meldung ⟨2026, 1, 1⟩ false true true true = some .behoerde ∧
    scheinAusstellbar ⟨2026, 1, 1⟩ .keine false = some true := by decide

/-- § 8 Abs 5 an den Jahrestagen, auch für eine Ausstellung am 29. Februar. -/
theorem ooe_aufbewahrung_grenzen :
    mussAufbewahren ⟨2040, 1, 1⟩ ⟨2025, 3, 10⟩ ⟨2035, 3, 9⟩ = some .ja ∧
    mussAufbewahren ⟨2040, 1, 1⟩ ⟨2025, 3, 10⟩ ⟨2035, 3, 10⟩ = some .offen ∧
    mussAufbewahren ⟨2040, 1, 1⟩ ⟨2025, 3, 10⟩ ⟨2035, 3, 11⟩ = some .nein ∧
    mussAufbewahren ⟨2040, 1, 1⟩ ⟨2025, 3, 10⟩ ⟨2036, 3, 11⟩ = some .nein ∧
    mussAufbewahren ⟨2040, 1, 1⟩ ⟨2028, 2, 29⟩ ⟨2038, 2, 27⟩ = some .ja := by decide +kernel

/-- § 10 Abs 3: Ohne Totenbeschau nie, ohne Schein nur die behördliche Obduktion. -/
theorem obduktion_erst_nach_beschau (stichtag : Datum) (h : Datum.le inKraft stichtag = true) (b s : Bool) :
    obduktionBeginnZulaessig stichtag b false s = some .nein ∧
    obduktionBeginnZulaessig stichtag false true false = some .nein ∧
    obduktionBeginnZulaessig stichtag true true false = some .offen ∧
    obduktionBeginnZulaessig stichtag false true true = some .offen := by
  simp [obduktionBeginnZulaessig, ab, h]

example : obduktionBeginnZulaessig ⟨2026, 1, 1⟩ true false true = some .nein :=
  (obduktion_erst_nach_beschau _ (by decide) true true).1

theorem anordnung_faelle :
    obduktionAnzuordnen ⟨2026, 1, 1⟩ false true false = some (some true) ∧
    obduktionAnzuordnen ⟨2026, 1, 1⟩ false true true = some (some false) ∧
    obduktionAnzuordnen ⟨2026, 1, 1⟩ false false false = some (some false) ∧
    obduktionAnzuordnen ⟨2026, 1, 1⟩ true true false = some none := by decide

/-- § 10 Abs 5 Satz 3: Zwei Kinder, die sich nicht einig sind, geben keine Einwilligung. -/
theorem uneinigkeit_gleichen_grades :
    einwilligung [⟨.nachkomme 1, true⟩, ⟨.nachkomme 1, false⟩] = .nein ∧
    einwilligung [⟨.nachkomme 1, true⟩, ⟨.nachkomme 1, true⟩] = .ja := by decide

/-- Die Rangfolge: Partner vor Kind, Kind vor Enkel, jeder Nachkomme vor den Eltern, gerade Linie vor Geschwistern. -/
theorem rangfolge_obduktion :
    einwilligung [⟨.partner, false⟩, ⟨.nachkomme 1, true⟩] = .nein ∧
    einwilligung [⟨.partner, true⟩, ⟨.nachkomme 1, false⟩] = .ja ∧
    einwilligung [⟨.nachkomme 1, false⟩, ⟨.nachkomme 2, true⟩] = .nein ∧
    einwilligung [⟨.nachkommePartner 1, true⟩, ⟨.vorfahr 1, false⟩] = .ja ∧
    einwilligung [⟨.nachkommePartner 1, true⟩, ⟨.nachkomme 1, false⟩] = .nein ∧
    einwilligung [⟨.nachkommePartner 1, false⟩, ⟨.nachkomme 1, true⟩] = .nein ∧
    einwilligung [⟨.nachkomme 2, true⟩, ⟨.vorfahr 1, false⟩] = .ja ∧
    einwilligung [⟨.vorfahr 1, true⟩, ⟨.vorfahr 2, false⟩] = .ja ∧
    einwilligung [⟨.vorfahr 2, true⟩, ⟨.geschwister, false⟩] = .ja ∧
    einwilligung [⟨.geschwister, true⟩, ⟨.geschwisterKind, false⟩] = .offen ∧
    einwilligung [⟨.geschwister, true⟩, ⟨.geschwister, false⟩, ⟨.geschwisterKind, false⟩] = .nein ∧
    einwilligung [⟨.geschwisterKind, true⟩, ⟨.geschwisterKind, false⟩, ⟨.geschwister, true⟩] = .nein ∧
    einwilligung [⟨.geschwister, false⟩, ⟨.geschwisterKind, false⟩] = .nein ∧
    einwilligung [⟨.geschwisterKind, true⟩] = .ja ∧
    einwilligung [⟨.verschwaegert, true⟩] = .ja ∧
    einwilligung [⟨.verschwaegert, true⟩, ⟨.verschwaegert, false⟩] = .offen ∧
    einwilligung [⟨.verschwaegert, true⟩, ⟨.geschwister, false⟩] = .offen ∧
    einwilligung [⟨.verschwaegert, false⟩, ⟨.geschwister, false⟩] = .nein ∧
    einwilligung [] = .nein := by decide

/-- § 10 Abs 4: letztwillige Anordnung, Angehörige und die offene Lage bei einer Untersagung. -/
theorem private_obduktion_faelle :
    privateObduktion ⟨2026, 1, 1⟩ false .angeordnet [] = some .ja ∧
    privateObduktion ⟨2026, 1, 1⟩ false .nichts [] = some .nein ∧
    privateObduktion ⟨2026, 1, 1⟩ false .nichts [⟨.partner, true⟩] = some .ja ∧
    privateObduktion ⟨2026, 1, 1⟩ false .untersagt [⟨.partner, true⟩] = some .offen ∧
    privateObduktion ⟨2026, 1, 1⟩ false .untersagt [⟨.partner, false⟩] = some .nein ∧
    privateObduktion ⟨2026, 1, 1⟩ true .nichts [⟨.partner, true⟩] = some .ja ∧
    privateObduktion ⟨2026, 1, 1⟩ true .nichts [] = none := by decide

/-- §§ 11 bis 14 an Beispielen, auf beiden Seiten. -/
theorem eingriffe_faelle :
    obduzentNichtAusgeschlossen ⟨2026, 1, 1⟩ true = some false ∧
    obduzentNichtAusgeschlossen ⟨2026, 1, 1⟩ false = some true ∧
    beistellung ⟨2026, 1, 1⟩ true true = some (some ⟨true, false⟩) ∧
    beistellung ⟨2026, 1, 1⟩ true false = some (some ⟨true, true⟩) ∧
    beistellung ⟨2026, 1, 1⟩ false true = some none ∧
    unterbrechung ⟨2026, 1, 1⟩ false true true = some (some .meldenUndUnterbrechen) ∧
    unterbrechung ⟨2026, 1, 1⟩ false true false = some (some .meldenOhneUnterbrechung) ∧
    unterbrechung ⟨2026, 1, 1⟩ false false true = some (some .weiter) ∧
    unterbrechung ⟨2026, 1, 1⟩ true true true = some none ∧
    obduktionsrechtGilt ⟨2026, 1, 1⟩ .obduktion = some true ∧
    obduktionsrechtGilt ⟨2026, 1, 1⟩ .teilEingriff = some true ∧
    obduktionsrechtGilt ⟨2026, 1, 1⟩ .entnahme = some false ∧
    thanatopraxieZulaessig ⟨2026, 1, 1⟩ true true = some .offen ∧
    thanatopraxieZulaessig ⟨2026, 1, 1⟩ false true = some .nein ∧
    thanatopraxieZulaessig ⟨2026, 1, 1⟩ true false = some .nein := by decide

end AustrianLawLean.OoeLBG.Totenbeschau
