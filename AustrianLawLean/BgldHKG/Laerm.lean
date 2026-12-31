import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenland: Lärm einer Wärmepumpe oder Klimaanlage (§ 35a Bgld. Heizungs- und Klimaanlagengesetz)

§ 35a Abs 1, 3, 4, 5 und 6 des Gesetzes und § 39a Abs 2 der Burgenländischen Heizungs- und Klimaanlagenverordnung 2019.

Fassung: RIS, Gesamtfassung am 31. Dezember 2026 (Gesetzesnummer `20001217`): § 35a (`LBG40023976`).

Fassung: RIS, Gesamtfassung am 31. Dezember 2026 (Gesetzesnummer `20001228`): § 39a (`LBG40029476`).

§ 35a gilt seit 29. September 2021 (keine frühere Fassung im RIS), § 39a in der geltenden Fassung seit 19. Juni 2026; die
Vorfassung `LBG40024058` (ab 13. Oktober 2021) hat denselben Abs 2, nennt aber ‚LGBl. Nr. 70/2021‘.

Zitate (wörtlich, gekürzt mit […]):
* **§ 35a Abs 1** (`LBG40023976`): „Verursacht der Betrieb einer Klimaanlage oder einer Wärmepumpe Lärmemissionen, die Zweifel an der einwandfreien Funktion der Anlage oder an der Einhaltung der lärmtechnischen Anforderungen entsprechend der Bgld. HK-VO 2019 aufkommen lassen, ist die Anlage unverzüglich einer außerordentlichen Überprüfung zu unterziehen.“
* **§ 35a Abs 4** (`LBG40023976`): „hat die Behörde der Betreiberin oder dem Betreiber für die Reparatur oder falls ein wesentlicher Bauteil der Anlage erneuert werden muss, für die Sanierung oder alternativ für die dauerhafte Stilllegung der Anlage, mit Bescheid eine Frist von längstens acht Wochen zu setzen. Dies gilt nicht für den Fall, dass die erhöhten Lärmemissionen von einer Wärmepumpe ausgehen, welche neben der Raumheizung auch für die Warmwasserbereitung genutzt wird.“
* **§ 35a Abs 5** (`LBG40023976`): „hat die Behörde mit Bescheid unverzüglich ein Benützungsverbot auszusprechen.“
* **§ 39a Abs 2 HK-VO** (`LBG40029476`): „Bei Wärmepumpen, die bereits vor Inkrafttreten dieser Verordnung (LGBl. Nr. 73/2021) betrieben wurden, sind nur solche baulichen oder technischen Maßnahmen gemäß § 35a Abs. 3 Bgld. HKG durchzuführen, deren Kosten in einem angemessenen Verhältnis zum Alter und Zustand der Wärmepumpe stehen und darüber hinaus für die Betreiberin oder den Betreiber unter Berücksichtigung aller Umstände zumutbar sind. Eine dauerhafte Stilllegung solcher Anlagen gemäß § 35a Abs. 4 Bgld. HKG darf von der Behörde nicht vorgeschrieben werden.“
  Die Verordnung LGBl. Nr. 73/2021 wurde am 12. Oktober 2021 kundgemacht und trat nach § 74 Abs 4 der HK-VO am folgenden Tag, dem 13. Oktober 2021, in Kraft.
* **§ 35a Abs 6** (`LBG40023976`): „nicht oder nur mit unverhältnismäßig großem Aufwand durchführbar wären und überschreiten die Lärmemissionen der Anlage die lärmtechnischen Anforderungen entsprechend der Bgld. HK-VO 2019 um nicht mehr als 10%, hat die Behörde von einem Vorgehen nach Abs. 4 abzusehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Fassung gilt laut RIS seit 29. September 2021. `ueberpruefungNoetig` und `sanierungsfrist` geben für frühere Tage `none` bzw.
`offen` (keine frühere Fassung des Paragraphen im RIS); die übrigen Funktionen prüfen keinen Stichtag. Die Übergangsbestimmungen des § 54 enthalten nichts zu § 35a.

## Rechtsprechung

