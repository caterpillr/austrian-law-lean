import AustrianLawLean.VbgBestG.Grab

/-!
# Vorarlberger Bestattungsgesetz: Umgang mit der Leiche, Obduktion, Überführung, Bestattung und Urne

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gesetz über das Leichen- und Bestattungswesen (Bestattungsgesetz), Vorarlberg, Gesetzesnummer 20000387, Fassung
vom 27. Dezember 2026, CC BY 4.0. § 3 (`LVB40005450`), § 5 (`LVB40005452`), § 6 (`LVB40040926`), § 12 (`LVB40040927`),
§ 13 (`LVB40005458`), § 16 (`LVB40005460`), § 18 (`LVB40005462`), § 20 (`LVB40033027`), § 24 (`LVB40005428`), § 25
(`LVB40005467`).

**§ 3 Abs 3:** „Die Angehörigen sind verpflichtet, die Leiche einer solchen Einrichtung zu überlassen, wenn dies der
Verstorbene ausdrücklich angeordnet hat und die Befolgung der Anordnung durchführbar und zumutbar ist. Die Überlassung einer
Leiche aus Gewinnsucht oder anderen unlauteren Beweggründen sowie die Überlassung und Verwendung einer Leiche zu anderen als
den angeführten Zwecken ist nicht zulässig.“

**§ 5 Abs 1:** „Jeder Todfall ist unverzüglich dem Bürgermeister des Sterbeortes oder, wenn die Leiche an einem anderen Ort
als dem Sterbeort gefunden wird, dem Bürgermeister des Fundortes anzuzeigen.“ Im Bodenseegebiet: dem Bürgermeister der
Gemeinde, in der die Leiche an Land gebracht wird. Abs 2: statt dessen auch dem Totenbeschauer.

**§ 5 Abs 3:** „Die Erstattung der Todfallsanzeige obliegt der Reihenfolge nach den Angehörigen, die mit dem Verstorbenen im
gemeinsamen Haushalt gelebt haben, sonstigen Personen, die mit dem Verstorbenen im gemeinsamen Haushalt gelebt oder ihn
gepflegt haben, und schließlich den Personen, die zuerst den Todesfall bemerkt oder die Leiche gefunden haben. Erfolgt der Tod
in einer Anstalt“ (mit Beispielen), „so ist der Anstaltsleiter zur Erstattung der Todfallsanzeige verpflichtet.“

**§ 12 Abs 2:** „Ohne Anordnung der Staatsanwaltschaft oder des Bürgermeisters und bei Fehlen der Voraussetzungen nach Abs.3
darf eine Leichenöffnung nur vorgenommen werden, wenn der Verstorbene der Leichenöffnung zugestimmt hat oder eine
schriftliche Zustimmung der Angehörigen nach § 3 Abs. 2 vorliegt.“

**§ 13 Abs 1:** „Eine Leichenöffnung darf erst nach Durchführung der Totenbeschau und, soferne es sich nicht um eine von der
Staatsanwaltschaft oder vom Bürgermeister angeordnete Leichenöffnung handelt, erst nach Vorliegen des Totenbeschauscheines
durchgeführt werden.“

**§ 16 Abs 3:** „Außerhalb eines Raumes nach Abs. 2 darf eine Leiche nur nach Anhörung eines Leichenbestatters und höchstens
für die Dauer von 48 Stunden nach Eintritt des Todes aufgebahrt werden.“

**§ 20 Abs 1:** „Unter Überführung im Sinne dieses Gesetzes ist die Beförderung einer Leiche zu einer außerhalb der Gemeinde
des Sterbe- oder Fundortes gelegenen Bestattungsanlage, Aufbahrungsstätte, Aufbewahrungsstätte oder Einrichtung nach § 3
Abs. 3 zu verstehen.“

**§ 20 Abs 4:** „Die Überführung einer Leiche aus einem anderen Bundesland nach Vorarlberg bedarf keiner Genehmigung nach
diesem Gesetz, wenn bei der Überführung die in dem anderen Bundesland hiefür geltenden Bestimmungen eingehalten wurden.“

**§ 24 Abs 2:** „Die Genehmigung darf nur erteilt werden, wenn die Bestattung in einer Begräbnisstätte wegen der Bedeutung der
Persönlichkeit des Verstorbenen im öffentlichen Interesse liegt oder in den die inneren Angelegenheiten einer gesetzlich
anerkannten Kirche oder Religionsgesellschaft regelnden Vorschriften vorgesehen ist.“

**§ 25 Abs 6:** „sie darf dritten Personen, insbesondere den Angehörigen, nur ausgefolgt werden, wenn a) die Verwaltung jenes
Friedhofes, in dem die Urne beigesetzt wird, die beabsichtigte Beisetzung bestätigt oder b) eine Genehmigung zur Beisetzung
oder Aufbewahrung einer Urne außerhalb eines Friedhofes nach Abs. 7 lit. a oder b vorliegt.“

## Geltungsbeginn

