import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Jagdgesetz 1986: Wildabschussplan (§ 56)

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Jagdgesetz 1986, Gesetzesnummer 20000850. Dokumentnummern: § 56 (`LST40036280`,
in Kraft 7. Juli 2026 bis 31. März 2027), § 77 (`LST40012153`), § 84 (`LST40036289`).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 56 Abs 2 (Auszug):** „Der Abschuss von Schalenwild – Schwarzwild ausgenommen – sowie von Auerwild, Birkwild und Murmeltieren hat auf
  Grund eines genehmigten Abschussplanes zu erfolgen. Der Abschussplan ist ein Pflichtabschussplan, der, soweit im Folgenden nicht anderes
  bestimmt ist, weder unter- noch überschritten werden darf. Bei Gamswild der Klasse I, bei Auer- und Birkwild sowie bei Murmeltieren darf
  der Abschussplan nicht über-, wohl aber unterschritten werden.“
* **§ 56 Abs 3a (Auszug):** „Bei Auer- und Birkwild dürfen vom ermittelten Bestand nur Hahnen freigegeben werden. Der festzusetzende
  Abschuss innerhalb des Zeitraumes von 1. März bis 30. September darf je Bezirk 1% der jährlichen Gesamtsterblichkeit der jeweiligen
  Population nicht überschreiten. Die Genehmigung wird nur für Reviere erteilt, in denen nachweislich eine Zählung stattgefunden hat und
  ein ausreichender Bestand vorhanden ist.“
* **§ 56 Abs 3d (Auszug):** „gilt als Mindestabschuss, dessen Zahlen nicht unter-, wohl aber überschritten werden dürfen.“
* **§ 56 Abs 4 (Auszug):** „ist binnen sieben Werktagen elektronisch oder mittels Abschussmeldekarte der Bezirksjägermeisterin/dem
  Bezirksjägermeister anzuzeigen.“
* **§ 77:** „mit einer Geldstrafe bis EUR 2.200,– bestraft. Der Versuch ist strafbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 56 in dieser Fassung gilt ab 7. Juli 2026 (§ 84 Abs 26 Z 1 für Abs 2, 2a, 3e letzter Satz und 4 zweiter Satz; die Dokumentfassung ist
bis 31. März 2027 befristet, weil Abs 3b und 3c ab 1. April 2027 anders lauten). `planArt`, `erfuellt`, `meldungRechtzeitig` und
`ersatzErlaubt` geben außerhalb dieses Zeitraums `none`. Frühere und spätere Fassungen sind nicht gelesen.

## Rechtsprechung

Abgefragt am 26. 12. 2026 (VwGH, Rechtssätze, Norm „JagdG Stmk 1986 §56“): 44 Treffer, zehn gezeigt.
* **VwGH Ra 2015/03/0020** (30. 6. 2015, ECLI:AT:VWGH:2015:RA2015030020.L05): »Dem Wildabschussplan kommt im Sinne des § 56 Abs 1 Stmk
  JagdG 1986 sowohl für den Schutz gegen Wildschäden als auch für die Erhaltung des Wertes der Jagdgebiete und die Erhaltung eines in
  seinen Altersklassen gesunden Wildstandes aller heimischen Wildarten in angemessener Zahl eine zentrale Bedeutung zu.« Quelle, kein
  eigener Satz: Die Höhe der Strafe und die Einziehung der Jagdkarte (§ 42) sind nicht modelliert.
* **VwGH Ro 2015/03/0035** (17. 10. 2016, ECLI:AT:VWGH:2016:RO2015030035.J05): Die Festlegung des Abschussplans ist eine Gesamtabwägung im
  Einzelfall; das Modell rechnet sie nicht.

## Befunde

* **Drei Arten von Zahlen (`planArt`, `erfuellt_pflicht_gdw`, `hoechst_unterschreiten`, `mindest_ueberschreiten`):** Der Plan ist ein
  Höchstabschuss (Gams I, Auer, Birk, Murmel), ein Mindestabschuss (Kahlwild u. a., Abs 3d) oder ein Pflichtabschuss, der weder unter- noch
  überschritten werden darf (alles übrige Planwild).

