import AustrianLawLean.NOeBestG.Grab

/-!
# NÖ Bestattungsgesetz 2007: Todesfallanzeige, Totenbeschau, Todesbescheinigung und Obduktion

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Bestattungsgesetz 2007, LGBl. 9480, Gesetzesnummer 20000968, Fassung vom 27. Dezember 2026, CC BY 4.0.
§ 2 (`LNO40009923`), § 3 (`LNO40046224`), § 4 (`LNO40046225`), § 6 (`LNO40014719`), § 7 (`LNO40009928`), § 8
(`LNO40046268`), § 9 (`LNO40009930`), § 10 (`LNO40009931`).

**§ 2 Abs 1:** „Jeder Todesfall ist unverzüglich anzuzeigen: 1. der Gemeinde, in der sich der Todesfall ereignet hat oder die
Leiche aufgefunden wurde, oder 2. dem Totenbeschauer oder der Totenbeschauerin der zuständigen Gemeinde (Z 1) oder 3. einem
Bestattungsunternehmen oder 4. im Falle des Auffindens einer Leiche bei den Organen des öffentlichen Sicherheitsdienstes.“
Abs 3: „Von der Anzeigepflicht sind Todesfälle in Krankenanstalten ausgenommen.“

**§ 3 Abs 2:** „Die Leiche ist in unveränderter Lage am Sterbe- oder Auffindungsort zu belassen, wenn der Arzt oder die Ärztin,
der oder die den Tod festgestellt hat, wegen konkreter Bedenken, dass der Tod nicht aufgrund einer natürlichen Todesursache
eingetreten ist oder der oder die Verstorbene an einer meldepflichtigen Krankheit gelitten hat, dem Abtransport widerspricht.“

**§ 4 Abs 4:** Totenbeschauer ist ein zur selbständigen Berufsausübung berechtigter Arzt für Allgemeinmedizin oder Facharzt
für Innere Medizin oder Pathologie; „Die Vornahme der Totenbeschau kann überdies jeder oder jede zur selbstständigen
Ausübung des ärztlichen Berufes berechtigter Arzt oder berechtigte Ärztin vornehmen, sofern er oder sie regelmäßig
einschlägige Fortbildungen absolviert.“

**§ 7 Abs 3:** „Liegt ein Verdacht auf Fremdverschulden vor (§ 6 Abs. 3) oder erscheint eine Obduktion erforderlich (§ 6
Abs. 4), darf die Todesbescheinigung erst dann ausgestellt werden, wenn das Gericht oder die Bezirksverwaltungsbehörde die
Leiche zur Bestattung freigegeben hat.“

**§ 8 Abs 3:** Die Pauschalbeträge ändern sich jährlich mit der Veränderung des Verbraucherpreisindex 2005 im Zeitraum vom
1. September des vorvergangenen bis zum 31. August des vorangegangenen Jahres; „sind sie auf ganze Euro abzurunden“; „Der
ungerundete, zwei Kommastellen umfassende Betrag bildet die Ausgangsbasis für die nächste Valorisierung.“

**§ 9 Abs 1:** Eine Obduktion ist zulässig „1. auf Grund einer Anordnung der Bezirksverwaltungsbehörde oder 2. auf Grund
einer schriftlichen Verfügung des oder der Verstorbenen oder 3. auf Grund eines schriftlichen Verlangens der nahen
Angehörigen (§ 11 Abs. 3).“

## Geltungsbeginn

§§ 2, 7, 9 und 10 gelten in der verwendeten Fassung seit 1. Jänner 2015, § 6 seit 7. Juli 2015, §§ 3, 4 und 8 seit
11. Februar 2020. Für Tage davor sagen die Funktionen nichts (`none`). Davor etwa: § 3 Abs 1 verbot in der alten Fassung
Veränderungen bis zur Totenbeschau (mit Ausnahmen für dringliche Fälle); § 4 kannte die Ärzte mit Fortbildung nicht; § 8 hatte keine jährliche Anpassung.
§ 8 Abs 2 idF LGBl. Nr. 17/2020 gilt nach § 42 Abs 3 seit 1. Jänner 2020.

## Lesarten

* § 2 Abs 3 Satz 2: Die Ausnahme für Krankenanstalten steht nach dem Satz über die Weiterleitung; das Modell liest sie als
  Ausnahme von der Anzeigepflicht des Abs 1.
