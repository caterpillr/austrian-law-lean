import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Landes-Vertragsbedienstetengesetz 2000 (L-VBG): Bildungsteilzeit und Wiedereingliederungsteilzeit

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Landes-Vertragsbedienstetengesetz 2000, Gesetzesnummer 20000034, § 22a (`LSB40017253`, ab
1. 6. 2015) und § 22b (`LSB40023122`, ab 1. 12. 2019), Abruf vom 24. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem
des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 22a Abs 1**: „Vertragsbedienstete können schriftlich eine Herabsetzung der Wochendienstzeit um mindestens ein Viertel und
  höchstens die Hälfte des für Vollbeschäftigung vorgesehenen Ausmaßes für die Dauer von mindestens vier Monaten bis zu zwei
  Jahren vereinbaren (Bildungsteilzeit), wenn das Dienstverhältnis ununterbrochen drei Jahre gedauert hat.“ Für Ausbildungen zu
  einem Mangelberuf in den Krankenanstalten der SALK reichen „mindestens sechs Monaten“.
* **§ 22a Abs 2**: „Die gemäß Abs 1 vereinbarte regelmäßige Wochendienstzeit darf zehn Stunden nicht unterschreiten. Eine
  neuerliche Bildungsteilzeit kann frühestens nach dem Ablauf von vier Jahren ab dem Antritt der letzten Bildungsteilzeit
  vereinbart werden.“
* **§ 22a Abs 1 Satz 2**: Die Ausbildung zum Mangelberuf muss ‚im Dienstgeberinteresse‘ liegen.
* **§ 22a Abs 4**: „höchstens im halben Ausmaß des nicht-ausgeschöpften Teils“, mindestens zwei Monate Bildungskarenz.
* **§ 22b Abs 1**: „mindestens sechs Wochen hindurch ununterbrochen im Krankenstand“, Dienstverhältnis davor „ununterbrochen drei
  Monate“.
* **§ 22b Abs 3**: „die vereinbarte Wochendienstzeit darf zwölf Stunden nicht unterschreiten.“ Das Monatsentgelt „muss über jenem
  Betrag liegen, bis zu dem Arbeitnehmer nach sozialversicherungsrechtlichen Bestimmungen als geringfügig beschäftigt gelten.“
* **§ 22b Abs 5**: „muss spätestens einen Monat nach dem Ende des Anlassfalles (Abs 1 Z 1) angetreten werden.“ „Die Rückkehr darf
  frühestens drei Wochen nach der schriftlichen Bekanntgabe des Beendigungswunsches“.

## Geltungsbeginn

§ 22a gilt in der gelesenen Fassung seit 1. 6. 2015, § 22b seit 1. 12. 2019. Nach § 87 Abs 34 L-VBG (LGBl. Nr. 68/2026) treten
die §§ 21a bis 27 mit 1. 7. 2027 in einer neuen Fassung in Kraft, die hier nicht gelesen ist. Die Funktionen mit einem `stichtag` geben außerhalb dieser Zeiträume `none`.

## Lesarten

* **‚Frühestens nach dem Ablauf von vier Jahren ab dem Antritt‘.** Ob die neue Bildungsteilzeit schon am Jahrestag des letzten
  Antritts beginnen darf oder erst am Tag danach, sagt der Text nicht eindeutig: Am Jahrestag selbst ist die Antwort `offen`.
* **Spätester Antritt.** Ob sich der letzte Tag bei einem freien Tag verschiebt, ist offen: beide Enden werden gerechnet (die
  Verschiebung nach dem Muster des § 33 Abs 2 AVG; § 903 ABGB nennt den Samstag nicht).
* **Maß der Herabsetzung bei § 22b Abs 3.** ‚Um mindestens ein Viertel und höchstens die Hälfte‘ nennt kein Vollausmaß; gerechnet
  wird von der bisherigen regelmäßigen Wochendienstzeit.
* Die Dauern sind in ganzen Monaten vereinbart, die Wochendienstzeit in Minuten.

## Rechtsprechung