Am 28. Dezember 2026 nach dem Titel des Gesetzes abgefragt (Verwaltungsgerichtshof, Verfassungsgerichtshof,
Landesverwaltungsgerichte): kein Rechtssatz unter diesem Gesetz. Dieses Modul trifft keine Rechtsprechungsaussage.

## Annahmen

* ‚Bereits vor Inkrafttreten betrieben‘ heißt: erstmals vor dem 13. Oktober 2021 in Betrieb. Ob eine Unterbrechung oder ein Austausch
  daran etwas ändert, sagt die Verordnung nicht.
* § 39a Abs 2 beschränkt die Maßnahmen und schließt die Stilllegung aus. Ob die Behörde für Reparatur oder Sanierung trotzdem
  eine Frist nach § 35a Abs 4 setzt, wenn die Maßnahme nicht angemessen oder nicht zumutbar ist, sagt sie nicht (dann offen).

## Befunde

* **Ältere Wärmepumpen sind geschont.** Wurde die Wärmepumpe vor dem 13. Oktober 2021 betrieben, sind nur angemessene und
  zumutbare Maßnahmen durchzuführen, und die Behörde darf die Stilllegung nicht vorschreiben (`altpumpe_keine_stilllegung`).

* **Warmwasser schützt vor der Sanierungsfrist.** Nutzt die Wärmepumpe auch zur Warmwasserbereitung, setzt die Behörde
  nach § 35a Abs 4 keine Frist für Reparatur, Sanierung oder Stilllegung, gleich wie laut sie ist
  (`sanierungsfrist_warmwasser`). Die Pflicht nach § 35a Abs 3, die Anforderungen durch Maßnahmen sicherzustellen,
  bleibt davon unberührt (Lesart: Abs 3 steht eigens).
* **Toleranz von zehn Prozent nur mit Nachweis.** Ohne den Nachweis, dass Maßnahmen nicht oder nur unverhältnismäßig
  aufwendig möglich wären, hilft auch eine kleine Überschreitung nicht (`ohne_nachweis_keine_toleranz`).

## Nicht modelliert

* Der Anwendungsbereich ist vorausgesetzt: ob § 2 Abs 1 Z 6 (Überprüfung von Klimaanlagen mit mehr als 12 kW) auch § 35a
  begrenzt, und die Beschränkung des § 2 Abs 3 für bundesrechtlich genehmigte Anlagen.
* § 35a Abs 1 Satz 2 bis 5 (Heranziehen von Prüfberechtigten, Teilnahme einer Vertretung der Behörde), Abs 2 (Umfang),
  Abs 7 (Unterlagen der Person, die den Lärm gemeldet hat).
* Die Grenzwerte der Verordnung selbst rechnet `AustrianLawLean.BgldHKV.Laerm` (§ 24c); ob die Voraussetzungen des § 35a
  Abs 3 vorliegen, ist hier Eingabe.
* Ob die Ursache der erhöhten Lärmemissionen feststellbar ist und ob Maßnahmen die Einhaltung sicher gewährleisten:
  Wertungen der Behörde.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 35a Bgld. HKG, § 39a Abs 2 Bgld. HK-VO 2019 (Lärm von Wärmepumpe und Klimaanlage) | `sanierungsfrist_warmwasser`, `altpumpe_keine_stilllegung`, `ohne_nachweis_keine_toleranz`, `laerm_zehn_prozent_grenze`