## Nicht modelliert

* Elch- und Sikawild (Schalenwild nach § 2, als `Stueck` nicht geführt), die Genehmigungen nach Abs 3b und 3c und der
  Höchstabschuss durch Bescheid nach § 57, die Verminderung nach § 61.
* Die Erstellung und Genehmigung des Plans (Abs 3), die Abschussrichtlinien, die Erhöhung nach Abs 5 und die Maßnahmen nach Abs 6 im
  Einzelnen (nur, welche Maßnahmen bei welchem Revier offenstehen), Abs 3c (gemeinsame Freigabe), die
  Liste der rotwildfreien Gebiete (Anlage A; die Lage ist Eingabe), der Lebendfang (Abs 4), § 56 Abs 1 (Ziele).

Keine Rechtsauskunft. Siehe README.

## Nicht modellierte Stellen

* @nicht-modelliert 20000850/p56/abs1: Ziele der Abschussregelung und jährliche Besprechung zum Waldzustand; der Text nennt dafür keine Zahl, Frist oder Rechtsfolge im Einzelfall.
* @nicht-modelliert 20000850/p56/abs2a: Rotwildfreies Gebiet nach Anlage A; geht nur als Eingabe ‚rotwildfrei‘ ein, die Grenzen des Gebiets sind nicht abgebildet.
* @nicht-modelliert 20000850/p56/abs3: Genehmigung und Festlegung des Abschussplans (Einvernehmen, Zuständigkeit der Behörde); Verfahren, in diesem Paket nicht formalisiert.
* @nicht-modelliert 20000850/p56/abs3b: Sonderregel für Reviere mit geringer Wilddichte (Höchstabschuss bei Hirschen der Klassen I und II); braucht eine Genehmigung, in diesem Paket nicht formalisiert, als Annahme bei `planArt` genannt.
* @nicht-modelliert 20000850/p56/abs3c: Gemeinsame Freigabe für aneinandergrenzende Jagdgebiete als Höchstabschuss samt Meldepflicht; in diesem Paket nicht formalisiert, als Annahme bei `planArt` genannt.
* @nicht-modelliert 20000850/p56/abs3e: Kontrolle der Abschusspläne, Vorlageverlangen und Meldung von Abweichungen bis Ende des Jagdjahres; in diesem Paket nicht formalisiert.
* @nicht-modelliert 20000850/p56/abs5: Änderung des Pflichtabschusses bei Waldgefährdung durch die Behörde; in diesem Paket nicht formalisiert.
-/

-- Modultabelle: § 56 Steiermärkisches Jagdgesetz 1986: Pflicht-, Höchst- und Mindestabschuss, Ersatzabschüsse, Auer- und Birkwild (ein Prozent), Meldung in sieben Werktagen, Fallwild | `erfuellt_pflicht_gdw`, `ein_prozent_grenze`

namespace AustrianLawLean.StmkJagdG.Abschuss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Beginn der gelesenen Fassung des § 56. -/
def giltAb : Datum := ⟨2026, 7, 7⟩

/-- Letzter Tag der gelesenen Fassung des § 56. -/
def giltBis : Datum := ⟨2027, 3, 31⟩

/-- Ist die gelesene Fassung am Tag `d` die geltende? -/
def inFassung (d : Datum) : Bool := Datum.le giltAb d && Datum.le d giltBis