Gesucht am 28. Dezember 2026 im RIS (VwGH, VfGH, LVwG und OGH mit der Norm ‚L-VBG Slbg 2000‘ oder ‚LVBG Slbg 2000‘; VwGH
zusätzlich mit dem Gesetzestitel als Suchwort, allein und mit ‚Karenzurlaub‘ und ‚Vorrückung‘): keine Entscheidung zu den §§ 22a und 22b gefunden. Die gefundenen
Entscheidungen zum Gesetz (VwGH Ra 2016/11/0017, Ra 2017/12/0106, Ra 2017/12/0131, 2019/12/0063, Ro 2014/11/0096; LVwG
Salzburg 30. 10. 2015, LVwG-4/2256/9-2015) betreffen nach Textsuche andere Bestimmungen (§§ 1, 4, 16, 54, 85). Nach den einzelnen
Paragraphen wurde nicht gesondert gesucht. Deshalb steht hier kein Rechtsprechungssatz.

## Befunde

* Die Bildungsteilzeit verlangt drei Jahre Dienst, in der SALK bei einer im Dienstgeberinteresse gelegenen Ausbildung zu einem Mangelberuf sechs
  Monate (`bildungsteilzeit_grenzen`); die Sperre
  von 18 Monaten nach einer Wiedereingliederungsteilzeit hindert eine neue Vereinbarung (`wiedereingliederung_sperre`).

## Nicht modelliert

* Sonderverträge (§ 71), die vom Gesetz abweichen dürfen, und die vom Anwendungsbereich ausgenommenen Gruppen (§ 1 Abs 3).
* § 22a Abs 3 (Inhalt der Vereinbarung, Beiziehung der Dienstnehmervertretung).
* § 22b Abs 4 (Entlohnung, keine Mehrarbeit) und Abs 6 (Ersatzanspruch nach § 50 Abs 3).
* Der Eintritt des Beschäftigungsverbots, der Karenz oder des Präsenzdienstes selbst (Tatsachen).
-/

-- Modultabelle: §§ 22a, 22b L-VBG 2000 (Bildungsteilzeit, Wiedereingliederungsteilzeit) | `bildungsteilzeit_grenzen`, `wiedereingliederung_grenzen`, `antritt_grenze`, `sbglvbg_teilzeit_bis_juni_2027`

namespace AustrianLawLean.SbgLVBG.Teilzeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Gilt am `stichtag` die gelesene Fassung? `ab` ist ihr Inkrafttreten, das Ende ist der 30. 6. 2027 (§ 87 L-VBG). -/
def inFassung (ab stichtag : Datum) : Bool :=
  Datum.le ab stichtag && Datum.le stichtag ⟨2027, 6, 30⟩

/-- Herabsetzung von `bisherMinuten` auf `neuMinuten` um mindestens ein Viertel und höchstens die Hälfte von `masMinuten`.
Das Maß ist bei § 22a Abs 1 das Vollbeschäftigungsausmaß, bei § 22b Abs 3 (Lesart) die bisherige regelmäßige Wochendienstzeit. -/
def herabsetzungImRahmen (masMinuten bisherMinuten neuMinuten : Nat) : Bool :=
  decide (masMinuten ≤ 4 * (bisherMinuten - neuMinuten)) && decide (2 * (bisherMinuten - neuMinuten) ≤ masMinuten)

/-- Antrag auf eine Bildungsteilzeit. `dienstMonate`: ununterbrochene Dauer des Dienstverhältnisses. -/
structure Bildungsantrag where
  schriftlich : Bool
  /-- Für Vollbeschäftigung vorgesehenes Ausmaß. -/
  vollMinuten : Nat
  /-- Wochendienstzeit vor der Herabsetzung. -/
  bisherMinuten : Nat
  neuMinuten : Nat
  dauerMonate : Nat
  dienstMonate : Nat
  salkMangelberufImDienstgeberinteresse : Bool
  /-- Antritt der letzten Bildungsteilzeit; `none`: es gab noch keine. -/
  letzterAntritt : Option Datum
  vereinbartAm : Datum

/-- § 22a Abs 1: nötige Dauer des Dienstverhältnisses in Monaten. -/
def noetigeDienstMonate (salk : Bool) : Nat := if salk then 6 else 36

