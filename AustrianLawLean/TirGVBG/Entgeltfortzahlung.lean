import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gemeinde-Vertragsbedienstetengesetz 2012 Tirol (G-VBG 2012): Ansprüche bei Dienstverhinderung (§§ 70, 71)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Gesamtfassung vom
25. Dezember 2026. Gilt für Gemeinden außer der Stadt Innsbruck und für Gemeindeverbände (§ 1 Abs 1).

**§ 70 G-VBG (LTI40036088, in Kraft seit 1. Jänner 2014).** Abs 1: „Ist der Vertragsbedienstete nach dem Antritt des Dienstes
wegen eines Unfalles oder wegen Krankheit an der Ausübung des Dienstes verhindert, ohne dies vorsätzlich oder grob fahrlässig
herbeigeführt zu haben, so behält er den Anspruch auf das Monatsentgelt und die Kinderzulage bis zur Dauer von
42 Kalendertagen. Hat das Dienstverhältnis fünf Jahre gedauert, so behält er diesen Anspruch bis zur Dauer von
91 Kalendertagen, hat das Dienstverhältnis zehn Jahre gedauert, bis zur Dauer von 182 Kalendertagen.“ Abs 2: Bei einer
Rente nach dem Kriegsopferversorgungsgesetz oder Opferfürsorgegesetz ist ab 50 v. H. Minderung die Verhinderung „nur zu zwei
Dritteln“, ab 70 v. H. „nur zur Hälfte“ anzurechnen. Abs 3: Danach „gebührt dem Vertragsbediensteten für die gleichen
Zeiträume die Hälfte des Monatsentgeltes und der Kinderzulage.“ Abs 4: Die Ansprüche „enden, soweit im Abs. 6 nichts anderes
bestimmt ist, jedenfalls mit dem Ende des Dienstverhältnisses.“ Abs 5: Eine neuerliche Verhinderung innerhalb von sechs
Monaten nach Wiederantritt „wegen einer Krankheit oder wegen desselben Unfalles“ „gilt sie als Fortsetzung der früheren
Dienstverhinderung.“ Abs 6: Bei einem nicht vorsätzlich oder grob fahrlässig herbeigeführten Dienstunfall „kann der
Dienstgeber Leistungen nach den Abs. 1 und 3 über die dort genannten Zeiträume hinaus ganz oder zum Teil gewähren“. Abs 7:
Bei anderen wichtigen persönlichen Gründen Monatsentgelt und Kinderzulage „für die ersten 15 Kalendertage in voller Höhe,
für weitere 15 Kalendertage in halber Höhe.“ Abs 8: Hat eine Verhinderung „ein Jahr gedauert, so endet das Dienstverhältnis
mit dem Ablauf dieser Frist, es sei denn, dass vorher seine Fortsetzung vereinbart wurde.“ Zu verständigen ist
„spätestens drei Monate vor dem Ablauf der Frist“; bei späterer Verständigung „endet das Dienstverhältnis drei Monate nach
dieser Verständigung, sofern der Vertragsbedienstete bis dahin den Dienst nicht wieder angetreten hat und vor dem Ablauf
dieser Frist auch keine Verlängerung des Dienstverhältnisses vereinbart worden ist.“ Satz 2 rechnet jede Verhinderung binnen sechs Monaten nach dem
Wiederantritt zur Jahresfrist (anders als Abs 5 nicht nur dieselbe Ursache).

**Frühere Fassung (LTI40032257, bis 31. Dezember 2013):** Krankheit erst „frühestens 14 Kalendertage nach dem Antritt des
Dienstes“; Abs 7 erst „nach wenigstens einmonatiger Dienstleistung“.

Vertraglich Abweichendes (§ 101; günstigere Altvertragsregelungen nach § 157 Abs 2) ist nicht modelliert.

**§ 71 G-VBG (LTI40032258).** Während eines Beschäftigungsverbots gebühren „keine Bezüge, wenn die laufenden Barleistungen des
Sozialversicherungsträgers für diese Zeit die Höhe der vollen Bezüge erreichen. Ist dies nicht der Fall, so gebührt ihnen
eine Ergänzung auf die vollen Bezüge.“ Diese Zeit „gilt nicht als Dienstverhinderung nach § 70.“