/-- Wildarten nach § 56 Abs 2 samt Klassen, die der Text unterscheidet. -/
inductive Stueck where
  /-- Hirsch der Klasse I, II oder III (Rotwild). -/
  | rotHirschI
  | rotHirschII
  /-- Hirsch der Klasse III, `jung`: erstes bis zweites Lebensjahr, sonst zweites bis fünftes. **Lesart:** der junge (‚Spießer‘, Abs 3f)
      ist der ‚Schmalspießer‘ des Abs 3d. -/
  | rotHirschIII (jung : Bool)
  | rotAlttier
  | rotSchmaltier
  | rotKalb
  | damwild
  | muffelSchaf
  | muffelLamm
  | muffelSonst
  | rehBockI
  | rehBockII
  | rehBockIII
  | rehJaehrlingsbock
  | rehAltgeiss
  | rehSchmalgeiss
  | rehKitz
  | gamsKlasseI
  | gamsSonst
  | steinwild
  | schwarzwild
  | auerhahn
  | birkhahn
  | murmeltier
  deriving DecidableEq, Repr

/-- Art der Zahl im Abschussplan. -/
inductive PlanArt where
  /-- § 56 Abs 2 Satz 2: weder unter- noch überschreiten. -/
  | pflicht
  /-- Abs 2 Satz 3: nicht über-, wohl aber unterschreiten. -/
  | hoechst
  /-- Abs 3d: nicht unter-, wohl aber überschreiten. -/
  | mindest
  /-- Abs 2: kein Abschussplan (Schwarzwild; Rot- und Damwild im rotwildfreien Gebiet, Abs 2a). -/
  | ohnePlan
  deriving DecidableEq, Repr

/-- § 56 Abs 2, 2a, 3d: Art der Planzahl für ein Stück am Tag `d`; `rotwildfrei` sagt, ob das Jagdgebiet im Gebiet der Anlage A liegt.
    **Lesart:** „Kälber“ und „Schmalspießer“ des Abs 3d sind die des Rotwilds; Jährlingsbock und Bock der Klasse III sind hier
    verschiedene Stücke (das Verhältnis sagt der Text nicht). **Annahme:** keine Genehmigung nach Abs 3b (unbegrenzter Abschuss,
    Höchstabschuss bei Hirschen I und II) oder Abs 3c und kein Höchstabschuss durch Bescheid nach § 57; diese ändern die Art.
    `none` außerhalb der gelesenen Fassung.
    @key 20000850/p56/abs2/satz1-3
    @key 20000850/p56/abs3d -/
def planArt (d : Datum) (rotwildfrei : Bool) (s : Stueck) : Option PlanArt :=
  if ¬ inFassung d then none
  else some <|
    match s with
    | .schwarzwild => .ohnePlan
    | .gamsKlasseI | .auerhahn | .birkhahn | .murmeltier => .hoechst
    | .rotHirschI | .rotHirschII | .rotHirschIII false => if rotwildfrei then .ohnePlan else .pflicht
    | .rotHirschIII true | .rotAlttier | .rotSchmaltier | .rotKalb | .damwild =>
        if rotwildfrei then .ohnePlan else .mindest
    | .muffelSchaf | .muffelLamm | .rehAltgeiss | .rehSchmalgeiss | .rehJaehrlingsbock | .rehKitz => .mindest
    | .muffelSonst | .rehBockI | .rehBockII | .rehBockIII | .gamsSonst | .steinwild => .pflicht

/-- Ist die Planzahl `soll` mit `ist` Abschüssen (samt angerechnetem Fallwild) eingehalten? Ohne Plan ist alles eingehalten. -/
def eingehalten : PlanArt → Nat → Nat → Bool
  | .pflicht, soll, ist => decide (soll = ist)
  | .hoechst, soll, ist => decide (ist ≤ soll)
  | .mindest, soll, ist => decide (soll ≤ ist)
  | .ohnePlan, _, _ => true

/-- § 56 Abs 2, 3d: Ist der Plan für das Stück mit `soll` und `ist` eingehalten? `ist` zählt die auf diese Zahl anzurechnenden
    Stücke: Ersatzabschüsse nach Abs 3f (`ersatzErlaubt`) rechnet der Aufrufer ein, Abschüsse zur Verminderung nach § 61, die
    zusätzlich zum Plan erfolgen, nicht (Abschüsse von Schadtieren, die das Gesetz ausdrücklich auf den Plan anrechnet, zählen mit).
    Annahmen wie bei `planArt`. `none` außerhalb der gelesenen Fassung. -/