/-- § 22a Abs 2 Satz 2: Darf eine neuerliche Bildungsteilzeit am Tag `vereinbarung` vereinbart werden, wenn die letzte am
`letzterAntritt` angetreten wurde? Am vierten Jahrestag offen, nach dem 30. 6. 2027 ebenfalls. -/
def neuerlicheBildungsteilzeit (letzterAntritt vereinbarung : Datum) : Wertung :=
  if Datum.lt ⟨2027, 6, 30⟩ vereinbarung then .offen
  else if Datum.lt vereinbarung (Datum.plusJahre letzterAntritt 4) then .nein
  else if vereinbarung = Datum.plusJahre letzterAntritt 4 then .offen else .ja

/-- § 22a Abs 1 und 2: Steht die Bestimmung einer Vereinbarung nicht entgegen? Ein Anspruch auf die Teilzeit folgt daraus nicht
(‚können … vereinbaren‘). `none` außerhalb der Fassung. -/
def bildungsteilzeitVereinbar (stichtag : Datum) (a : Bildungsantrag) : Option Wertung :=
  if !inFassung ⟨2015, 6, 1⟩ stichtag then none
  else some <|
    if !(a.schriftlich && herabsetzungImRahmen a.vollMinuten a.bisherMinuten a.neuMinuten && decide (600 ≤ a.neuMinuten) &&
        decide (4 ≤ a.dauerMonate) && decide (a.dauerMonate ≤ 24) &&
        decide (noetigeDienstMonate a.salkMangelberufImDienstgeberinteresse ≤ a.dienstMonate)) then .nein
    else match a.letzterAntritt with
      | none => .ja
      | some l => neuerlicheBildungsteilzeit l a.vereinbartAm

/-- § 22a Abs 5 mit § 35a Abs 2: Die Vereinbarung ist nur für die Dauer eines in die Teilzeit fallenden Beschäftigungsverbots,
einer Karenz oder eines Präsenz-, Ausbildungs- oder Zivildienstes unwirksam, nicht im Ganzen. `inSolcherZeit`: liegt der
betrachtete Tag darin? -/
def wirksamAnDiesemTag (inSolcherZeit : Bool) : Bool := !inSolcherZeit

/-- § 22a Abs 2 Satz 3: Bildungsteilzeit in Teilen. `teile` sind die Dauern in Monaten; alle innerhalb von vier Jahren ab Antritt
des ersten Teils (Tatsache `innerhalbVierJahre`). -/
def teileZulaessig (teile : List Nat) (innerhalbVierJahre : Bool) : Bool :=
  teile.all (fun t => decide (4 ≤ t)) && decide (teile.sum ≤ 24) && innerhalbVierJahre

/-- § 22a Abs 4: Wechsel zur Bildungskarenz. `vereinbartMonate`: die in der Vereinbarung über die Bildungsteilzeit festgelegte
Dauer (nicht die schon verbrauchte); `karenzMonate` der gewünschten Karenz; einmalig und innerhalb von vier Jahren ab Antritt. -/
def wechselZurKarenz (vereinbartMonate karenzMonate bisherigeWechsel : Nat) (innerhalbVierJahre : Bool) : Bool :=
  decide (vereinbartMonate < 24) && decide (2 ≤ karenzMonate) && decide (2 * karenzMonate ≤ 24 - vereinbartMonate) &&
    decide (bisherigeWechsel = 0) && innerhalbVierJahre

/-- Antrag auf eine Wiedereingliederungsteilzeit. `krankenstandTage`: ununterbrochen; `dienstMonateVorKrankenstand`:
ununterbrochene Monate des Dienstverhältnisses davor. -/
structure Wiedereingliederung where
  krankenstandTage : Nat
  dienstMonateVorKrankenstand : Nat
  dienstfaehig : Bool
  arbeitsmedizinischEmpfohlen : Bool
  planLiegtVor : Bool
  /-- § 22b Abs 1 Z 5: Stehen wichtige dienstliche Interessen entgegen? -/
  wichtigeInteressen : Wertung
  beschaeftigungsverbot : Bool
  karenz : Bool
  praesenzOderZivildienst : Bool
  altersteilzeit : Bool
  schriftlich : Bool
  /-- Regelmäßige Wochendienstzeit vor der Herabsetzung. -/
  bisherMinuten : Nat
  neuMinuten : Nat
  monatsentgeltCent : Nat
  geringfuegigkeitsgrenzeCent : Nat
  dauerMonate : Nat
  /-- Ende der letzten Wiedereingliederungsteilzeit; `none`: es gab noch keine. -/
  endeLetzte : Option Datum
  vereinbartAm : Datum

