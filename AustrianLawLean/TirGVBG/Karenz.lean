import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinde-Vertragsbedienstetengesetz 2012 Tirol (G-VBG 2012): Karenzurlaub (§§ 83 bis 87)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Gesamtfassung vom
25. Dezember 2026. § 83 `LTI40041360` (seit 1. Jänner 2019), § 84 `LTI40050807` (seit 1. August 2024), § 85
`LTI40055647` (seit 1. September 2026), § 86 `LTI40045380`, § 87 `LTI40045381` (beide seit 1. Jänner 2021). Frühere
Fassung des § 85 (nur zum Vergleich gelesen): `LTI40049116` (bis 31. August 2026): keine Voraussetzung der Weiterbildung mit
Dienstbezug, keine Schriftform, kein Bildungsnachweis für die Anrechnung.

**§ 83 G-VBG:** Abs 3 „Ein Karenzurlaub endet spätestens mit dem Ablauf des Kalendermonats, in dem er gemeinsam mit
früheren Karenzurlauben eine Gesamtdauer von zehn Jahren erreicht.“ Abs 4 nimmt u. a. Karenzurlaube aus, „auf die ein
Rechtsanspruch besteht oder“ „die kraft Gesetzes eintreten.“

**§ 84 G-VBG:** Abs 1 lit a „längstens jedoch bis zur Vollendung des 40. Lebensjahres des Kindes“; lit b „mit Anspruch auf
Pflegegeld zumindest der Stufe 3“; lit c „eines demenziell erkrankten oder minderjährigen nahen Angehörigen mit Anspruch auf
Pflegegeld“. Abs 4 „Der Karenzurlaub darf frühestens vier Wochen nach der Stellung des Ansuchens beginnen, sofern nicht
besondere Gründe für einen früheren Beginn vorliegen.“

**§ 85 G-VBG:** Abs 1 „für die Dauer von mindestens drei Monaten bis zu einem Jahr vereinbart werden, wenn a) das
Dienstverhältnis ununterbrochen ein Jahr gedauert hat“ und „Ein neuerlicher Bildungskarenzurlaub kann frühestens nach dem
Ablauf von vier Jahren ab dem Antritt des letzten Bildungskarenzurlaubes begonnen werden.“ Abs 5 „In diesem Fall muss die
Bildungsteilzeit mindestens vier Monate betragen und darf das zweifache Ausmaß des nichtausgeschöpften Teils des
Bildungskarenzurlaubes nicht übersteigen.“

**§ 86 G-VBG:** Abs 2 „Die Zeit eines Karenzurlaubes nach dem Tiroler Mutterschutzgesetz 2005 bzw. dem Mutterschutzgesetz
1979 oder dem Tiroler Eltern-Karenzurlaubsgesetz 2005 bleibt für Rechte, die von der Dauer des Dienstverhältnisses
abhängen, wirksam.“ Abs 3 „wird mit dem Tag des Wiederantrittes des Dienstes zur Hälfte für die Vorrückung wirksam.“
Abs 4 lit b Höchstausmaße „höchstens drei Jahre“, „insgesamt höchstens fünf Jahre“, „höchstens zehn Jahre.“

**§ 87 Abs 1 G-VBG:** „Mit dem Antritt eines die Dauer von sechs Monaten übersteigenden Karenzurlaubes ist, wenn
gesetzlich nichts anderes bestimmt ist, die Abberufung des Vertragsbediensteten von seinem Arbeitsplatz verbunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gesucht am 25. Dezember 2026 in den Rechtssätzen (Norm) und in den Entscheidungstexten (Volltext ‚Gemeinde-Vertragsbedienstetengesetz‘
und Tirol) von Justiz, VwGH, VfGH und LVwG. Keine der gefundenen Entscheidungen legt die §§ 83 bis 87 aus.

## Persönlicher Geltungsbereich

Für Gesundheits- und Sozialbetreuungsberufe nach § 115 kommen §§ 139 und 140 hinzu (Erfahrungszeit, gleichwertiger
Arbeitsplatz); sie sind nicht modelliert.

## Geltungsbeginn