def erfuellt (d : Datum) (rotwildfrei : Bool) (s : Stueck) (soll ist : Nat) : Option Bool :=
  (planArt d rotwildfrei s).map (fun a => eingehalten a soll ist)

/-- § 56 Abs 3f: Darf anstelle des im Plan festgesetzten Stücks `geplant` das Stück `erlegt` genommen werden? Nur die im Text genannten
    Vertauschungen. **Lesart:** „Kälber“ sind Rotwildkälber, „Geißen“ sind Rehgeißen (Alt- und Schmalgeißen); „Hirsche der Klasse I“ ohne
    Altersangabe. Jährlingsböcke sind Rehböcke (Kitze und Geißen an ihrer Stelle erlaubt). Ob ein Jährlingsbock zu den Klassen
    I bis III zählt, sagt der Text nicht: bei diesen Vertauschungen `offen`. `none` außerhalb der gelesenen Fassung.
    @key 20000850/p56/abs3f -/
def ersatzErlaubt (d : Datum) (geplant erlegt : Stueck) : Option Wertung :=
  if ¬ inFassung d then none
  else some <|
    match geplant, erlegt with
    | .rotHirschI, .rotHirschIII _ | .rotHirschI, .rotKalb => ja
    | .rotHirschII, .rotHirschIII _ | .rotHirschII, .rotKalb | .rotHirschII, .rotHirschI => ja
    | .rotHirschIII false, .rotHirschIII true => ja
    | .rotAlttier, .rotSchmaltier | .rotAlttier, .rotKalb => ja
    | .rehBockI, .rehKitz | .rehBockI, .rehAltgeiss | .rehBockI, .rehSchmalgeiss | .rehBockI, .rehBockII
    | .rehBockI, .rehBockIII => ja
    | .rehBockII, .rehKitz | .rehBockII, .rehAltgeiss | .rehBockII, .rehSchmalgeiss | .rehBockII, .rehBockI
    | .rehBockII, .rehBockIII => ja
    | .rehBockIII, .rehKitz | .rehBockIII, .rehAltgeiss | .rehBockIII, .rehSchmalgeiss => ja
    | .rehJaehrlingsbock, .rehKitz | .rehJaehrlingsbock, .rehAltgeiss | .rehJaehrlingsbock, .rehSchmalgeiss => ja
    | .rehBockI, .rehJaehrlingsbock | .rehBockII, .rehJaehrlingsbock | .rehBockIII, .rehJaehrlingsbock => offen
    | .rehJaehrlingsbock, .rehBockI | .rehJaehrlingsbock, .rehBockII | .rehJaehrlingsbock, .rehBockIII => offen
    | .rehAltgeiss, .rehSchmalgeiss => ja
    | _, _ => nein

/-- § 56 Abs 3a Satz 2: Fällt der Tag des Abschusses in den Zeitraum 1. März bis 30. September? -/
def imFruehjahrsfenster (d : Datum) : Bool := decide (3 ≤ d.monat ∧ d.monat ≤ 9)

/-- § 56 Abs 3a: Darf ein Abschuss von Auer- oder Birkwild freigegeben werden? `hahn` (nur Hahnen), `zaehlung` (nachweisliche Zählung),
    `bestandAusreichend`; für den Zeitraum 1. März bis 30. September darf der Bezirk mit `bisher + neu` Stück höchstens ein Prozent der
    jährlichen Gesamtsterblichkeit `sterblichkeit` erreichen. **Lesart:** „1%“ wird ohne Rundung verglichen. `none` außerhalb der
    gelesenen Fassung.
    @key 20000850/p56/abs3a -/