/-- § 22b Abs 3 letzter Satz: neuerliche Vereinbarung frühestens 18 Monate nach dem Ende der letzten; am Tag nach 18 Monaten
sicher, am 18-Monats-Tag selbst offen, nach dem 30. 6. 2027 ebenfalls. -/
def neuerlicheWiedereingliederung (endeLetzte vereinbarung : Datum) : Wertung :=
  if Datum.lt ⟨2027, 6, 30⟩ vereinbarung then .offen
  else if Datum.lt vereinbarung (Datum.plusMonate endeLetzte 18) then .nein
  else if vereinbarung = Datum.plusMonate endeLetzte 18 then .offen else .ja

/-- § 22b Abs 1 bis 3: alle Voraussetzungen außer den dienstlichen Interessen. -/
def Wiedereingliederung.tatsachen (w : Wiedereingliederung) : Bool :=
  decide (42 ≤ w.krankenstandTage) && decide (3 ≤ w.dienstMonateVorKrankenstand) && w.dienstfaehig &&
    w.arbeitsmedizinischEmpfohlen && w.planLiegtVor && !w.beschaeftigungsverbot && !w.karenz && !w.praesenzOderZivildienst &&
    !w.altersteilzeit && w.schriftlich && herabsetzungImRahmen w.bisherMinuten w.bisherMinuten w.neuMinuten && decide (720 ≤ w.neuMinuten) &&
    decide (w.geringfuegigkeitsgrenzeCent < w.monatsentgeltCent) && decide (1 ≤ w.dauerMonate) && decide (w.dauerMonate ≤ 6)

/-- § 22b: Darf die Vereinbarung geschlossen werden? Ein fester Mangel (Tatsachen, dienstliche Interessen, Abstand zur letzten)
geht einer offenen Frage vor. Ein Anspruch folgt aus `ja` nicht. `none` außerhalb der Fassung. -/
def wiedereingliederungVereinbar (stichtag : Datum) (w : Wiedereingliederung) : Option Wertung :=
  if !inFassung ⟨2019, 12, 1⟩ stichtag then none
  else
    let abstand := match w.endeLetzte with
      | none => Wertung.ja
      | some e => neuerlicheWiedereingliederung e w.vereinbartAm
    some <|
      if !w.tatsachen || w.wichtigeInteressen = .ja || abstand = .nein then .nein
      else if w.wichtigeInteressen = .offen || abstand = .offen then .offen
      else .ja

/-- § 22b Abs 5 Satz 1: Ist der Antritt am `antritt` rechtzeitig? Ob ein freier letzter Tag verschiebt, ist offen. Frühestens am Tag nach der Zustellung der Bewilligung des
Wiedereingliederungsgeldes, spätestens einen Monat nach dem Ende des Anlassfalles. Antritt nach dem 30. 6. 2027: `offen`. -/
def antrittRechtzeitig (zustellung endeAnlassfall antritt : Datum) : Wertung :=
  if Datum.lt ⟨2027, 6, 30⟩ antritt then .offen
  else if Datum.le antritt zustellung then .nein
  else AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate endeAnlassfall 1) antritt

/-- § 22b Abs 5 Satz 2: einmalige Verlängerung um einen bis drei Monate, wenn die Zweckmäßigkeit fortbesteht. -/
def verlaengerungZulaessig (monate bisherigeVerlaengerungen : Nat) (zweckmaessig : Bool) : Bool :=
  zweckmaessig && decide (bisherigeVerlaengerungen = 0) && decide (1 ≤ monate) && decide (monate ≤ 3)