§ 83 rechnet ab 1. Jänner 2019, § 84 ab 1. August 2024, § 85 ab 1. September 2026, §§ 86 und 87 ab 1. Jänner 2021; davor
gibt die Funktion mit Stichtag `none`.

## Befunde

* **Die Zehn-Jahres-Grenze rundet auf das Monatsende auf (`ende_am_monatsende`):** Der Urlaub endet nicht an dem Tag, an dem
  die zehn Jahre erreicht sind, sondern am letzten Tag dieses Monats.
* **Nicht verbrauchte Bildungskarenz wird zweifach in Teilzeit getauscht (`bildungsteilzeit_grenze`):** Bei acht
  verbrauchten Monaten bleiben vier und damit höchstens acht Monate Teilzeit; bei elf verbrauchten Monaten sind es nur zwei
  und eine Teilzeit (mindestens vier) scheidet aus.

## Nicht modelliert

* § 83 Abs 1 (Ermessen), Abs 2 (Funktionen in zwischenstaatlichen Einrichtungen und Hochschulen), Abs 3 Satz 2
  (Anrechnung früherer Karenzen: in `erreichtAm` enthalten), Abs 4 lit a im Einzelnen (Eingabe).
* § 84 Abs 2 im Einzelnen (Schulalter: als Wertung `beansprucht`), Abs 3, 5 und 6.
* § 85 Abs 2 bis 4 (Unwirksamkeit bei Mutterschutz und Präsenzdienst, sonstige Bezüge, Aufzahlung zur Weiterbildungsbeihilfe) und die Schriftform der Vereinbarung nach Abs 1.
* § 86 Abs 4 lit a, § 86 Abs 5 im Einzelnen (Anrechnung berücksichtigter Zeiten: `schonAngerechnet`), § 87 Abs 2 (Arbeitsplatz
  nach Elternkarenz).
-/

-- Modultabelle: §§ 83 Abs 3 und 4, 84 Abs 1 und 4, 85 Abs 1 und 5, 86 Abs 2 bis 4, 87 Abs 1 G-VBG 2012 (Tirol) | `ende_am_monatsende`, `bildungsteilzeit_grenze`, `anrechnung_hoechstens_dauer`

namespace AustrianLawLean.TirGVBG.Karenz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## § 83: Zehn Jahre -/

/-- § 83 Abs 3 und 4: Spätestes Ende nach der Höchstdauer. `erreichtAm`: Tag, an dem mit früheren Karenzurlauben zehn Jahre
erreicht sind; `ausgenommen`: Karenz nach Abs 4 (Kinderbetreuung bis zur Schulpflicht, Rechtsanspruch, kraft Gesetzes).
`none`: keine Grenze oder Stichtag vor dem 1. Jänner 2019. -/
def hoechstende (stichtag erreichtAm : Datum) (ausgenommen : Bool) : Option Datum :=
  if Datum.lt stichtag ⟨2019, 1, 1⟩ || ausgenommen then none
  else some ⟨erreichtAm.jahr, erreichtAm.monat, Datum.tageImMonat erreichtAm.jahr erreichtAm.monat⟩

/-! ## § 84: Pflege -/

/-- § 84 Abs 1: Pflegefall. -/
inductive Pflege where
  /-- lit a: behindertes Kind im Haushalt mit erhöhter Familienbeihilfe; `beansprucht`: die Arbeitskraft ist im Sinn des
  Abs 2 gänzlich beansprucht. -/
  | behindertesKind (geburt : Datum) (haushaltFbh : Bool) (beansprucht : Wertung)
  /-- lit b: naher Angehöriger, häusliche Pflege, gänzliche Beanspruchung; `stufe`: Pflegegeldstufe. -/
  | angehoeriger (stufe : Nat) (haeuslich : Bool) (beansprucht : Wertung)
  /-- lit c: demenziell erkrankter oder minderjähriger naher Angehöriger mit Pflegegeld. -/
  | demenzOderMinderjaehrig (stufe : Nat) (dementOderMinderjaehrig : Bool)
  deriving DecidableEq, Repr