* § 3 Abs 1 und 2: Vor der Feststellung des Todes durch einen Arzt sagt der Text nichts über den Transport (`nichtGeregelt`).
* § 9 Abs 3 wendet § 11 Abs 3 „sinngemäß“ an. Ein Angehöriger des ersten vorhandenen Rangs kann die Obduktion verlangen; ob
  es auch ein nachrangiger kann, ist offen.
* § 8 Abs 3: Wie auf zwei Kommastellen gerundet wird, sagt der Text nicht; das Modell rechnet ab- und aufgerundet und gibt
  den Euro-Betrag nur an, wenn beide Wege gleich ausgehen.
* § 4 Abs 4 Satz 2: ‚überdies‘ liest das Modell so, dass die Fortbildung auch die Bestellung nach Abs 3 ersetzt. Gegenlesart:
  Sie erweitert nur die Qualifikation nach Satz 1 (`darfBeschauen`).

## Rechtsprechung

Suche im RIS am 27. Dezember 2026 nach dem Gesetzesnamen in den Entscheidungstexten: VwGH 4 Treffer, Landesverwaltungsgericht
19 Treffer; keine Entscheidung dazu trägt eine Auslegung der §§ 2 bis 10.

## Nicht modelliert

* § 1 (Gegenstand), § 3 Abs 1 im Zusammenhang mit anderen Vorschriften; § 4 Abs 2, 5 und 6 (Zweck, Angelobung,
  Bekanntmachung).
* § 5 (Auskunftspflicht); die Strafe steht in `NOeBestG.Strafen`.
* § 6 Abs 1 (24 Stunden: `NOeBestG.Fristen.totenbeschauRechtzeitig`), Abs 2 (was bei der Beschau zu ermitteln ist).
* § 7 Abs 1 und 4 (Ausfertigungen ausstellen, Form nach Verordnung), § 8 Abs 2 (Verordnung mit den Beträgen: nicht gelesen;
  die Reisekosten richten sich nach §§ 100 ff. NÖ Landes-Bedienstetengesetz).
* § 9 Abs 5 und § 10 Abs 4 (Vorbehalt anderer Vorschriften, Verordnung), § 10 Abs 5.
-/

-- Modultabelle: §§ 2, 3, 4, 6, 7, 8, 9, 10 NÖ Bestattungsgesetz 2007 (Anzeige, Totenbeschau, Obduktion) | `obduktion_nur_schriftlich`, `bescheinigung_erst_nach_freigabe`

namespace AustrianLawLean.NOeBestG.Totenbeschau

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open NOeBestG.Grab (Angehoeriger reihenfolge)

/-- Ergebnis nur für Tage ab `ab` (Beginn der verwendeten Fassung), sonst `none`. -/
def seit {α : Type} (ab stichtag : Datum) (x : α) : Option α :=
  if Datum.le ab stichtag then some x else none

/-- Beginn der Fassungen vom 1. Jänner 2015. -/
def fassung2015 : Datum := ⟨2015, 1, 1⟩
/-- Beginn der Fassungen vom 7. Juli 2015. -/
def fassungJuli2015 : Datum := ⟨2015, 7, 7⟩
/-- Beginn der Fassungen vom 11. Februar 2020. -/
def fassung2020 : Datum := ⟨2020, 2, 11⟩

/-! ## Todesfallanzeige (§ 2) -/

/-- Stellen, bei denen die Anzeige erstattet werden kann. -/
inductive Anzeigestelle where
  /-- Gemeinde des Sterbe- oder Auffindungsortes. -/
  | gemeinde
  /-- Totenbeschauer der zuständigen Gemeinde. -/
  | totenbeschauer
  | bestattungsunternehmen
  /-- Organe des öffentlichen Sicherheitsdienstes. -/
  | sicherheitsdienst
  deriving DecidableEq, Repr

/-- § 2 Abs 1: Ist die Stelle zulässig? Der Sicherheitsdienst nur, wenn eine Leiche aufgefunden wurde. -/
def stelleZulaessig (stichtag : Datum) (leicheAufgefunden : Bool) (s : Anzeigestelle) : Option Bool :=
  seit fassung2015 stichtag <| match s with
    | .sicherheitsdienst => leicheAufgefunden
    | _ => true