def raufusshahnFreigabe (hahn zaehlung : Bool) (bestandAusreichend : Wertung) (abschussTag : Datum)
    (bisher neu sterblichkeit : Nat) : Option Wertung :=
  if ¬ inFassung abschussTag then none
  else some (und (ofBool (hahn && zaehlung &&
    (¬ imFruehjahrsfenster abschussTag || decide (100 * (bisher + neu) ≤ sterblichkeit)))) bestandAusreichend)

/-- Kalendertag `n` Werktage nach `d`, wenn auch der Samstag Werktag ist (`samstag = true`) oder nicht. Sonntage und die Feiertage der
    Liste `feiertage` zählen nie. `rest` begrenzt die Suche. -/
def werktagNach (samstag : Bool) (feiertage : List Datum) : Nat → Nat → Datum → Datum
  | 0, _, d => d
  | _, 0, d => d
  | n + 1, rest + 1, d =>
      let e := d.folgetag
      if Datum.wochentag e = 6 ∨ (¬ samstag ∧ Datum.wochentag e = 5) ∨ e ∈ feiertage then
        werktagNach samstag feiertage (n + 1) rest e
      else werktagNach samstag feiertage n rest e

/-- § 56 Abs 4 Satz 2: Anzeige binnen sieben Werktagen nach der Erlegung oder dem Fund. **Lesart:** Ob der Samstag ein Werktag ist, sagt
    der Text nicht; bei Unterschied ist das Ergebnis offen (ja bis zum Ende ohne Samstage nur, wenn beide Zählungen ja sagen).
    Die Feiertage gibt der Aufrufer. `none` außerhalb der gelesenen Fassung.
    @key 20000850/p56/abs4/satz2 -/
def meldungRechtzeitig (erlegt tag : Datum) (feiertage : List Datum) : Option Wertung :=
  if ¬ inFassung erlegt then none
  else
    let mit := Datum.le tag (werktagNach true feiertage 7 30 erlegt)
    let ohne := Datum.le tag (werktagNach false feiertage 7 30 erlegt)
    some (if mit then ja else if ¬ ohne then nein else offen)

/-- § 56 Abs 4 Sätze 3 und 5: Wie wird Fallwild behandelt? Bis zur Erfüllung wird es angerechnet, danach nur gemeldet. **Lesart:**
    Maßgeblich ist, ob der Plan beim Fund erfüllt ist; ein Fund nach Ende der Jagdzeit bei unerfülltem Plan ist nicht eigens geregelt. -/
def fallwildAngerechnet (planErfuellt : Bool) : Bool := ¬ planErfuellt

/-- § 56 Abs 6: die Maßnahmen bei Nichterfüllung. -/
inductive Massnahme where
  | strafe
  /-- lit b: Abschuss durch vertrauenswürdige Personen auf Kosten, nur bei nichtverpachteten Eigenjagden. -/
  | ersatzabschuss
  | einstweiligeVerfuegung
  | naechsterPlan
  /-- lit e: nur bei verpachteten Jagden. -/
  | pachtAufloesen
  deriving DecidableEq, Repr

/-- § 56 Abs 6: Welche Maßnahmen kommen in Betracht, wenn der Abschussplan **nicht erfüllt** ist? `sollNichtErreicht` sagt, dass weniger
    erlegt wurde als verlangt; beim Höchstabschuss gibt es das nicht. `verpachtet` gilt für die Jagd, `eigenjagd` dafür, ob es eine
    Eigenjagd ist. Die Behörde hat die Maßnahmen „einzeln oder nebeneinander“ zu verfügen. **Nicht erfasst:** das Überschreiten eines
    Plans (etwa beim Höchst- oder Pflichtabschuss); dafür gibt die Funktion nichts zurück, es kann aber nach § 77 strafbar sein. Die
    Strafe setzt Verschulden voraus, das hier nicht geprüft wird.
    @key 20000850/p56/abs6 -/
