import AustrianLawLean.AVG.Fristen

/-!
# Lenkerauskunft (§ 103 Abs 2 KFG)

Fassung: RIS, geltende Fassung am 6. Dezember 2026. KFG 1967 § 103 (`NOR40253991`).

Zitate:
* **§ 103 Abs 2 Satz 1 KFG:** „Die Behörde kann Auskünfte darüber verlangen, wer zu einem bestimmten
  Zeitpunkt ein nach dem Kennzeichen bestimmtes Kraftfahrzeug gelenkt oder einen nach dem Kennzeichen
  bestimmten Anhänger verwendet hat bzw. zuletzt vor einem bestimmten Zeitpunkt an einem bestimmten
  Ort abgestellt hat.“
* **§ 103 Abs 2 Satz 2 KFG:** „Diese Auskünfte, welche den Namen und die Anschrift der betreffenden
  Person enthalten müssen, hat der Zulassungsbesitzer – im Falle von Probe- oder von
  Überstellungsfahrten der Besitzer der Bewilligung – zu erteilen; kann er diese Auskunft nicht
  erteilen, so hat er die Person zu benennen, die die Auskunft erteilen kann, diese trifft dann die
  Auskunftspflicht; die Angaben des Auskunftspflichtigen entbinden die Behörde nicht, diese Angaben zu
  überprüfen, wenn dies nach den Umständen des Falles geboten erscheint.“
* **§ 103 Abs 2 Satz 3 KFG:** „Die Auskunft ist unverzüglich, im Falle einer schriftlichen
  Aufforderung binnen zwei Wochen nach Zustellung zu erteilen; wenn eine solche Auskunft ohne
  entsprechende Aufzeichnungen nicht gegeben werden könnte, sind diese Aufzeichnungen zu führen.“
* **§ 103 Abs 2 Satz 4 KFG:** „(Verfassungsbestimmung) Gegenüber der Befugnis der Behörde, derartige
  Auskünfte zu verlangen, treten Rechte auf Auskunftsverweigerung zurück.“
* **§ 134 Abs 1 Satz 1 KFG** (Auszug, Strafrahmen in `KFG/Strafen`): „Wer 1. diesem Bundesgesetz […]
  zuwiderhandelt, begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 10 000 Euro
  […] zu bestrafen.“ (`NOR40279612`)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KFG 1967 §103 Abs2" --gericht Vwgh --text` (1087 Treffer, die zehn
neuesten Rechtssätze gelesen), dazu drei Rechtssätze und eine Entscheidung im Volltext aus dem RIS
(unten genannt). Wortlaut:
* VwGH Ra 2024/16/0005 (30. April 2026, `ECLI:AT:VWGH:2026:RA2024160005.L03`): Die Auskunft »darf […]
  weder in sich widersprüchlich noch unklar sein; sie muss vielmehr in solcher Weise richtig und
  vollständig sein, dass auf Grund dieser Auskunft die Person, der das Kraftfahrzeug überlassen worden
  ist, bzw. der Lenker des Kraftfahrzeuges ohne weitere Umstände festgestellt und allenfalls zur
  Verantwortung gezogen werden kann, wobei allenfalls auch die Auskunft zu erteilen ist, dass der
  Zulassungsbesitzer das Kraftfahrzeug niemandem überlassen hat« (`inhaltGenuegt`).
* VwGH 93/03/0156 (31. Jänner 1996, Verstärkter Senat, `ECLI:AT:VWGH:1996:1993030156.X01` und `.X02`, im RIS gelesen): `.X01`: »[…] daß die Auskunftspflicht nur dann erfüllt ist, wenn die geschuldete
  Auskunft auch tatsächlich bei der Behörde einlangt. Erfüllungsort dieser öffentlich-rechtlichen
  Verpflichtung ist daher der Ort, an dem die geschuldete Handlung vorzunehmen ist, somit der Sitz der
  anfragenden Behörde […]«. `.X02`: „Da es sich bei der Frist des § 103 Abs 2 KFG (auch) um eine
  verfahrensrechtliche Frist handelt, sind gemäß § 33 Abs 3 AVG die Tage des Postenlaufes nicht
  einzurechnen. Es kommt somit hinsichtlich der Rechtzeitigkeit der Auskunftserteilung nach § 103 Abs 2
  KFG im Postweg auf das Datum der Postaufgabe an. Dies ändert freilich nichts daran, daß die Beförderung
  durch die Post auf Gefahr des Absenders erfolgt“ (gleich VwGH 97/11/0146, `.X01`). Zusammen: Die
  Frist wahrt, wer die Auskunft am letzten Tag zur Post gibt (`postaufgabe_genuegt`); erfüllt ist die
  Pflicht aber erst, wenn sie einlangt, geht der Brief verloren, gibt es keine Auskunft
  (`beurteile` mit `none`). Dazu VwGH 95/17/0211 (15. September 1995, `.X04`): „Ein Zulassungbesitzer,
  dessen Auskunft auf dem Postweg verloren gegangen ist, könnte sich auch nicht darauf berufen, er habe
  seiner Auskunftspflicht durch einmalige Postaufgabe bereits genüge getan und sei zu einer neuerlichen
  Auskunftserteilung nicht mehr verpflichtet.“