/-- § 2 Abs 2 und 3: Muss diese Person anzeigen? Verpflichtet ist, wer den Todesfall zuerst wahrgenommen oder die Leiche
aufgefunden hat; Todesfälle in Krankenanstalten sind ausgenommen. -/
def anzeigepflichtig (stichtag : Datum) (zuerstWahrgenommenOderGefunden inKrankenanstalt : Bool) : Option Bool :=
  seit fassung2015 stichtag (zuerstWahrgenommenOderGefunden && !inKrankenanstalt)

/-- § 2 Abs 3 Satz 1: Muss die Stelle an die Gemeinde weiterleiten? Bestattungsunternehmen und Sicherheitsdienst. -/
def weiterleiten (stichtag : Datum) (s : Anzeigestelle) : Option Bool :=
  seit fassung2015 stichtag (s = .bestattungsunternehmen || s = .sicherheitsdienst)

/-! ## Transport vor der Totenbeschau (§ 3) -/

/-- Ergebnis für den Abtransport. -/
inductive Abtransport where
  /-- Die Leiche darf an einen anderen geeigneten Ort gebracht werden; die Anordnung nach § 3 Abs 3 bleibt nötig
  (`anordnungVollstaendig`). -/
  | zulaessig
  /-- Sie ist in unveränderter Lage zu belassen (§ 3 Abs 2). -/
  | liegenlassen
  /-- Vor der Feststellung des Todes regelt § 3 nichts. -/
  | nichtGeregelt
  /-- Ob konkrete Bedenken bestehen, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 3 Abs 1 und 2. `todFestgestellt`: durch Arzt; `widerspruch`: der feststellende Arzt widerspricht dem Abtransport;
`bedenken`: konkrete Bedenken (unnatürliche Todesursache oder meldepflichtige Krankheit). -/
def abtransport (stichtag : Datum) (todFestgestellt widerspruch : Bool) (bedenken : Wertung) : Option Abtransport :=
  seit fassung2020 stichtag <|
    if !todFestgestellt then .nichtGeregelt
    else if !widerspruch then .zulaessig
    else match bedenken with
      | .ja => .liegenlassen
      | .nein => .zulaessig
      | .offen => .offen

/-- § 3 Abs 3: Wer den Abtransport anordnet. -/
inductive Anordner where
  | arzt
  | sicherheitsorgan
  /-- Jemand anderes (etwa Angehörige). -/
  | andere
  deriving DecidableEq, Repr

/-- § 3 Abs 3: Ist die Anordnung zum Abtransport vollständig? Zuständig sind Arzt oder Sicherheitsorgan; schriftlich mit Namen
(beim Organ auch Dienststelle). Die Angaben zur Identität der Leiche nur „nach Möglichkeit“. -/
def anordnungVollstaendig (stichtag : Datum) (a : Anordner) (schriftlich name dienststelle identitaetMoeglich identitaetAngegeben : Bool) :
    Option Bool :=
  seit fassung2020 stichtag <|
    (match a with
      | .arzt => name
      | .sicherheitsorgan => name && dienststelle
      | .andere => false) && schriftlich && (!identitaetMoeglich || identitaetAngegeben)

/-! ## Wer beschaut (§ 4) -/

/-- § 4 Abs 3 und 4: Darf der Arzt die Totenbeschau vornehmen? `berechtigt`: zur selbständigen Berufsausübung berechtigt;
`bestellt`: Gemeindearzt, von der Gemeinde beauftragt oder in der Krankenanstalt zuständig (Abs 3); `allgemeinOderFach`:
Allgemeinmedizin, Innere Medizin oder Pathologie (Abs 4 Satz 1); `fortbildung`: regelmäßige einschlägige Fortbildung (Abs 4 Satz 2,
‚überdies‘ ohne Bestellung). -/
def darfBeschauen (stichtag : Datum) (berechtigt bestellt allgemeinOderFach fortbildung : Bool) : Option Bool :=
  seit fassung2020 stichtag (berechtigt && ((bestellt && allgemeinOderFach) || fortbildung))

/-- § 4 Abs 1 Satz 3: Auch Totgeburten und Fehlgeburten im Sinn des § 8 Hebammengesetz gelten als Leiche und werden beschaut. -/
def istLeiche (stichtag : Datum) (toterMensch nichtLebendGeboren : Bool) : Option Bool :=
  seit fassung2020 stichtag (toterMensch || nichtLebendGeboren)

