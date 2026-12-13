import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.SchPflG.Schulpflicht

/-!
# Wiener Kindergartengesetz: Gruppenarten, Aufnahme nach Alter und Leitungsstunden (§ 3 Abs 1 bis 3, § 3a Abs 4 und 5 WKGG)

Fassung: RIS, Fassung vom 13. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0. Wiener Kindergartengesetz – WKGG,
LGBl. für Wien Nr. 17/2003, zuletzt geändert durch LGBl. für Wien Nr. 26/2025 (Gesetzesnummer `20000263`): § 3
(`LWI40017500`, in dieser Fassung ab 16. Mai 2025), § 3a (`LWI40013484`, ab 30. April 2019). Die Rechtsprechungsdatenbank
führt das Gesetz unter der Bezeichnung `KindergartenG Wien 2019`.

Zitate:
* **§ 3 Abs 1 Z 1 WKGG:** „In einem Kindergarten können folgende Gruppen eingerichtet werden: a) Kleinkindergruppen für Kinder bis zum
  vollendeten 3. Lebensjahr, b) Kindergartengruppen für Kinder vom vollendeten 3. Lebensjahr bis zum Beginn der Schulpflicht, c)
  Hortgruppen für schulpflichtige Kinder, d) Familiengruppen für Kinder bis zum Beginn der Schulpflicht, e) Familiengruppen für 3 bis
  10jährige Kinder.“
* **§ 3 Abs 1 Z 2 lit a WKGG:** „Integrationsgruppen: Gruppen gemäß Z 1 lit. a bis c, in denen Kinder mit und ohne Behinderung gemeinsam
  betreut werden, wobei in Gruppen gemäß Z 1 lit. a zwei Kinder mit Behinderung und in Gruppen gemäß Z 1 lit. b und c drei bis sechs
  Kinder mit Behinderung integriert werden“
* **§ 3 Abs 1 Z 3 WKGG:** „Sofern es für das Kindeswohl und die bestmögliche Förderung und Entwicklung eines Kindes vorteilhaft ist,
  können in Gruppen gemäß Z 1 lit. b und e Kinder aufgenommen werden, welche innerhalb von 3 Monaten ab Aufnahme in die Gruppe das 3.
  Lebensjahr vollenden.“
* **§ 3 Abs 1 Z 4 WKGG (Satz 2):** „In der Unterstützungsbetreuung dürfen maximal fünf Kinder gleichzeitig betreut werden.“
* **§ 3 Abs 3 WKGG:** „Kinder sind Minderjährige von der Geburt bis zur Beendigung ihrer allgemeinen Schulpflicht.“
* **§ 3a Abs 4 WKGG:** „Für die Wahrnehmung der in Abs. 3 genannten Aufgaben hat die Trägerin oder der Träger des Kindergartens zu
  gewährleisten, dass der Leiterin oder dem Leiter pro Woche Arbeitsstunden zumindest in folgendem Ausmaß zur Verfügung stehen: 1. bei
  einer Kindergartengruppe 10 Stunden; 2. bei zwei Kindergartengruppen 15 Stunden; 3. bei drei Kindergartengruppen 25 Stunden; 4. bei
  vier Kindergartengruppen 30 Stunden; 5. ab fünf Kindergartengruppen 40 Stunden (Vollzeit).“
* **§ 3a Abs 5 WKGG:** „Übernimmt die Trägerin oder der Träger des Kindergartens Teile der in Abs. 3 genannten Aufgaben, so kann das in
  Abs. 4 genannte Zeitkontingent der Leiterin oder des Leiters um bis zu 30 % unterschritten werden. Ab sieben Gruppen ist jedenfalls
  eine Leiterin oder ein Leiter im Umfang einer Vollzeitanstellung erforderlich.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Schulpflicht (Beginn, Ende) kommt aus
`SchPflG.Schulpflicht` (§§ 2 und 3 SchPflG), das Lebensalter aus `Grundlagen.Lebensalter`.

## Rechtsprechung