/-- § 84 Abs 1: Anspruch auf Karenzurlaub. `none` vor dem 1. August 2024. -/
def pflegeKarenz (stichtag : Datum) : Pflege → Option Wertung
  | p =>
    if Datum.lt stichtag ⟨2024, 8, 1⟩ then none
    else some (match p with
      | .behindertesKind g h b => Wertung.und (Wertung.ofBool (h && Datum.lt stichtag (Datum.plusJahre g 40))) b
      | .angehoeriger s h b => Wertung.und (Wertung.ofBool (decide (3 ≤ s) && h)) b
      | .demenzOderMinderjaehrig s d => Wertung.ofBool (decide (1 ≤ s) && d))

/-- § 84 Abs 4: frühester Beginn vier Wochen nach dem Ansuchen. **Lesart**: vier Wochen sind 28 Tage; ein früherer Beginn
nur bei besonderen Gründen (Wertung). -/
def beginnZulaessig (ansuchen beginn : Datum) (besondereGruende : Wertung) : Wertung :=
  if Datum.le (Datum.plusTage ansuchen 28) beginn then .ja else besondereGruende

/-! ## § 85: Bildungskarenz -/

/-- § 85 Abs 1: Vereinbarung zulässig? `dienstMonate`: ununterbrochene Dauer; `dauerMonate`: vereinbarte Dauer;
`letzterAntritt`: Antritt des letzten Bildungskarenzurlaubs; `zusammenhang`: lit b; `interessen`: es stehen wichtige dienstliche
Interessen entgegen (lit c). `none` vor dem 1. September 2026. Am vierten Jahrestag des Antritts `offen`: Ob „nach dem
Ablauf von vier Jahren“ diesen Tag noch ausschließt (§ 902 Abs 2 ABGB), entscheidet das Modell nicht. -/
def bildungskarenz (beginn : Datum) (dienstMonate dauerMonate : Nat) (letzterAntritt : Option Datum)
    (zusammenhang interessen : Wertung) : Option Wertung :=
  if Datum.lt beginn ⟨2026, 9, 1⟩ then none
  else some (Wertung.und (Wertung.ofBool (decide (12 ≤ dienstMonate) && decide (3 ≤ dauerMonate) && decide (dauerMonate ≤ 12)))
    (Wertung.und (match letzterAntritt with
        | none => .ja
        | some a =>
          if Datum.lt beginn (Datum.plusJahre a 4) then .nein
          else if Datum.lt (Datum.plusJahre a 4) beginn then .ja else .offen)
      (Wertung.und zusammenhang (Wertung.nicht interessen))))

/-- § 85 Abs 5: Mögliche Monate Bildungsteilzeit nach `verbraucht` Monaten Bildungskarenz als (mindestens, höchstens).
`restMonate`: verbleibende Monate der vierjährigen Frist des Abs 1. Der Wechsel ist einmalig und braucht eine Vereinbarung.
`none`: vor dem 1. September 2026, ohne begonnene Bildungskarenz oder wenn keine vier Monate möglich sind.
**Lesart**: Die restliche Dauer der Frist begrenzt auch die Länge der Teilzeit. -/
def bildungsteilzeit (stichtag : Datum) (verbraucht restMonate : Nat) : Option (Nat × Nat) :=
  if Datum.lt stichtag ⟨2026, 9, 1⟩ ∨ verbraucht = 0 ∨ 12 ≤ verbraucht ∨ min (2 * (12 - verbraucht)) restMonate < 4 then none
  else some (4, min (2 * (12 - verbraucht)) restMonate)

/-! ## § 86: Anrechnung -/