/-! ## Maßnahmen bei der Beschau (§ 6) und Todesbescheinigung (§ 7) -/

/-- Was der Totenbeschauer veranlassen muss. -/
structure Pflichten where
  /-- § 6 Abs 3: Anzeige an Staatsanwaltschaft oder Sicherheitsdienst. -/
  anzeigeStrafbehoerde : Wertung
  /-- § 6 Abs 4: Anzeige an die Bezirksverwaltungsbehörde. -/
  anzeigeBezirk : Wertung
  /-- § 6 Abs 5: vorläufige sanitätspolizeiliche Verfügungen und Beratung des Bestattungsunternehmens. -/
  vorlaeufigeVerfuegungen : Wertung
  /-- § 6 Abs 6: Transport in Leichenkammer oder Obduktionsraum. -/
  transport : Wertung
  deriving DecidableEq

/-- § 6 Abs 3 bis 6. `verdacht`: fremdes Verschulden; `obduktionNoetig`: sanitätsbehördliche Obduktion erscheint erforderlich;
`uebertragbar`: Tod nach einer anzeigepflichtigen übertragbaren Krankheit. -/
def beschauPflichten (stichtag : Datum) (verdacht obduktionNoetig uebertragbar : Wertung) : Option Pflichten :=
  seit fassungJuli2015 stichtag
    ⟨verdacht, obduktionNoetig, uebertragbar, Wertung.oder obduktionNoetig uebertragbar⟩

/-- § 7 Abs 3: Darf die Todesbescheinigung ausgestellt werden? Bei Verdacht oder nötiger Obduktion erst nach der Freigabe. -/
def bescheinigungZulaessig (stichtag : Datum) (verdacht obduktionNoetig : Wertung) (freigegeben : Bool) : Option Wertung :=
  seit fassung2015 stichtag <|
    if freigegeben then .ja else Wertung.nicht (Wertung.oder verdacht obduktionNoetig)

/-! ## Vergütung des Totenbeschauers (§ 8) -/

/-- § 8 Abs 1: Anspruch auf Pauschalvergütung und Reisekosten hat der von der Gemeinde beauftragte Arzt (§ 4 Abs 3 Z 2);
Amtsärzte der Städte mit eigenem Statut sind ausgenommen. -/
def verguetungsanspruch (stichtag : Datum) (vonGemeindeBeauftragt amtsarztStatutarstadt : Bool) : Option Bool :=
  seit fassung2020 stichtag (vonGemeindeBeauftragt && !amtsarztStatutarstadt)

/-- § 8 Abs 3: Der Jahresbetrag in Euro aus der ungerundeten Ausgangsbasis des Vorjahres in Cent und dem Index
(Zeitraum 1. September des vorvergangenen bis 31. August des vorigen Jahres, `alt` Anfang, `neu` Ende). `none` vor 2021,
bei Index 0 oder wenn die Rundung auf zwei Kommastellen den Euro-Betrag ändert. -/
def pauschaleEuro (jahr basisCent alt neu : Nat) : Option Nat :=
  if jahr < 2021 ∨ alt = 0 then none
  else
    let ab := basisCent * neu / alt / 100
    let auf := (basisCent * neu + alt - 1) / alt / 100
    if ab = auf then some ab else none

/-! ## Obduktion (§§ 9 und 10) -/

/-- § 9 Abs 3 mit § 11 Abs 3: Kann diese Person die Obduktion verlangen? Die erste vorhandene Person der Reihenfolge ja, eine
nachrangige offen, eine nicht vorhandene nein. -/
def verlangenBefugt (vorhanden : Angehoeriger → Bool) (wer : Angehoeriger) : Wertung :=
  if !vorhanden wer then .nein
  else if reihenfolge.find? vorhanden = some wer then .ja
  else .offen