Jede Funktion rechnet nur ab dem Inkrafttreten der heutigen Fassung der angewendeten Bestimmung und sagt für frühere Tage
nichts (`none`): § 3 ab 1. Jänner 2014, § 5, § 13, § 16, § 18 ab 14. August 2009, § 6 und § 12 ab 18. April 2020, § 20 ab
1. Jänner 2018, § 24 ab 31. Dezember 1969, § 25 ab 11. Mai 2011
(`verwaltungDarfBestatten` rechnet deshalb auch für die Erdbestattung erst ab diesem Tag). `aufbahrungAusserhalb` rechnet wegen § 6 Abs 6 erst ab 18. April 2020. Die Vorfassungen (etwa § 20 in `LVB40005463`, § 6 in
`LVB40033023`) sind nicht modelliert. § 1 Abs 4 (Leichen von nur historischer oder anthropologischer Bedeutung,
Reliquien; § 1 Abs 5 nur in `obduktionZulaessig`) und die Ausnahmen durch Verordnung in außerordentlichen Verhältnissen (§ 4 Abs 1) gehen nicht in die Funktionen ein.

## Lesarten

* **§ 16 Abs 3:** Die 48 Stunden werden in Minuten gezählt; die 2880. Minute ist noch erlaubt. Die Anhörung wird als vorgenommen
  oder nicht vorgenommen übergeben; ob der Bürgermeister untersagen müsste, prüft das Modell nicht.
* **§ 24 Abs 2:** „darf nur erteilt werden, wenn“ ist eine notwendige Bedingung: fehlt sie, gibt es keine Genehmigung; ist sie
  erfüllt, bleibt das Ergebnis `offen`.
* **§ 20 Abs 4:** Sind die Bestimmungen des anderen Bundeslandes nicht eingehalten, gilt Satz 1 (Genehmigung der
  Bezirkshauptmannschaft).
* **§ 12 Abs 3:** „zu obduzieren“ betrifft die in Krankenanstalten verstorbenen Patienten; ob die Obduktion zur Wahrung anderer
  öffentlicher oder wissenschaftlicher Interessen erforderlich ist, ist eine Wertung. Dass die Anordnung der Staatsanwaltschaft
  oder des Bürgermeisters den Totenbeschauschein entbehrlich macht (§ 13 Abs 1), steht im Wortlaut.

* **§ 16 Abs 3 und § 6 Abs 6:** `nichtGehindert` sagt nur, dass Totenbeschau, Anhörung, Zeitgrenze und Untersagung nicht
  entgegenstehen; ob die Aufbahrung Gesundheit und Pietät wahrt (§ 16 Abs 1), prüft die Funktion nicht. Ebenso ist bei der
  Leichenöffnung die Art der Durchführung (§ 13 Abs 5) nicht geprüft.

## Rechtsprechung

**VwGH 18. 3. 2003, 2001/11/0286** (ECLI:AT:VWGH:2003:2001110286.X01), zur Fassung LGBl. Nr. 41/1996: § 12 Abs 2 sieht
für Leichenöffnungen »kein Bewilligungsverfahren« vor, sondern macht die Zulässigkeit von der Zustimmung abhängig. Das Modell
liefert darum keine Bewilligung, sondern nur die Zulässigkeit. Abfragen am 27. 12. 2026 (Norm ‚LeichenbestattungsG Vlbg‘ bei
Vwgh, Lvwg, Vfgh und Justiz): außerdem zum selben Erkenntnis die Rechtssätze X02 und X03 zu § 3, ebenfalls
zur Fassung LGBl. Nr. 41/1996 und zur Enterdigung: Die aus § 3 Abs 2 folgenden Rechte hat nach § 3 Abs 6 letzter Satz nur,
wer seiner Pflicht nach § 3 Abs 1 nachgekommen ist (X02: eine Witwe ohne solche Veranlassungen darf gleichwohl die
Enterdigung beantragen). `ueberlassung` hat dafür keine Eingabe: Vorausgesetzt ist, dass die handelnden Angehörigen nach
§ 3 Abs 6 letzter Satz berechtigt sind.

## Nicht modelliert

* § 1 Abs 4 und 6, § 3 Abs 4 Satz 2 (bescheidmäßige Vorschreibung der Kosten), § 16 Abs 1 und 2 (Pietät und Gesundheit bei
  der Aufbahrung; Verbringen in die Leichenhalle), § 18 Abs 3 und 4 (Sarg), § 6 Abs 3 bis 5 und 7, § 2 (Verhalten gegenüber Leichen: Wertungen), § 4 (Notstand; die
  Entschädigungsfristen in `VbgBestG/Anlagen.lean`), § 5 Abs 4 und 5, §§ 7 bis 11
  (Totenbeschau; die Frist in `VbgBestG/Fristen.lean`), § 13 Abs 2, 4 und 5 (Anzeige, Niederschrift), § 14 (sinngemäße
  Geltung für sonstige Eingriffe: Eingabe des Aufrufers), § 19 (Beförderung: Gesundheit und Pietät, Fahrzeuge),
  §§ 15, 21 (Verordnungen), § 17 (aufgehoben),
  § 20 Abs 5 und 7 (Mittelberg, Leichenpass), § 22 Abs 2 und 3, § 23, § 25 Abs 1, 4, 5 und 7 (Urne außerhalb eines
  Friedhofs in `VbgBestG/Bestimmung.lean`).
-/