namespace AustrianLawLean.BgldHKG.Laerm

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Erster Tag der geprüften Fassung des § 35a.
@key 20001217/p35a@LBG40023976/abs1/satz2
@key 20001217/p35a@LBG40023976/abs6/satz2
@key 20001217/p35a@LBG40023976/abs6/satz4
@nicht-modelliert 20001228/p39a/abs1/satz1: Wortgleich zu § 35a Abs 1 des Gesetzes (Anlass der außerordentlichen Überprüfung), dort gerechnet.
@nicht-modelliert 20001228/p39a/abs1/satz2: Prüfberechtigte zu § 35a Abs 1 des Gesetzes, Verfahrensschritt ohne eigene Schwelle.
@nicht-modelliert 20001228/p39a/abs1/satz3: Prüfberechtigte zu § 35a Abs 1 des Gesetzes, Verfahrensschritt ohne eigene Schwelle.
@nicht-modelliert 20001228/p39a/abs1/satz4: Teilnahme der Behörde an der Überprüfung samt Hinweispflicht, Verfahrensrecht.
@nicht-modelliert 20001228/p39a/abs1/satz5: Wie Zweifel bekannt werden können, keine Rechtsfolge.
@nicht-modelliert 20001228/p39a/abs3/satz1: Eintragung, Aushändigung, Aufbewahrung und Vorlage des Prüfberichts einer außerordentlichen Überprüfung, eigenes Thema.
@nicht-modelliert 20001228/p39a/abs3/satz2: Eintragung, Aushändigung, Aufbewahrung und Vorlage des Prüfberichts einer außerordentlichen Überprüfung, eigenes Thema.
@nicht-modelliert 20001228/p39a/abs3/satz3: Fundstelle des Formulars.
@nicht-modelliert 20001228/p39a/abs3/satz4: Aushändigung des Prüfberichts, eigenes Thema.
@nicht-modelliert 20001228/p39a/abs3/satz5: Aufbewahrung des Prüfberichts, eigenes Thema.
@nicht-modelliert 20001228/p39a/abs3/satz6: Vorlage auf Verlangen, eigenes Thema.
@nicht-modelliert 20001228/p39a/abs4/satz1: Kosten der außerordentlichen Überprüfung nach den §§ 75 ff AVG, eigenes Thema.
@nicht-modelliert 20001228/p39a/abs4/satz2: Kosten der außerordentlichen Überprüfung, eigenes Thema.
@nicht-modelliert 20001228/p39a/abs4/satz3: Kostenvorschreibung mit Bescheid, eigenes Thema.
@nicht-modelliert 20001228/p39a/abs4/satz4: Kein Kostenersatz für vorgelegte Unterlagen, eigenes Thema.
@nicht-modelliert 20001228/p39a/abs4/satz5: Kein Kostenersatz für vorgelegte Unterlagen, eigenes Thema.
@nicht-modelliert 20001228/p39a/abs4/satz6: Kein Kostenersatz für vorgelegte Unterlagen, eigenes Thema.
@nicht-modelliert 20001217/p35a@LBG40023976/abs1/satz3: Ablauf der außerordentlichen Überprüfung (Prüfer, Teilnahme der Behörde und der Person mit Wahrnehmungen), ohne eigene Frist oder Schwelle.
@nicht-modelliert 20001217/p35a@LBG40023976/abs1/satz4: Ablauf der außerordentlichen Überprüfung (Prüfer, Teilnahme der Behörde und der Person mit Wahrnehmungen), ohne eigene Frist oder Schwelle.
@nicht-modelliert 20001217/p35a@LBG40023976/abs1/satz5: Ablauf der außerordentlichen Überprüfung (Prüfer, Teilnahme der Behörde und der Person mit Wahrnehmungen), ohne eigene Frist oder Schwelle.
@nicht-modelliert 20001217/p35a@LBG40023976/abs1/satz6: Ablauf der außerordentlichen Überprüfung (Prüfer, Teilnahme der Behörde und der Person mit Wahrnehmungen), ohne eigene Frist oder Schwelle.
@nicht-modelliert 20001217/p35a@LBG40023976/abs2: Umfang der Überprüfung und Schallpegelmessung nach dem Stand der Technik; das Ergebnis ist Eingabe (`Befund`).
@nicht-modelliert 20001217/p35a@LBG40023976/abs3: Pflicht zur Abhilfe nach nicht bestandener Überprüfung samt sinngemäßem § 32 Abs 5; ob Abs 3 die Einhaltung sichert, ist Eingabe (`Befund`).
@nicht-modelliert 20001217/p35a@LBG40023976/abs5/satz1: Nachweis der Reparatur binnen der Bescheidfrist und Kontrolle; fristgerecht und Kontrollergebnis sind Eingaben des Benützungsverbots.
@nicht-modelliert 20001217/p35a@LBG40023976/abs5/satz2: Nachweis der Reparatur binnen der Bescheidfrist und Kontrolle; fristgerecht und Kontrollergebnis sind Eingaben des Benützungsverbots.
@nicht-modelliert 20001217/p35a@LBG40023976/abs6/satz3: Beispiele für geeignete Unterlagen; ob der Nachweis erbracht ist, ist eine Wertung im `Befund`.
@nicht-modelliert 20001217/p35a@LBG40023976/abs7: Recht der Person mit Wahrnehmungen, auf eigene Kosten Unterlagen vorzulegen, mit Vorgehen nach Abs 3 bis 5; Verfahrensrecht, nicht Gegenstand. -/
def inkraft : Datum := ⟨2021, 9, 29⟩