/-- § 9 Abs 1 und 5: Ist die Obduktion nach diesem Gesetz zulässig? `andereVorschrift`: die Obduktion richtet sich nach dem
Krankenanstaltenrecht oder der Strafrechtspflege, die unberührt bleiben (Abs 5; dann `none`). `verfuegung`: schriftliche Verfügung der verstorbenen Person; `verlangen`: ein
schriftliches Verlangen samt der Person, die es stellt (`none`: keines). -/
def obduktionZulaessig (stichtag : Datum) (andereVorschrift anordnung verfuegung : Bool)
    (verlangen : Option (Angehoeriger × Bool)) (vorhanden : Angehoeriger → Bool) : Option Wertung :=
  if andereVorschrift then none else seit fassung2015 stichtag <|
    if anordnung || verfuegung then .ja
    else match verlangen with
      | some (wer, schriftlich) => if schriftlich then verlangenBefugt vorhanden wer else .nein
      | none => .nein

/-- § 9 Abs 2: Die Bezirksverwaltungsbehörde hat anzuordnen, wenn die Obduktion zur Feststellung der Todesursache oder Krankheit
aus Gründen der öffentlichen Gesundheitsfürsorge erforderlich ist. -/
def anordnungPflicht (stichtag : Datum) (erforderlich : Wertung) : Option Wertung :=
  seit fassung2015 stichtag erforderlich

/-- Wer die Kosten von Transport und Obduktionsraum trägt. -/
inductive Kosten where
  /-- Die anordnende Gebietskörperschaft (§ 9 Abs 4 Satz 1). -/
  | anordnendeKoerperschaft
  /-- Wer die Privatobduktion verlangt (§ 9 Abs 4 Satz 2). -/
  | verlangende
  /-- Nur eine Verfügung der verstorbenen Person, niemand verlangt: nicht geregelt. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 9 Abs 4. -/
def kostentraeger (stichtag : Datum) (angeordnet verlangt : Bool) : Option Kosten :=
  seit fassung2015 stichtag <|
    if angeordnet then .anordnendeKoerperschaft
    else if verlangt then .verlangende
    else .nichtGeregelt

/-- § 10 Abs 1 mit § 9 Abs 5: Obduktionen nach diesem Gesetz nur im Obduktionsraum einer öffentlichen Krankenanstalt; für
Obduktionen nach Krankenanstalten- oder Strafprozessrecht `none`. -/
def obduktionsortZulaessig (stichtag : Datum) (andereVorschrift prosektur oeffentlicheKrankenanstalt : Bool) : Option Bool :=
  if andereVorschrift then none else seit fassung2015 stichtag (prosektur && oeffentlicheKrankenanstalt)

/-- § 10 Abs 2: Die Krankenanstalt ist zu behördlich angeordneten Obduktionen verpflichtet; ob sie eine private annehmen muss,
sagt der Satz nicht (`none`). -/
def vornahmePflicht (stichtag : Datum) (behoerdlichAngeordnet : Bool) : Option Bool :=
  if behoerdlichAngeordnet then seit fassung2015 stichtag true else none

/-- § 10 Abs 3: Wer eine Ausfertigung der Niederschrift bekommt: die anordnende Behörde (im Ergebnis
`anordnendeKoerperschaft`), bei Privatobduktion der Antragsteller. Bei einer Obduktion nur aufgrund der Verfügung der verstorbenen Person nennt der Satz niemanden. -/
def niederschriftAn (stichtag : Datum) (angeordnet verlangt : Bool) : Option Kosten :=
  kostentraeger stichtag angeordnet verlangt

/-! ## Sätze -/

/-- Ein mündliches Verlangen ohne Anordnung und Verfügung macht die Obduktion nie zulässig. -/
theorem obduktion_nur_schriftlich (stichtag : Datum) (wer : Angehoeriger) (vorhanden : Angehoeriger → Bool)
    (h : Datum.le fassung2015 stichtag = true) :
    obduktionZulaessig stichtag false false false (some (wer, false)) vorhanden = some .nein := by
  simp [obduktionZulaessig, seit, h]

/-- Anwendung: mündliches Verlangen eines Kindes am 1. März 2026. -/
example : obduktionZulaessig ⟨2026, 3, 1⟩ false false false (some (.kind, false)) (fun _ => true) = some .nein :=
  obduktion_nur_schriftlich _ _ _ (by decide)

/-- Solange der Verdacht besteht oder die Obduktion nötig erscheint, gibt es die Todesbescheinigung ohne Freigabe nicht. -/
theorem bescheinigung_erst_nach_freigabe (stichtag : Datum) (v o : Wertung) (h : Datum.le fassung2015 stichtag = true)
    (hv : v = .ja ∨ o = .ja) : bescheinigungZulaessig stichtag v o false = some .nein := by
  rcases hv with rfl | rfl
  · cases o <;> simp [bescheinigungZulaessig, seit, h, Wertung.oder, Wertung.nicht]
  · cases v <;> simp [bescheinigungZulaessig, seit, h, Wertung.oder, Wertung.nicht]