* VwGH Ra 2026/02/0067 (21. April 2026, `ECLI:AT:VWGH:2026:RA2026020067.L05`): »[…] ist die
  Auskunftspflicht erst dann als erfüllt anzusehen, wenn die geschuldete Auskunft auch tatsächlich bei
  der Behörde einlangt. Erfüllungsort dieser öffentlich-rechtlichen Verpflichtung ist der Sitz der
  anfragenden Behörde.« Der Rechtssatz steht bei den Rechtssätzen zum Tatort (`.L02`, `.L03`) und
  wiederholt die Rechtsprechung seit 93/03/0156; zur Rechtzeitigkeit (Postaufgabe) sagt er nichts und
  widerspricht dem Verstärkten Senat nicht.
* VwGH Ra 2023/02/0246 (7. November 2025): `.L01` (Stammrechtssatz): „Da die Auskunftspflicht des
  Zulassungsbesitzers nach § 103 Abs 2 KFG nur einmal besteht, ist der Zulassungsbesitzer, wurde
  bereits eine Anfrage an ihn zugestellt, nicht verpflichtet, eine denselben Sachverhalt erneut
  erfassende Anfrage zu beantworten“. `.L02`: Die Behörde ist „im Rahmen einer Lenkeranfrage dazu
  berechtigt, eine fehlerhafte Ortsangabe zu korrigieren, ohne dass dadurch das ‚Fragerecht‘ bereits
  ‚verbraucht‘ wäre“. `.L04`: »Kommt der Zulassungsbesitzer einer (ersten) Aufforderung nicht nach, ist damit der Tatbestand des § 103 Abs. 2 KFG vollendet und es liegt in der danach ergangenen Wiederholung der Aufforderung allein noch keine Fristverlängerung für die erste Aufforderung; deren Nichtbefolgung ist daher strafbar«.
* VwGH Ra 2026/11/0032 (22. Juni 2026): `.L01` (Stammrechtssatz): „Da die Frist nach § 103 Abs 2 KFG
  (auch) als verfahrensrechtliche Frist qualifiziert wird, ist gegen die Versäumung dieser Frist die
  Wiedereinsetzung in den vorigen Stand zulässig.“ `.L02`: »[…] die Nichterteilung einer
  fristgerechten Lenkerauskunft [erfüllt] den Verwaltungsstraftatbestand gemäß § 103 Abs. 2 iVm. § 134
  Abs. 1 Z 1 KFG 1967 in objektiver Hinsicht.«
* VwGH Ra 2017/02/0091 (11. September 2017, `JWR_2017020091_20170911L03`, im RIS gelesen): Die Behörde sei »nicht verpflichtet, die Lenkereigenschaft jedenfalls im Wege einer Aufforderung nach § 103 Abs. 2 KFG 1967 zu erheben«, die Feststellung, wer gelenkt hat, sei »Akt der Beweiswürdigung« (nicht
  modelliert).
* VwGH 98/17/0363 (27. September 1999, `JWR_1998170363_19990927X01`, im RIS gelesen): Wer eine Person als Lenker bezeichnet, die sich »ständig oder überwiegend im Ausland« aufhält, ist zu „verstärkter Mitwirkung“ verpflichtet; sonst wird die Behörde »in der Regel berechtigt sein, die Angabe eines im
  Ausland befindlichen Lenkers als unrichtig zu qualifizieren« (nicht modelliert, `richtig` ist ein
  Parameter).