/-- § 35a Abs 1: Außerordentliche Überprüfung nötig, wenn die Lärmemissionen Zweifel an der Funktion oder an der Einhaltung der Anforderungen aufkommen lassen. `zweifel` ist diese Wertung. `none` vor dem 29. September 2021.
@key 20001217/p35a@LBG40023976/abs1/satz1 -/
def ueberpruefungNoetig (tag : Datum) (klimaanlageOderWaermepumpe : Bool) (zweifel : Wertung) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else some (Wertung.und (Wertung.ofBool klimaanlageOderWaermepumpe) zweifel)

/-- Erster Tag der Verordnung LGBl. Nr. 73/2021, die § 39a Abs 2 der HK-VO eingefügt hat. -/
def novelle : Datum := ⟨2021, 10, 13⟩

/-- Art der Anlage: nur die Wärmepumpe kennt die Schonregel, nur die mit Warmwasserbereitung die Ausnahme des § 35a Abs 4 Satz 3. -/
inductive Anlage where
  | klimaanlage
  | waermepumpeNurHeizen
  | waermepumpeMitWarmwasser
  deriving DecidableEq, Repr

/-- Ergebnis der Überprüfung, soweit § 35a Abs 4 und 6 und § 39a Abs 2 HK-VO daran anknüpfen. `betriebsbeginn` ist der Tag, seit dem die Anlage betrieben wird (`none`: unbekannt), `kostenAngemessen` und `zumutbar` sind die Wertungen des § 39a Abs 2 zur nötigen Maßnahme, `ueberschreitungHundertstelProzent` ist die Überschreitung der lärmtechnischen Anforderungen in Hundertstel Prozent (`none`: nicht gemessen), `massnahmenNachweis` die Wertung, ob durch Unterlagen nachgewiesen ist, dass Maßnahmen nach Abs 3 nicht oder nur mit unverhältnismäßig großem Aufwand durchführbar wären. -/
structure Befund where
  ursacheFeststellbar : Wertung
  einhaltungGesichert : Wertung
  anlage : Anlage
  betriebsbeginn : Option Datum
  kostenAngemessen : Wertung
  zumutbar : Wertung
  ueberschreitungHundertstelProzent : Option Nat
  massnahmenNachweis : Wertung
  deriving DecidableEq, Repr

/-- § 35a Abs 6 Satz 1: Die Behörde hat von einem Vorgehen nach Abs 4 abzusehen, wenn der Nachweis erbracht ist und die Anforderungen um nicht mehr als 10 Prozent überschritten werden. Ohne Messwert ist die Grenze nicht prüfbar (`offen`).
@key 20001217/p35a@LBG40023976/abs6/satz1 -/
def abzusehen (b : Befund) : Wertung :=
  Wertung.und b.massnahmenNachweis
    (match b.ueberschreitungHundertstelProzent with
     | none => .offen
     | some p => Wertung.ofBool (decide (p ≤ 1000)))

/-- § 35a Abs 4 Satz 1: Die Voraussetzung, dass sich die Ursache nicht feststellen lässt und auch ein Vorgehen nach Abs 3 die Einhaltung nicht mit Sicherheit gewährleistet. Der Wortlaut nennt „Lässt sich […] die Ursache […] nicht feststellen und lässt sich auch durch ein Vorgehen im Sinne des Abs. 3 nicht mit Sicherheit gewährleisten“: beides muss zutreffen. -/
def voraussetzungAbs4 (b : Befund) : Wertung :=
  Wertung.und (Wertung.nicht b.ursacheFeststellbar) (Wertung.nicht b.einhaltungGesichert)