/-- Anwendung: Verdacht, keine Freigabe. -/
example : bescheinigungZulaessig ⟨2026, 3, 1⟩ .ja .nein false = some .nein :=
  bescheinigung_erst_nach_freigabe _ _ _ (by decide) (Or.inl rfl)

/-- § 6 Abs 6: Bei nötiger Obduktion oder übertragbarer Krankheit ist der Transport zu veranlassen; sonst nicht. -/
theorem transport_bei_obduktion_oder_krankheit :
    (beschauPflichten ⟨2026, 3, 1⟩ .nein .ja .nein).map (·.transport) = some .ja ∧
    (beschauPflichten ⟨2026, 3, 1⟩ .nein .nein .ja).map (·.transport) = some .ja ∧
    (beschauPflichten ⟨2026, 3, 1⟩ .ja .nein .nein).map (·.transport) = some .nein ∧
    (beschauPflichten ⟨2026, 3, 1⟩ .ja .nein .nein).map (·.anzeigeStrafbehoerde) = some .ja ∧
    (beschauPflichten ⟨2026, 3, 1⟩ .nein .ja .nein).map (·.anzeigeBezirk) = some .ja ∧
    (beschauPflichten ⟨2026, 3, 1⟩ .nein .nein .ja).map (·.vorlaeufigeVerfuegungen) = some .ja ∧
    (beschauPflichten ⟨2026, 3, 1⟩ .nein .offen .nein).map (·.transport) = some .offen ∧
    beschauPflichten ⟨2015, 7, 6⟩ .ja .ja .ja = none := by decide

/-- Stellen, Pflicht und Weiterleitung bei der Todesfallanzeige. -/
theorem noe_anzeige_faelle :
    stelleZulaessig ⟨2026, 3, 1⟩ false .sicherheitsdienst = some false ∧
    stelleZulaessig ⟨2026, 3, 1⟩ true .sicherheitsdienst = some true ∧
    stelleZulaessig ⟨2026, 3, 1⟩ false .gemeinde = some true ∧
    stelleZulaessig ⟨2014, 12, 31⟩ true .gemeinde = none ∧
    anzeigepflichtig ⟨2015, 1, 1⟩ true false = some true ∧ anzeigepflichtig ⟨2026, 3, 1⟩ true true = some false ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ false false = some false ∧
    weiterleiten ⟨2026, 3, 1⟩ .bestattungsunternehmen = some true ∧ weiterleiten ⟨2026, 3, 1⟩ .sicherheitsdienst = some true ∧
    weiterleiten ⟨2026, 3, 1⟩ .gemeinde = some false ∧ weiterleiten ⟨2026, 3, 1⟩ .totenbeschauer = some false := by decide

/-- Abtransport: Nur der Widerspruch mit konkreten Bedenken hält die Leiche am Ort. -/
theorem abtransport_faelle :
    abtransport ⟨2026, 3, 1⟩ true false .ja = some .zulaessig ∧
    abtransport ⟨2026, 3, 1⟩ true true .ja = some .liegenlassen ∧
    abtransport ⟨2026, 3, 1⟩ true true .nein = some .zulaessig ∧
    abtransport ⟨2026, 3, 1⟩ true true .offen = some .offen ∧
    abtransport ⟨2026, 3, 1⟩ false true .ja = some .nichtGeregelt ∧
    abtransport ⟨2020, 2, 11⟩ true false .nein = some .zulaessig ∧
    abtransport ⟨2020, 2, 10⟩ true false .nein = none := by decide