/-- § 86 Abs 2 bis 4: Art des Karenzurlaubs für die Anrechnung. -/
inductive Anrechnungsart where
  /-- Abs 2: nach dem Mutterschutz- oder Eltern-Karenzurlaubsgesetz. -/
  | elternKarenz
  /-- Abs 3: Kinderbetreuung (§ 83 Abs 4 lit a) oder Pflege (§ 84): zur Hälfte für die Vorrückung. -/
  | kindOderPflege
  /-- Abs 4 lit b Z 1: Ausbildung für die Verwendung. -/
  | ausbildung
  /-- Abs 4 lit b Z 2: Entwicklungshilfe, EU-Partnerschaftsprojekt, andere Gebietskörperschaft. -/
  | partnerschaft
  /-- Abs 4 lit b Z 3: EU- oder zwischenstaatliche Einrichtung. -/
  | zwischenstaatlich
  /-- Abs 1: alle übrigen. Karenzurlaube kraft Gesetzes (Abs 4 lit a) sind nicht erfasst. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 86: Für die Vorrückung wirksame Tage, hier in halben Tagen (Abs 3: Hälfte). Jahre mit 365 Tagen (**Annahme**, das Gesetz sagt Jahre). `schonAngerechnet` (Abs 5): alle berücksichtigten Zeiten