Keine Rechtssatzstelle fand sich zur Frage, wie lange die Aufzeichnungen aufzubewahren sind; der
Wortlaut nennt keine Dauer (Abgleich: nur Sekundärquellen gesehen, nicht verwertet).

## Spannungen

### Nach der ersten Anfrage besteht keine zweite Chance
**Art:** Einschränkung

**Wortlaut:** § 103 Abs 2 Satz 1 KFG: „Die Behörde kann Auskünfte darüber verlangen, wer […] gelenkt
[…] hat“ (`NOR40253991`). Der Wortlaut begrenzt weder die Zahl der Anfragen noch sagt er, was eine
Wiederholung bewirkt.

**Rechtsprechung:** VwGH Ra 2023/02/0246 (7. November 2025): Die Auskunftspflicht besteht „nur
einmal“ (`.L01`); „der Anspruch der Behörde auf Auskunft ist konsumiert“, sobald der Zulassungsbesitzer
einmal Auskunft erteilt hat (`.L03`); mit dem Nichtbefolgen der ersten Aufforderung ist der Tatbestand
„vollendet“, eine Wiederholung verlängert die Frist nicht (`.L04`); korrigiert die Behörde eine
fehlerhafte Ortsangabe, darf sie neu fragen (`.L02`). Das ist eine von der Rechtsprechung entwickelte
Schranke ohne Anhalt im Wortlaut (nicht bloß die Auslegung eines unbestimmten Begriffs); deshalb bleibt
es bei einer Spannung.

**Modell:** `antwortpflicht` verneint die Pflicht bei einer Anfrage zum selben Sachverhalt, bejaht sie
bei korrigiertem Ort (`wiederholung_beispiele`, `versaeumnis_bleibt_strafbar`).

## Befunde

* **Zwei Wochen, zeitlich nach AVG (`frist_weihnachten`, `fristende_nie_vor_14_tagen`):** Bei
  schriftlicher Aufforderung zählt das Modell die zwei Wochen ab Zustellung nach dem AVG-Fristenrecht
  (§ 32 Abs 2, § 33 Abs 2 AVG); zugestellt am Freitag, 11. Dezember 2026, endet die Frist erst am
  Montag, 28. Dezember 2026 (25. bis 27. Dezember sind frei). Das Fristende liegt nie vor dem 14. Tag
  nach der Zustellung. Bei mündlicher Aufforderung gilt „unverzüglich“ (Parameter).
* **Die Postaufgabe am letzten Tag wahrt die Frist (`postaufgabe_genuegt`):** Nach dem Verstärkten
  Senat (VwGH 93/03/0156) wird der Postlauf nicht eingerechnet (§ 33 Abs 3 AVG); erfüllt ist die
  Pflicht aber erst, wenn die Auskunft einlangt. Im Modell endet die Frist von zwei Wochen ab Zustellung
  am Dienstag, 1. Dezember 2026, am 15. Dezember; ein an diesem Tag aufgegebener Brief, der am
  17. Dezember einlangt, ist rechtzeitig; wer am 16. Dezember aufgibt, ist zu spät; wer nicht per Post
  übermittelt (persönlich, Boten), muss bis zum Fristende einlangen. Geht der Brief verloren, ist nichts
  erteilt (die Beförderung geht auf Gefahr des Absenders).
* **Auskunft muss genügen (`inhaltGenuegt`, `niemanden_genuegt`):** Name und Anschrift einer
  eindeutig bezeichneten Person, oder die Angabe, das Fahrzeug niemandem überlassen zu haben, oder die
  Benennung der Person, die Auskunft geben kann. Eine widersprüchliche, unklare oder unrichtige
  Auskunft genügt nicht. Fehlende Angaben sind nie „erfüllt“.
* **Die Verfassungsbestimmung schützt nicht vor der Pflicht (`verweigerungsrecht_tritt_zurueck`):** Ob
  sich der Zulassungsbesitzer auf ein Recht auf Auskunftsverweigerung beruft, ändert nichts am
  Ergebnis.
* **Wiedereinsetzung (`wiedereinsetzung_heilt_verspaetung`):** Wegen der Rechtsprechung zur
  verfahrensrechtlichen Frist kann eine versäumte Frist durch bewilligte Wiedereinsetzung gewahrt
  werden (Modell: Parameter `wiedereingesetzt`).