def massnahmen (art : PlanArt) (sollNichtErreicht verpachtet eigenjagd : Bool) : List Massnahme :=
  if art = .hoechst ∨ art = .ohnePlan ∨ !sollNichtErreicht then []
  else
    [.strafe] ++ (if eigenjagd ∧ ¬ verpachtet then [.ersatzabschuss] else []) ++
      [.einstweiligeVerfuegung, .naechsterPlan] ++ (if verpachtet then [.pachtAufloesen] else [])

/-- § 77: Höchstbetrag der Geldstrafe in Euro. -/
def hoechststrafeEuro : Nat := 2200

/-! ## Sätze -/

/-- Beim Pflichtabschuss ist der Plan genau dann eingehalten, wenn Soll und Ist gleich sind. -/
theorem erfuellt_pflicht_gdw (soll ist : Nat) : eingehalten .pflicht soll ist = true ↔ soll = ist := by
  simp [eingehalten]

example : erfuellt ⟨2026, 10, 1⟩ false .rehBockII 5 5 = some true := by decide +kernel
example : erfuellt ⟨2026, 10, 1⟩ false .rehBockII 5 6 = some false := by decide +kernel
example : erfuellt ⟨2026, 10, 1⟩ false .rehBockII 5 4 = some false := by decide +kernel

/-- Beim Höchstabschuss ist jede Zahl bis zum Soll eingehalten, auch null. -/
theorem hoechst_unterschreiten (soll ist : Nat) (h : ist ≤ soll) : eingehalten .hoechst soll ist = true := by
  simp [eingehalten, h]

example : erfuellt ⟨2026, 10, 1⟩ false .gamsKlasseI 3 0 = some true := by decide +kernel
example : erfuellt ⟨2026, 10, 1⟩ false .murmeltier 3 4 = some false := by decide +kernel

/-- Beim Mindestabschuss ist jede Zahl ab dem Soll eingehalten. -/
theorem mindest_ueberschreiten (soll ist : Nat) (h : soll ≤ ist) : eingehalten .mindest soll ist = true := by
  simp [eingehalten, h]

example : erfuellt ⟨2026, 10, 1⟩ false .rotKalb 4 9 = some true := by decide +kernel
example : erfuellt ⟨2026, 10, 1⟩ false .rotKalb 4 3 = some false := by decide +kernel
example : erfuellt ⟨2026, 7, 6⟩ false .rotKalb 4 9 = none := by decide +kernel
example : erfuellt ⟨2027, 4, 1⟩ false .rotKalb 4 9 = none := by decide +kernel
example : planArt ⟨2027, 3, 31⟩ false .schwarzwild = some .ohnePlan := by decide +kernel
example : planArt ⟨2026, 7, 7⟩ true .rotHirschI = some .ohnePlan := by decide +kernel
example : planArt ⟨2026, 7, 7⟩ true .rehKitz = some .mindest := by decide +kernel

/-- Die Vertauschung ist gerichtet: Statt eines Hirschen der Klasse II darf ein Klasse-I-Hirsch erlegt werden, nicht umgekehrt. -/
theorem ersatz_nicht_umkehrbar :
    ersatzErlaubt ⟨2026, 10, 1⟩ .rotHirschII .rotHirschI = some ja ∧
    ersatzErlaubt ⟨2026, 10, 1⟩ .rotHirschI .rotHirschII = some nein := by decide +kernel

example : ersatzErlaubt ⟨2026, 10, 1⟩ .rehBockIII .rehBockI = some nein := by decide +kernel
example : ersatzErlaubt ⟨2026, 10, 1⟩ .rotAlttier .rotKalb = some ja := by decide +kernel
example : ersatzErlaubt ⟨2026, 10, 1⟩ .rehJaehrlingsbock .rehKitz = some ja := by decide +kernel
example : ersatzErlaubt ⟨2026, 10, 1⟩ .rehBockI .rehJaehrlingsbock = some offen := by decide +kernel
example : ersatzErlaubt ⟨2026, 10, 1⟩ .rehBockIII .rehJaehrlingsbock = some offen := by decide +kernel
example : erfuellt ⟨2026, 10, 1⟩ false (.rotHirschIII true) 2 3 = some true := by decide +kernel