**§ 8a BEinstG** (`NOR12116775`): „Soweit in dienstrechtlichen Vorschriften für Bedienstete einer Gebietskörperschaft die
Beendigung des Dienstverhältnisses wegen langer Dienstverhinderung infolge Krankheit kraft Gesetzes vorgesehen ist, ist im Falle
eines begünstigten Behinderten (§ 2) der Behindertenausschuß spätestens drei Monate vor Ablauf dieser Frist von Amts wegen zu
verständigen.“ Und: „Die Beendigung des Dienstverhältnisses wird – ungeachtet der dienstrechtlichen Vorschriften – frühestens
drei Monate nach Einlangen der Verständigung beim Behindertenausschuß wirksam.“

## Geltungsbeginn

Das Gesetz ist mit 1. Jänner 2012 in Kraft (§ 160 Abs 1). § 70 steht seit dem 1. Jänner 2014 in der geltenden Fassung; die
Funktionen nehmen den ersten Tag der Verhinderung als `stichtag`, rechnen von 2012 bis 2013 mit der früheren Fassung und
geben für Tage vor 2012 `none`.

## Lesarten

* **Dauer in vollen Monaten:** „fünf Jahre gedauert“ heißt mindestens 60 volle Monate, „zehn Jahre“ 120. Die Zurechnung
  früherer Zeiten nach § 70 Abs 9 ist Teil der Eingabe.
* **Staffel nach dem Beginn:** Die Dauer wird zu Beginn der Verhinderung gemessen; ob ein Sprung während der Verhinderung die
  Dauer verlängert, sagt der Text nicht.
* **Kalendertage:** Der Tag `n` ist der `n`-te (angerechnete) Tag der Verhinderung.
* **Jahresfrist (Abs 8):** ununterbrochen gerechnet bis zum Vortag des ersten Jahrestages. Ob eine rückwärts gerechnete Frist
  (drei Monate vor Ablauf) auf einem freien Tag endet, ist offen (`verstaendigungRechtzeitig`).

* **§ 8a BEinstG und Unfall:** Der Wortlaut nennt nur die Verhinderung „infolge Krankheit“. Bei Unfall wird das Ende mit und
  ohne § 8a gerechnet; wo beide übereinstimmen, gilt das Ergebnis, sonst ist es `offen`. Bei einem Grund nach Abs 7 gilt
  § 8a nicht (**Lesart** aus dem Wortlaut).

## Rechtsprechung

OGH 22. Jänner 2025, 9 ObA 12/24s (ECLI:AT:OGH0002:2025:009OBA00012.24S.0122.000), zu § 70 Abs 8: »Neben der Dauer des
Krankenstands als „Resolutivbedingung“ für die ex lege-Auflösung des Dienstverhältnisses (vgl RS0129049) setzt das Gesetz
demnach auch die „Dienstunfähigkeit“ des Dienstnehmers voraus«. Und: »Verletzt der Dienstgeber seine Verpflichtung, dem
Dienstnehmer eine andere zumutbare Aufgabe zuzuweisen, und hätte der Dienstnehmer bei dieser zuzuweisenden Aufgabe keinen
Krankenstand gehabt, so kann sich der Arbeitgeber nicht auf eine ex lege-Beendigung nach Auslaufen der Jahresfrist berufen«
(vgl RS0125344), sofern ein Ersatzarbeitsplatz tatsächlich vorhanden ist. Die Entscheidung nennt auch § 8a BEinstG: Bei
begünstigten Behinderten wird die Beendigung »frühestens drei Monate nach Einlangen der Verständigung beim
Behindertenausschuss wirksam«. Abfrage (RIS, 25. 12. 2026): Entscheidungstexte der Justiz mit ‚Gemeinde-Vertragsbedienstetengesetz
2012‘ (4 Treffer) und ‚G-VBG 2012‘ (10 Treffer); zu § 70 nur diese Entscheidung.

## Befunde

