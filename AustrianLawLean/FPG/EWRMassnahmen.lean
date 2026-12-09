import AustrianLawLean.FPG.Einreiseverbot
import AustrianLawLean.AVG.Fristen

/-!
# Ausweisung und Aufenthaltsverbot gegen EWR-Bürger (§§ 66, 67, 70 FPG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Fremdenpolizeigesetz 2005 (FPG) § 66 (`NOR40141265`), § 67 (`NOR40278251`), § 70 (`NOR40278253`). Eine Abfrage mit `--datum 2030-01-01` liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. Die geltenden Fassungen von §§ 67 und 70 stammen
aus dem Asyl- und Migrationspakt-Anpassungsgesetz (BGBl. I Nr. 39/2026, in Kraft seit 12. Juni 2026); für den Stichtag gibt es nur diese Fassung.

Zitate (gekürzt):
* **§ 66 Abs 1 FPG:** „EWR-Bürger, Schweizer Bürger und begünstigte Drittstaatsangehörige können ausgewiesen werden, wenn ihnen aus den Gründen des § 55 Abs. 3 NAG das unionsrechtliche Aufenthaltsrecht nicht oder nicht mehr zukommt, es sei denn, sie sind zur Arbeitssuche eingereist und können nachweisen, dass sie weiterhin Arbeit suchen und begründete Aussicht haben, eingestellt zu werden; oder sie bereits das
  Daueraufenthaltsrecht (§§ 53a, 54a NAG) erworben haben; im letzteren Fall ist eine Ausweisung nur zulässig, wenn ihr Aufenthalt eine schwerwiegende Gefahr für die öffentliche Ordnung oder Sicherheit darstellt.“
* **§ 66 Abs 3 FPG:** „Die Erlassung einer Ausweisung gegen EWR-Bürger, Schweizer Bürger oder begünstigte Drittstaatsangehörige, die ihren Aufenthalt seit zehn Jahren im Bundesgebiet hatten, ist dann zulässig, wenn aufgrund des persönlichen Verhaltens des Fremden davon ausgegangen werden kann, dass die öffentliche Sicherheit der Republik Österreich durch seinen Verbleib im Bundesgebiet nachhaltig und maßgeblich gefährdet würde.
  Dasselbe gilt für Minderjährige, es sei denn, die Ausweisung wäre zum Wohl des Kindes notwendig […].“
* **§ 67 Abs 1 FPG** (Sätze 1 bis 4): „Die Erlassung eines Aufenthaltsverbotes gegen unionsrechtlich aufenthaltsberechtigte EWR-Bürger, Schweizer Bürger oder begünstigte Drittstaatsangehörige ist zulässig, wenn auf Grund ihres persönlichen Verhaltens die öffentliche Ordnung oder Sicherheit gefährdet ist. Das persönliche Verhalten muss eine tatsächliche, gegenwärtige und erhebliche Gefahr darstellen, die ein
  Grundinteresse der Gesellschaft berührt. Strafrechtliche Verurteilungen allein können nicht ohne weiteres diese Maßnahmen begründen. Vom Einzelfall losgelöste oder auf Generalprävention verweisende Begründungen sind nicht zulässig.“ Satz 5 und 6 entsprechen § 66 Abs 3.