* **Aufzeichnungen (`aufzeichnungen_nur_wenn_noetig`):** Aufzeichnungen sind nur zu führen, wenn die
  Auskunft sonst nicht möglich wäre.
* **Wer Auskunft gibt (`auskunftspflichtiger_nach_fahrt`):** der Zulassungsbesitzer; bei Probe- und
  Überstellungsfahrten der Besitzer der Bewilligung; wer nicht Auskunft geben kann, benennt den, der
  es kann.

**Annahmen:** (1) Die Frist beginnt mit dem Tag der Zustellung und wird nach § 32 Abs 2 und § 33 Abs 2
AVG berechnet; das AVG gilt im Verwaltungsstrafverfahren nach § 24 VStG (`NOR40280807`) mit Ausnahmen,
die diese Paragraphen nicht betreffen. Dass die Frist (auch) eine verfahrensrechtliche ist und deshalb
§ 33 Abs 3 AVG gilt, hat der Verstärkte Senat ausgesprochen (93/03/0156); eine Entscheidung zu § 32 Abs 2
und § 33 Abs 2 AVG (Fristende an Samstag, Sonntag oder Feiertag) bei der Lenkerauskunft wurde im RIS nicht
gefunden (Abfragen nach „Samstag Sonntag Feiertag Frist“ und „Wochen Fristende“ zu `KFG 1967 §103 Abs2`
ohne Treffer; Anwendung desselben Gedankens). Das Aufgabedatum der Post ist zu beweisen (VwGH 2001/02/0075,
Aufgabeschein, nicht modelliert). (2) Ob „unverzüglich“ eingehalten ist, bestimmt der
Aufrufer. (3) Das Ergebnis `zuSpaet`, `inhaltUnzureichend` und `nichtErteilt` heißt: Tatbestand
objektiv erfüllt; ob Verschulden vorliegt (§ 5 VStG), ist nicht modelliert.

## Nicht modelliert

* @nicht-modelliert 10011384/p103/abs2/satz4: Vorrang vor dem Recht, die Auskunft zu verweigern (Verfassungsbestimmung).
* Der Inhalt der Anfrage (bestimmter Zeitpunkt, Kennzeichen, Ort; Fehler dabei) und Zustellung, die
  Beweiswürdigung der Behörde (Ra 2017/02/0091), die verstärkte Mitwirkung bei Lenkern im Ausland
  (98/17/0363), die Aufbewahrungsdauer der Aufzeichnungen, Tatort und Verjährung (siehe
  `VStG/Verjaehrung`), die Strafhöhe (siehe `KFG/Strafen`, `KFG/Strafrahmen`), die Auskunft des Vermieters und des
  Mieters (siehe `KFG/Mietfahrzeug`, VwGH 90/03/0164).
* Landesrechtliche Entsprechungen (etwa § 1a Wiener Parkometergesetz, siehe `WrParkG/Parkometer`).
* Die Frage, ob die Verfassungsbestimmung vor Art 6 EMRK hält.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 103 Abs 2 KFG, VwGH 93/03/0156 (VS), Ra 2026/02/0067, Ra 2023/02/0246, Ra 2026/11/0032, Ra 2024/16/0005 (Spannung: Einmaligkeit) | `postaufgabe_genuegt`, `frist_weihnachten`, `fristende_nie_vor_14_tagen`, `verweigerungsrecht_tritt_zurueck`, `wiedereinsetzung_heilt_verspaetung`, `wiederholung_beispiele`

namespace AustrianLawLean.KFG.Lenkerauskunft

open AustrianLawLean.AVG.Fristen

/-- Die behördliche Anfrage nach § 103 Abs 2 Satz 1 KFG. -/
structure Anfrage where
  /-- Schriftliche Aufforderung (dann zwei Wochen nach Zustellung), sonst unverzüglich. -/
  schriftlich : Bool
  /-- Tag der Zustellung (nur bei schriftlicher Aufforderung von Bedeutung). -/
  zugestellt : Tag := 0
  deriving DecidableEq, Repr

/-- § 103 Abs 2 Satz 3 KFG: Ende der Frist „binnen zwei Wochen nach Zustellung“ bei schriftlicher
    Aufforderung (Annahme: Fristenrecht des AVG, § 32 Abs 2 und § 33 Abs 2); `none` bei mündlicher
    Aufforderung (dort „unverzüglich“, kein fester Tag). -/