-- Modultabelle: §§ 3, 5, 6, 12, 13, 16, 18, 20, 24, 25 Vorarlberger Bestattungsgesetz (Umgang mit der Leiche) | `ueberlassung_faelle`, `vbg_obduktion_ohne_zustimmung`, `vbg_ueberfuehrung_faelle`

namespace AustrianLawLean.VbgBestG.Leiche

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VbgBestG.Grab (ab)

/-- Inkrafttreten der heutigen Fassung von § 3. -/
def inKraft2014 : Datum := ⟨2014, 1, 1⟩
/-- Inkrafttreten der heutigen Fassung der §§ 5, 13, 16 und 18. -/
def inKraft2009 : Datum := ⟨2009, 8, 14⟩
/-- Inkrafttreten der heutigen Fassung der §§ 6 und 12. -/
def inKraft2020 : Datum := ⟨2020, 4, 18⟩
/-- Inkrafttreten der heutigen Fassung des § 20. -/
def inKraft2018 : Datum := ⟨2018, 1, 1⟩
/-- Inkrafttreten der heutigen Fassung des § 25. -/
def inKraft2011 : Datum := ⟨2011, 5, 11⟩

/-! ## § 3 Verfügung über die Leiche -/

/-- § 3 Abs 1: Besteht die Pflicht der Angehörigen, für die Bestattung zu sorgen? Nicht bei erheblichen Schwierigkeiten
(vor allem der Bergung) oder wenn zweifelsfrei feststeht, dass andere sorgen. -/
def bestattungsSorgePflicht (stichtag : Datum) (erheblicheSchwierigkeiten andereSorgenZweifelsfrei : Bool) : Option Bool :=
  ab inKraft2014 stichtag (!erheblicheSchwierigkeiten && !andereSorgenZweifelsfrei)

/-- Ausgang der Überlassung an eine Einrichtung der Forschung, Lehre, Krankheitsursachen oder Heilbehandlung. -/
inductive Ueberlassung where
  | verboten
  | pflicht
  | erlaubt
  | offen
  deriving DecidableEq, Repr

/-- § 3 Abs 3. `gegenanordnung`: Der Verstorbene hat das Gegenteil angeordnet; `angeordnet`: er hat die Überlassung
ausdrücklich angeordnet; `unlauter`: Gewinnsucht oder andere unlautere Beweggründe; `zweckZulaessig`: einer der genannten
Zwecke; `durchfuehrbarUndZumutbar`: die Befolgung der Anordnung ist durchführbar und zumutbar. -/
def ueberlassung (stichtag : Datum) (gegenanordnung angeordnet unlauter zweckZulaessig : Bool) (durchfuehrbarUndZumutbar : Wertung) :
    Option Ueberlassung :=
  ab inKraft2014 stichtag <|
    if unlauter || !zweckZulaessig || gegenanordnung then .verboten
    else if angeordnet then
      (match durchfuehrbarUndZumutbar with | .ja => .pflicht | .nein => .erlaubt | .offen => .offen)
    else .erlaubt

/-- Wer die Bestattung veranlassen muss, wenn die Angehörigen nicht sorgen (§ 3 Abs 4 und 5). -/
inductive Ersatzpflicht where
  | gemeindeSterbeort
  | gemeindeFundort
  | land
  deriving DecidableEq, Repr

/-- § 3 Abs 4 und 5: `bodensee`: Fund oder Sterbeort im unmittelbar vorgelagerten Gebiet des Bodensees; `gefundenAnderswo`:
an einem anderen Ort als dem Sterbeort gefunden; `jemandSorgt`: Angehörige haben gesorgt oder überlassen, oder andere sorgen
rechtzeitig. `none` in der inneren Option: keine Ersatzpflicht. -/
def gemeindeZustaendig (stichtag : Datum) (jemandSorgt bodensee gefundenAnderswo : Bool) : Option (Option Ersatzpflicht) :=
  ab inKraft2014 stichtag <|
    if jemandSorgt then none
    else if bodensee then some .land
    else if gefundenAnderswo then some .gemeindeFundort
    else some .gemeindeSterbeort

/-! ## § 5 und § 6 Todfallsanzeige und Totenbeschau -/

/-- Wer die Todfallsanzeige zu erstatten hat. -/
inductive Anzeiger where
  | anstaltsleiter
  | angehoerigeImHaushalt
  | mitbewohnerOderPflegende
  | finder
  deriving DecidableEq, Repr

/-- § 5 Abs 3: die erste vorhandene Gruppe; bei Tod in einer Anstalt nur der Anstaltsleiter. -/
def anzeigepflichtig (stichtag : Datum) (inAnstalt angehoerigeImHaushalt mitbewohnerOderPfleger : Bool) : Option Anzeiger :=
  ab inKraft2009 stichtag <|
    if inAnstalt then .anstaltsleiter
    else if angehoerigeImHaushalt then .angehoerigeImHaushalt
    else if mitbewohnerOderPfleger then .mitbewohnerOderPflegende
    else .finder