/-- § 22b Abs 5 Sätze 3 und 4: frühester Tag der Rückkehr zur ursprünglichen Wochendienstzeit; `none`, solange die
arbeitsmedizinische Zweckmäßigkeit fortbesteht (dann gibt der Satz kein Verlangen) und bei Bekanntgabe nach dem 30. 6. 2027. -/
def rueckkehrFruehestens (nichtMehrZweckmaessig : Bool) (bekanntgabe : Datum) : Option Datum :=
  if Datum.lt ⟨2027, 6, 30⟩ bekanntgabe then none
  else if nichtMehrZweckmaessig then some (Datum.plusTage bekanntgabe 21) else none

/-- § 22b Abs 5 letzter Satz: Ende nach Entziehung des Wiedereingliederungsgeldes, am folgenden Tag. -/
def endeNachEntziehung (entziehung : Datum) : Datum := Datum.folgetag entziehung

/-- Ein Antrag auf Bildungsteilzeit: 40 auf 20 Stunden, zwölf Monate, drei Jahre Dienst. -/
def musterBildung : Bildungsantrag :=
  { schriftlich := true, vollMinuten := 2400, bisherMinuten := 2400, neuMinuten := 1200, dauerMonate := 12, dienstMonate := 36,
    salkMangelberufImDienstgeberinteresse := false, letzterAntritt := none, vereinbartAm := ⟨2026, 3, 1⟩ }

/-- Ein Antrag auf Wiedereingliederungsteilzeit nach sechs Wochen Krankenstand. -/
def musterWieder : Wiedereingliederung :=
  { krankenstandTage := 42, dienstMonateVorKrankenstand := 3, dienstfaehig := true, arbeitsmedizinischEmpfohlen := true,
    planLiegtVor := true, wichtigeInteressen := .nein, beschaeftigungsverbot := false, karenz := false,
    praesenzOderZivildienst := false, altersteilzeit := false, schriftlich := true, bisherMinuten := 2400, neuMinuten := 1200,
    monatsentgeltCent := 100000, geringfuegigkeitsgrenzeCent := 55000, dauerMonate := 6, endeLetzte := none,
    vereinbartAm := ⟨2026, 3, 1⟩ }

/-- § 22a: Viertel und Hälfte sind eingeschlossen, zehn Stunden sind das Minimum, die Dauer reicht von vier bis 24 Monaten, das
Dienstverhältnis drei Jahre (in der SALK bei Mangelberuf sechs Monate). -/
theorem bildungsteilzeit_grenzen :
    bildungsteilzeitVereinbar ⟨2026, 3, 1⟩ musterBildung = some .ja ∧
    bildungsteilzeitVereinbar ⟨2026, 3, 1⟩ { musterBildung with neuMinuten := 1800 } = some .ja ∧
    bildungsteilzeitVereinbar ⟨2026, 3, 1⟩ { musterBildung with neuMinuten := 1801 } = some .nein ∧
    bildungsteilzeitVereinbar ⟨2026, 3, 1⟩ { musterBildung with neuMinuten := 1199 } = some .nein ∧
    bildungsteilzeitVereinbar ⟨2026, 3, 1⟩ { musterBildung with vollMinuten := 1200, bisherMinuten := 1200, neuMinuten := 600 } = some .ja ∧
    bildungsteilzeitVereinbar ⟨2026, 3, 1⟩ { musterBildung with vollMinuten := 1198, bisherMinuten := 1198, neuMinuten := 599 } = some .nein ∧
    bildungsteilzeitVereinbar ⟨2026, 3, 1⟩ { musterBildung with dauerMonate := 4 } = some .ja ∧
    bildungsteilzeitVereinbar ⟨2026, 3, 1⟩ { musterBildung with dauerMonate := 3 } = some .nein ∧
    bildungsteilzeitVereinbar ⟨2026, 3, 1⟩ { musterBildung with dauerMonate := 25 } = some .nein ∧
    bildungsteilzeitVereinbar ⟨2026, 3, 1⟩ { musterBildung with dienstMonate := 35 } = some .nein ∧
    bildungsteilzeitVereinbar ⟨2026, 3, 1⟩
      { musterBildung with dienstMonate := 6, salkMangelberufImDienstgeberinteresse := true } = some .ja ∧
    bildungsteilzeitVereinbar ⟨2026, 3, 1⟩ { musterBildung with letzterAntritt := some ⟨2022, 3, 1⟩ } = some .offen ∧
    bildungsteilzeitVereinbar ⟨2026, 3, 1⟩ { musterBildung with letzterAntritt := some ⟨2022, 3, 2⟩ } = some .nein ∧
    bildungsteilzeitVereinbar ⟨2026, 3, 1⟩ { musterBildung with bisherMinuten := 1800, neuMinuten := 1440 } = some .nein ∧
    bildungsteilzeitVereinbar ⟨2026, 3, 1⟩ { musterBildung with bisherMinuten := 1800, neuMinuten := 1080 } = some .ja ∧
    wirksamAnDiesemTag true = false ∧ wirksamAnDiesemTag false = true ∧
    bildungsteilzeitVereinbar ⟨2027, 7, 1⟩ musterBildung = none ∧
    bildungsteilzeitVereinbar ⟨2015, 5, 31⟩ musterBildung = none := by
  decide +kernel