* **Staffel 42, 91 und 182 Tage (`tir_dauer_grenzen`):** bei fünf und zehn Jahren.
* **Halbe Bezüge danach (`tir_bezug_grenzen`):** Nach den vollen Bezügen folgt ein gleich langer Zeitraum mit halben.

## Nicht modelliert

* § 70 Abs 9 (Zurechnung früherer Dienstzeiten): Eingabe in den Monaten; Abs 8 bei Fortsetzungserkrankungen: die Addition
  der Zeiten (nur der Ablauftag ist Eingabe, `jahresablauf` rechnet ohne Unterbrechung).
* § 72 (Vorschuss, Geldaushilfe): Ermessen.
* Ob Vorsatz oder grobe Fahrlässigkeit vorliegt, ob die Verhinderung wichtig ist und ohne Verschulden eintritt: Wertungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 70, 71 G-VBG 2012 (Tirol) | `tir_dauer_grenzen`, `tir_bezug_grenzen`, `tir_jahr_ende`

namespace AustrianLawLean.TirGVBG.Entgeltfortzahlung

open AustrianLawLean.Grundlagen.Fristende (argKalender vorangehenderTagAvg)

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Erster Tag, für den das Modul rechnet: Inkrafttreten des Gesetzes (§ 160 Abs 1). -/
def geltungsbeginn : Datum := ⟨2012, 1, 1⟩

/-- Erster Tag der geltenden Fassung des § 70 (ohne Wartezeit bei Krankheit). -/
def fassung2014 : Datum := ⟨2014, 1, 1⟩

/-- § 70 Abs 1: Ursache der Dienstverhinderung. -/
inductive Ursache where
  /-- Unfall. -/
  | unfall
  /-- Krankheit. -/
  | krankheit
  deriving DecidableEq, Repr

/-- § 70 Abs 1 Satz 2: Dauer des Anspruchs auf volle Bezüge in Kalendertagen nach der Dauer des Dienstverhältnisses in vollen
Monaten (mit Zurechnung nach Abs 9). -/
def dauerTage (dienstMonate : Nat) : Nat :=
  if dienstMonate < 60 then 42 else if dienstMonate < 120 then 91 else 182

/-- Ergebnis zu § 70 Abs 1. -/
inductive Fortzahlung where
  /-- Kein Anspruch auf volle Bezüge (Voraussetzung fehlt). -/
  | keine
  /-- Ob Vorsatz oder grobe Fahrlässigkeit vorliegt, ist offen. -/
  | offen
  /-- Volle Bezüge bis zur Dauer `tage` Kalendertagen, danach nach Abs 3 ebenso lange die Hälfte. -/
  | bis (tage : Nat)
  deriving DecidableEq, Repr

/-- § 70 Abs 1: Anspruch. `stichtag` ist der erste Tag der Verhinderung, `dienstTage` die vollen Tage seit Dienstantritt,
`verschuldet` die Wertung, ob Vorsatz oder grobe Fahrlässigkeit vorliegt. Vor 2014 setzt Krankheit 14 Tage seit Dienstantritt
voraus. `none` vor 2012. Die Wartezeit steht als feststehender Ausschluss vor der Wertung. -/
def fortzahlung (stichtag : Datum) (ursache : Ursache) (dienstTage dienstMonate : Nat) (verschuldet : Wertung) :
    Option Fortzahlung :=
  if Datum.lt stichtag geltungsbeginn then none
  else some <|
    if Datum.lt stichtag fassung2014 = true ∧ ursache = .krankheit ∧ dienstTage < 14 then .keine
    else match verschuldet with
      | .ja => .keine
      | .offen => .offen
      | .nein => .bis (dauerTage dienstMonate)

/-- § 70 Abs 2: auf die Zeiträume des Abs 1 anzurechnende Tage als Bruch (Zähler, Nenner) bei einer Dienstverhinderung, die
Folge der Schädigung ist, für die eine Rente nach dem Kriegsopferversorgungsgesetz 1957 oder dem Opferfürsorgegesetz bezogen
wird (`rente`); `mde` in vom Hundert. -/
def anrechnung (tage : Nat) (rente : Bool) (mde : Nat) : Nat × Nat :=
  if rente && decide (70 ≤ mde) then (tage, 2)
  else if rente && decide (50 ≤ mde) then (2 * tage, 3)
  else (tage, 1)