Abgefragt am 13. Dezember 2026 im RIS: Justiz, VwGH, VfGH und Landesverwaltungsgerichte mit den Normen „Wiener Kindergartengesetz“ und
„WKGG“ (keine Treffer; die Rechtsprechungsdatenbank führt das Gesetz unter „KindergartenG Wien 2019“ und „KindergartenG Wr“). Mit
„KindergartenG Wien 2019“ gibt es beim VwGH einen Rechtssatz (zu § 14 Abs 2, siehe `WrKGG.Betrieb`), beim VfGH und den
Landesverwaltungsgerichten keinen. Zu § 3 und § 3a ist keine Entscheidung gefunden; die Modelle dieser Datei sind Gesetzeswortlaut.

## Befunde

* **Das Alter bestimmt die Gruppe (`regelAlter_kleinkind_kindergarten`):** Am Tag vor dem dritten Geburtstag ist das Kind für die
  Kleinkindergruppe passend, am dritten Geburtstag für die Kindergartengruppe, an keinem der beiden Tage für beide (geprüft an
  einem Kind; ein Satz für alle Kinder steht aus).
* **Frühaufnahme bis zu drei Monate vor dem dritten Geburtstag (`frueh_grenze`, `aufnahme_grenzen`):** Wer am 15. November 2026
  drei wird, kann am 15. August 2026 (drei Monate vorher) in eine Kindergartengruppe aufgenommen werden, am 14. August nicht; und
  nur, wenn es dem Kindeswohl vorteilhaft ist, eine Wertung, die das Modell offen lässt (`aufnahme_grenzen`); offen ist das Ergebnis nur in diesem Fall (`aufnahme_offen_nur_frueh`, für alle Gruppenarten und Daten).
* **Die Wertung entscheidet erst, wenn der Wortlaut sie braucht (`aufnahme_monoton_exakt`; ausgewiesen: Bauart der Funktion, mit
  den Sätzen aus `Grundlagen.WertungSchnittstelle`):** Steht aus dem Alter fest, dass die Aufnahme passt oder nicht passt, ist die
  Wertung gleichgültig (`aufnahme_alter_geht_vor`, zwei Beispiele; `aufnahme_offen_nur_frueh` allgemein).
* **Leitungsstunden: Sprung von vier auf fünf Gruppen, dann nichts mehr (`stunden_grenzen`, `stunden_monoton`):** 10, 15, 25, 30
  und ab fünf 40 Stunden je Woche; mehr Gruppen brauchen nie weniger Stunden.
* **Die Kürzung um 30 Prozent hat eine scharfe Grenze und entfällt ab sieben Gruppen (`kuerzung_grenzen`,
  `kuerzung_hoechstens_dreissig_prozent`, `ab_sieben_keine_kuerzung`):** Bei einer Gruppe genügen 7 statt 10 Stunden, bei zwei
  Gruppen 11 statt 15 (10,5 Stunden sind das Minimum), bei sechs Gruppen 28 statt 40, ab sieben Gruppen immer 40.

**Annahmen (Lesarten):** (1) „bis zum vollendeten 3. Lebensjahr“ (lit a) und „vom vollendeten 3. Lebensjahr“ (lit b) teilen die
Kinder am dritten Geburtstag: ab diesem Tag (Beginn des Geburtstags, § 903 Satz 1 ABGB, `Datum.vollendetAmAnfang`) gilt es als
vollendet. (2) „3 bis 10jährige“ (lit e) heißt: das dritte Lebensjahr vollendet, das elfte nicht. (3) „innerhalb von 3 Monaten ab
Aufnahme“: der dritte Geburtstag liegt spätestens an dem Tag, der nach Monaten (`Datum.plusMonate`) dem Aufnahmetag entspricht. (4)
Die Gruppenzahl in § 3a Abs 4 und Abs 5 Satz 2 (dort „Ab sieben Gruppen“) ist ein einziger Parameter, das Modell zählt also in beiden Absätzen gleich: Der Wortlaut sagt „Kindergartengruppe“, das ist begrifflich nur die Gruppe nach § 3
Abs 1 Z 1 lit b; ob auch Kleinkind-, Hort- und Familiengruppen mitzählen, entscheidet das Modell nicht. (5) Eine Stundenzahl ist
ganzzahlig; die Grenze von 30 Prozent wird durch Kreuzmultiplikation (`70 * Soll ≤ 100 * Ist`) geprüft.

## Nicht modelliert

