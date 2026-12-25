import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländische Gemeindeordnung 2003: Einberufung, Beschlussfähigkeit und Abstimmung des Gemeinderates

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländische Gemeindeordnung 2003, Gesetzesnummer 20000221, Fassung vom 21. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LBG…`):

* **§ 36 Abs 2** (`LBG40028814`): „Die Einberufung des Gemeinderats und die Abhaltung dieser Sitzung hat innerhalb von 16 Tagen
  ab Einlangen des Verlangens zu erfolgen, wobei die Bestimmungen des Abs. 3 einzuhalten sind.“ Verlangen: „wenigstens von einem
  Viertel der Gemeinderatsmitglieder oder von der Aufsichtsbehörde“.
* **§ 36 Abs 3** (`LBG40028814`): die Einberufung hat so zu ergehen, „dass sie spätestens am achten Tag vor der Sitzung jedem
  Mitglied (Ersatzmitglied nach § 15a) zukommt“.
* **§ 41 Abs 1** (`LBG40004145`): „Der Gemeinderat ist beschlussfähig, wenn sämtliche Mitglieder ordnungsgemäß zur Sitzung
  eingeladen wurden und mindestens zwei Drittel bei der Beschlussfassung anwesend sind. Ladungsmängel gelten bei rechtzeitigem
  Erscheinen als behoben.“ Abs 2: „Der Gemeinderat ist in diesem Falle beschlussfähig, wenn mindestens die Hälfte der
  Mitglieder anwesend ist.“
* **§ 42 Abs 1** (`LBG40028815`): „Zu einem gültigen Beschluss ist, soweit dieses Verfassungsgesetz nicht anderes bestimmt, die
  einfache Mehrheit der in beschlussfähiger Anzahl anwesenden Stimmberechtigten erforderlich. Stimmenthaltung gilt als
  Ablehnung.“ Weiter: „Bei Stimmengleichheit gilt der Antrag als abgelehnt. Entsteht bei Entscheidungen, die die Erlassung
  von Bescheiden zum Gegenstand haben, Stimmengleichheit, so gilt als beschlossen, wofür der Vorsitzende gestimmt hat.“

## Rechtsprechung

Abgefragt am 21. Dezember 2026 über die RIS-Webseite: Norm ‚GdO Bgld 2003 §41‘ (VwGH): 0 Treffer; Index ‚Gemeindeordnung Burgenland‘ mit ‚Gemeinderat Sitzung‘: zwei Treffer, beide VwGH 20. 11. 2018. Gelesen ist der Rechtssatz zu Ra 2016/16/0042 (ECLI:AT:VWGH:2018:RA2016160042.L02): er betrifft die rechtzeitige Bekanntgabe und Bestimmtheit der Tagesordnung (§ 38), also eine hier nicht modellierte Bestimmung. Ra 2017/16/0019 (gleicher Tag, ECLI:AT:VWGH:2018:RA2017160019.L01) ist in der Trefferliste der Norm ‚GdO Bgld 2003 §36‘ (VwGH, vier Treffer, alle gelesen) ebenfalls auf die Bestimmtheit der Tagesordnung (§ 36 Abs 3, § 44 Abs 1) bezogen; das ist hier nicht modelliert. Zu § 42 nennt die Abfrage ‚GdO Bgld 2003 §42‘ VwGH 27. 6. 2006, 2005/05/0293 (ECLI:AT:VWGH:2006:2005050293.X01): die Abstimmung im Gemeinderat muss die Begründung eines Bescheids in den wesentlichen Zügen erfassen; auch das ist nicht modelliert. Zu §§ 36, 41, 42 (Einberufung, Beschlussfähigkeit, Stimmengleichheit) gefunden: nichts. Länderübergreifend (VfGH) fand sich nichts zu Einberufung oder Beschlussfähigkeit, das diese Bestimmung betrifft (Treffer: Wahlanfechtungen und Halteverbotsverordnung Innsbruck).

## Befunde

* **Acht Tage, nicht sieben (`vorlauf_acht_tage`).** Die Einladung muss am achten Tag vor der Sitzung zugekommen sein. Eine
  Woche Vorlauf reicht im Burgenland nicht.
* **Achter Tag an einem freien Tag (`vorlauf_freier_tag`).** Fällt er auf einen Samstag, Sonntag oder Feiertag, sagt § 36
  Abs 3 nicht, ob der vorangehende Werktag maßgeblich ist. Zwischen diesem und dem freien Tag ist die Antwort `offen`
  (Rahmen § 33 Abs 2 AVG, `GemeindeOrdnung.Sitzungsfristen.vorDemTagRueckwaerts`; anders § 45 Abs 3 NÖ GO, der die
  Verschiebung anordnet).
* **Ein Ladungsmangel wird durch rechtzeitiges Erscheinen behoben (`vorlauf_erschienen_heilt`).** Ob das Erscheinen als
  rechtzeitig gilt, ist eine Tatfrage; das Modell nimmt sie als Eingabe.
* **Gleichstand bei Bescheiden entscheidet der Vorsitz (`beschluss_gleichstand_bescheid`).** Ob ein Gegenstand eine
  Bescheid-Angelegenheit ist, ist eine Rechtsfrage: das Modell führt sie als Wertung, und ohne Entscheidung bleibt das
  Ergebnis offen.
* **Gleichstand ohne Bescheid ist abgelehnt.**

## Nicht modelliert

* § 36 Abs 1, Abs 3a (elektronische Einberufung), Abs 4 (Hinterlegung bei nicht möglicher Zustellung) und die Zustellung an
  Haushaltsangehörige (Abs 3). § 41 Abs 2 Satz 2 (Pflicht zur Einberufung auf Verlangen eines Viertels) und § 42 Abs 1 Satz 3 bis 5 (Form der Abstimmung) sind nicht modelliert.
* Die Frist des § 36 Abs 2 rechnet `BgldGO/Sitzung.lean`.
* § 41 Abs 1 Satz 3 (unbesetzte Mandate ohne Ersatzmitglied) ist eine Eingabe: die Zahl der Mitglieder ist die der besetzten
  Mandate, das Modell rechnet sie nicht selbst aus.
* § 42 Abs 1 Satz 9 und 10 (ein Bürgermeister nach § 17 Abs 4a hat kein Stimmrecht und lässt sich bei Bescheiden nach § 30 vertreten):
  Hat der Vorsitz kein Stimmrecht, gibt es kein „wofür der Vorsitzende gestimmt hat“ in dieser Person; wer dann den Ausschlag
  gibt, ist nicht modelliert, vorsitzJa ist eine Eingabe, die dort nicht ohne Weiteres vorliegt. § 42 Abs 2 (Stimmzettel) und
  Abs 3 (persönliche Stimmabgabe) und Satz 3 bis 5 des Abs 1 (Form der Abstimmung): nicht modelliert.
* Unmögliche Eingaben (mehr Zustimmungen als Anwesende, Vorsitz dafür ohne jede Zustimmung, alle dafür ohne den Vorsitz)
  entscheidet `BgldGO.Gemeinderat.beschluss` nicht: das Ergebnis ist dort offen; ja zählt die Zustimmungen einschließlich der des Vorsitzes.
* „soweit dieses Verfassungsgesetz nicht anderes bestimmt“ (§ 42 Abs 1): abweichende Mehrheiten sind nicht gerechnet;
  `BgldGO.Gemeinderat.beschluss` ist nur der Regelfall.

## Lesarten

* „spätestens am achten Tag vor der Sitzung“ (§ 36 Abs 3) ist in Kalendertagen gezählt: tage ist der Abstand zwischen dem Tag der
  Zustellung und dem Tag der Sitzung.
* Fällt der achte Tag vor der Sitzung auf einen Samstag, Sonntag oder Feiertag, ordnet der Text keine Verschiebung an. Annahme des
  Modells: ohne Verschiebung gerechnet, weil der Text keine anordnet (§ 45 Abs 3 NÖ GO ordnet sie dagegen ausdrücklich an).
  Geklärt ist die Frage damit nicht; Rechtsprechung dazu wurde nicht gefunden.

-/

-- Modultabelle: §§ 36 Abs 2 und 3, 41 Abs 1 und 2, 42 Abs 1 BgldGO (Burgenland) | `vorlauf_acht_tage`, `vorlauf_erschienen_heilt`, `beschluss_gleichstand_bescheid`, `beschluss_gleichstand_ohne_bescheid`

namespace AustrianLawLean.BgldGO.Gemeinderat

open AustrianLawLean.Grundlagen
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.Grundlagen.Wertung

/-- § 36 Abs 3: die Einberufung kommt spätestens am achten Tag vor der Sitzung zu (`zugekommen`). Ein Mangel gilt bei
rechtzeitigem Erscheinen als behoben (§ 41 Abs 1 Satz 2); das Erscheinen ist eine Eingabe. Fällt der achte Tag auf einen
freien Tag, ist zwischen dem vorangehenden Werktag und ihm `offen` (*Lesart*, Text ordnet keine Verschiebung an). -/
def vorlauf (sitzung zugekommen : Datum) (erschienenRechtzeitig : Bool) : Wertung :=
  if erschienenRechtzeitig then .ja else vorDemTagRueckwaerts sitzung zugekommen 8

/-- § 41 Abs 1: beschlussfähig, wenn alle ordnungsgemäß eingeladen sind und mindestens zwei Drittel anwesend sind. -/
def beschlussfaehig (anwesend mitglieder : Nat) (alleEingeladen : Bool) : Wertung :=
  pruefeZahl anwesend mitglieder (alleEingeladen && mindestensZweiDrittel anwesend mitglieder)

/-- § 41 Abs 2: zweite Sitzung nach Beschlussunfähigkeit (Abs 2 knüpft mit „in diesem Falle“ daran an), beschlussfähig mit
mindestens der Hälfte der Mitglieder. Annahme, nicht geprüft: Die erste Sitzung war ordnungsgemäß einberufen und beschlussunfähig, und die neuerliche ist
für die gleichen Verhandlungsgegenstände einberufen. -/
def beschlussfaehigZweiteSitzung (anwesend mitglieder : Nat) : Wertung :=
  pruefeZahl anwesend mitglieder (mindestensHaelfte anwesend mitglieder)

/-- § 36 Abs 2: ein Viertel der Mitglieder verlangt die Einberufung. -/
def verlangenReicht (verlangende mitglieder : Nat) : Wertung :=
  pruefeZahl verlangende mitglieder (mindestensEinTeil 4 verlangende mitglieder)

/-- § 42 Abs 1: einfache Mehrheit der anwesenden Stimmberechtigten. Enthaltung gilt als Nein. Bei Gleichstand ist der Antrag
abgelehnt, außer bei Bescheiden: dort gilt als beschlossen, wofür der Vorsitz gestimmt hat (vorsitzJa). Ob die Sache
eine Bescheid-Angelegenheit ist, ist die Wertung bescheid; bei offen bleibt auch das Ergebnis offen. ja und anwesend
zählen den Vorsitz mit (Annahme: er ist stimmberechtigt). Unmöglich und daher offen sind: mehr Zustimmungen als Anwesende, der
Vorsitz dafür ohne eine Zustimmung, und alle Anwesenden dafür ohne den Vorsitz. -/
def beschluss (ja anwesend : Nat) (bescheid : Wertung) (vorsitzJa : Bool) : Ergebnis :=
  if anwesend < ja || (vorsitzJa && ja == 0) then .offen
  else if !vorsitzJa && (ja == anwesend && 0 < anwesend) then .offen
  else if mehrAlsHaelfte ja anwesend then .angenommen
  else if 2 * ja < anwesend then .abgelehnt
  else match bescheid with
    | .ja => if vorsitzJa then .angenommen else .abgelehnt
    | .nein => .abgelehnt
    | .offen => if vorsitzJa then .offen else .abgelehnt

/-! ## Einberufung -/

/-- Beispiel: Sitzung am Mittwoch, 17. März 2027; der achte Tag davor ist Dienstag, der 9. März. -/
example : vorlauf ⟨2027, 3, 17⟩ ⟨2027, 3, 9⟩ false = .ja ∧ vorlauf ⟨2027, 3, 17⟩ ⟨2027, 3, 10⟩ false = .nein := by
  decide +kernel

/-- Grenze: am achten Tag vor der Sitzung reicht es, sieben Tage davor nicht. -/
theorem vorlauf_acht_tage :
    vorlauf ⟨2027, 3, 17⟩ ⟨2027, 3, 9⟩ false = .ja ∧ vorlauf ⟨2027, 3, 17⟩ ⟨2027, 3, 10⟩ false = .nein := by
  decide +kernel

/-- Sitzung am Montag, 15. März 2027: Der achte Tag davor ist Sonntag, der 7. März. Bis Freitag, 5. März, rechtzeitig, am
Samstag und Sonntag offen, am Montag zu spät. -/
theorem vorlauf_freier_tag :
    vorlauf ⟨2027, 3, 15⟩ ⟨2027, 3, 5⟩ false = .ja ∧ vorlauf ⟨2027, 3, 15⟩ ⟨2027, 3, 6⟩ false = .offen ∧
    vorlauf ⟨2027, 3, 15⟩ ⟨2027, 3, 7⟩ false = .offen ∧ vorlauf ⟨2027, 3, 15⟩ ⟨2027, 3, 8⟩ false = .nein := by
  decide +kernel

/-- Erscheinen heilt den Mangel: wer rechtzeitig erscheint, für den ist die Einberufung ausreichend. -/
theorem vorlauf_erschienen_heilt (sitzung zugekommen : Datum) : vorlauf sitzung zugekommen true = .ja := by
  simp [vorlauf]

/-! ## Beschlussfähigkeit -/

/-- Beispiel: zehn Mitglieder, sieben anwesend und alle eingeladen: beschlussfähig; sechs nicht. -/
example : beschlussfaehig 7 10 true = .ja ∧ beschlussfaehig 6 10 true = .nein := by decide

/-- Fehlt eine ordnungsgemäße Einladung, ist der Gemeinderat nicht beschlussfähig, auch mit allen Anwesenden. -/
example : beschlussfaehig 10 10 false = .nein := by decide

/-- Unmögliche Zahlen bleiben offen: null Mitglieder, mehr Anwesende als Mitglieder. -/
example : beschlussfaehig 0 0 true = .offen ∧ beschlussfaehig 11 10 true = .offen ∧ beschlussfaehigZweiteSitzung 0 0 = .offen ∧
    verlangenReicht 0 0 = .offen ∧ verlangenReicht 11 10 = .offen := by decide

/-- Zweite Sitzung: die Hälfte reicht, bei zehn also fünf. -/
example : beschlussfaehigZweiteSitzung 5 10 = .ja ∧ beschlussfaehigZweiteSitzung 4 10 = .nein := by decide

/-! ## Beschluss -/

/-- Beispiel: sechs von zehn Anwesenden stimmen zu: angenommen, auch ohne Bescheid. -/
example : beschluss 6 10 .nein false = .angenommen := by decide

/-- Unmögliche Eingaben bleiben offen: mehr Zustimmungen als Anwesende, Vorsitz dafür ohne Zustimmung, alle dafür ohne den
Vorsitz. -/
example : beschluss 11 10 .nein false = .offen ∧ beschluss 0 10 .nein true = .offen ∧ beschluss 10 10 .nein false = .offen ∧
    beschluss 10 10 .nein true = .angenommen ∧ beschluss 0 0 .nein false = .abgelehnt ∧ beschluss 1 1 .nein false = .offen := by decide

/-- Gleichstand ohne Bescheid ist abgelehnt, egal, wie der Vorsitz gestimmt hat (für jedes `n ≥ 1`; ja zählt die Stimme des Vorsitzes mit). -/
theorem beschluss_gleichstand_ohne_bescheid (n : Nat) (hn : 1 ≤ n) (v : Bool) :
    beschluss (n) (2 * n) .nein v = .abgelehnt := by
  unfold beschluss
  have h0 : ¬ (2 * n < n) := by omega
  have : ¬ (2 * n < 2 * n) := by omega
  have h2 : ¬ (n = 0) := by omega
  have h3 : ¬ (n = 2 * n) := by omega
  simp [mehrAlsHaelfte_gleichstand_abgelehnt, h0, this, h2, h3]

/-- Gleichstand bei einem Bescheid entscheidet der Vorsitz, für alle Gleichstände `2 * n` von `2 * n`: Vorsitz dafür ist
angenommen, Vorsitz dagegen abgelehnt (ja zählt die Stimme des Vorsitzes mit, daher `1 ≤ n`). -/
theorem beschluss_gleichstand_bescheid (n : Nat) (hn : 1 ≤ n) :
    beschluss n (2 * n) .ja true = .angenommen ∧ beschluss n (2 * n) .ja false = .abgelehnt := by
  unfold beschluss
  have h0 : ¬ (2 * n < n) := by omega
  have h1 : ¬ (2 * n < 2 * n) := by omega
  have h2 : ¬ (n = 0) := by omega
  have h3 : ¬ (n = 2 * n) := by omega
  simp [mehrAlsHaelfte_gleichstand_abgelehnt, h0, h1, h2, h3]

/-- Monotonie von `beschluss` in der Wertung bescheid (Schnittstelle `Grundlagen.WertungSchnittstelle`): wer die Bescheid-Frage
entscheidet, verfeinert das Ergebnis. -/
theorem beschluss_monoton (ja anwesend : Nat) (v : Bool) :
    AustrianLawLean.Grundlagen.WertungSchnittstelle.Monoton (fun w : Wertung => beschluss ja anwesend w v) := by
  intro w w' h
  simp only [AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert,
    Wertung.Verfeinert] at *
  unfold beschluss
  by_cases c1 : anwesend < ja <;> by_cases c2 : ja = 0 <;> by_cases c3 : mehrAlsHaelfte ja anwesend = true <;>
    by_cases c4 : 2 * ja < anwesend <;> by_cases c5 : ja = anwesend ∧ 0 < anwesend <;>
    cases w <;> cases w' <;> cases v <;> simp_all

/-- Ist die Bescheid-Frage offen, bleibt auch ein Gleichstand offen. -/
example : beschluss 5 10 .offen true = .offen := by decide

/-- Grenze des Verlangens (1/4 der Mitglieder): bei 8 Mitgliedern reichen 2, 1 nicht. -/
example : verlangenReicht 2 8 = .ja ∧ verlangenReicht 1 8 = .nein ∧ verlangenReicht 2 9 = .nein := by decide

end AustrianLawLean.BgldGO.Gemeinderat