* **§ 67 Abs 2 FPG:** „Ein Aufenthaltsverbot kann, vorbehaltlich des Abs. 3, für die Dauer von höchstens zehn Jahren erlassen werden.“
* **§ 67 Abs 3 FPG** (Einleitung und Z 1 gekürzt): „Ein Aufenthaltsverbot kann unbefristet erlassen werden, wenn insbesondere 1. der EWR-Bürger, Schweizer Bürger oder begünstigte Drittstaatsangehörige von einem Gericht zu einer unbedingten Freiheitsstrafe von mehr als fünf Jahren rechtskräftig verurteilt worden ist; 2. […] 3. […] oder 4. […].“
* **§ 67 Abs 4 FPG:** „Bei der Festsetzung der Gültigkeitsdauer des Aufenthaltsverbotes ist auf die für seine Erlassung maßgeblichen Umstände Bedacht zu nehmen. Die Frist des Aufenthaltsverbotes beginnt mit Ablauf des Tages der Ausreise.“
* **§ 70 Abs 1 FPG:** „Die Ausweisung und das Aufenthaltsverbot werden spätestens mit Eintritt der Rechtskraft durchsetzbar; der EWR-Bürger, Schweizer Bürger oder begünstigte Drittstaatsangehörige hat dann unverzüglich auszureisen und seinen Aufenthalt im Bundesgebiet tatsächlich und wirksam zu beenden. Der Eintritt der Durchsetzbarkeit ist für die Dauer eines Freiheitsentzuges aufgeschoben, auf den wegen einer mit Strafe bedrohten Handlung erkannt wurde.“
* **§ 70 Abs 3 FPG:** „EWR-Bürgern, Schweizer Bürgern und begünstigten Drittstaatsangehörigen ist bei der Erlassung einer Ausweisung oder eines Aufenthaltsverbotes von Amts wegen ein Durchsetzungsaufschub von einem Monat zu erteilen, es sei denn, die sofortige Ausreise wäre im Interesse der öffentlichen Ordnung oder Sicherheit erforderlich.“
* **§ 70 Abs 4 FPG:** „Der Durchsetzungsaufschub ist zu widerrufen, wenn 1. nachträglich Tatsachen bekannt werden, die dessen Versagung gerechtfertigt hätten; 2. die Gründe für die Erteilung weggefallen sind oder 3. der EWR-Bürger, Schweizer Bürger oder begünstigte Drittstaatsangehörige während seines weiteren Aufenthaltes im Bundesgebiet ein Verhalten setzt, das die sofortige Ausreise aus Gründen der öffentlichen Ordnung und Sicherheit gebietet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FPG 2005 §67" --gericht Vwgh --text` (die ersten zehn Rechtssätze).
* **VwGH Ra 2026/21/0098 (ECLI:AT:VWGH:2026:RA2026210098.L01, Stammrechtssatz):** „Für die Frage, ob ein Aufenthaltsverbot erlassen werden darf, ist vom VwG auf den Zeitpunkt seiner Durchsetzbarkeit abzustellen“; „Gemäß § 70 Abs. 1 zweiter Satz FrPolG 2005 ist der Eintritt der Durchsetzbarkeit eines Aufenthaltsverbotes aber für die Dauer eines Freiheitsentzuges aufgeschoben, auf den wegen einer mit Strafe bedrohten
  Handlung erkannt wurde.“ Das Modell trägt den zweiten Satz als `durchsetzbarAb` ein.
* **VwGH Ra 2024/21/0143 (ECLI:AT:VWGH:2026:RA2024210143.L01):** Es ist zulässig, ein Verhalten, das noch nicht zu einer Bestrafung geführt hat, selbständig zu prüfen. Das Modell: Die Gefahr ist Parameter (`einfacheGefahr`), nicht an Verurteilungen geknüpft.
* **VwGH Ra 2026/21/0045 (ECLI:AT:VWGH:2026:RA2026210045.L03, Stammrechtssatz):** „Eine Abänderung der verhängten Rückkehrentscheidung und des Einreiseverbotes in eine Ausweisung (bzw. ein Aufenthaltsverbot) kommt nicht in Betracht“ (keine „Austauschbarkeit“): Das Modell trennt deshalb `FPG.Rueckkehr` und `FPG.EWRMassnahmen`.

## Modellannahmen (Lesart)

* **Die Gefahrenstufen sind getrennte Parameter.** Die einfache Gefahr (tatsächlich, gegenwärtig, erheblich, Grundinteresse; § 67 Abs 1), die schwerwiegende Gefahr (Daueraufenthalt, § 66 Abs 1) und die nachhaltige und maßgebliche Gefährdung der öffentlichen Sicherheit der Republik (zehn Jahre und Minderjährige, § 66 Abs 3, § 67 Abs 1) sind Wertungen; das Modell setzt keine Rangfolge zwischen ihnen voraus und
  verlangt die jeweils einschlägige.