/-- Höhe des Bezugs an einem Tag der Verhinderung. -/
inductive Hoehe where
  /-- Monatsentgelt und Kinderzulage in voller Höhe. -/
  | voll
  /-- Die Hälfte. -/
  | halb
  /-- Nichts. -/
  | keine
  /-- Der Dienstgeber kann über die Zeiträume hinaus gewähren (Abs 6, Ermessen). -/
  | ermessen
  /-- Eine Voraussetzung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 70 Abs 1, 3, 4 und 6: Bezug am `n`-ten angerechneten Tag (`n` ab 1) bei einem Anspruch von `tage` Tagen. `beendet`: das
Dienstverhältnis ist an diesem Tag schon beendet; `dienstunfall`: Unfall im Dienst, weder vorsätzlich noch grob fahrlässig. -/
def bezugAnTag (tage n : Nat) (beendet dienstunfall : Bool) : Hoehe :=
  if beendet then (if dienstunfall then .ermessen else .keine)
  else if n ≤ tage then .voll
  else if n ≤ 2 * tage then .halb
  else if dienstunfall then .ermessen
  else .keine

/-- § 70 Abs 5: Die neuerliche Verhinderung mit erstem Tag `beginn` gilt als Fortsetzung der früheren, wenn sie innerhalb von
sechs Monaten nach dem Wiederantritt eintritt und eine Krankheit ist oder auf denselben Unfall zurückgeht. `none` vor 2012. -/
def fortsetzung (beginn wiederantritt : Datum) (krankheit desselbenUnfalls : Bool) : Option Bool :=
  if Datum.lt beginn geltungsbeginn then none
  else some ((krankheit || desselbenUnfalls) && Datum.le beginn (Datum.plusMonate wiederantritt 6))

/-- § 70 Abs 7: Bezug am `n`-ten Tag einer Verhinderung durch einen anderen Grund. `wichtig`: ein wichtiger, die Person
betreffender Grund; `verschuldet`: ein Verschulden trifft die Person. `dienstMonate`: volle Monate der Dienstleistung davor
(vor 2014 mindestens einer). Feststehende Ausschlüsse stehen vor den offenen Wertungen. `none` vor 2012. -/
def andererGrund (stichtag : Datum) (dienstMonate n : Nat) (wichtig verschuldet : Wertung) : Option Hoehe :=
  if Datum.lt stichtag geltungsbeginn then none
  else some <|
    if (Datum.lt stichtag fassung2014 = true ∧ dienstMonate < 1) ∨ 30 < n ∨ wichtig = .nein ∨ verschuldet = .ja then .keine
    else if wichtig = .offen ∨ verschuldet = .offen then .offen
    else if n ≤ 15 then .voll
    else .halb

/-- § 70 Abs 8 Satz 1: letzter Tag der einjährigen Dienstverhinderung bei ununterbrochener Verhinderung ab `beginn`. -/
def jahresablauf (beginn : Datum) : Datum := Datum.vortag (Datum.plusJahre beginn 1)

/-- Lesart für rückwärts gerechnete Fristen: War am ersten freien Tag (Samstag, Sonntag, Feiertag, Karfreitag, 24. Dezember)
unmittelbar vor `handlung` die Handlung noch drei Monate vor `grenze`? Ob sich eine solche Frist verschiebt, sagt der Text nicht.
Vor 2000 zählt `Datum.toTag` nicht richtig; dort wird `true` geliefert, das Ergebnis bleibt also offen. -/
def freierTagDavorRechtzeitig (handlung grenze : Datum) : Bool :=
  if handlung.jahr < 2000 then true
  else
    let davor := vorangehenderTagAvg (argKalender .offen) (handlung.toTag - 1)
    decide (davor + 1 < handlung.toTag) && Datum.le (Datum.plusMonate (Datum.ofTag (davor + 1)) 3) grenze