/-- Die Ein-Prozent-Grenze: bei 200 Stück Sterblichkeit sind im Fenster zwei Stück möglich, das dritte nicht. -/
theorem ein_prozent_grenze :
    raufusshahnFreigabe true true ja ⟨2026, 9, 30⟩ 1 1 200 = some ja ∧
    raufusshahnFreigabe true true ja ⟨2026, 9, 30⟩ 2 1 200 = some nein ∧
    raufusshahnFreigabe true true ja ⟨2026, 10, 1⟩ 2 1 200 = some ja ∧
    raufusshahnFreigabe true true ja ⟨2027, 4, 1⟩ 0 1 200 = none := by decide +kernel

/-- Ohne Zählung oder für eine Henne gibt es keine Freigabe, gleich wie der Bestand beurteilt wird. -/
theorem freigabe_braucht_hahn_und_zaehlung (b : Wertung) (d : Datum) (x y z : Nat) (h : inFassung d = true) :
    raufusshahnFreigabe false true b d x y z = some nein ∧ raufusshahnFreigabe true false b d x y z = some nein := by
  simp [raufusshahnFreigabe, h, ofBool, und]

example : raufusshahnFreigabe false true offen ⟨2027, 3, 1⟩ 0 1 500 = some nein :=
  (freigabe_braucht_hahn_und_zaehlung offen ⟨2027, 3, 1⟩ 0 1 500 (by decide +kernel)).1

/-- Erlegt am Freitag, 23. Oktober 2026 (Montag, 26., ist Feiertag): Der siebente Werktag ist mit Samstagen Montag, 2. November, ohne
    Samstage Mittwoch, 4. November. Bis zum 2. ja, am 3. und 4. offen, danach nein. -/
theorem meldung_beispiel :
    meldungRechtzeitig ⟨2026, 10, 23⟩ ⟨2026, 11, 2⟩ [⟨2026, 10, 26⟩, ⟨2026, 11, 1⟩] = some ja ∧
    meldungRechtzeitig ⟨2026, 10, 23⟩ ⟨2026, 11, 4⟩ [⟨2026, 10, 26⟩, ⟨2026, 11, 1⟩] = some offen ∧
    meldungRechtzeitig ⟨2026, 10, 23⟩ ⟨2026, 11, 3⟩ [⟨2026, 10, 26⟩, ⟨2026, 11, 1⟩] = some offen ∧
    meldungRechtzeitig ⟨2026, 10, 23⟩ ⟨2026, 11, 5⟩ [⟨2026, 10, 26⟩, ⟨2026, 11, 1⟩] = some nein := by decide +kernel

/-- Ausgewiesen (entfaltet nur die Definition): Nach der Erfüllung wird Fallwild nicht mehr angerechnet. -/
theorem fallwild_nach_erfuellung : fallwildAngerechnet true = false ∧ fallwildAngerechnet false = true := by decide

/-- Die Pachtauflösung gibt es nur bei verpachteter Jagd, den Ersatzabschuss nur bei nichtverpachteter Eigenjagd. -/
theorem aufloesen_nur_verpachtet (a : PlanArt) (e v eig : Bool) (h : Massnahme.pachtAufloesen ∈ massnahmen a e v eig) : v = true := by
  cases v <;> cases a <;> cases e <;> cases eig <;> simp_all [massnahmen]

example : Massnahme.pachtAufloesen ∈ massnahmen .pflicht true true false := by decide
example : massnahmen .mindest true false true = [.strafe, .ersatzabschuss, .einstweiligeVerfuegung, .naechsterPlan] := by decide
example : massnahmen .hoechst true true false = [] := by decide
example : massnahmen .pflicht false true false = [] := by decide

end AustrianLawLean.StmkJagdG.Abschuss