* **Die Schranken gelten kumulativ (Lesart).** § 66 Abs 3 sagt „ist dann zulässig, wenn“; das Modell liest das als zusätzliche Voraussetzung für zehn Jahre Aufenthalt und Minderjährige (also zusätzlich zu den Voraussetzungen des Abs 1), ebenso der Daueraufenthalt (zusätzlich schwerwiegende Gefahr).
* **Generalprävention (§ 67 Abs 1 Satz 4)** ist ausdrücklich „nicht zulässig“: Wird die Maßnahme nur auf Generalprävention oder vom Einzelfall losgelöst begründet, ist sie unzulässig (`generalpraevention`). Dass Verurteilungen „allein“ nicht „ohne weiteres“ genügen (Satz 3), ist eine Wertung und kein Ausschluss und bleibt außerhalb des Modells.
* **Strafdauer.** „Mehr als fünf Jahre“ vergleicht das Modell mit `Einreiseverbot.Strafdauer` lexikographisch (`⟨60, 0⟩ < dauer`). Das Aufrufende gibt die Dauer normalisiert an (Tage unter 30).
* **Das Aufenthaltsverbot knüpft nicht an das Fehlen des Aufenthaltsrechts an.** § 67 Abs 1 setzt die Gefährdung durch persönliches Verhalten voraus und gilt gerade gegenüber „unionsrechtlich aufenthaltsberechtigten“ Personen; `aufenthaltsverbot` liest deshalb `aufenthaltsrechtFehlt` nicht (anders als `ausweisung`, die nach § 66 ein fehlendes Aufenthaltsrecht verlangt). Der Daueraufenthalt (`daueraufenthalt`) wirkt nur bei der Ausweisung (§ 66 Abs 1); für das Aufenthaltsverbot nennt § 67 Abs 1 diese Stufe nicht.
* **Ein Monat Durchsetzungsaufschub.** Der Zeitpunkt, ab dem der Monat läuft, ist im Gesetz nicht bestimmt; das Modell lässt ihn als Parameter (`beginn`; Erlassung oder Durchsetzbarkeit ist Lesart des Aufrufs) und rechnet das Ende mit `Grundlagen.Datum.plusMonate` (Klemmregel). Eine Verschiebung auf einen Werktag nach § 33 Abs 2 AVG nimmt das Modell nicht vor.
* **Beginn des Aufenthaltsverbots.** „Mit Ablauf des Tages der Ausreise“: der Tag danach ist der erste Tag; das Ende nach `n` Jahren ist `Einreiseverbot.verbotEnde` (Lesart).

## Befunde

* **Ein Aufenthaltsverbot setzt immer eine Gefahr voraus (`ohne_gefahr_unzulaessig`).** Wer zehn Jahre im Bundesgebiet war, kann nur bei nachhaltiger und maßgeblicher Gefährdung ausgewiesen oder mit einem Aufenthaltsverbot belegt werden (`zehn_jahre_braucht_nachhaltige`); dasselbe gilt für Minderjährige, ausgenommen die Maßnahme ist zum Wohl des Kindes notwendig (`minderjaehrig_wie_zehn_jahre`, `kindeswohl_hebt_auf`).
* **Mit Daueraufenthalt nur bei schwerwiegender Gefahr ausgewiesen (`daueraufenthalt_braucht_schwerwiegende`).** Wer zur Arbeitssuche eingereist ist und weiter Arbeit sucht, kann nicht ausgewiesen werden (`arbeitssuche_nicht_ausweisbar`).
* **Das Aufenthaltsverbot kann höchstens zehn Jahre, nur in den Fällen des Abs 3 unbefristet gelten (`hoechstens_zehn_jahre`, `unbefristet_nur_mit_abs3`).**
* **Der Durchsetzungsaufschub von einem Monat (`aufschub_ein_monat`)** endet bei Beginn am 31. Jänner 2027 am 28. Februar 2027; ohne Aufschub bei erforderlicher sofortiger Ausreise (`sofortige_ausreise_kein_aufschub`).
* **Die Durchsetzbarkeit wird für die Dauer des Freiheitsentzugs aufgeschoben (`durchsetzbarAb_nie_vor_rechtskraft`).**

## Nicht modelliert

* Der Inhalt von § 55 Abs 3 NAG (Gründe des Wegfalls), das Daueraufenthaltsrecht (§§ 53a, 54a NAG) selbst, Abs 2 des § 66 (Interessenabwägung nach Alter, Gesundheit, Integration, Bindung zum Herkunftsstaat), die Z 2 bis 4 des § 67 Abs 3 im Einzelnen, § 67 Abs 5 (aufgehoben), die aufschiebende Wirkung (siehe `BFAVG.Beschwerde`, § 18 Abs 5 und 6 BFA-VG), die Erlöschensgründe, der Widerruf im Einzelnen und die Zuständigkeit des Bundesamts.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FPG.EWRMassnahmen

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.FPG.Einreiseverbot (Strafdauer Hoechst)

/-- Die Maßnahme. -/
inductive Massnahme where
  | ausweisung
  | aufenthaltsverbot
  deriving DecidableEq, Repr