Die Sonderform der Heilpädagogischen Gruppen (§ 3 Abs 1 Z 2 lit b) und Campus und Projekte (§ 3 Abs 1a und 1b), die Unterstützungsbetreuung über die
Höchstzahl hinaus (Personal, Dauer), die Gruppengröße und das Betreuungsverhältnis (stehen in der Verordnung nach § 9 WKGG, die für diese
Datei nicht gelesen wurde), die Eignung der Leiterin oder des Leiters und Personal
(siehe `WrKGG.Personal`), die Aufgaben der Leitung (§ 3a Abs 3), die Wertung, ob es „für das Kindeswohl und die bestmögliche Förderung und Entwicklung eines Kindes vorteilhaft“
ist (Parameter `vorteil`), und welche Gruppen bei § 3a Abs 4 zählen (Lesart 4).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WrKGG.Gruppen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton Exakt)

/-! ## Hilfen für flache Ergebnistypen mit Offen-Ausgang -/

/-- Übersetzt eine `Wertung` in einen flachen Ergebnistyp: `ja` gibt `x`, `nein` gibt `y`, `offen` gibt den Offen-Ausgang `o`. -/
def entscheide {β : Type} (o x y : β) (w : Wertung) : β :=
  match w with
  | .ja => x
  | .nein => y
  | .offen => o

/-- **Satz (Monotonie und Exaktheit von `entscheide`):** Sind `x` und `y` entschiedene und verschiedene Ausgänge, ist
    `entscheide o x y` als Funktion der Wertung monoton und exakt: offen genau bei offener Wertung, und die beiden
    Verfeinerungen `ja` und `nein` geben `x` und `y`. -/
theorem entscheide_monoton_exakt {β : Type} (o x y : β) (hx : x ≠ o) (hy : y ≠ o) (hxy : x ≠ y) :
    letI := Verfeinerbar.flach o
    Monoton (entscheide o x y) ∧ Exakt (entscheide o x y) := by
  letI := Verfeinerbar.flach o
  refine ⟨?_, ?_⟩
  · intro a a' h
    show entscheide o x y a = o ∨ entscheide o x y a = entscheide o x y a'
    have h' : Wertung.Verfeinert a a' := h
    revert h'
    cases a <;> cases a' <;> simp [Wertung.Verfeinert, entscheide]
  · intro a ha
    have ha' : entscheide o x y a = o := Classical.byContradiction fun h => ha h
    cases a with
    | ja => exact absurd ha' hx
    | nein => exact absurd ha' hy
    | offen =>
      refine ⟨.ja, .nein, Or.inl rfl, Or.inl rfl, hx, hy, ?_⟩
      show ¬ (entscheide o x y .ja = o ∨ entscheide o x y .ja = entscheide o x y .nein)
      simp [entscheide, hx, hxy]

/-- **Satz (feststehender Ausgang vor der Wertung):** Steht ein entschiedener Ausgang `c` aus den Tatsachen fest (`h`), geht er
    der Wertung vor; sonst entscheidet `G`. Sind `G` monoton und exakt, ist es auch `fun w => if h then c else G w`. -/