/-- § 39a Abs 2 der HK-VO: Gilt die Schonregel? Nur für Wärmepumpen, die schon vor dem 13. Oktober 2021 betrieben wurden, und erst ab diesem Tag. Ohne Angabe zum Betriebsbeginn offen.
@key 20001228/p39a/abs2/satz1 -/
def schonregel (tag : Datum) (b : Befund) : Wertung :=
  if Datum.lt tag novelle then .nein
  else match b.anlage with
    | .klimaanlage => .nein
    | _ => match b.betriebsbeginn with
      | none => .offen
      | some d => Wertung.ofBool (Datum.lt d novelle)

/-- § 39a Abs 2 der HK-VO: Ist eine nötige Maßnahme nach § 35a Abs 3 durchzuführen? Ohne Schonregel ja, mit ihr nur, wenn die Kosten angemessen und die Maßnahme zumutbar sind; bei offener Schonregel nur dann sicher ja.
@key 20001228/p39a/abs2/satz2 -/
def massnahmeGeschuldet (tag : Datum) (b : Befund) : Wertung :=
  let beides := Wertung.und b.kostenAngemessen b.zumutbar
  match schonregel tag b with
  | .nein => .ja
  | .ja => beides
  | .offen => if beides = .ja then .ja else .offen

/-- Folge der Überprüfung für die Behörde und die Betreiberin oder den Betreiber. -/
structure Folge where
  /-- Frist von längstens acht Wochen für Reparatur oder Sanierung. -/
  frist : Wertung
  /-- Darf die dauerhafte Stilllegung als Alternative vorgeschrieben werden? -/
  stilllegung : Wertung
  /-- Ist eine nötige bauliche oder technische Maßnahme durchzuführen? -/
  massnahme : Wertung
  deriving DecidableEq, Repr

/-- § 35a Abs 4 und 6 samt § 39a Abs 2 HK-VO: Setzt die Behörde eine Frist, darf sie die Stilllegung vorschreiben und welche Maßnahmen sind durchzuführen? Keine Frist bei der Wärmepumpe mit Warmwasserbereitung (Abs 4 Satz 3) und wenn nach Abs 6 abzusehen ist. Bei der Schonregel ist eine Stilllegung ausgeschlossen; ist die Maßnahme nicht sicher geschuldet, bleibt auch die Frist offen. `none` vor dem 29. September 2021.
@key 20001217/p35a@LBG40023976/abs4
@key 20001228/p39a/abs2/satz3
@key 20001228/p39a/abs2/satz4 -/
def sanierungsfrist (tag : Datum) (b : Befund) : Option Folge :=
  if Datum.lt tag inkraft then none
  else
    let grund := Wertung.und (Wertung.ofBool (decide (b.anlage ≠ .waermepumpeMitWarmwasser)))
      (Wertung.und (voraussetzungAbs4 b) (Wertung.nicht (abzusehen b)))
    let massnahme := massnahmeGeschuldet tag b
    some {
      frist := Wertung.und grund (if massnahme = .ja then .ja else .offen)
      stilllegung := Wertung.und grund (Wertung.nicht (schonregel tag b))
      massnahme := massnahme }

/-- § 35a Abs 4 Satz 1: „eine Frist von längstens acht Wochen“, also höchstens 56 Tage. -/
def fristZulaessig (tage : Nat) : Bool := decide (tage ≤ 56)

/-- § 35a Abs 5 Satz 3: Benützungsverbot, wenn der Auftrag nicht fristgerecht erfüllt wird, eine Kontrolle den Mangel nicht oder nicht ordnungsgemäß behoben findet oder die Behebung ausdrücklich verweigert wird. Nach Abs 6 Satz 3 ist es aufzuheben, wenn dessen Voraussetzungen vorliegen. Nach Abs 4 Satz 3 gilt § 32 Abs 6 sinngemäß, der während der Heizsaison ohne Gefahr in Verzug kein Benützungsverbot zulässt; wie sich das zum ‚unverzüglich‘ des Abs 5 verhält, sagt das Gesetz nicht (dann `offen`).
@key 20001217/p35a@LBG40023976/abs5/satz3 -/
def benuetzungsverbot (nichtFristgerecht kontrolleNegativ verweigert : Bool) (abs6 : Wertung)
    (heizsaison gefahrInVerzug : Bool) : Wertung :=
  Wertung.und (Wertung.und (Wertung.ofBool (nichtFristgerecht || kontrolleNegativ || verweigert)) (Wertung.nicht abs6))
    (if heizsaison && !gefahrInVerzug then .offen else .ja)