def fristEnde (k : Kalender) (a : Anfrage) : Option Tag :=
  if a.schriftlich then some (fristEndeWochen k a.zugestellt 2) else none

/-- Befund: Zugestellt am Freitag, 11. Dezember 2026, endet die Frist erst am Montag, 28. Dezember 2026;
    zugestellt am Dienstag, 1. Dezember, am Dienstag, 15. Dezember; mündlich gibt es keinen festen Tag. -/
theorem frist_weihnachten :
    fristEnde kalender2026 { schriftlich := true, zugestellt := tagNr 2026 12 11 }
      = some (tagNr 2026 12 28) ∧
    fristEnde kalender2026 { schriftlich := true, zugestellt := tagNr 2026 12 1 }
      = some (tagNr 2026 12 15) ∧
    fristEnde kalender2026 { schriftlich := false } = none := by
  decide

/-- Befund: Bei schriftlicher Aufforderung liegt das Fristende nie vor dem 14. Tag nach der Zustellung. -/
theorem fristende_nie_vor_14_tagen (k : Kalender) (z : Tag) :
    ∃ e, fristEnde k { schriftlich := true, zugestellt := z } = some e ∧ z + 14 ≤ e := by
  refine ⟨fristEndeWochen k z 2, by simp [fristEnde], ?_⟩
  have := verschiebe_nie_frueher k maxVerschiebung (z + 7 * 2)
  unfold fristEndeWochen
  omega

/-! ## Inhalt der Auskunft -/

/-- Was der Zulassungsbesitzer der Behörde mitteilt. -/
inductive Inhalt where
  /-- Eine Person als Lenker (Verwender, Abstellender); `nameUndAnschrift`: Name und Anschrift
      angegeben; `eindeutig`: genau eine bestimmt bezeichnete Person. -/
  | lenkerBenannt (nameUndAnschrift eindeutig : Bool)
  /-- Das Fahrzeug wurde niemandem überlassen (Rechtsprechung, Ra 2024/16/0005). -/
  | niemandemUeberlassen
  /-- Er kann die Auskunft nicht erteilen und benennt die Person, die sie erteilen kann
      (§ 103 Abs 2 Satz 2); `ausreichendBezeichnet`: Name und Anschrift dieser Person. -/
  | andereAuskunftspflichtigeBenannt (ausreichendBezeichnet : Bool)
  /-- Keine Angabe. -/
  | keineAngabe
  deriving DecidableEq, Repr

/-- Die erteilte Auskunft. -/
structure Auskunft where
  /-- Tag, an dem sie bei der Behörde einlangt (VwGH 93/03/0156 `.X01`: erfüllt ist die Pflicht erst
      mit dem Einlangen; geht die Sendung verloren, gibt es keine Auskunft, `none` in `beurteile`). -/
  einlangen : Tag
  /-- Tag der Postaufgabe, wenn die Auskunft mit der Post geschickt wurde (`none`: auf anderem Weg, dann
      zählt für die Frist das Einlangen). Nach VwGH 93/03/0156 `.X02` wird der Postlauf nicht
      eingerechnet; maßgebend für die Rechtzeitigkeit ist das Datum der Postaufgabe. -/
  postaufgabe : Option Tag := none
  /-- Der Inhalt. -/
  inhalt : Inhalt
  /-- Nicht in sich widersprüchlich oder unklar (Ra 2024/16/0005). -/
  widerspruchsfrei : Bool := true
  /-- Richtig (Ra 2024/16/0005: „richtig und vollständig“). Ob sie es ist, bestimmt der Aufrufer. -/
  richtig : Bool := true
  /-- Der Zulassungsbesitzer beruft sich auf ein Recht auf Auskunftsverweigerung. -/
  beruftSichAufVerweigerung : Bool := false
  deriving DecidableEq, Repr

/-- § 103 Abs 2 Satz 1 und 2 KFG mit VwGH Ra 2024/16/0005: Genügt der Inhalt der Auskunft? Sie muss
    widerspruchsfrei und richtig sein und entweder eine eindeutig bezeichnete Person mit Namen und
    Anschrift nennen, oder niemandem überlassen angeben, oder die auskunftspflichtige Person
    ausreichend bezeichnen.
    * @key 10011384/p103/abs2/satz1
    * @key 10011384/p103/abs2/satz2 -/