/-- Der Sachverhalt eines EWR-Bürgers, Schweizer Bürgers oder begünstigten Drittstaatsangehörigen. -/
structure Sachverhalt where
  /-- § 66 Abs 1: Das unionsrechtliche Aufenthaltsrecht kommt aus den Gründen des § 55 Abs 3 NAG nicht oder nicht mehr zu. -/
  aufenthaltsrechtFehlt : Bool
  /-- § 66 Abs 1: zur Arbeitssuche eingereist, weiterhin Arbeit gesucht und begründete Aussicht auf Einstellung, nachgewiesen. -/
  arbeitssucheNachgewiesen : Bool
  /-- § 66 Abs 1: Daueraufenthaltsrecht (§§ 53a, 54a NAG) erworben. -/
  daueraufenthalt : Bool
  /-- § 66 Abs 3 und § 67 Abs 1: Aufenthalt seit zehn Jahren im Bundesgebiet. -/
  zehnJahre : Bool
  /-- § 66 Abs 3 Satz 2 und § 67 Abs 1: minderjährig. -/
  minderjaehrig : Bool
  /-- Die Maßnahme ist zum Wohl des Kindes (Übereinkommen über die Rechte des Kindes) notwendig. -/
  kindeswohlNotwendig : Bool
  /-- § 67 Abs 1: tatsächliche, gegenwärtige, erhebliche Gefahr, die ein Grundinteresse der Gesellschaft berührt. -/
  einfacheGefahr : Bool
  /-- § 66 Abs 1: schwerwiegende Gefahr für die öffentliche Ordnung oder Sicherheit. -/
  schwerwiegendeGefahr : Bool
  /-- § 66 Abs 3 und § 67 Abs 1: öffentliche Sicherheit der Republik durch den Verbleib nachhaltig und maßgeblich gefährdet. -/
  nachhaltigeGefahr : Bool
  /-- § 67 Abs 1 Satz 4: Die Maßnahme wird nur vom Einzelfall losgelöst oder mit Generalprävention begründet. -/
  generalpraevention : Bool

/-- Warum die Maßnahme nicht zulässig ist. -/
inductive Hindernis where
  /-- § 66 Abs 1: Aufenthaltsrecht besteht aus den Gründen des § 55 Abs 3 NAG. -/
  | aufenthaltsrechtBesteht
  /-- § 66 Abs 1: Arbeitssuche nachgewiesen. -/
  | arbeitssuche
  /-- § 66 Abs 1: Daueraufenthalt ohne schwerwiegende Gefahr. -/
  | daueraufenthaltOhneSchwerwiegende
  /-- § 66 Abs 3, § 67 Abs 1: zehn Jahre ohne nachhaltige und maßgebliche Gefährdung. -/
  | zehnJahreOhneNachhaltige
  /-- § 66 Abs 3 Satz 2, § 67 Abs 1: minderjährig ohne nachhaltige Gefährdung und ohne Kindeswohl. -/
  | minderjaehrigOhneNachhaltige
  /-- § 67 Abs 1: keine tatsächliche, gegenwärtige, erhebliche Gefahr. -/
  | keineGefahr
  /-- § 67 Abs 1 Satz 4. -/
  | generalpraevention
  deriving DecidableEq, Repr

/-- Zulässig oder mit Hindernis (Rechtsfolge als Typ, nicht als Bool). -/
inductive Ergebnis where
  | zulaessig
  | unzulaessig (grund : Hindernis)
  deriving DecidableEq, Repr

/-- Die erhöhte Schwelle des § 66 Abs 3 und § 67 Abs 1: zehn Jahre, oder minderjährig ohne notwendiges Kindeswohl. -/
def erhoehteSchwelle (s : Sachverhalt) : Bool := s.zehnJahre || (s.minderjaehrig && !s.kindeswohlNotwendig)

/-- § 66: Ausweisung. -/
def ausweisung (s : Sachverhalt) : Ergebnis :=
  if s.arbeitssucheNachgewiesen then .unzulaessig .arbeitssuche
  else if !s.aufenthaltsrechtFehlt then .unzulaessig .aufenthaltsrechtBesteht
  else if s.daueraufenthalt && !s.schwerwiegendeGefahr then .unzulaessig .daueraufenthaltOhneSchwerwiegende
  else if s.zehnJahre && !s.nachhaltigeGefahr then .unzulaessig .zehnJahreOhneNachhaltige
  else if s.minderjaehrig && !s.kindeswohlNotwendig && !s.nachhaltigeGefahr then .unzulaessig .minderjaehrigOhneNachhaltige
  else .zulaessig