/-- § 70 Abs 8 Satz 3: Ist die Verständigung am `verstaendigung` rechtzeitig (spätestens drei Monate vor dem Ablauftag
`ablauf`)? Offen, wenn die drei Monate genau am Tag nach dem Ablauf enden (Zählweise), und am ersten Werktag nach freien Tagen,
wenn an diesen noch rechtzeitig gewesen wäre (`freierTagDavorRechtzeitig`). -/
def verstaendigungRechtzeitig (ablauf verstaendigung : Datum) : Wertung :=
  let ende := Datum.plusMonate verstaendigung 3
  if Datum.le ende ablauf then .ja
  else if ende = Datum.folgetag ablauf then .offen
  else if freierTagDavorRechtzeitig verstaendigung ablauf then .offen
  else .nein

/-- **Feiertag vor dem Wochenende:** Ablauf 1. April 2027; die drei Monate davor enden am Freitag, 1. Jänner (Feiertag). Am
Montag, 4. Jänner, ist die Rechtzeitigkeit offen, am Dienstag nicht mehr gegeben. -/
theorem verstaendigung_nach_feiertag_offen :
    verstaendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 1, 4⟩ = .offen ∧
      verstaendigungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 1, 5⟩ = .nein := by
  decide +kernel

/-- § 70 Abs 8: Ende des Dienstverhältnisses. -/
inductive EndeAbs8 where
  /-- Kein Ende nach dieser Bestimmung. -/
  | keines
  /-- Mit Ablauf der Jahresfrist. -/
  | mitAblauf (tag : Datum)
  /-- Verspätete Verständigung: drei Monate danach. -/
  | nachVerstaendigung (tag : Datum)
  /-- Nicht entschieden (Wertung oder Zählweise offen). -/
  | offen
  deriving DecidableEq, Repr

/-- Ursache der einjährigen Verhinderung nach § 70 Abs 8. -/
inductive Grund8 where
  /-- Krankheit: § 8a BEinstG gilt. -/
  | krankheit
  /-- Unfall: ob § 8a BEinstG gilt, ist offen (Lesart). -/
  | unfall
  /-- Ein anderer wichtiger Grund nach Abs 7: § 8a BEinstG gilt nicht. -/
  | abs7
  deriving DecidableEq, Repr

/-- § 8a BEinstG: Stand beim Behindertenausschuss. -/
inductive Behindert where
  /-- Kein begünstigter Behinderter. -/
  | nichtBeguenstigt
  /-- Begünstigt behindert, die Verständigung langte am `tag` beim Behindertenausschuss ein. -/
  | verstaendigt (tag : Datum)
  /-- Begünstigt behindert, der Ausschuss wurde nicht verständigt. -/
  | nichtVerstaendigt
  deriving DecidableEq, Repr

/-- § 70 Abs 8 mit OGH 9 ObA 12/24s ohne § 8a BEinstG: Ende, wenn alle Voraussetzungen vorliegen. -/
def endeOhneAusschuss (ablauf : Datum) (unfaehig ersatz : Wertung) (verstaendigung : Option Datum)
    (behindertVerstaendigt : Option Datum) : EndeAbs8 :=
  match verstaendigung with
  | none => .keines
  | some v =>
    if unfaehig = .offen ∨ ersatz = .offen then .offen
    else
      let fruehestens : Datum → Datum := fun t =>
        match behindertVerstaendigt with
        | some a => if Datum.lt t (Datum.plusMonate a 3) then Datum.plusMonate a 3 else t
        | none => t
      match verstaendigungRechtzeitig ablauf v with
      | .ja => .mitAblauf (fruehestens ablauf)
      | .offen => .offen
      | .nein => .nachVerstaendigung (fruehestens (Datum.plusMonate v 3))

/-- Ohne § 8a: Eine offene Ersatzarbeit lässt das Ende offen; die drei Monate ab der Verständigung des Ausschusses verschieben es,
auch wenn sie das Ende um weniger als einen Monat übersteigen. -/
example : endeOhneAusschuss ⟨2028, 2, 29⟩ .ja .offen (some ⟨2027, 11, 30⟩) none = .offen ∧
    endeOhneAusschuss ⟨2028, 2, 29⟩ .ja .nein (some ⟨2027, 11, 30⟩) (some ⟨2027, 12, 15⟩) = .mitAblauf ⟨2028, 3, 15⟩ := by
  decide +kernel