def inhaltGenuegt (a : Auskunft) : Bool :=
  a.widerspruchsfrei && a.richtig &&
    match a.inhalt with
    | .lenkerBenannt n e => n && e
    | .niemandemUeberlassen => true
    | .andereAuskunftspflichtigeBenannt b => b
    | .keineAngabe => false

/-- Ergebnis der Prüfung der Auskunftspflicht. -/
inductive Ergebnis where
  /-- Rechtzeitig und mit genügendem Inhalt erteilt. -/
  | erfuellt
  /-- Zu spät eingelangt (die Frist ist versäumt). -/
  | zuSpaet
  /-- Rechtzeitig, aber der Inhalt genügt nicht. -/
  | inhaltUnzureichend
  /-- Keine Auskunft erteilt. -/
  | nichtErteilt
  deriving DecidableEq, Repr

/-- Der Tag, der für die Rechtzeitigkeit zählt: bei Postweg der Tag der Postaufgabe, sonst der Tag des
    Einlangens (VwGH 93/03/0156 `.X02`). -/
def fristTag (x : Auskunft) : Tag := x.postaufgabe.getD x.einlangen

/-- § 103 Abs 2 Satz 3 KFG mit VwGH 93/03/0156 (Verstärkter Senat: bei Postweg zählt die Postaufgabe) und
    Ra 2026/11/0032 (Wiedereinsetzung): Wurde die Auskunftspflicht erfüllt? Bei schriftlicher Aufforderung
    muss die Auskunft spätestens am Fristende zur Post gegeben sein (`postaufgabe`) oder, ohne Post,
    einlangen; die Wiedereinsetzung (`wiedereingesetzt`) heilt die Versäumung; bei mündlicher
    Aufforderung entscheidet `unverzueglich` (Parameter). Dass die Auskunft einlangt, setzt das Modell
    voraus (`some`); sonst `nichtErteilt`. Der Tatbestand ist bei jedem anderen Ergebnis als `erfuellt`
    objektiv erfüllt (Ra 2026/11/0032, `.L02`).
    * @key 10011384/p103/abs2/satz3 -/
def beurteile (k : Kalender) (a : Anfrage) (auskunft : Option Auskunft) (unverzueglich : Bool)
    (wiedereingesetzt : Bool) : Ergebnis :=
  match auskunft with
  | none => .nichtErteilt
  | some x =>
    let rechtzeitig : Bool :=
      match fristEnde k a with
      | some e => decide (fristTag x ≤ e) || wiedereingesetzt
      | none => unverzueglich || wiedereingesetzt
    if !rechtzeitig then .zuSpaet
    else if !inhaltGenuegt x then .inhaltUnzureichend
    else .erfuellt

/-- Der Tatbestand des § 103 Abs 2 in Verbindung mit § 134 Abs 1 Z 1 KFG ist objektiv erfüllt (ohne
    Verschulden, § 5 VStG). -/
def tatbestandErfuellt (e : Ergebnis) : Bool := e != .erfuellt

/-- Beispiele: alle vier Ausgänge. Zugestellt am Dienstag, 1. Dezember 2026 (Fristende 15. Dezember). -/
example :
    let a : Anfrage := { schriftlich := true, zugestellt := tagNr 2026 12 1 }
    let k := kalender2026
    beurteile k a (some { einlangen := tagNr 2026 12 15,
                          inhalt := .lenkerBenannt true true }) false false = .erfuellt ∧
    beurteile k a (some { einlangen := tagNr 2026 12 16,
                          inhalt := .lenkerBenannt true true }) false false = .zuSpaet ∧
    beurteile k a (some { einlangen := tagNr 2026 12 10,
                          inhalt := .lenkerBenannt true false }) false false = .inhaltUnzureichend ∧
    beurteile k a none false false = .nichtErteilt := by
  decide

/-- Befund (VwGH 93/03/0156, Verstärkter Senat): Eine am letzten Tag (15. Dezember 2026) zur Post
    gegebene Auskunft, die zwei Tage später einlangt, ist rechtzeitig (der Postlauf zählt nicht, wie
    `AVG.Fristen.rechtzeitigMitPostlauf`); am 16. Dezember aufgegeben ist sie zu spät, ebenso eine nicht
    per Post übermittelte, die erst am 17. Dezember einlangt. Verlorene Post ist keine Auskunft. -/