theorem bedingt_monoton_exakt {β : Type} (o c : β) (h : Prop) [Decidable h] (hc : c ≠ o) (G : Wertung → β)
    (hG : letI := Verfeinerbar.flach o; Monoton G ∧ Exakt G) :
    letI := Verfeinerbar.flach o
    Monoton (fun w => if h then c else G w) ∧ Exakt (fun w => if h then c else G w) := by
  letI := Verfeinerbar.flach o
  obtain ⟨hm, he⟩ := hG
  refine ⟨?_, ?_⟩
  · intro a a' hv
    by_cases hh : h
    · show (if h then c else G a) = o ∨ (if h then c else G a) = (if h then c else G a')
      simp [hh]
    · show (if h then c else G a) = o ∨ (if h then c else G a) = (if h then c else G a')
      simp only [hh, ite_false]
      exact hm a a' hv
  · intro a ha
    by_cases hh : h
    · exact absurd (by simp only [hh, ite_true]; exact hc : (if h then c else G a) ≠ o) ha
    · have ha' : ¬ Verfeinerbar.Entschieden (G a) := by simpa [hh] using ha
      obtain ⟨a1, a2, h1, h2, e1, e2, hn⟩ := he a ha'
      refine ⟨a1, a2, h1, h2, ?_, ?_, ?_⟩
      · simpa [hh] using e1
      · simpa [hh] using e2
      · simpa [hh] using hn

/-! ## Gruppenarten und Alter (§ 3 Abs 1, 3) -/

/-- § 3 Abs 1 Z 1 lit a bis e: die Gruppenarten eines Kindergartens. -/
inductive Gruppenart where
  /-- lit a: Kleinkindergruppe, Kinder bis zum vollendeten 3. Lebensjahr. -/
  | kleinkind
  /-- lit b: Kindergartengruppe, Kinder vom vollendeten 3. Lebensjahr bis zum Beginn der Schulpflicht. -/
  | kindergarten
  /-- lit c: Hortgruppe für schulpflichtige Kinder. -/
  | hort
  /-- lit d: Familiengruppe für Kinder bis zum Beginn der Schulpflicht. -/
  | familieBisSchulpflicht
  /-- lit e: Familiengruppe für 3 bis 10jährige Kinder. -/
  | familie3bis10
  deriving DecidableEq, Repr

/-- § 3 Abs 3: „Kinder sind Minderjährige von der Geburt bis zur Beendigung ihrer allgemeinen Schulpflicht.“ Ein Kind mit
    Geburtstag `geb` ist am `stichtag` Kind, wenn die allgemeine Schulpflicht (§ 3 SchPflG, `Schulpflicht.ende`) noch nicht beendet
    ist. (Die Minderjährigkeit folgt daraus: Die Schulpflicht endet vor dem 18. Geburtstag.) -/
def istKind (geb stichtag : Datum) : Bool :=
  Datum.le geb stichtag && Datum.lt stichtag (SchPflG.Schulpflicht.ende geb)

set_option maxRecDepth 100000 in
/-- Beide Seiten der Grenze „bis zur Beendigung ihrer allgemeinen Schulpflicht“ (Kind geboren am 1. Juni 2020: Schulpflicht ab
    1. September 2026, nach neun Schuljahren am 1. September 2035 zu Ende): Am 31. August 2035 noch Kind, am 1. September 2035
    nicht mehr; am Tag der Geburt schon, am Tag davor nicht. -/
theorem istKind_grenze :
    istKind ⟨2020, 6, 1⟩ ⟨2035, 8, 31⟩ = true ∧ istKind ⟨2020, 6, 1⟩ ⟨2035, 9, 1⟩ = false ∧
    istKind ⟨2020, 6, 1⟩ ⟨2020, 5, 31⟩ = false ∧ istKind ⟨2020, 6, 1⟩ ⟨2020, 6, 1⟩ = true := by
  decide

/-- § 3 Abs 1 Z 1 lit a bis e: Passt das Alter eines Kindes mit Geburtstag `geb` am Tag `stichtag` zur Gruppenart `art`?
    Lesarten 1 und 2 im Dateikopf; Beginn der Schulpflicht nach § 2 SchPflG (`Schulpflicht.beginn`). -/
def regelAlter (art : Gruppenart) (geb stichtag : Datum) : Bool :=
  Datum.le geb stichtag &&
  match art with
  | .kleinkind => !(Datum.vollendetAmAnfang geb stichtag 3)
  | .kindergarten => Datum.vollendetAmAnfang geb stichtag 3 && Datum.lt stichtag (SchPflG.Schulpflicht.beginn geb)
  | .hort => SchPflG.Schulpflicht.schulpflichtig geb stichtag
  | .familieBisSchulpflicht => Datum.lt stichtag (SchPflG.Schulpflicht.beginn geb)
  | .familie3bis10 => Datum.vollendetAmAnfang geb stichtag 3 && !(Datum.vollendetAmAnfang geb stichtag 11)

/-- § 3 Abs 1 Z 3 (Tatbestand ohne Wertung): Die Gruppenart ist eine nach lit b oder e, das Kind hat das 3. Lebensjahr am
    Aufnahmetag noch nicht vollendet, vollendet es aber „innerhalb von 3 Monaten ab Aufnahme“ (Lesart 3: der dritte Geburtstag
    liegt spätestens am Tag `plusMonate aufnahme 3`). -/
def fruehMoeglich (art : Gruppenart) (geb aufnahme : Datum) : Bool :=
  Datum.le geb aufnahme &&
  (art == .kindergarten || art == .familie3bis10) &&
  !(Datum.vollendetAmAnfang geb aufnahme 3) &&
  Datum.le (Datum.geburtstag geb 3) (Datum.plusMonate aufnahme 3)

/-- Ergebnis der Prüfung, ob ein Kind in eine Gruppe aufgenommen werden kann. `offen` heißt: Es kommt auf die Wertung an, ob die
    Frühaufnahme dem Kindeswohl vorteilhaft ist, und das Modell entscheidet sie nicht. -/
inductive Aufnahme where
  /-- Die Aufnahme ist nach dem Alter (oder, bei Frühaufnahme, nach der bejahten Wertung) zulässig. -/
  | zulaessig
  /-- Nach dem Alter (oder der verneinten Wertung) scheidet die Aufnahme aus. -/
  | unzulaessig
  /-- Die Frühaufnahme hängt an der offenen Wertung „Kindeswohl“. -/
  | offen
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 1 und Z 3: Kann ein Kind am Tag `stichtag` in eine Gruppe der Art `art` aufgenommen werden? Passt das Alter nach
    Z 1, ja; sonst nur bei Frühaufnahme nach Z 3, und dann nach der Wertung `vorteil` („für das Kindeswohl und die bestmögliche
    Förderung und Entwicklung eines Kindes vorteilhaft“). Was aus dem Alter feststeht, geht der Wertung vor. -/
def aufnahme (art : Gruppenart) (geb stichtag : Datum) (vorteil : Wertung) : Aufnahme :=
  if regelAlter art geb stichtag = true then .zulaessig
  else if fruehMoeglich art geb stichtag = false then .unzulaessig
  else entscheide Aufnahme.offen .zulaessig .unzulaessig vorteil

/-- **Satz (Monotonie und Exaktheit, `aufnahme`):** Mit einer entschiedeneren Wertung wird das Ergebnis entschiedener (Monotonie),
    und ist es offen, gibt es zwei Verfeinerungen mit verschiedenen Ausgängen (Exaktheit). Ausgewiesen: Bauart der Funktion. -/
theorem aufnahme_monoton_exakt (art : Gruppenart) (geb stichtag : Datum) :
    letI := Verfeinerbar.flach Aufnahme.offen
    Monoton (aufnahme art geb stichtag) ∧ Exakt (aufnahme art geb stichtag) :=
  bedingt_monoton_exakt Aufnahme.offen Aufnahme.zulaessig (regelAlter art geb stichtag = true) (by decide) _
    (bedingt_monoton_exakt Aufnahme.offen Aufnahme.unzulaessig (fruehMoeglich art geb stichtag = false) (by decide) _
      (entscheide_monoton_exakt Aufnahme.offen Aufnahme.zulaessig Aufnahme.unzulaessig (by decide) (by decide) (by decide)))

/-- **Satz (Lücke und Überschneidung am dritten Geburtstag):** Wer am Tag vor dem dritten Geburtstag für die Kleinkindergruppe
    passt, passt am dritten Geburtstag nicht mehr, dafür für die Kindergartengruppe (Kind geboren am 15. November 2023). -/
theorem regelAlter_kleinkind_kindergarten :
    regelAlter .kleinkind ⟨2023, 11, 15⟩ ⟨2026, 11, 14⟩ = true ∧ regelAlter .kindergarten ⟨2023, 11, 15⟩ ⟨2026, 11, 14⟩ = false ∧
    regelAlter .kleinkind ⟨2023, 11, 15⟩ ⟨2026, 11, 15⟩ = false ∧ regelAlter .kindergarten ⟨2023, 11, 15⟩ ⟨2026, 11, 15⟩ = true := by
  decide

set_option maxRecDepth 100000 in
/-- Beide Seiten der Altersgrenzen jeder Gruppenart (Kind geboren am 1. Juni 2020: dritter Geburtstag am 1. Juni 2023, elfter am
    1. Juni 2031, Schulpflicht ab 1. September 2026 bis 1. September 2035): Kindergartengruppe bis 31. August 2026, Hortgruppe ab
    1. September 2026 und bis 31. August 2035, Familiengruppe lit d bis 31. August 2026, Familiengruppe lit e vom 1. Juni 2023
    bis 31. Mai 2031. -/
theorem regelAlter_grenzen :
    regelAlter .kindergarten ⟨2020, 6, 1⟩ ⟨2026, 8, 31⟩ = true ∧ regelAlter .kindergarten ⟨2020, 6, 1⟩ ⟨2026, 9, 1⟩ = false ∧
    regelAlter .hort ⟨2020, 6, 1⟩ ⟨2026, 8, 31⟩ = false ∧ regelAlter .hort ⟨2020, 6, 1⟩ ⟨2026, 9, 1⟩ = true ∧
    regelAlter .hort ⟨2020, 6, 1⟩ ⟨2035, 8, 31⟩ = true ∧ regelAlter .hort ⟨2020, 6, 1⟩ ⟨2035, 9, 1⟩ = false ∧
    regelAlter .familieBisSchulpflicht ⟨2020, 6, 1⟩ ⟨2020, 6, 1⟩ = true ∧
    regelAlter .familieBisSchulpflicht ⟨2020, 6, 1⟩ ⟨2026, 8, 31⟩ = true ∧
    regelAlter .familieBisSchulpflicht ⟨2020, 6, 1⟩ ⟨2026, 9, 1⟩ = false ∧
    regelAlter .familie3bis10 ⟨2020, 6, 1⟩ ⟨2023, 5, 31⟩ = false ∧ regelAlter .familie3bis10 ⟨2020, 6, 1⟩ ⟨2023, 6, 1⟩ = true ∧
    regelAlter .familie3bis10 ⟨2020, 6, 1⟩ ⟨2031, 5, 31⟩ = true ∧ regelAlter .familie3bis10 ⟨2020, 6, 1⟩ ⟨2031, 6, 1⟩ = false := by
  decide

/-- Frühaufnahme: Das Kind (geboren am 15. November 2023, dritter Geburtstag am 15. November 2026) kann am 15. August 2026, genau
    drei Monate vorher, in eine Kindergartengruppe aufgenommen werden (Frühaufnahme möglich), am 14. August 2026 nicht mehr: der
    dritte Geburtstag liegt dann mehr als drei Monate nach der Aufnahme. -/
theorem frueh_grenze :
    fruehMoeglich .kindergarten ⟨2023, 11, 15⟩ ⟨2026, 8, 15⟩ = true ∧
    fruehMoeglich .kindergarten ⟨2023, 11, 15⟩ ⟨2026, 8, 14⟩ = false ∧
    fruehMoeglich .familie3bis10 ⟨2023, 11, 15⟩ ⟨2026, 8, 15⟩ = true ∧
    fruehMoeglich .hort ⟨2023, 11, 15⟩ ⟨2026, 8, 15⟩ = false ∧ fruehMoeglich .kleinkind ⟨2023, 11, 15⟩ ⟨2026, 8, 15⟩ = false := by
  decide

/-- Beide Seiten der Aufnahme: Mit dem Kind aus `frueh_grenze` ist die Frühaufnahme am 15. August 2026 offen (Wertung offen),
    zulässig (Wertung ja) oder unzulässig (Wertung nein); am 14. August 2026 unzulässig, gleich wie die Wertung ausgeht;
    am 15. November 2026 (dritter Geburtstag) zulässig, gleich wie die Wertung ausgeht. -/
theorem aufnahme_grenzen :
    aufnahme .kindergarten ⟨2023, 11, 15⟩ ⟨2026, 8, 15⟩ .offen = .offen ∧
    aufnahme .kindergarten ⟨2023, 11, 15⟩ ⟨2026, 8, 15⟩ .ja = .zulaessig ∧
    aufnahme .kindergarten ⟨2023, 11, 15⟩ ⟨2026, 8, 15⟩ .nein = .unzulaessig ∧
    aufnahme .kindergarten ⟨2023, 11, 15⟩ ⟨2026, 8, 14⟩ .ja = .unzulaessig ∧
    aufnahme .kindergarten ⟨2023, 11, 15⟩ ⟨2026, 11, 15⟩ .nein = .zulaessig := by
  decide

/-- **Satz (der offene Ausgang kommt nur aus der Frühaufnahme):** Ist die Aufnahme offen, ist die Wertung offen, das Alter passt
    nicht nach § 3 Abs 1 Z 1 und die Frühaufnahme nach Z 3 ist möglich (bewiesen für jede Gruppenart und alle Daten). -/
theorem aufnahme_offen_nur_frueh (art : Gruppenart) (geb stichtag : Datum) (w : Wertung)
    (h : aufnahme art geb stichtag w = .offen) :
    w = .offen ∧ regelAlter art geb stichtag = false ∧ fruehMoeglich art geb stichtag = true := by
  unfold aufnahme at h
  by_cases h1 : regelAlter art geb stichtag = true
  · simp [h1] at h
  · by_cases h2 : fruehMoeglich art geb stichtag = false
    · simp [h1, h2] at h
    · simp only [h1, h2, ite_false, Bool.false_eq_true] at h
      refine ⟨?_, by simpa using h1, by simpa using h2⟩
      cases w <;> simp_all [entscheide]

/-- Beispiel zu `aufnahme_offen_nur_frueh`: Steht das Ergebnis aus dem Alter fest, ist es für jede Wertung dasselbe (ein
    zweijähriges Kind passt immer für lit a, ein fünfjähriges nie). -/
theorem aufnahme_alter_geht_vor :
    (∀ w : Wertung, aufnahme .kleinkind ⟨2024, 6, 1⟩ ⟨2026, 9, 1⟩ w = .zulaessig) ∧
    (∀ w : Wertung, aufnahme .kleinkind ⟨2020, 6, 1⟩ ⟨2026, 9, 1⟩ w = .unzulaessig) := by
  refine ⟨fun w => ?_, fun w => ?_⟩ <;> cases w <;> decide

/-! ## Besondere Gruppen (§ 3 Abs 1 Z 2 lit a, Z 4) -/

/-- § 3 Abs 1 Z 2 lit a: Zahl der Kinder mit Behinderung in einer Integrationsgruppe: zwei in Kleinkindergruppen, drei bis sechs
    in Kindergarten- und Hortgruppen. Für Familiengruppen nennt lit a keine Zahl (`none`: nicht vorgesehen; die Aufnahme einzelner
    Kinder mit Behinderung regelt § 3c, siehe `WrKGG.Betrieb`). -/
def integrationsgruppeOk (art : Gruppenart) (kinderMitBehinderung : Nat) : Option Bool :=
  match art with
  | .kleinkind => some (kinderMitBehinderung == 2)
  | .kindergarten | .hort => some (decide (3 ≤ kinderMitBehinderung ∧ kinderMitBehinderung ≤ 6))
  | .familieBisSchulpflicht | .familie3bis10 => none

/-- Beide Seiten jeder Grenze der Integrationsgruppen. -/
theorem integration_grenzen :
    integrationsgruppeOk .kleinkind 2 = some true ∧ integrationsgruppeOk .kleinkind 1 = some false ∧
    integrationsgruppeOk .kleinkind 3 = some false ∧
    integrationsgruppeOk .kindergarten 3 = some true ∧ integrationsgruppeOk .kindergarten 2 = some false ∧
    integrationsgruppeOk .hort 6 = some true ∧ integrationsgruppeOk .hort 7 = some false ∧
    integrationsgruppeOk .familie3bis10 3 = none := by
  decide

/-- § 3 Abs 1 Z 4 Satz 2: In der Unterstützungsbetreuung dürfen höchstens fünf Kinder gleichzeitig betreut werden. -/
def unterstuetzungOk (kinder : Nat) : Bool := decide (kinder ≤ 5)

/-- Beide Seiten der Höchstzahl in der Unterstützungsbetreuung: fünf noch, sechs nicht mehr. -/
theorem unterstuetzung_grenze : unterstuetzungOk 5 = true ∧ unterstuetzungOk 6 = false := by decide

/-! ## Stunden der Leitung (§ 3a Abs 4 und 5) -/

/-- § 3a Abs 4 Z 1 bis 5: Mindestzahl der Wochenstunden der Leitung nach der Zahl der Gruppen (Lesart 4: die Gruppenzahl ist
    Parameter). `none` bei null Gruppen: § 3a Abs 4 sagt dazu nichts. -/
def stundenAbs4 : Nat → Option Nat
  | 0 => none
  | 1 => some 10
  | 2 => some 15
  | 3 => some 25
  | 4 => some 30
  | _ + 5 => some 40

/-- **Satz (Grenzen von Abs 4):** 10, 15, 25, 30 Stunden für eine bis vier Gruppen, 40 ab der fünften; null Gruppen sind nicht
    geregelt. -/
theorem stunden_grenzen :
    stundenAbs4 0 = none ∧ stundenAbs4 1 = some 10 ∧ stundenAbs4 2 = some 15 ∧ stundenAbs4 3 = some 25 ∧
    stundenAbs4 4 = some 30 ∧ stundenAbs4 5 = some 40 ∧ stundenAbs4 6 = some 40 ∧ stundenAbs4 20 = some 40 := by
  decide

/-- **Satz (Monotonie):** Mehr Gruppen verlangen nie weniger Stunden. -/
theorem stunden_monoton (g g' m m' : Nat) (hg : g ≤ g') (h1 : stundenAbs4 g = some m) (h2 : stundenAbs4 g' = some m') :
    m ≤ m' := by
  unfold stundenAbs4 at h1 h2
  split at h1 <;> split at h2 <;> simp_all <;> omega

/-- § 3a Abs 4 und 5: Genügen `stunden` Wochenstunden bei `gruppen` Gruppen? Mit Übernahme von Aufgaben durch die Trägerin oder den
    Träger (`traegerUebernimmt`) und weniger als sieben Gruppen darf das Soll um bis zu 30 Prozent unterschritten werden
    (`70 * Soll ≤ 100 * Ist`); ab sieben Gruppen gilt immer das volle Soll (Abs 5 Satz 2). `none` bei null Gruppen. -/
def ausreichend (gruppen stunden : Nat) (traegerUebernimmt : Bool) : Option Bool :=
  match stundenAbs4 gruppen with
  | none => none
  | some m =>
    if traegerUebernimmt = true ∧ gruppen < 7 then some (decide (70 * m ≤ 100 * stunden))
    else some (decide (m ≤ stunden))

/-- Beide Seiten jeder Grenze (Rechenbeispiele mit exaktem Ergebnis, bei denen die Kürzung das Ergebnis bestimmt): eine Gruppe mit
    Übernahme genügen 7 Stunden, 6 nicht; zwei Gruppen 11, nicht 10 (10,5 ist das Minimum); sechs Gruppen 28, nicht 27; sieben
    Gruppen auch mit Übernahme erst 40, nicht 39; ohne Übernahme eine Gruppe 10, nicht 9. -/
theorem kuerzung_grenzen :
    ausreichend 1 7 true = some true ∧ ausreichend 1 6 true = some false ∧
    ausreichend 2 11 true = some true ∧ ausreichend 2 10 true = some false ∧
    ausreichend 6 28 true = some true ∧ ausreichend 6 27 true = some false ∧
    ausreichend 7 40 true = some true ∧ ausreichend 7 39 true = some false ∧
    ausreichend 1 10 false = some true ∧ ausreichend 1 9 false = some false ∧
    ausreichend 0 40 true = none := by
  decide

/-- **Satz (§ 3a Abs 5 Satz 2: ab sieben Gruppen keine Kürzung):** Ab sieben Gruppen ändert die Übernahme von Aufgaben durch die
    Trägerin oder den Träger nichts. -/
theorem ab_sieben_keine_kuerzung (g s : Nat) (h : 7 ≤ g) : ausreichend g s true = ausreichend g s false := by
  unfold ausreichend
  have : ¬ g < 7 := by omega
  simp [this]

/-- **Satz (§ 3a Abs 5 Satz 1: höchstens 30 Prozent weniger):** Genügen `s` Stunden mit Kürzung bei weniger als sieben Gruppen,
    fehlen höchstens 30 Prozent des Solls `m` (`10 * (m - s) ≤ 3 * m`). -/
theorem kuerzung_hoechstens_dreissig_prozent (g s : Nat) (hg : g < 7) (h : ausreichend g s true = some true) :
    ∃ m, stundenAbs4 g = some m ∧ 10 * (m - s) ≤ 3 * m := by
  unfold ausreichend at h
  cases hm : stundenAbs4 g with
  | none => simp [hm] at h
  | some m =>
    refine ⟨m, rfl, ?_⟩
    simp [hm, hg] at h
    omega

end AustrianLawLean.WrKGG.Gruppen