/-- Bei wem die Todfallsanzeige erstattet werden kann (§ 5 Abs 1 und 2). -/
inductive AnzeigeStelle where
  | buergermeisterSterbeort
  | buergermeisterFundort
  /-- Bodensee: Bürgermeister der Gemeinde, in der die Leiche an Land gebracht wird. -/
  | buergermeisterAnlandung
  | totenbeschauer
  deriving DecidableEq, Repr

/-- Die Zeit für die Anzeige. -/
inductive AnzeigeFrist where
  | unverzueglich
  deriving DecidableEq, Repr

/-- Wer anzeigt, bei wem (eine der Stellen genügt) und bis wann. -/
structure Todfallsanzeige where
  wer : Anzeiger
  stellen : List AnzeigeStelle
  frist : AnzeigeFrist
  deriving DecidableEq, Repr

/-- § 5 Abs 1 bis 3. `bodensee`: Sterbe- oder Fundort im unmittelbar vorgelagerten Gebiet des Bodensees; `gefundenAnderswo`:
an einem anderen Ort als dem Sterbeort gefunden. -/
def todfallsanzeige (stichtag : Datum) (inAnstalt angehoerigeImHaushalt mitbewohnerOderPfleger bodensee gefundenAnderswo : Bool) :
    Option Todfallsanzeige :=
  (anzeigepflichtig stichtag inAnstalt angehoerigeImHaushalt mitbewohnerOderPfleger).map fun wer =>
    { wer
      stellen := [if bodensee then .buergermeisterAnlandung
                  else if gefundenAnderswo then .buergermeisterFundort else .buergermeisterSterbeort, .totenbeschauer]
      frist := .unverzueglich }

/-- § 6 Abs 1: Jede Leiche, ausgenommen eine Fehlgeburt, ist vor der Bestattung der Totenbeschau zu unterziehen. -/
def totenbeschauPflicht (stichtag : Datum) (fehlgeburt : Bool) : Option Bool := ab inKraft2020 stichtag (!fehlgeburt)

/-! ## §§ 12 und 13 Leichenöffnung -/

/-- Wer die Leichenöffnung angeordnet hat. -/
inductive Anordnung where
  | keine
  | staatsanwaltschaft
  | buergermeister
  deriving DecidableEq, Repr

/-- Wer öffnet. -/
inductive Obduzent where
  | keinArzt
  | arzt
  | amtsarztOderGerichtsmedizinPathologie
  deriving DecidableEq, Repr

/-- § 13 Abs 3: nur ein Arzt; im Fall des § 12 Abs 1 (Anordnung des Bürgermeisters) nur der Amtsarzt oder ein
Sachverständiger für Gerichtsmedizin oder Pathologie. -/
def obduzentZulaessig (a : Anordnung) : Obduzent → Bool
  | .keinArzt => false
  | .arzt => a != .buergermeister
  | .amtsarztOderGerichtsmedizinPathologie => true

/-- Der Sachverhalt einer Leichenöffnung. `krankenanstalt`: in einer Krankenanstalt verstorbener Patient;
`interesse`: nach § 12 Abs 3 zur Wahrung anderer öffentlicher oder wissenschaftlicher Interessen erforderlich;
`zustimmung`: der Verstorbene hat zugestimmt oder die Angehörigen nach § 3 Abs 2 stimmen schriftlich zu; `ueberlassen`:
die Leiche wurde nach § 3 Abs 3 einer Einrichtung
überlassen (nach § 1 Abs 5 gelten dann § 12 Abs 2 und § 13 Abs 2 bis 4 nicht). -/
structure Obduktionslage where
  anordnung : Anordnung
  krankenanstalt : Bool
  interesse : Wertung
  zustimmung : Bool
  ueberlassen : Bool
  totenbeschau : Bool
  schein : Bool
  obduzent : Obduzent

/-- §§ 1 Abs 5, 12 Abs 2 und 3, 13 Abs 1 und 3: Ist die Leichenöffnung zulässig? Bei überlassenen Leichen gilt § 13 Abs 3
nicht (§ 1 Abs 5); ob damit auch eine Person ohne ärztliche Ausbildung öffnen darf, sagt kein Satz (`offen`). -/
def obduktionZulaessig (stichtag : Datum) (l : Obduktionslage) : Option Wertung :=
  ab inKraft2020 stichtag <|
    let grundlage : Wertung :=
      if l.anordnung != .keine || l.zustimmung || l.ueberlassen then .ja
      else if l.krankenanstalt then l.interesse
      else .nein
    let arzt : Wertung :=
      if l.ueberlassen then (if l.obduzent == .keinArzt then .offen else .ja)
      else Wertung.ofBool (obduzentZulaessig l.anordnung l.obduzent)
    Wertung.und grundlage
      (Wertung.und (Wertung.ofBool (l.totenbeschau && (l.anordnung != .keine || l.schein))) arzt)

/-! ## §§ 16 und 18 Aufbahrung und Sarg -/

/-- Ergebnis (§ 16 Abs 3 und 4, § 6 Abs 6). -/
inductive Aufbahrung where
  /-- Während einer Bestattungsfeier gelten Anhörung und 48 Stunden nicht (§ 16 Abs 4). -/
  | ohneBeschraenkung
  /-- Nach den geprüften Voraussetzungen nicht gehindert. -/
  | nichtGehindert
  | unzulaessig
  deriving DecidableEq, Repr