theorem postaufgabe_genuegt :
    let a : Anfrage := { schriftlich := true, zugestellt := tagNr 2026 12 1 }
    let x : Auskunft := { einlangen := tagNr 2026 12 17, inhalt := .lenkerBenannt true true }
    rechtzeitigMitPostlauf (tagNr 2026 12 15) (tagNr 2026 12 15) = true ∧
    beurteile kalender2026 a (some { x with postaufgabe := some (tagNr 2026 12 15) }) false false
      = .erfuellt ∧
    beurteile kalender2026 a (some { x with postaufgabe := some (tagNr 2026 12 16) }) false false
      = .zuSpaet ∧
    beurteile kalender2026 a (some x) false false = .zuSpaet ∧
    beurteile kalender2026 a none false false = .nichtErteilt := by
  decide

/-- Befund: Die Postaufgabe ist nie nachteilig: Der maßgebende Tag (`fristTag`) liegt bei Postaufgabe
    nie nach dem Tag des Einlangens, wenn die Aufgabe nicht nach dem Einlangen liegt. -/
theorem postaufgabe_nie_nachteilig (x : Auskunft) (p : Tag) (hp : p ≤ x.einlangen) :
    fristTag { x with postaufgabe := some p } ≤ fristTag { x with postaufgabe := none } := by
  simpa [fristTag] using hp

/-- Befund: Eine bewilligte Wiedereinsetzung macht die verspätete, inhaltlich genügende Auskunft
    rechtzeitig. -/
theorem wiedereinsetzung_heilt_verspaetung :
    let a : Anfrage := { schriftlich := true, zugestellt := tagNr 2026 12 1 }
    let x : Auskunft := { einlangen := tagNr 2026 12 30, inhalt := .lenkerBenannt true true }
    beurteile kalender2026 a (some x) false false = .zuSpaet ∧
    beurteile kalender2026 a (some x) false true = .erfuellt := by
  decide

/-- Befund: Die Auskunft „niemandem überlassen“ genügt; eine fehlende Anschrift, ein Widerspruch oder
    eine unrichtige Angabe nicht; „keine Angabe“ nie. -/
theorem niemanden_genuegt :
    inhaltGenuegt { einlangen := 0, inhalt := .niemandemUeberlassen } = true ∧
    inhaltGenuegt { einlangen := 0, inhalt := .niemandemUeberlassen, richtig := false } = false ∧
    inhaltGenuegt { einlangen := 0, inhalt := .lenkerBenannt false true } = false ∧
    inhaltGenuegt { einlangen := 0, inhalt := .lenkerBenannt true true, widerspruchsfrei := false }
      = false ∧
    inhaltGenuegt { einlangen := 0, inhalt := .andereAuskunftspflichtigeBenannt true } = true ∧
    inhaltGenuegt { einlangen := 0, inhalt := .keineAngabe } = false := by
  decide

/-- Befund (§ 103 Abs 2 Satz 4, Verfassungsbestimmung): Ob sich der Zulassungsbesitzer auf ein Recht
    auf Auskunftsverweigerung beruft, ändert das Ergebnis nicht. -/
theorem verweigerungsrecht_tritt_zurueck (k : Kalender) (a : Anfrage) (x : Auskunft) (u w : Bool)
    (b : Bool) :
    beurteile k a (some { x with beruftSichAufVerweigerung := b }) u w
      = beurteile k a (some x) u w := by
  rfl

/-- Befund: Jede Auskunft, die nicht erfüllt ist (auch `keineAngabe`), erfüllt den Tatbestand objektiv;
    erfüllt ist nur die rechtzeitige und genügende. -/
theorem tatbestand_nur_ohne_erfuellung (e : Ergebnis) :
    tatbestandErfuellt e = false ↔ e = .erfuellt := by
  cases e <;> simp [tatbestandErfuellt]

/-! ## Mehrere Anfragen (Rechtsprechung Ra 2023/02/0246) -/

/-- Verhältnis einer früheren Anfrage zur neuen. -/
inductive Vergleich where
  /-- Dieselbe Frage zum selben Sachverhalt. -/
  | gleicherSachverhalt
  /-- Die Behörde hat eine fehlerhafte Ortsangabe korrigiert (`.L02`). -/
  | korrigierterOrt
  /-- Ein anderer Sachverhalt (etwa eine andere Fahrt). -/
  | andererSachverhalt
  deriving DecidableEq, Repr