/-- § 22a Abs 2 und 4: vierter Jahrestag offen; zwei Teile von je vier Monaten sind zulässig, drei Monate nicht; bei zwölf
vereinbarten Monaten sind höchstens sechs Monate Karenz möglich. -/
theorem teilzeit_teile_und_wechsel :
    neuerlicheBildungsteilzeit ⟨2022, 3, 1⟩ ⟨2026, 2, 28⟩ = .nein ∧
    neuerlicheBildungsteilzeit ⟨2022, 3, 1⟩ ⟨2026, 3, 1⟩ = .offen ∧
    neuerlicheBildungsteilzeit ⟨2022, 3, 1⟩ ⟨2026, 3, 2⟩ = .ja ∧
    teileZulaessig [4, 4, 16] true = true ∧ teileZulaessig [3, 4] true = false ∧ teileZulaessig [12, 13] true = false ∧
    teileZulaessig [4, 4] false = false ∧
    wechselZurKarenz 12 6 0 true = true ∧ wechselZurKarenz 12 7 0 true = false ∧ wechselZurKarenz 12 1 0 true = false ∧
    wechselZurKarenz 24 2 0 true = false ∧ wechselZurKarenz 12 6 1 true = false ∧ wechselZurKarenz 20 2 0 true = true := by
  decide +kernel

/-- § 22b Abs 1 bis 3: sechs Wochen Krankenstand, drei Monate Dienst, zwölf Stunden, Entgelt über der Geringfügigkeitsgrenze, ein
bis sechs Monate; eine offene Interessenabwägung bleibt offen, ein Mangel geht ihr vor. -/
theorem wiedereingliederung_grenzen :
    wiedereingliederungVereinbar ⟨2026, 3, 1⟩ musterWieder = some .ja ∧
    wiedereingliederungVereinbar ⟨2026, 3, 1⟩ { musterWieder with krankenstandTage := 41 } = some .nein ∧
    wiedereingliederungVereinbar ⟨2026, 3, 1⟩ { musterWieder with dienstMonateVorKrankenstand := 2 } = some .nein ∧
    wiedereingliederungVereinbar ⟨2026, 3, 1⟩ { musterWieder with neuMinuten := 720, bisherMinuten := 1440 } = some .ja ∧
    wiedereingliederungVereinbar ⟨2026, 3, 1⟩ { musterWieder with neuMinuten := 719, bisherMinuten := 1438 } = some .nein ∧
    wiedereingliederungVereinbar ⟨2026, 3, 1⟩ { musterWieder with monatsentgeltCent := 55000 } = some .nein ∧
    wiedereingliederungVereinbar ⟨2026, 3, 1⟩ { musterWieder with dauerMonate := 7 } = some .nein ∧
    wiedereingliederungVereinbar ⟨2026, 3, 1⟩ { musterWieder with altersteilzeit := true } = some .nein ∧
    wiedereingliederungVereinbar ⟨2026, 3, 1⟩ { musterWieder with wichtigeInteressen := .offen } = some .offen ∧
    wiedereingliederungVereinbar ⟨2026, 3, 1⟩
      { musterWieder with wichtigeInteressen := .offen, karenz := true } = some .nein ∧
    wiedereingliederungVereinbar ⟨2019, 11, 30⟩ musterWieder = none := by
  decide +kernel