/-- Wärmepumpe mit Warmwasserbereitung: nach § 35a Abs 4 Satz 3 wird weder eine Frist gesetzt noch die Stilllegung vorgeschrieben, ab dem 29. September 2021. -/
theorem sanierungsfrist_warmwasser (tag : Datum) (b : Befund) (h : Datum.lt tag inkraft = false)
    (hw : b.anlage = .waermepumpeMitWarmwasser) :
    (sanierungsfrist tag b).map (fun f => (f.frist, f.stilllegung)) = some (.nein, .nein) := by
  simp [sanierungsfrist, h, hw, Wertung.ofBool, Wertung.und]

/-- § 39a Abs 2 Satz 2: Greift die Schonregel, darf die Stilllegung nie vorgeschrieben werden. -/
theorem altpumpe_keine_stilllegung (tag : Datum) (b : Befund) (h : Datum.lt tag inkraft = false)
    (hs : schonregel tag b = .ja) : (sanierungsfrist tag b).map (·.stilllegung) = some .nein := by
  simp only [sanierungsfrist, h, hs]
  cases Wertung.und (Wertung.ofBool (decide (b.anlage ≠ Anlage.waermepumpeMitWarmwasser)))
    (Wertung.und (voraussetzungAbs4 b) (Wertung.nicht (abzusehen b))) <;> simp [Wertung.und, Wertung.nicht]

/-- Ohne den Nachweis nach § 35a Abs 6 gibt es kein Absehen, gleich wie gering die Überschreitung ist. Ausgewiesen: entfaltet die Definition. -/
theorem ohne_nachweis_keine_toleranz (b : Befund) (h : b.massnahmenNachweis = .nein) : abzusehen b = .nein := by
  simp [abzusehen, h, Wertung.und]

/-- § 35a Abs 6: Mit Nachweis wird bei genau 10 Prozent abgesehen, bei 10,01 Prozent nicht. -/
theorem laerm_zehn_prozent_grenze :
    abzusehen ⟨.nein, .nein, .klimaanlage, none, .nein, .nein, some 1000, .ja⟩ = .ja ∧
    abzusehen ⟨.nein, .nein, .klimaanlage, none, .nein, .nein, some 1001, .ja⟩ = .nein := by
  decide

/-- § 35a Abs 4: Die Frist darf 56 Tage betragen, nicht 57. -/
theorem frist_acht_wochen : fristZulaessig 56 = true ∧ fristZulaessig 57 = false := by decide

/-- § 35a Abs 4 Satz 1: Ist die Ursache feststellbar, gibt es weder Frist noch Stilllegung nach Abs 4 (dann greift Abs 3). -/
theorem ursache_bekannt_keine_frist (tag : Datum) (b : Befund) (h : Datum.lt tag inkraft = false)
    (hu : b.ursacheFeststellbar = .ja) :
    (sanierungsfrist tag b).map (fun f => (f.frist, f.stilllegung)) = some (.nein, .nein) := by
  unfold sanierungsfrist voraussetzungAbs4
  rw [hu]
  cases b.anlage <;> simp [h, Wertung.ofBool, Wertung.und, Wertung.nicht]

/-- Wärmepumpe ohne Warmwasser, Betrieb seit dem Tag vor dem Stichtag: Schonregel. Unzumutbare Maßnahme: Frist offen, keine Stilllegung, keine Maßnahme. -/
example : sanierungsfrist ⟨2027, 1, 15⟩ ⟨.nein, .nein, .waermepumpeNurHeizen, some ⟨2021, 10, 12⟩, .ja, .nein, some 3000, .nein⟩
    = some ⟨.offen, .nein, .nein⟩ := by decide