/-- Rechtsprechung (Ra 2023/02/0246 `.L01`): Besteht die Pflicht, die neue Anfrage zu beantworten?
    Nein, wenn schon eine Anfrage zum selben Sachverhalt zugestellt war. -/
def antwortpflicht (fruehere : List Vergleich) : Bool :=
  fruehere.all (fun v => v != .gleicherSachverhalt)

/-- Befund: Ohne frühere Anfrage und bei anderem Sachverhalt oder korrigiertem Ort besteht die Pflicht,
    bei einer Wiederholung derselben Frage nicht. -/
theorem wiederholung_beispiele :
    antwortpflicht [] = true ∧
    antwortpflicht [.andererSachverhalt] = true ∧
    antwortpflicht [.korrigierterOrt] = true ∧
    antwortpflicht [.gleicherSachverhalt] = false ∧
    antwortpflicht [.andererSachverhalt, .gleicherSachverhalt] = false := by
  decide

/-- Befund (Ra 2023/02/0246 `.L04`): Wer die erste Aufforderung versäumt, muss die Wiederholung nicht
    mehr beantworten, bleibt aber für das Versäumnis der ersten strafbar. -/
theorem versaeumnis_bleibt_strafbar :
    let a : Anfrage := { schriftlich := true, zugestellt := tagNr 2026 12 1 }
    tatbestandErfuellt (beurteile kalender2026 a none false false) = true ∧
    antwortpflicht [.gleicherSachverhalt] = false := by
  decide

/-! ## Aufzeichnungen und Auskunftspflichtiger -/

/-- § 103 Abs 2 Satz 3 Halbsatz 2 KFG: Aufzeichnungen sind zu führen, „wenn eine solche Auskunft ohne
    entsprechende Aufzeichnungen nicht gegeben werden könnte“. -/
def aufzeichnungenZuFuehren (auskunftOhneAufzeichnungMoeglich : Bool) : Bool :=
  !auskunftOhneAufzeichnungMoeglich

/-- Befund: Nur wer die Fahrten sonst nicht aus dem Gedächtnis angeben kann (etwa bei vielen
    Fahrern), muss Aufzeichnungen führen. -/
theorem aufzeichnungen_nur_wenn_noetig :
    aufzeichnungenZuFuehren true = false ∧ aufzeichnungenZuFuehren false = true := by
  decide

/-- Art der Fahrt, für die Auskunft verlangt wird. -/
inductive Fahrt where
  /-- Gewöhnliche Fahrt mit zugelassenem Fahrzeug. -/
  | gewoehnlich
  /-- Probefahrt oder Überstellungsfahrt (§§ 45, 46 KFG). -/
  | probeOderUeberstellung
  deriving DecidableEq, Repr

/-- Wer zur Auskunft verpflichtet ist. -/
inductive Auskunftspflichtiger where
  /-- Der Zulassungsbesitzer. -/
  | zulassungsbesitzer
  /-- Der Besitzer der Bewilligung (Probe- oder Überstellungsfahrten). -/
  | bewilligungsbesitzer
  /-- Die Person, die der Pflichtige benennt, weil er die Auskunft nicht erteilen kann. -/
  | benanntePerson
  deriving DecidableEq, Repr

/-- § 103 Abs 2 Satz 2 KFG: Wer ist auskunftspflichtig? Kann der erste Pflichtige die Auskunft nicht
    erteilen und benennt er eine Person, die es kann, trifft sie die Auskunftspflicht. -/
def auskunftspflichtiger (f : Fahrt) (kannAuskunftErteilen : Bool) : Auskunftspflichtiger :=
  if !kannAuskunftErteilen then .benanntePerson
  else match f with
    | .gewoehnlich => .zulassungsbesitzer
    | .probeOderUeberstellung => .bewilligungsbesitzer

/-- Befund: Auskunftspflichtiger nach Fahrt und Fähigkeit zur Auskunft. -/
theorem auskunftspflichtiger_nach_fahrt :
    auskunftspflichtiger .gewoehnlich true = .zulassungsbesitzer ∧
    auskunftspflichtiger .probeOderUeberstellung true = .bewilligungsbesitzer ∧
    auskunftspflichtiger .gewoehnlich false = .benanntePerson := by
  decide

end AustrianLawLean.KFG.Lenkerauskunft