/-- § 22b Abs 5: Antritt frühestens am Tag nach der Zustellung; endet der Anlassfall am 2. 3. 2026, ist spätester Antritt der 2. 4. (der 3. 4. ist zu spät); fällt der Monatstag auf Samstag, den 11. 4., ist Montag offen;
die Verlängerung ist einmal zwischen einem und drei Monaten möglich, die Rückkehr frühestens am 21. Tag. -/
theorem antritt_grenze :
    antrittRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = .nein ∧
    antrittRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 10⟩ = .ja ∧
    antrittRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = .ja ∧
    antrittRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = .nein ∧
    antrittRechtzeitig ⟨2026, 3, 9⟩ ⟨2026, 3, 2⟩ ⟨2026, 4, 8⟩ = .nein ∧
    antrittRechtzeitig ⟨2026, 3, 16⟩ ⟨2026, 3, 11⟩ ⟨2026, 4, 13⟩ = .offen ∧
    antrittRechtzeitig ⟨2026, 3, 16⟩ ⟨2026, 3, 11⟩ ⟨2026, 4, 14⟩ = .nein ∧
    verlaengerungZulaessig 3 0 true = true ∧ verlaengerungZulaessig 4 0 true = false ∧
    verlaengerungZulaessig 1 1 true = false ∧ verlaengerungZulaessig 1 0 false = false ∧
    rueckkehrFruehestens true ⟨2026, 3, 1⟩ = some ⟨2026, 3, 22⟩ ∧ rueckkehrFruehestens false ⟨2026, 3, 1⟩ = none ∧
    endeNachEntziehung ⟨2026, 3, 31⟩ = ⟨2026, 4, 1⟩ := by
  decide +kernel

/-- § 22b Abs 3: die Sperre wirkt auch in der Vereinbarkeit. -/
theorem wiedereingliederung_sperre :
    wiedereingliederungVereinbar ⟨2026, 3, 1⟩ { musterWieder with endeLetzte := some ⟨2025, 2, 28⟩ } = some .nein ∧
    wiedereingliederungVereinbar ⟨2026, 3, 1⟩ { musterWieder with endeLetzte := some ⟨2024, 8, 1⟩ } = some .ja := by
  decide +kernel

/-- § 22b Abs 3: 18 Monate nach dem Ende am 28. 2. 2025 ist der 28. 8. 2026; am Tag selbst offen. -/
theorem neuerliche_wiedereingliederung :
    neuerlicheWiedereingliederung ⟨2025, 2, 28⟩ ⟨2026, 8, 27⟩ = .nein ∧
    neuerlicheWiedereingliederung ⟨2025, 2, 28⟩ ⟨2026, 8, 28⟩ = .offen ∧
    neuerlicheWiedereingliederung ⟨2025, 2, 28⟩ ⟨2026, 8, 29⟩ = .ja := by
  decide +kernel

/-- Ab 1. Juli 2027 geben auch die Wiederholungs-, Antritts- und Rückkehrfragen keine Antwort. -/
theorem sbglvbg_teilzeit_bis_juni_2027 :
    neuerlicheBildungsteilzeit ⟨2022, 3, 1⟩ ⟨2027, 6, 30⟩ = .ja ∧
    neuerlicheBildungsteilzeit ⟨2022, 3, 1⟩ ⟨2027, 7, 1⟩ = .offen ∧
    neuerlicheWiedereingliederung ⟨2025, 2, 28⟩ ⟨2027, 6, 30⟩ = .ja ∧
    neuerlicheWiedereingliederung ⟨2025, 2, 28⟩ ⟨2027, 7, 1⟩ = .offen ∧
    antrittRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 6, 30⟩ = .ja ∧
    antrittRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ ⟨2027, 7, 1⟩ = .offen ∧
    rueckkehrFruehestens true ⟨2027, 6, 30⟩ = some ⟨2027, 7, 21⟩ ∧ rueckkehrFruehestens true ⟨2027, 7, 1⟩ = none := by
  decide +kernel

end AustrianLawLean.SbgLVBG.Teilzeit