/-- § 70 Abs 8 mit OGH 9 ObA 12/24s und § 8a BEinstG. `ablauf`: letzter Tag der einjährigen Verhinderung. `grund`: Krankheit,
Unfall oder ein Grund nach Abs 7 (nur bei Krankheit oder Unfall gelten die beiden folgenden Voraussetzungen der Entscheidung).
`dienstunfaehig` und `ersatzarbeit` (ein zumutbarer Ersatzarbeitsplatz ist tatsächlich vorhanden, wurde nicht angeboten, und bei
ihm wäre kein Krankenstand angefallen) sind Wertungen. `fortsetzungVereinbart`, `wiederAngetreten`: vor dem Ende.
`verstaendigung`: Tag der nachweislichen Verständigung (`none`: noch keine, dann kein Ende). `behindert`: siehe `Behindert`; § 8a
BEinstG nennt nur die Krankheit, bei Unfall wird darum offen, wo er etwas änderte (siehe Lesarten). -/
def endeAbs8 (ablauf : Datum) (grund : Grund8) (fortsetzungVereinbart wiederAngetreten : Bool)
    (dienstunfaehig ersatzarbeit : Wertung) (verstaendigung : Option Datum) (behindert : Behindert) : EndeAbs8 :=
  let unfaehig : Wertung := if grund = .abs7 then .ja else dienstunfaehig
  let ersatz : Wertung := if grund = .abs7 then .nein else ersatzarbeit
  if fortsetzungVereinbart ∨ wiederAngetreten ∨ unfaehig = .nein ∨ ersatz = .ja then .keines
  else
    let ohne := endeOhneAusschuss ablauf unfaehig ersatz verstaendigung none
    let mit8a := match behindert with
      | .nichtBeguenstigt => ohne
      | .verstaendigt a => endeOhneAusschuss ablauf unfaehig ersatz verstaendigung (some a)
      | .nichtVerstaendigt => .keines
    match grund with
    | .krankheit => mit8a
    | .abs7 => ohne
    | .unfall => if mit8a = ohne then ohne else .offen

/-- § 71 Satz 1 und 2: Ergänzung in Cent auf die vollen Bezüge während eines Beschäftigungsverbots. -/
def ergaenzungCent (volleBezuege barleistungen : Nat) : Nat := volleBezuege - barleistungen

/-! ## Sätze -/

/-- Grenze beidseitig (§ 70 Abs 1): 59 Monate 42 Tage, 60 Monate 91, 119 Monate 91, 120 Monate 182. -/
theorem tir_dauer_grenzen :
    dauerTage 59 = 42 ∧ dauerTage 60 = 91 ∧ dauerTage 119 = 91 ∧ dauerTage 120 = 182 := by
  decide

/-- Die Dauer wird mit längerem Dienstverhältnis nie kürzer. -/
theorem tir_dauer_monoton (a b : Nat) (h : a ≤ b) : dauerTage a ≤ dauerTage b := by
  unfold dauerTage
  repeat' split
  all_goals omega

/-- Beispiel: Anwendung bei 12 und 130 Monaten. -/
example : dauerTage 12 ≤ dauerTage 130 := tir_dauer_monoton 12 130 (by decide)

/-- Die Wartezeit von 14 Tagen bei Krankheit gilt nur vor 2014 (§ 70 Abs 1, LTI40032257 und LTI40036088). -/
theorem tir_wartezeit_grenze :
    fortzahlung ⟨2013, 12, 31⟩ .krankheit 13 0 .nein = some .keine ∧
    fortzahlung ⟨2013, 12, 31⟩ .krankheit 14 0 .nein = some (.bis 42) ∧
    fortzahlung ⟨2013, 12, 31⟩ .unfall 0 0 .nein = some (.bis 42) ∧
    fortzahlung ⟨2014, 1, 1⟩ .krankheit 0 0 .nein = some (.bis 42) ∧
    fortzahlung ⟨2011, 12, 31⟩ .unfall 100 3 .nein = none := by
  decide