/-- § 16 Abs 3 und 4, § 6 Abs 6: Aufbahrung außerhalb einer Leichenhalle, Leichenkammer oder eines Obduktionsraums.
`vorBeschauErlaubt`: die Totenbeschau ist durchgeführt, der Totenbeschauer oder Arzt hat zugestimmt oder die Aufbahrung ist
zur Wahrung schutzwürdiger Interessen unumgänglich; `untersagt`: der Bürgermeister hat die Aufbahrung untersagt;
`minuten`: seit dem Eintritt des Todes. -/
def aufbahrungAusserhalb (stichtag : Datum) (bestattungsfeier bestatterAngehoert vorBeschauErlaubt untersagt : Bool)
    (minuten : Nat) : Option Aufbahrung :=
  ab inKraft2020 stichtag <|
    if !vorBeschauErlaubt || untersagt then .unzulaessig
    else if bestattungsfeier then .ohneBeschraenkung
    else if bestatterAngehoert && decide (minuten ≤ 48 * 60) then .nichtGehindert
    else .unzulaessig

/-- Was in den Sarg soll. -/
inductive Sargfall where
  | leiche
  | totOderNeugeborenes
  | menschlicheFruchtOderLeichenteil
  deriving DecidableEq, Repr

/-- § 18 Abs 1 und 2: Braucht es einen eigenen Sarg? Ein tot- oder neugeborenes Kind darf in den Sarg der Mutter. -/
def eigenerSargNoetig (stichtag : Datum) (f : Sargfall) (imSargDerMutter : Bool) : Option Bool :=
  ab inKraft2009 stichtag <|
    match f with
    | .leiche => true
    | .totOderNeugeborenes => !imSargDerMutter
    | .menschlicheFruchtOderLeichenteil => false

/-! ## § 20 Überführung -/

/-- Ziel einer Überführung. -/
inductive Ziel where
  /-- Innerhalb Vorarlbergs, von Sterbe- oder Fundort in Vorarlberg. -/
  | vorarlberg
  /-- Anderes Bundesland, an eine Einrichtung nach § 3 Abs 3. -/
  | andersBundeslandEinrichtung
  | andersBundesland
  | ausland
  /-- Aus einem anderen Bundesland nach Vorarlberg. -/
  | nachVorarlbergAusBundesland (regelnEingehalten : Bool)
  /-- Aus dem Ausland nach Vorarlberg. -/
  | nachVorarlbergAusAusland
  deriving DecidableEq, Repr

/-- Was für die Überführung nötig ist. -/
inductive Genehmigung where
  /-- Keine Überführung: kein anderes Gemeindegebiet, oder ein Behältnis mit Teilasche nach § 25 Abs 4. -/
  | keineUeberfuehrung
  | buergermeister
  | nurAnzeige
  | bezirkshauptmannschaft
  | keine
  /-- Eine zwischenstaatliche Vereinbarung geht vor, soweit sie besteht (§ 20 Abs 8). -/
  | gesetzNichtAnwendbar
  deriving DecidableEq, Repr

/-- § 20 Abs 1 bis 4 und 8. `andereGemeinde`: Ziel außerhalb der Gemeinde des Sterbe- oder Fundortes; `vermerk`: der
Totenbeschauer hat auf dem Totenbeschauschein vermerkt, dass der Überführung innerhalb Österreichs Interessen der Gesundheit
nicht entgegenstehen; `vereinbarung`: eine zwischenstaatliche Vereinbarung erfasst diese Überführung (sie kann nur eine aus
dem oder ins Ausland betreffen). -/
def ueberfuehrung (stichtag : Datum) (ziel : Ziel) (andereGemeinde teilasche vermerk vereinbarung : Bool) :
    Option Genehmigung :=
  ab inKraft2018 stichtag <|
    if vereinbarung && (ziel == .ausland || ziel == .nachVorarlbergAusAusland) then .gesetzNichtAnwendbar
    else if teilasche || !andereGemeinde then .keineUeberfuehrung
    else match ziel with
      | .vorarlberg | .andersBundeslandEinrichtung => if vermerk then .nurAnzeige else .buergermeister
      | .andersBundesland | .ausland => .bezirkshauptmannschaft
      | .nachVorarlbergAusBundesland eingehalten => if eingehalten then .keine else .bezirkshauptmannschaft
      | .nachVorarlbergAusAusland => .bezirkshauptmannschaft

/-- § 20 Abs 6: Die Genehmigung ist zu erteilen, wenn weder die Gesundheit von Menschen gefährdet noch die Pietät verletzt
wird. Liegt eine Gefahr vor, ist offen, ob Auflagen genügen. -/
def genehmigungZuErteilen (stichtag : Datum) (gesundheitGefaehrdet pietaetVerletzt : Wertung) : Option Wertung :=
  ab inKraft2018 stichtag <|
    match Wertung.oder gesundheitGefaehrdet pietaetVerletzt with
    | .nein => .ja
    | _ => .offen

/-! ## §§ 24 und 25 Erdbestattung außerhalb eines Friedhofs, Urne -/