/-- Anordnung zum Abtransport, Ärzte und Leiche. -/
theorem noe_beschauer_faelle :
    anordnungVollstaendig ⟨2026, 3, 1⟩ .arzt true true false false false = some true ∧
    anordnungVollstaendig ⟨2026, 3, 1⟩ .arzt true true false true false = some false ∧
    anordnungVollstaendig ⟨2026, 3, 1⟩ .sicherheitsorgan true true false false false = some false ∧
    anordnungVollstaendig ⟨2026, 3, 1⟩ .sicherheitsorgan true true true true true = some true ∧
    anordnungVollstaendig ⟨2026, 3, 1⟩ .sicherheitsorgan false true true false false = some false ∧
    anordnungVollstaendig ⟨2026, 3, 1⟩ .andere true true true false false = some false ∧
    darfBeschauen ⟨2026, 3, 1⟩ true true true false = some true ∧ darfBeschauen ⟨2026, 3, 1⟩ true false false true = some true ∧
    darfBeschauen ⟨2026, 3, 1⟩ true false true false = some false ∧ darfBeschauen ⟨2026, 3, 1⟩ true true false false = some false ∧
    darfBeschauen ⟨2026, 3, 1⟩ false true true true = some false ∧
    istLeiche ⟨2026, 3, 1⟩ false true = some true ∧ istLeiche ⟨2026, 3, 1⟩ false false = some false := by decide

/-- § 8: Anspruch und Jahresbetrag. 100 Euro Basis, Index 100 auf 103,5: 103 Euro. -/
theorem verguetung_faelle :
    verguetungsanspruch ⟨2026, 3, 1⟩ true false = some true ∧ verguetungsanspruch ⟨2026, 3, 1⟩ true true = some false ∧
    verguetungsanspruch ⟨2026, 3, 1⟩ false false = some false ∧
    pauschaleEuro 2021 10000 1000 1035 = some 103 ∧ pauschaleEuro 2021 10000 1000 1000 = some 100 ∧
    pauschaleEuro 2020 10000 1000 1035 = none ∧ pauschaleEuro 2026 10000 0 1035 = none ∧
    pauschaleEuro 2026 9999 9999 10000 = some 100 ∧ pauschaleEuro 2026 10000 100001 100000 = none := by decide

/-- § 9: Anordnung oder Verfügung genügen; ein schriftliches Verlangen der nächsten Angehörigen auch, das einer nachrangigen
Person ist offen, das einer nicht vorhandenen zählt nicht. -/
theorem noe_obduktion_faelle :
    obduktionZulaessig ⟨2026, 3, 1⟩ false true false none (fun _ => false) = some .ja ∧
    obduktionZulaessig ⟨2026, 3, 1⟩ false false true none (fun _ => false) = some .ja ∧
    obduktionZulaessig ⟨2026, 3, 1⟩ false false false none (fun _ => true) = some .nein ∧
    obduktionZulaessig ⟨2026, 3, 1⟩ false false false (some (.kind, true)) (fun a => a = .kind) = some .ja ∧
    obduktionZulaessig ⟨2026, 3, 1⟩ false false false (some (.geschwister, true)) (fun a => a = .kind || a = .geschwister) = some .offen ∧
    obduktionZulaessig ⟨2026, 3, 1⟩ false false false (some (.ehegatte, true)) (fun a => a = .kind) = some .nein ∧
    anordnungPflicht ⟨2026, 3, 1⟩ .offen = some .offen ∧
    kostentraeger ⟨2026, 3, 1⟩ true true = some .anordnendeKoerperschaft ∧
    kostentraeger ⟨2026, 3, 1⟩ false true = some .verlangende ∧ kostentraeger ⟨2026, 3, 1⟩ false false = some .nichtGeregelt ∧
    obduktionsortZulaessig ⟨2026, 3, 1⟩ false true true = some true ∧ obduktionsortZulaessig ⟨2026, 3, 1⟩ false true false = some false ∧
    obduktionsortZulaessig ⟨2026, 3, 1⟩ false false true = some false ∧
    vornahmePflicht ⟨2026, 3, 1⟩ true = some true ∧ vornahmePflicht ⟨2026, 3, 1⟩ false = none ∧
    niederschriftAn ⟨2026, 3, 1⟩ true false = some .anordnendeKoerperschaft ∧ niederschriftAn ⟨2026, 3, 1⟩ false true = some .verlangende ∧
    niederschriftAn ⟨2026, 3, 1⟩ false false = some .nichtGeregelt ∧
    obduktionZulaessig ⟨2026, 3, 1⟩ true true true none (fun _ => true) = none ∧
    obduktionsortZulaessig ⟨2026, 3, 1⟩ true false false = none := by
  decide

end AustrianLawLean.NOeBestG.Totenbeschau