/-- Vorsatz oder grobe Fahrlässigkeit schließen aus, offen bleibt offen. -/
example : fortzahlung ⟨2027, 1, 1⟩ .unfall 100 3 .ja = some .keine ∧
    fortzahlung ⟨2027, 1, 1⟩ .unfall 100 3 .offen = some .offen := by decide

/-- Grenze beidseitig (§ 70 Abs 2): 49 v. H. voll, 50 zwei Drittel, 69 zwei Drittel, 70 die Hälfte; ohne Rente voll. -/
theorem tir_anrechnung_grenzen :
    anrechnung 30 true 49 = (30, 1) ∧ anrechnung 30 true 50 = (60, 3) ∧ anrechnung 30 true 69 = (60, 3) ∧
    anrechnung 30 true 70 = (30, 2) ∧ anrechnung 30 false 90 = (30, 1) := by
  decide

/-- Grenze beidseitig (§ 70 Abs 3 und 4, Dauer 42): Tag 42 voll, 43 halb, 84 halb, 85 nichts, beim Dienstunfall Ermessen;
nach Ende des Dienstverhältnisses nichts. -/
theorem tir_bezug_grenzen :
    bezugAnTag 42 42 false false = .voll ∧ bezugAnTag 42 43 false false = .halb ∧ bezugAnTag 42 84 false false = .halb ∧
    bezugAnTag 42 85 false false = .keine ∧ bezugAnTag 42 85 false true = .ermessen ∧
    bezugAnTag 42 10 true false = .keine ∧ bezugAnTag 42 10 true true = .ermessen := by
  decide

/-- Grenze beidseitig (§ 70 Abs 5): Wiederantritt am 1. März 2027: ein Krankenstand ab 1. September ist Fortsetzung, ab
2. September nicht. -/
theorem tir_fortsetzung_grenze :
    fortsetzung ⟨2027, 9, 1⟩ ⟨2027, 3, 1⟩ true false = some true ∧
    fortsetzung ⟨2027, 9, 2⟩ ⟨2027, 3, 1⟩ true false = some false ∧
    fortsetzung ⟨2027, 4, 1⟩ ⟨2027, 3, 1⟩ false false = some false := by
  decide

/-- Grenze beidseitig (§ 70 Abs 7): Tag 15 voll, 16 halb, 30 halb, 31 nichts; vor 2014 ohne einen Monat Dienst nichts. -/
theorem tir_anderer_grund_grenzen :
    andererGrund ⟨2027, 1, 1⟩ 0 15 .ja .nein = some .voll ∧ andererGrund ⟨2027, 1, 1⟩ 0 16 .ja .nein = some .halb ∧
    andererGrund ⟨2027, 1, 1⟩ 0 30 .ja .nein = some .halb ∧ andererGrund ⟨2027, 1, 1⟩ 0 31 .offen .nein = some .keine ∧
    andererGrund ⟨2027, 1, 1⟩ 0 1 .offen .nein = some .offen ∧ andererGrund ⟨2027, 1, 1⟩ 0 1 .offen .ja = some .keine ∧
    andererGrund ⟨2013, 1, 1⟩ 0 1 .ja .nein = some .keine ∧ andererGrund ⟨2013, 1, 1⟩ 1 1 .ja .nein = some .voll := by
  decide

/-- § 70 Abs 8: Verhinderung ab 1. März 2027, Ablauf am 29. Februar 2028. Verständigung am 30. November 2027 rechtzeitig:
Ende mit Ablauf. Verständigung am 10. Jänner 2028: Ende am 10. April 2028. Ohne Verständigung kein Ende. -/
theorem tir_jahr_ende :
    jahresablauf ⟨2027, 3, 1⟩ = ⟨2028, 2, 29⟩ ∧
    endeAbs8 ⟨2028, 2, 29⟩ .krankheit false false .ja .nein (some ⟨2027, 11, 30⟩) .nichtBeguenstigt = .mitAblauf ⟨2028, 2, 29⟩ ∧
    endeAbs8 ⟨2028, 2, 29⟩ .krankheit false false .ja .nein (some ⟨2028, 1, 10⟩) .nichtBeguenstigt = .nachVerstaendigung ⟨2028, 4, 10⟩ ∧
    endeAbs8 ⟨2028, 2, 29⟩ .krankheit false false .ja .nein none .nichtBeguenstigt = .keines := by
  decide +kernel