/-- § 24 Abs 2: Genehmigung einer Bestattung in einer Begräbnisstätte. `oeffentlichesInteresse`: wegen der Bedeutung der
Persönlichkeit; `kirchenregel`: in den inneren Vorschriften einer anerkannten Kirche oder Religionsgesellschaft vorgesehen. -/
def begraebnisstaetteGenehmigung (stichtag : Datum) (oeffentlichesInteresse kirchenregel : Wertung) : Option Wertung :=
  ab Grab.inKraft stichtag <|
    match Wertung.oder oeffentlichesInteresse kirchenregel with
    | .nein => .nein
    | _ => .offen

/-- § 24 Abs 3 und § 25 Abs 2: Ohne Totenbeschauschein (bei der Feuerbestattung auch ohne Willenserklärung nach § 3 Abs 2)
darf die Verwaltung nicht bestatten lassen (`nein`); liegt beides vor, bleiben die übrigen Voraussetzungen (`offen`). -/
def verwaltungDarfBestatten (stichtag : Datum) (feuer schein willenserklaerung : Bool) : Option Wertung :=
  ab inKraft2011 stichtag (if schein && (!feuer || willenserklaerung) then .offen else .nein)

/-- § 25 Abs 3: Eine Urne im Erdgrab muss aus verrottbarem Material sein, sonst aus beständigem. -/
def urneMaterialZulaessig (stichtag : Datum) (imErdgrab verrottbar : Bool) : Option Bool :=
  ab inKraft2011 stichtag (imErdgrab == verrottbar)

/-- § 25 Abs 3: Asche mehrerer Leichen in einer Urne nur, wenn es die eines tot- oder neugeborenen Kindes und die der Mutter
ist. -/
def ascheMischenZulaessig (stichtag : Datum) (totOderNeugeborenesKind mitAscheDerMutter : Bool) : Option Bool :=
  ab inKraft2011 stichtag (totOderNeugeborenesKind && mitAscheDerMutter)

/-- § 25 Abs 6: Die Urne darf Dritten (auch Angehörigen) nur ausgefolgt werden, wenn `bestaetigung` (die Friedhofsverwaltung
bestätigt die Beisetzung) oder `genehmigungAbs7ab` (Genehmigung nach § 25 Abs 7 lit a oder b, nicht lit c) vorliegt: sonst
`nein`, mit einem davon `offen`. -/
def urneAusfolgbar (stichtag : Datum) (bestaetigung genehmigungAbs7ab : Bool) : Option Wertung :=
  ab inKraft2011 stichtag (if bestaetigung || genehmigungAbs7ab then .offen else .nein)

/-! ## Sätze -/

/-- Überlassung: verboten bei unlauteren Gründen, fremdem Zweck oder Gegenanordnung, auch wenn angeordnet wäre; Pflicht nur
bei ausdrücklicher, durchführbarer und zumutbarer Anordnung. -/
theorem ueberlassung_faelle :
    ueberlassung ⟨2026, 1, 1⟩ false true true true .ja = some .verboten ∧
    ueberlassung ⟨2026, 1, 1⟩ false true false false .ja = some .verboten ∧
    ueberlassung ⟨2026, 1, 1⟩ true false false true .ja = some .verboten ∧
    ueberlassung ⟨2026, 1, 1⟩ false true false true .ja = some .pflicht ∧
    ueberlassung ⟨2026, 1, 1⟩ false true false true .nein = some .erlaubt ∧
    ueberlassung ⟨2026, 1, 1⟩ false true false true .offen = some .offen ∧
    ueberlassung ⟨2026, 1, 1⟩ false false false true .offen = some .erlaubt ∧
    ueberlassung ⟨2013, 12, 31⟩ false false false true .ja = none := by decide

/-- Ohne Sorge von irgendwem: die Gemeinde des Sterbeortes, bei Fund anderswo des Fundortes, im Bodensee das Land. -/
theorem ersatzpflicht_faelle :
    gemeindeZustaendig ⟨2026, 1, 1⟩ false false false = some (some .gemeindeSterbeort) ∧
    gemeindeZustaendig ⟨2026, 1, 1⟩ false false true = some (some .gemeindeFundort) ∧
    gemeindeZustaendig ⟨2026, 1, 1⟩ false true true = some (some .land) ∧
    gemeindeZustaendig ⟨2026, 1, 1⟩ true true true = some none ∧
    bestattungsSorgePflicht ⟨2026, 1, 1⟩ false false = some true ∧
    bestattungsSorgePflicht ⟨2026, 1, 1⟩ true false = some false ∧
    bestattungsSorgePflicht ⟨2026, 1, 1⟩ false true = some false := by decide

/-- Die Reihenfolge der Anzeigepflicht, und die Fehlgeburt ohne Totenbeschau. -/
theorem vbg_anzeige_faelle :
    anzeigepflichtig ⟨2026, 1, 1⟩ true true true = some .anstaltsleiter ∧
    anzeigepflichtig ⟨2026, 1, 1⟩ false true true = some .angehoerigeImHaushalt ∧
    anzeigepflichtig ⟨2026, 1, 1⟩ false false true = some .mitbewohnerOderPflegende ∧
    anzeigepflichtig ⟨2026, 1, 1⟩ false false false = some .finder ∧
    totenbeschauPflicht ⟨2026, 1, 1⟩ true = some false ∧ totenbeschauPflicht ⟨2026, 1, 1⟩ false = some true ∧
    totenbeschauPflicht ⟨2020, 4, 17⟩ false = none := by decide