/-- Derselbe Fall ab dem Stichtag betrieben: keine Schonregel, Frist und Stilllegung. -/
example : sanierungsfrist ⟨2027, 1, 15⟩ ⟨.nein, .nein, .waermepumpeNurHeizen, some ⟨2021, 10, 13⟩, .nein, .nein, some 3000, .nein⟩
    = some ⟨.ja, .ja, .ja⟩ := by decide
/-- Schonregel mit angemessener und zumutbarer Maßnahme: Frist, aber keine Stilllegung. -/
example : sanierungsfrist ⟨2027, 1, 15⟩ ⟨.nein, .nein, .waermepumpeNurHeizen, some ⟨2015, 1, 1⟩, .ja, .ja, some 3000, .nein⟩
    = some ⟨.ja, .nein, .ja⟩ := by decide
/-- Kosten unangemessen: die Maßnahme ist nicht geschuldet. -/
example : massnahmeGeschuldet ⟨2027, 1, 15⟩ ⟨.nein, .nein, .waermepumpeNurHeizen, some ⟨2015, 1, 1⟩, .nein, .ja, none, .nein⟩ = .nein := by decide
/-- Betriebsbeginn unbekannt: offen, außer die Maßnahme ist jedenfalls angemessen und zumutbar. -/
example : massnahmeGeschuldet ⟨2027, 1, 15⟩ ⟨.nein, .nein, .waermepumpeMitWarmwasser, none, .nein, .ja, none, .nein⟩ = .offen
    ∧ massnahmeGeschuldet ⟨2027, 1, 15⟩ ⟨.nein, .nein, .waermepumpeMitWarmwasser, none, .ja, .ja, none, .nein⟩ = .ja := by decide
/-- Klimaanlage: keine Schonregel, auch wenn sie schon lange läuft. -/
example : schonregel ⟨2027, 1, 15⟩ ⟨.nein, .nein, .klimaanlage, some ⟨2015, 1, 1⟩, .nein, .nein, none, .nein⟩ = .nein := by decide
/-- Vor dem 13. Oktober 2021 galt die Schonregel noch nicht. -/
example : schonregel ⟨2021, 10, 12⟩ ⟨.nein, .nein, .waermepumpeNurHeizen, some ⟨2015, 1, 1⟩, .nein, .nein, none, .nein⟩ = .nein
    ∧ schonregel ⟨2021, 10, 13⟩ ⟨.nein, .nein, .waermepumpeNurHeizen, some ⟨2015, 1, 1⟩, .nein, .nein, none, .nein⟩ = .ja := by decide

example : ueberpruefungNoetig ⟨2027, 1, 15⟩ true .ja = some .ja := by decide
example : ueberpruefungNoetig ⟨2027, 1, 15⟩ false .ja = some .nein := by decide
example : ueberpruefungNoetig ⟨2021, 9, 28⟩ true .ja = none := by decide
example : ueberpruefungNoetig ⟨2021, 9, 29⟩ true .ja = some .ja := by decide
example : (sanierungsfrist ⟨2027, 1, 15⟩ ⟨.nein, .nein, .klimaanlage, none, .nein, .nein, some 800, .ja⟩).map (·.frist) = some .nein := by decide
example : (sanierungsfrist ⟨2027, 1, 15⟩ ⟨.nein, .nein, .klimaanlage, none, .nein, .nein, none, .ja⟩).map (·.frist) = some .offen := by decide
example : sanierungsfrist ⟨2021, 9, 28⟩ ⟨.nein, .nein, .klimaanlage, none, .nein, .nein, none, .ja⟩ = none := by decide
example : benuetzungsverbot true false false .nein false false = .ja := by decide
example : benuetzungsverbot false true false .nein false false = .ja := by decide
example : benuetzungsverbot false false false .nein true false = .nein := by decide
example : benuetzungsverbot true false false .ja false false = .nein := by decide
example : benuetzungsverbot true false false .nein true false = .offen := by decide
example : benuetzungsverbot true false false .nein true true = .ja := by decide

end AustrianLawLean.BgldHKG.Laerm