früherer Karenzurlaube, außer solchen, die kraft Gesetzes eintraten oder auf die ein Rechtsanspruch bestand.
`none` vor dem 1. Jänner 2021. -/
def vorrueckungHalbeTage (stichtag : Datum) (art : Anrechnungsart) (tage schonAngerechnet : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2021, 1, 1⟩ then none
  else some (match art with
    | .elternKarenz => 2 * tage
    | .kindOderPflege => tage
    | .ausbildung => 2 * min tage (3 * 365 - schonAngerechnet)
    | .partnerschaft => 2 * min tage (5 * 365 - schonAngerechnet)
    | .zwischenstaatlich => 2 * min tage (10 * 365 - schonAngerechnet)
    | .sonst => 0)

/-! ## § 87: Arbeitsplatz -/

/-- § 87 Abs 1: Abberufung vom Arbeitsplatz. `gesamtMonate`: Dauer dieser Karenz und der Karenzzeiten der letzten zwölf
Monate vor Antritt, erst zusammengezählt und dann in angefangenen Monaten (sechs Monate und ein Tag sind 7). `anderes`: gesetzlich ist anderes bestimmt. `none` vor dem 1. Jänner 2021. -/
def abberufung (stichtag : Datum) (gesamtMonate : Nat) (anderes : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2021, 1, 1⟩ then none
  else some (decide (6 < gesamtMonate) && !anderes)

/-! ## Sätze -/

/-- Das Höchstende ist der letzte Tag des Monats, in dem die zehn Jahre erreicht sind. -/
theorem ende_am_monatsende :
    hoechstende ⟨2026, 1, 1⟩ ⟨2027, 2, 3⟩ false = some ⟨2027, 2, 28⟩ ∧
      hoechstende ⟨2026, 1, 1⟩ ⟨2028, 2, 3⟩ false = some ⟨2028, 2, 29⟩ ∧
      hoechstende ⟨2026, 1, 1⟩ ⟨2027, 4, 30⟩ false = some ⟨2027, 4, 30⟩ ∧
      hoechstende ⟨2026, 1, 1⟩ ⟨2027, 2, 3⟩ true = none ∧ hoechstende ⟨2018, 12, 31⟩ ⟨2027, 2, 3⟩ false = none := by decide

/-- Ab dem vierzigsten Geburtstag des Kindes und unter Stufe 3 (ohne Demenz oder Minderjährigkeit) gibt es keinen
Anspruch. -/
theorem pflege_grenzen :
    pflegeKarenz ⟨2026, 6, 14⟩ (.behindertesKind ⟨1986, 6, 15⟩ true .ja) = some .ja ∧
      pflegeKarenz ⟨2026, 6, 15⟩ (.behindertesKind ⟨1986, 6, 15⟩ true .ja) = some .nein ∧
      pflegeKarenz ⟨2026, 6, 15⟩ (.angehoeriger 3 true .ja) = some .ja ∧
      pflegeKarenz ⟨2026, 6, 15⟩ (.angehoeriger 2 true .ja) = some .nein ∧
      pflegeKarenz ⟨2026, 6, 15⟩ (.demenzOderMinderjaehrig 1 true) = some .ja ∧
      pflegeKarenz ⟨2026, 6, 15⟩ (.demenzOderMinderjaehrig 0 true) = some .nein ∧
      pflegeKarenz ⟨2024, 7, 31⟩ (.angehoeriger 5 true .ja) = none := by decide

example : beginnZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 29⟩ .nein = .ja ∧ beginnZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 28⟩ .nein = .nein ∧
    beginnZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ .offen = .offen := by decide

/-- Bildungskarenz: nach einem Jahr Dienst, drei bis zwölf Monate, erst vier Jahre nach Antritt des letzten. -/
theorem bildungskarenz_grenzen :
    bildungskarenz ⟨2026, 9, 1⟩ 12 3 none .ja .nein = some .ja ∧ bildungskarenz ⟨2026, 9, 1⟩ 11 3 none .ja .nein = some .nein ∧
      bildungskarenz ⟨2026, 9, 1⟩ 12 2 none .ja .nein = some .nein ∧ bildungskarenz ⟨2026, 9, 1⟩ 12 13 none .ja .nein = some .nein ∧
      bildungskarenz ⟨2026, 9, 1⟩ 60 6 (some ⟨2022, 8, 31⟩) .ja .nein = some .ja ∧
      bildungskarenz ⟨2026, 9, 1⟩ 60 6 (some ⟨2022, 9, 1⟩) .ja .nein = some .offen ∧
      bildungskarenz ⟨2026, 9, 1⟩ 60 6 (some ⟨2022, 9, 2⟩) .ja .nein = some .nein ∧
      bildungskarenz ⟨2026, 8, 31⟩ 60 6 none .ja .nein = none := by decide

/-- Nicht verbrauchte Monate werden in höchstens doppelt so viele Teilzeitmonate getauscht, sofern das mindestens vier sind. -/
theorem bildungsteilzeit_grenze :
    bildungsteilzeit ⟨2027, 6, 1⟩ 8 36 = some (4, 8) ∧ bildungsteilzeit ⟨2027, 6, 1⟩ 10 36 = some (4, 4) ∧
      bildungsteilzeit ⟨2027, 6, 1⟩ 11 36 = none ∧ bildungsteilzeit ⟨2027, 6, 1⟩ 12 36 = none ∧
      bildungsteilzeit ⟨2027, 6, 1⟩ 3 36 = some (4, 18) ∧ bildungsteilzeit ⟨2027, 6, 1⟩ 3 6 = some (4, 6) ∧
      bildungsteilzeit ⟨2027, 6, 1⟩ 3 3 = none ∧ bildungsteilzeit ⟨2027, 6, 1⟩ 0 48 = none ∧
      bildungsteilzeit ⟨2026, 8, 31⟩ 8 36 = none := by decide

/-- Was angerechnet wird, ist nie mehr als die Dauer des Urlaubs. -/
theorem anrechnung_hoechstens_dauer (stichtag : Datum) (art : Anrechnungsart) (tage v r : Nat)
    (h : vorrueckungHalbeTage stichtag art tage v = some r) : r ≤ 2 * tage := by
  unfold vorrueckungHalbeTage at h
  split at h
  · simp at h
  · injection h with h
    cases art <;> simp at h <;> omega

example : 2 * 100 ≤ 2 * 100 :=
  anrechnung_hoechstens_dauer ⟨2026, 1, 1⟩ .elternKarenz 100 0 200 (by decide)

example : vorrueckungHalbeTage ⟨2026, 1, 1⟩ .kindOderPflege 365 0 = some 365 ∧
    vorrueckungHalbeTage ⟨2026, 1, 1⟩ .ausbildung 2000 0 = some 2190 ∧
    vorrueckungHalbeTage ⟨2026, 1, 1⟩ .partnerschaft 2000 1000 = some 1650 ∧
    vorrueckungHalbeTage ⟨2026, 1, 1⟩ .zwischenstaatlich 100 3600 = some 100 ∧
    vorrueckungHalbeTage ⟨2026, 1, 1⟩ .sonst 100 0 = some 0 := by decide

example : abberufung ⟨2026, 1, 1⟩ 6 false = some false ∧ abberufung ⟨2026, 1, 1⟩ 7 false = some true ∧
    abberufung ⟨2026, 1, 1⟩ 7 true = some false := by decide

end AustrianLawLean.TirGVBG.Karenz