/-- § 5: wer anzeigt und wo, immer unverzüglich. -/
theorem vbg_todfallsanzeige_faelle :
    todfallsanzeige ⟨2026, 1, 1⟩ false true false false false =
      some ⟨.angehoerigeImHaushalt, [.buergermeisterSterbeort, .totenbeschauer], .unverzueglich⟩ ∧
    todfallsanzeige ⟨2026, 1, 1⟩ false false false false true =
      some ⟨.finder, [.buergermeisterFundort, .totenbeschauer], .unverzueglich⟩ ∧
    todfallsanzeige ⟨2026, 1, 1⟩ true false false true true =
      some ⟨.anstaltsleiter, [.buergermeisterAnlandung, .totenbeschauer], .unverzueglich⟩ ∧
    todfallsanzeige ⟨2009, 8, 13⟩ false true false false false = none := by decide

/-- Ohne Anordnung, Zustimmung, Überlassung und Krankenanstalt ist die Leichenöffnung nie zulässig, gleich wie es um
Totenbeschau und Arzt steht. -/
theorem vbg_obduktion_ohne_zustimmung (l : Obduktionslage) (ha : l.anordnung = .keine) (hz : l.zustimmung = false)
    (hu : l.ueberlassen = false) (hk : l.krankenanstalt = false) (t : Datum) (ht : Datum.le inKraft2020 t = true) :
    obduktionZulaessig t l = some .nein := by
  simp [obduktionZulaessig, ab, ht, ha, hz, hu, hk, Wertung.und]

/-- Anordnung des Bürgermeisters: ohne Totenbeschauschein, aber erst nach der Totenbeschau und nur durch Amtsarzt oder
Sachverständige. In der Krankenanstalt entscheidet ohne Zustimmung die Wertung. -/
theorem vbg_obduktion_faelle :
    let l : Obduktionslage :=
      ⟨.buergermeister, false, .nein, false, false, true, false, .amtsarztOderGerichtsmedizinPathologie⟩
    obduktionZulaessig ⟨2026, 1, 1⟩ l = some .ja ∧
    obduktionZulaessig ⟨2026, 1, 1⟩ { l with obduzent := .arzt } = some .nein ∧
    obduktionZulaessig ⟨2026, 1, 1⟩ { l with totenbeschau := false } = some .nein ∧
    obduktionZulaessig ⟨2026, 1, 1⟩ { l with anordnung := .staatsanwaltschaft, obduzent := .arzt } = some .ja ∧
    obduktionZulaessig ⟨2026, 1, 1⟩ { l with anordnung := .keine, zustimmung := true } = some .nein ∧
    obduktionZulaessig ⟨2026, 1, 1⟩ { l with anordnung := .keine, zustimmung := true, schein := true } = some .ja ∧
    obduktionZulaessig ⟨2026, 1, 1⟩ { l with anordnung := .keine, ueberlassen := true, schein := true } = some .ja ∧
    obduktionZulaessig ⟨2026, 1, 1⟩
      { l with anordnung := .keine, krankenanstalt := true, interesse := .offen, schein := true } = some .offen ∧
    obduktionZulaessig ⟨2026, 1, 1⟩
      { l with anordnung := .keine, krankenanstalt := true, interesse := .ja, schein := true } = some .ja ∧
    obduktionZulaessig ⟨2026, 1, 1⟩ { l with obduzent := .keinArzt, anordnung := .staatsanwaltschaft } = some .nein ∧
    obduktionZulaessig ⟨2026, 1, 1⟩ { l with anordnung := .keine, ueberlassen := true, schein := true, obduzent := .keinArzt } =
      some .offen := by
  decide

/-- Aufbahrung: bis einschließlich der 48. Stunde nach Anhörung; vor der Totenbeschau nicht ohne Zustimmung, nach
Untersagung nie; während der Feier ohne die Stundengrenze. -/
theorem aufbahrung_grenze :
    aufbahrungAusserhalb ⟨2026, 1, 1⟩ false true true false 2880 = some .nichtGehindert ∧
    aufbahrungAusserhalb ⟨2026, 1, 1⟩ false true true false 2881 = some .unzulaessig ∧
    aufbahrungAusserhalb ⟨2026, 1, 1⟩ false false true false 60 = some .unzulaessig ∧
    aufbahrungAusserhalb ⟨2026, 1, 1⟩ false true false false 60 = some .unzulaessig ∧
    aufbahrungAusserhalb ⟨2026, 1, 1⟩ false true true true 60 = some .unzulaessig ∧
    aufbahrungAusserhalb ⟨2026, 1, 1⟩ true false true false 6000 = some .ohneBeschraenkung := by decide

/-- Sarg: das neugeborene Kind darf zur Mutter; für Früchte und Teile von Leichen gilt die Sargpflicht nicht. -/
theorem sarg_faelle :
    eigenerSargNoetig ⟨2026, 1, 1⟩ .leiche true = some true ∧
    eigenerSargNoetig ⟨2026, 1, 1⟩ .totOderNeugeborenes true = some false ∧
    eigenerSargNoetig ⟨2026, 1, 1⟩ .totOderNeugeborenes false = some true ∧
    eigenerSargNoetig ⟨2026, 1, 1⟩ .menschlicheFruchtOderLeichenteil false = some false := by decide