/-- § 67 Abs 1: Aufenthaltsverbot. -/
def aufenthaltsverbot (s : Sachverhalt) : Ergebnis :=
  if s.generalpraevention then .unzulaessig .generalpraevention
  else if !s.einfacheGefahr then .unzulaessig .keineGefahr
  else if s.zehnJahre && !s.nachhaltigeGefahr then .unzulaessig .zehnJahreOhneNachhaltige
  else if s.minderjaehrig && !s.kindeswohlNotwendig && !s.nachhaltigeGefahr then .unzulaessig .minderjaehrigOhneNachhaltige
  else .zulaessig

/-- Beide Maßnahmen zusammen. -/
def pruefe : Massnahme → Sachverhalt → Ergebnis
  | .ausweisung => ausweisung
  | .aufenthaltsverbot => aufenthaltsverbot

/-- § 67 Abs 1 Satz 1 und 2: Ohne Gefahr kein Aufenthaltsverbot. -/
theorem ohne_gefahr_unzulaessig (s : Sachverhalt) (h : s.einfacheGefahr = false) : aufenthaltsverbot s ≠ .zulaessig := by
  unfold aufenthaltsverbot
  cases s.generalpraevention <;> simp [h]

/-- § 66 Abs 3 und § 67 Abs 1: Zehn Jahre Aufenthalt, Ausweisung wie Aufenthaltsverbot nur bei nachhaltiger und maßgeblicher Gefährdung. -/
theorem zehn_jahre_braucht_nachhaltige (m : Massnahme) (s : Sachverhalt) (h10 : s.zehnJahre = true) (hz : pruefe m s = .zulaessig) :
    s.nachhaltigeGefahr = true := by
  cases m <;> simp only [pruefe, ausweisung, aufenthaltsverbot] at hz <;> (repeat' split at hz) <;> simp_all

/-- Dasselbe für Minderjährige, wenn die Maßnahme nicht zum Wohl des Kindes notwendig ist. -/
theorem minderjaehrig_wie_zehn_jahre (m : Massnahme) (s : Sachverhalt) (hm : s.minderjaehrig = true) (hk : s.kindeswohlNotwendig = false)
    (hz : pruefe m s = .zulaessig) : s.nachhaltigeGefahr = true := by
  cases m <;> simp only [pruefe, ausweisung, aufenthaltsverbot] at hz <;> (repeat' split at hz) <;> simp_all

/-- Notwendig zum Wohl des Kindes: Dann gilt für Minderjährige die erhöhte Schwelle nicht. -/
theorem kindeswohl_hebt_auf (s : Sachverhalt) (hm : s.minderjaehrig = true) (hk : s.kindeswohlNotwendig = true) (h10 : s.zehnJahre = false) :
    erhoehteSchwelle s = false := by
  simp [erhoehteSchwelle, hm, hk, h10]

/-- § 66 Abs 1: Mit Daueraufenthalt nur bei schwerwiegender Gefahr. -/
theorem daueraufenthalt_braucht_schwerwiegende (s : Sachverhalt) (hd : s.daueraufenthalt = true) (hz : ausweisung s = .zulaessig) :
    s.schwerwiegendeGefahr = true := by
  unfold ausweisung at hz
  (repeat' split at hz) <;> simp_all

/-- § 66 Abs 1: Wer zur Arbeitssuche eingereist ist und nachweisbar weiter Arbeit sucht, wird nicht ausgewiesen. -/
theorem arbeitssuche_nicht_ausweisbar (s : Sachverhalt) (h : s.arbeitssucheNachgewiesen = true) : ausweisung s = .unzulaessig .arbeitssuche := by
  simp [ausweisung, h]

/-! ## Dauer des Aufenthaltsverbots (§ 67 Abs 2 bis 4) -/

/-- § 67 Abs 3 Z 1: unbedingte Freiheitsstrafe von mehr als fünf Jahren. -/
def abs3Z1 (unbedingt : Bool) (dauer : Strafdauer) : Bool := unbedingt && Strafdauer.lt ⟨60, 0⟩ dauer

/-- Höchstmaß der Dauer: zehn Jahre (Abs 2), unbefristet nur in den Fällen des Abs 3 (Z 1 bis 4, `abs3Fall`). -/
def hoechstdauer (abs3Fall : Bool) : Hoechst := if abs3Fall then .unbefristet else .jahre 10

theorem hoechstens_zehn_jahre : hoechstdauer false = .jahre 10 := rfl

theorem unbefristet_nur_mit_abs3 (b : Bool) (h : hoechstdauer b = .unbefristet) : b = true := by
  cases b <;> simp_all [hoechstdauer]

/-- Z 1: fünf Jahre genügen nicht, fünf Jahre und ein Tag schon. -/
theorem ueber_fuenf_jahre : abs3Z1 true ⟨60, 0⟩ = false ∧ abs3Z1 true ⟨60, 1⟩ = true ∧ abs3Z1 false ⟨100, 0⟩ = false := by decide

/-! ## Durchsetzbarkeit und Durchsetzungsaufschub (§ 70) -/

/-- § 70 Abs 1: Durchsetzbar spätestens mit Rechtskraft, aufgeschoben für die Dauer eines Freiheitsentzugs (Ende des Freiheitsentzugs `entlassung`, falls später). -/
def durchsetzbarAb (rechtskraft : Tag) (entlassung : Option Tag) : Tag :=
  match entlassung with
  | none => rechtskraft
  | some e => max rechtskraft e

theorem durchsetzbarAb_nie_vor_rechtskraft (r : Tag) (e : Option Tag) : r ≤ durchsetzbarAb r e := by
  unfold durchsetzbarAb
  cases e with
  | none => exact Nat.le_refl r
  | some e => exact Nat.le_max_left r e

/-- Rechtsfolge des Abs 3: Aufschub bis zu einem Tag (Ende des Monats) oder keiner (sofortige Ausreise erforderlich). -/
inductive Aufschub where
  | keiner
  | bis (ende : Tag)
  deriving DecidableEq, Repr

/-- § 70 Abs 3: Ein Monat von Amts wegen, außer die sofortige Ausreise ist im Interesse der öffentlichen Ordnung oder Sicherheit erforderlich. -/
def durchsetzungsaufschub (beginn : Datum) (sofortigeAusreiseErforderlich : Bool) : Aufschub :=
  if sofortigeAusreiseErforderlich then .keiner else .bis (plusMonate beginn 1).toTag

theorem sofortige_ausreise_kein_aufschub (b : Datum) : durchsetzungsaufschub b true = .keiner := by
  simp [durchsetzungsaufschub]

theorem aufschub_ein_monat : durchsetzungsaufschub ⟨2027, 1, 31⟩ false = .bis (tagNr 2027 2 28) := by decide

/-- § 70 Abs 4: Widerruf, wenn eine der drei Voraussetzungen vorliegt. -/
def widerrufen (versagungsgrundBekannt gruendeWeggefallen verhaltenGebietetAusreise : Bool) : Bool :=
  versagungsgrundBekannt || gruendeWeggefallen || verhaltenGebietetAusreise

/-! ## Beispiele (Nicht-Leerheit: jeder Ausgang kommt vor) -/

def leer : Sachverhalt := ⟨true, false, false, false, false, false, true, false, false, false⟩

example : ausweisung leer = .zulaessig := by decide
example : ausweisung { leer with aufenthaltsrechtFehlt := false } = .unzulaessig .aufenthaltsrechtBesteht := by decide
example : ausweisung { leer with arbeitssucheNachgewiesen := true } = .unzulaessig .arbeitssuche := by decide
example : ausweisung { leer with daueraufenthalt := true } = .unzulaessig .daueraufenthaltOhneSchwerwiegende := by decide
example : ausweisung { leer with daueraufenthalt := true, schwerwiegendeGefahr := true } = .zulaessig := by decide
example : ausweisung { leer with zehnJahre := true } = .unzulaessig .zehnJahreOhneNachhaltige := by decide
example : ausweisung { leer with minderjaehrig := true } = .unzulaessig .minderjaehrigOhneNachhaltige := by decide
example : ausweisung { leer with minderjaehrig := true, kindeswohlNotwendig := true } = .zulaessig := by decide
example : aufenthaltsverbot leer = .zulaessig := by decide
example : aufenthaltsverbot { leer with einfacheGefahr := false } = .unzulaessig .keineGefahr := by decide
example : aufenthaltsverbot { leer with generalpraevention := true } = .unzulaessig .generalpraevention := by decide
example : aufenthaltsverbot { leer with zehnJahre := true, nachhaltigeGefahr := true } = .zulaessig := by decide

end AustrianLawLean.FPG.EWRMassnahmen