/-- § 70 Abs 8: Wer wieder angetreten ist, die Fortsetzung vereinbart hat, bei Unfall oder Krankheit nicht dienstunfähig ist oder
dem ein zumutbarer Ersatzarbeitsplatz zu Unrecht nicht angeboten wurde, scheidet nicht aus, auch wenn die übrigen Wertungen
offen sind. -/
theorem tir_kein_ende (ablauf : Datum) (d e : Wertung) (v : Option Datum) (b : Behindert) :
    endeAbs8 ablauf .krankheit true false d e v b = .keines ∧ endeAbs8 ablauf .krankheit false true d e v b = .keines ∧
    endeAbs8 ablauf .krankheit false false .nein e v b = .keines ∧
    endeAbs8 ablauf .krankheit false false d .ja v b = .keines := by
  simp [endeAbs8]

/-- Beispiel: Anwendung auf den Ablauf 29. Februar 2028. -/
example : endeAbs8 ⟨2028, 2, 29⟩ .krankheit false false .offen .ja (some ⟨2027, 11, 1⟩) .nichtBeguenstigt = .keines :=
  (tir_kein_ende ⟨2028, 2, 29⟩ .offen .offen (some ⟨2027, 11, 1⟩) .nichtBeguenstigt).2.2.2

/-- Bei einem Grund nach Abs 7 spielen Dienstunfähigkeit, Ersatzarbeit und Behindertenausschuss keine Rolle; bei Krankheit
ohne Verständigung des Ausschusses kein Ende. -/
theorem tir_abs7_und_ausschuss :
    endeAbs8 ⟨2028, 2, 29⟩ .abs7 false false .nein .ja (some ⟨2027, 11, 29⟩) .nichtBeguenstigt = .mitAblauf ⟨2028, 2, 29⟩ ∧
    endeAbs8 ⟨2028, 2, 29⟩ .abs7 false false .nein .ja (some ⟨2027, 11, 29⟩) .nichtVerstaendigt = .mitAblauf ⟨2028, 2, 29⟩ ∧
    endeAbs8 ⟨2028, 2, 29⟩ .krankheit false false .ja .nein (some ⟨2027, 11, 29⟩) .nichtVerstaendigt = .keines := by
  decide +kernel

/-- § 8a BEinstG: Bei Krankheit tritt das Ende frühestens drei Monate nach dem Einlangen der Verständigung beim
Behindertenausschuss ein; bei Unfall ist das offen, wo es etwas ändert, und ohne Änderung wie ohne § 8a. -/
theorem tir_behindertenausschuss :
    endeAbs8 ⟨2028, 2, 29⟩ .krankheit false false .ja .nein (some ⟨2027, 11, 29⟩) (.verstaendigt ⟨2028, 2, 15⟩) =
      .mitAblauf ⟨2028, 5, 15⟩ ∧
    endeAbs8 ⟨2028, 2, 29⟩ .unfall false false .ja .nein (some ⟨2027, 11, 29⟩) (.verstaendigt ⟨2028, 2, 15⟩) = .offen ∧
    endeAbs8 ⟨2028, 2, 29⟩ .unfall false false .ja .nein (some ⟨2027, 11, 29⟩) .nichtVerstaendigt = .offen ∧
    endeAbs8 ⟨2028, 2, 29⟩ .unfall false false .ja .nein (some ⟨2027, 11, 29⟩) (.verstaendigt ⟨2027, 11, 1⟩) =
      .mitAblauf ⟨2028, 2, 29⟩ ∧
    endeAbs8 ⟨2028, 2, 29⟩ .unfall false false .ja .nein none .nichtVerstaendigt = .keines := by
  decide +kernel

/-- Beispiel (§ 71): Barleistung 1 500 von 2 000 Euro, Ergänzung 500 Euro; bei voller Barleistung nichts. -/
example : ergaenzungCent 200000 150000 = 50000 ∧ ergaenzungCent 200000 200000 = 0 := by decide

end AustrianLawLean.TirGVBG.Entgeltfortzahlung