/-- Überführung: Bürgermeister, nur Anzeige mit Vermerk, Bezirkshauptmannschaft, nichts; Vermerk hilft nicht ins Ausland. -/
theorem vbg_ueberfuehrung_faelle :
    ueberfuehrung ⟨2026, 1, 1⟩ .vorarlberg true false false false = some .buergermeister ∧
    ueberfuehrung ⟨2026, 1, 1⟩ .vorarlberg true false true false = some .nurAnzeige ∧
    ueberfuehrung ⟨2026, 1, 1⟩ .andersBundeslandEinrichtung true false false false = some .buergermeister ∧
    ueberfuehrung ⟨2026, 1, 1⟩ .andersBundesland true false true false = some .bezirkshauptmannschaft ∧
    ueberfuehrung ⟨2026, 1, 1⟩ .ausland true false true false = some .bezirkshauptmannschaft ∧
    ueberfuehrung ⟨2026, 1, 1⟩ (.nachVorarlbergAusBundesland true) true false false false = some .keine ∧
    ueberfuehrung ⟨2026, 1, 1⟩ (.nachVorarlbergAusBundesland false) true false false false = some .bezirkshauptmannschaft ∧
    ueberfuehrung ⟨2026, 1, 1⟩ .nachVorarlbergAusAusland true false false false = some .bezirkshauptmannschaft ∧
    ueberfuehrung ⟨2026, 1, 1⟩ .ausland false false false false = some .keineUeberfuehrung ∧
    ueberfuehrung ⟨2026, 1, 1⟩ .ausland true true false false = some .keineUeberfuehrung ∧
    ueberfuehrung ⟨2026, 1, 1⟩ .ausland true false false true = some .gesetzNichtAnwendbar ∧
    ueberfuehrung ⟨2026, 1, 1⟩ .vorarlberg true false false true = some .buergermeister ∧
    ueberfuehrung ⟨2017, 12, 31⟩ .ausland true false false false = none := by decide

/-- Ohne Gefahr ist die Genehmigung zu erteilen; mit Gefahr bleibt offen. -/
theorem vbg_genehmigung_faelle :
    genehmigungZuErteilen ⟨2026, 1, 1⟩ .nein .nein = some .ja ∧
    genehmigungZuErteilen ⟨2026, 1, 1⟩ .ja .nein = some .offen ∧
    genehmigungZuErteilen ⟨2026, 1, 1⟩ .nein .offen = some .offen ∧
    begraebnisstaetteGenehmigung ⟨2026, 1, 1⟩ .nein .nein = some .nein ∧
    begraebnisstaetteGenehmigung ⟨2026, 1, 1⟩ .ja .nein = some .offen ∧
    begraebnisstaetteGenehmigung ⟨2026, 1, 1⟩ .nein .ja = some .offen := by decide

/-- Urne und Verwaltung: die Feuerbestattung braucht Schein und Willenserklärung; die Urne im Erdgrab verrottbar, sonst
beständig; ausgefolgt nur mit Bestätigung oder Genehmigung. -/
theorem urne_faelle :
    verwaltungDarfBestatten ⟨2026, 1, 1⟩ false true false = some .offen ∧
    verwaltungDarfBestatten ⟨2026, 1, 1⟩ true true false = some .nein ∧
    verwaltungDarfBestatten ⟨2026, 1, 1⟩ true true true = some .offen ∧
    verwaltungDarfBestatten ⟨2026, 1, 1⟩ false false true = some .nein ∧
    urneMaterialZulaessig ⟨2026, 1, 1⟩ true true = some true ∧ urneMaterialZulaessig ⟨2026, 1, 1⟩ true false = some false ∧
    urneMaterialZulaessig ⟨2026, 1, 1⟩ false true = some false ∧ urneMaterialZulaessig ⟨2026, 1, 1⟩ false false = some true ∧
    ascheMischenZulaessig ⟨2026, 1, 1⟩ true false = some false ∧ ascheMischenZulaessig ⟨2026, 1, 1⟩ false true = some false ∧
    ascheMischenZulaessig ⟨2026, 1, 1⟩ true true = some true ∧
    urneAusfolgbar ⟨2026, 1, 1⟩ false false = some .nein ∧ urneAusfolgbar ⟨2026, 1, 1⟩ false true = some .offen ∧
    urneAusfolgbar ⟨2026, 1, 1⟩ true false = some .offen ∧
    urneAusfolgbar ⟨2011, 5, 10⟩ true true = none := by decide

/-- Die Anwendung von `vbg_obduktion_ohne_zustimmung` auf einen Fall. -/
example : obduktionZulaessig ⟨2026, 3, 1⟩ ⟨.keine, false, .ja, false, false, true, true, .arzt⟩ = some .nein :=
  vbg_obduktion_ohne_zustimmung _ rfl rfl rfl rfl _ (by decide)

end AustrianLawLean.VbgBestG.Leiche
