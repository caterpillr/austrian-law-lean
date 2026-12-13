import AustrianLawLean.WrKGG.Gruppen

/-!
# Wiener Kindergartengesetz: Leitung, Fortbildung und nicht ausgebildetes Personal (§ 1a Abs 3, § 3a Abs 1 und 2, § 3b WKGG)

Fassung: RIS, Fassung vom 13. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0. Wiener Kindergartengesetz – WKGG,
LGBl. für Wien Nr. 17/2003, zuletzt geändert durch LGBl. für Wien Nr. 26/2025 (Gesetzesnummer `20000263`): § 1a (`LWI40015685`, ab
10. Dezember 2022), § 3a (`LWI40013484`, ab 30. April 2019), § 3b (`LWI40016940`, ab 22. Oktober 2024), § 4 Abs 2 (`LWI40015677`,
ab 10. Dezember 2022).

Zitate:
* **§ 3a Abs 1 WKGG:** „Jeder Kindergarten hat über eine Leiterin oder einen Leiter zu verfügen. Als Leiterin oder Leiter kann nur
  eine Fachkraft nach § 3 Abs. 2 Z 1 bis 4 angestellt werden, die 1. eine mindestens fünfjährige Berufserfahrung im Bereich der
  Bildungsarbeit in einer institutionellen Bildungs- oder Betreuungseinrichtung für Kinder aufweist, wobei Schulunterrichtszeiten
  ausgenommen sind, und 2. eine Managementausbildung von mindestens 100 Unterrichtseinheiten absolviert hat, […] Wenn ausgebildete
  Leiterinnen oder Leiter nicht in ausreichendem Maße zur Verfügung stehen, können bis zu 50 Unterrichtseinheiten davon
  berufsbegleitend binnen eines Jahres ab Funktionsübernahme absolviert werden.“
* **§ 3a Abs 2 WKGG:** „Die Leiterin oder der Leiter hat jährlich aus den in Abs. 1 Z 2 genannten Modulen eine Fortbildung oder ein
  Führungscoaching im Ausmaß von mindestens 8 Unterrichtseinheiten zu absolvieren.“
* **§ 1a Abs 3 WKGG:** „Jede Trägerin/jeder Träger eines Kindergartens hat zur Sicherstellung der Umsetzung des Kinderschutzkonzeptes
  mindestens eine Kinderschutzbeauftragte/einen Kinderschutzbeauftragten zu bestellen. Kinderschutzbeauftragte haben 1. im ersten
  Jahr ihrer Bestellung eine Fortbildung im Ausmaß von mindestens 10 Unterrichtseinheiten und 2. ab dem folgenden Kalenderjahr
  jährlich eine Fortbildung im Ausmaß von mindestens 4 Unterrichtseinheiten zum Thema Kinderschutz und Kinderrechte zu absolvieren.“
* **§ 3b Abs 1 WKGG:** „Wenn ausgebildetes Betreuungspersonal gemäß § 3 Abs. 2 Z 1 bis 4 nicht in ausreichendem Maße zur Verfügung
  steht, ist der Behörde die Verwendung von nicht entsprechend ausgebildetem Betreuungspersonal unverzüglich anzuzeigen.“
* **§ 3b Abs 2 WKGG:** „Das nicht entsprechend ausgebildete Betreuungspersonal muss folgende Voraussetzungen erfüllen: 1. für die
  Verwendung an Stelle einer Elementarpädagogin bzw. eines Elementarpädagogen: a) eine mindestens 12monatige Erfahrung in der
  Betreuung einer Gruppe von Kindern bis zum Beginn der Schulpflicht oder b) Nachweis einer Ausbildung gemäß § 5 Abs. 2 Z 1 lit. b
  und Z 2 lit. b Wiener Tagesbetreuungsgesetz – WTBG in Verbindung mit § 4 der Wiener Tagesbetreuungsverordnung – WTBVO oder c)
  Nachweis, dass man sich im letzten Jahr einer elementarpädagogischen Ausbildung befindet oder d) Nachweis einer absolvierten
  Ausbildung gemäß § 3 Abs. 2 Z 7. 2. für die Verwendung an Stelle einer Inklusiven Elementarpädagogin bzw. eines Inklusiven
  Elementarpädagogen: Ausbildung zur Elementarpädagogin bzw. zum Elementarpädagogen, 3. für die Verwendung an Stelle einer
  Hortpädagogin bzw. eines Hortpädagogen: a) eine mindestens 12monatige Erfahrung in der Betreuung einer Gruppe von schulpflichtigen
  Kindern oder b) Nachweis einer Ausbildung gemäß § 5 Abs. 2 Z 1 lit. b und Z 2 lit. b Wiener Tagesbetreuungsgesetz – WTBG in
  Verbindung mit § 4 der Wiener Tagesbetreuungsverordnung – WTBVO oder c) Nachweis des Abschlusses einer einschlägigen
  pädagogischen Ausbildung oder d) Nachweis, dass man sich im letzten Jahr einer einschlägigen pädagogischen Ausbildung befindet
  oder e) Nachweis einer absolvierten Ausbildung gemäß § 3 Abs. 2 Z 7. 4. für die Verwendung an Stelle einer Inklusiven
  Hortpädagogin bzw. eines Inklusiven Hortpädagogen: Ausbildung zur Hortpädagogin bzw. zum Hortpädagogen.“
* **§ 3b Abs 3 Satz 1 WKGG:** „Das nicht entsprechend ausgebildete Betreuungspersonal muss vor Beginn der Tätigkeit eine
  Fortbildung im Ausmaß von mindestens 16 Unterrichtseinheiten absolvieren.“
* **§ 3b Abs 4 WKGG:** „Liegen die Voraussetzungen gemäß Abs. 2 und 3 nicht vor, so ist der Einsatz von nicht entsprechend
  ausgebildetem Betreuungspersonal von der Behörde binnen sechs Wochen mittels Bescheid zu untersagen.“
* **§ 3b Abs 5 Satz 1 WKGG:** „Der Einsatz von nicht entsprechend ausgebildetem Betreuungspersonal darf längstens bis zum Ablauf des
  Kindergartenjahres erfolgen, in welchem der Einsatz angezeigt wird.“
* **§ 3b Abs 6 WKGG:** „Sollte bereits in der Hälfte aller Gruppen eines Kindergartens nicht entsprechend ausgebildetes
  Betreuungspersonal eingesetzt sein, so ist eine weitere Anzeige gemäß Abs. 1 nicht zulässig. Dies gilt nicht für Gruppen gemäß §
  3 Abs. 1 Z 2.“
* **§ 3b Abs 7 WKGG:** „Jede Gruppe eines Kindergartens darf maximal zwei Kindergartenjahre in Folge mit nicht entsprechend
  ausgebildetem Betreuungspersonal besetzt sein. Dies gilt nicht für Gruppen gemäß § 3 Abs. 1 Z 1 lit. c und Z 2.“
* **§ 4 Abs 2 WKGG (Kindergartenjahr):** „Innerhalb eines Kindergartenjahres, das sich vom 1. September bis zum 31. August des
  Folgejahres erstreckt, […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. Dezember 2026 (siehe `WrKGG.Gruppen`): zu §§ 1a, 3a und 3b keine Entscheidung gefunden (Normen „KindergartenG Wien
2019“ und „KindergartenG Wr“ bei VwGH, VfGH und Landesverwaltungsgerichten; der einzige VwGH-Rechtssatz betrifft § 14 Abs 2). Die
Modelle dieser Datei sind Gesetzeswortlaut; wo er nicht ausrechnet, was gemeint ist, steht eine Lesart.

## Befunde

* **Ohne 16 Unterrichtseinheiten Fortbildung ist der Einsatz nie zulässig, was auch sonst vorliegt (`ohne_fortbildung_untersagt`,
  `fortbildung_grenze`):** Für jede der vier Stellen und jede Vorerfahrung verlangt § 3b Abs 2 und 3 beides; 16 Einheiten genügen,
  15 nicht.
* **Eine Assistenzpädagogin braucht nur die 16 Einheiten (`assistenz_genuegt`):** Wer nach § 3 Abs 2 Z 7 ausgebildet ist, kann
  an Stelle einer Elementar- oder Hortpädagogin eingesetzt werden, an Stelle einer inklusiven Fachkraft nicht (Z 2 und 4 verlangen
  die Ausbildung zur Elementar- bzw. Hortpädagogin).
* **Die Zwölfmonatsgrenze ist scharf (`erfahrung_grenze`):** 12 Monate Erfahrung in einer Gruppe genügen, 11 nicht (für die
  Stelle der Elementarpädagogin: Erfahrung mit Kindern bis zum Beginn der Schulpflicht; für die Hortpädagogin mit schulpflichtigen).
* **Das Ende des Einsatzes liegt immer am 31. August (`einsatzEnde_august`, `einsatzEnde_grenze`):** Wer am 31. August 2026
  angezeigt wird, darf bis 31. August 2026 eingesetzt werden, wer am 1. September 2026 angezeigt wird, bis 31. August 2027;
  nie vor dem Tag der Anzeige (`einsatzEnde_nach_anzeige`).
* **Die Hälfte-Regel beginnt bei genau der Hälfte (`weitereAnzeige_grenzen`):** Bei zehn Gruppen ist die fünfte Gruppe mit nicht
  ausgebildetem Personal die letzte, die noch angezeigt werden kann, ab der sechsten nicht mehr; Sonderformen sind ausgenommen.
* **Zwei Jahre in Folge, nie drei (`folgejahr_grenzen`):** Eine Gruppe, die ein Jahr lang so besetzt war, darf es ein zweites Jahr,
  nach zwei Jahren nicht mehr; Hort- und Sonderformgruppen sind ausgenommen.
* **Leitung (`leiter_grenzen`, `leiter_monoton_exakt`; letzterer ausgewiesen: Bauart der Funktion):** Mit 100 Einheiten und fünf
  Jahren Erfahrung ist die Eignung da; mit 50 bis 99 Einheiten nur, wenn ausgebildete Leitungen nicht ausreichend zur Verfügung
  stehen (eine Wertung, das Modell lässt sie offen) und die Funktion vor höchstens zwölf Monaten übernommen wurde; unter 50
  Einheiten nie.

**Annahmen (Lesarten):** (1) „mindestens fünfjährige Berufserfahrung“: mindestens 60 Monate. (2) „binnen eines Jahres ab
Funktionsübernahme“: bis zu zwölf Monate danach, gerechnet in Monaten. (3) „Ausbildung zur Elementarpädagogin“ (Z 2) und „zur
Hortpädagogin“ (Z 4) heißen: abgeschlossen; das Merkmal, sich im letzten Jahr einer Ausbildung zu befinden (Z 1 lit c, Z 3 lit d), gilt dort nicht. (4) „In der
Hälfte aller Gruppen“ (Abs 6) ist erfüllt, wenn mindestens die Hälfte der Gruppen betroffen ist (`2 * betroffen ≥ alle`); ob
Sonderformgruppen in „alle Gruppen“ zählen, entscheidet das Modell nicht (Eingabe: Zahlen). (5) „Gruppen gemäß § 3 Abs. 1 Z 2“
(Abs 6 und 7) sind die Sonderformen (Integrationsgruppen und Heilpädagogische Gruppen). (6) „im ersten Jahr ihrer Bestellung“
(§ 1a Abs 3 Z 1) ist das Kalenderjahr der Bestellung, weil Z 2 mit „ab dem folgenden Kalenderjahr“ anschließt. (7) Der Beginn
der Sechswochenfrist (Abs 4) ist der Tag der Anzeige; der Wortlaut sagt nur „binnen sechs Wochen“ (Frist von 42 Tagen,
`Datum.plusTage`). (8) Die Wertung, dass ausgebildete Leiterinnen oder Leiter nicht in ausreichendem Maße zur Verfügung stehen (§ 3a Abs 1 Satz 3), ist ein Parameter von `leiterStand`; die entsprechende Voraussetzung der Anzeige nach § 3b Abs 1 (ausgebildetes Betreuungspersonal steht nicht in ausreichendem Maße zur Verfügung) ist nicht modelliert (siehe unten).

## Nicht modelliert

Die Voraussetzung des § 3b Abs 1, dass ausgebildetes Betreuungspersonal nicht in ausreichendem Maße zur Verfügung steht (Wertung; `untersagungsPflicht` und die übrigen Funktionen zu § 3b setzen sie nicht voraus), die Ausbildungen im Einzelnen (WTBG, WTBVO, Fachschulen), die Anrechnung der Managementausbildung als Fortbildung im Übergang
(§ 16 Abs 5), die Aufgaben der Leitung (§ 3a Abs 3), die Anzeige selbst („unverzüglich“) und ihr Inhalt, die Abweichung nach § 3b
Abs 8 (Antrag und Bescheid mit pädagogischem Konzept), die aufschiebende Wirkung (Abs 9), die Eignung nach § 9 Abs 2 Z 1 (Verordnung)
und die Gruppenanzahl, auf die sich die Leitung bezieht (siehe `WrKGG.Gruppen`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WrKGG.Personal

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton Exakt)
open AustrianLawLean.WrKGG.Gruppen (entscheide entscheide_monoton_exakt bedingt_monoton_exakt Gruppenart)

/-! ## Die Leitung (§ 3a Abs 1 und 2) -/

/-- Tatsachen zur Person, die einen Kindergarten leiten soll (§ 3a Abs 1). Alles sind Tatsachen; die Wertung, dass ausgebildete Leitungen
    nicht in ausreichendem Maße zur Verfügung stehen, ist ein eigener Parameter von `leiterStand`. -/
structure LeiterAngaben where
  /-- Fachkraft nach § 3 Abs 2 Z 1 bis 4 (Elementar-, Inklusive Elementar-, Hort-, Inklusive Hortpädagogin). -/
  fachkraft : Bool
  /-- Monate Berufserfahrung in der Bildungsarbeit in einer institutionellen Einrichtung für Kinder, ohne Schulunterrichtszeiten. -/
  monateBerufserfahrung : Nat
  /-- Absolvierte Unterrichtseinheiten der Managementausbildung. -/
  unterrichtseinheiten : Nat
  /-- Monate seit der Übernahme der Funktion der Leiterin oder des Leiters. -/
  monateSeitUebernahme : Nat
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung der Eignung einer Leitung. -/
inductive Leiterstand where
  /-- Die Voraussetzungen des § 3a Abs 1 Z 1 und 2 sind erfüllt. -/
  | geeignet
  /-- Erst mindestens 50 Einheiten; der Rest läuft berufsbegleitend binnen eines Jahres (Satz 3). -/
  | berufsbegleitendLaufend
  /-- Die Voraussetzungen sind nicht erfüllt. -/
  | ungeeignet
  /-- Es hängt an der Wertung, ob ausgebildete Leitungen ausreichend zur Verfügung stehen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 3a Abs 1: Ist die Person als Leitung geeignet? Fehlt die Fachkraft oder die Berufserfahrung (60 Monate), ist sie es nie; ab 100
    Einheiten ist sie es; mit 50 bis 99 Einheiten und höchstens zwölf Monaten seit der Übernahme nach Satz 3 nur berufsbegleitend, und
    nur wenn ausgebildete Leitungen nicht ausreichend zur Verfügung stehen (`knappheit`, `ja`: steht nicht ausreichend zur
    Verfügung). Was aus den Tatsachen feststeht, geht der Wertung vor. -/
def leiterStand (a : LeiterAngaben) (knappheit : Wertung) : Leiterstand :=
  if ¬ (a.fachkraft = true ∧ 60 ≤ a.monateBerufserfahrung) then .ungeeignet
  else if 100 ≤ a.unterrichtseinheiten then .geeignet
  else if a.unterrichtseinheiten < 50 ∨ 12 < a.monateSeitUebernahme then .ungeeignet
  else entscheide Leiterstand.offen .berufsbegleitendLaufend .ungeeignet knappheit

/-- **Satz (Monotonie und Exaktheit, `leiterStand`):** Mit einer entschiedeneren Wertung wird das Ergebnis entschiedener; ist es
    offen, gibt es zwei Verfeinerungen mit verschiedenem Ergebnis. Ausgewiesen: Bauart der Funktion. -/
theorem leiter_monoton_exakt (a : LeiterAngaben) :
    letI := Verfeinerbar.flach Leiterstand.offen
    Monoton (leiterStand a) ∧ Exakt (leiterStand a) :=
  bedingt_monoton_exakt Leiterstand.offen Leiterstand.ungeeignet _ (by decide) _
    (bedingt_monoton_exakt Leiterstand.offen Leiterstand.geeignet _ (by decide) _
      (bedingt_monoton_exakt Leiterstand.offen Leiterstand.ungeeignet _ (by decide) _
        (entscheide_monoton_exakt Leiterstand.offen Leiterstand.berufsbegleitendLaufend Leiterstand.ungeeignet
          (by decide) (by decide) (by decide))))

/-- Beide Seiten der Grenzen, jeder Ausgang: Fachkraft mit 60 Monaten Erfahrung: 100 Einheiten geeignet, 99 mit Wertung `ja`
    und 12 Monaten berufsbegleitend, mit Wertung `nein` ungeeignet, mit offener Wertung offen; mit 13 Monaten oder mit 49
    Einheiten ungeeignet, gleich wie die Wertung ausgeht; 59 Monate Erfahrung nie geeignet. -/
theorem leiter_grenzen :
    leiterStand ⟨true, 60, 100, 36⟩ .nein = .geeignet ∧
    leiterStand ⟨true, 60, 99, 12⟩ .ja = .berufsbegleitendLaufend ∧
    leiterStand ⟨true, 60, 99, 12⟩ .nein = .ungeeignet ∧
    leiterStand ⟨true, 60, 99, 12⟩ .offen = .offen ∧
    leiterStand ⟨true, 60, 99, 13⟩ .ja = .ungeeignet ∧
    leiterStand ⟨true, 60, 49, 1⟩ .ja = .ungeeignet ∧
    leiterStand ⟨true, 60, 50, 1⟩ .ja = .berufsbegleitendLaufend ∧
    leiterStand ⟨true, 59, 100, 1⟩ .ja = .ungeeignet ∧
    leiterStand ⟨false, 120, 100, 1⟩ .ja = .ungeeignet := by
  decide

/-- § 3a Abs 2: Jährliche Fortbildung der Leitung im Ausmaß von mindestens 8 Unterrichtseinheiten. -/
def leiterFortbildungOk (unterrichtseinheiten : Nat) : Bool := decide (8 ≤ unterrichtseinheiten)

/-- Beide Seiten der jährlichen Fortbildung: 8 Einheiten genügen, 7 nicht. -/
theorem leiterFortbildung_grenze : leiterFortbildungOk 8 = true ∧ leiterFortbildungOk 7 = false := by decide

/-- § 1a Abs 3 Z 1 und 2: Mindestzahl an Unterrichtseinheiten Fortbildung der Kinderschutzbeauftragten im Kalenderjahr, wobei
    `jahreSeitBestellung = 0` das Kalenderjahr der Bestellung ist (Lesart 6): 10, danach jährlich 4. -/
def kinderschutzSoll (jahreSeitBestellung : Nat) : Nat := if jahreSeitBestellung = 0 then 10 else 4

/-- Beide Seiten: im Jahr der Bestellung 10, im Jahr danach 4 und in jedem späteren auch. -/
theorem kinderschutz_grenzen :
    kinderschutzSoll 0 = 10 ∧ kinderschutzSoll 1 = 4 ∧ (∀ j, 1 ≤ j → kinderschutzSoll j = 4) := by
  refine ⟨rfl, rfl, fun j hj => ?_⟩
  simp [kinderschutzSoll]
  omega

/-! ## Nicht entsprechend ausgebildetes Betreuungspersonal (§ 3b) -/

/-- § 3b Abs 2: die Stelle, an der nicht entsprechend ausgebildetes Personal eingesetzt werden soll (Z 1 bis 4). -/
inductive Stelle where
  /-- Z 1: an Stelle einer Elementarpädagogin oder eines Elementarpädagogen. -/
  | elementar
  /-- Z 2: an Stelle einer Inklusiven Elementarpädagogin oder eines Inklusiven Elementarpädagogen. -/
  | inklusivElementar
  /-- Z 3: an Stelle einer Hortpädagogin oder eines Hortpädagogen. -/
  | hort
  /-- Z 4: an Stelle einer Inklusiven Hortpädagogin oder eines Inklusiven Hortpädagogen. -/
  | inklusivHort
  deriving DecidableEq, Repr

/-- Tatsachen zur Person, die nicht entsprechend ausgebildet ist (§ 3b Abs 2 und 3). Alles sind Pflichtfelder. -/
structure Nachweise where
  /-- Monate Erfahrung in der Betreuung einer Gruppe von Kindern bis zum Beginn der Schulpflicht (Z 1 lit a). -/
  monateErfahrungVorschule : Nat
  /-- Monate Erfahrung in der Betreuung einer Gruppe von schulpflichtigen Kindern (Z 3 lit a). -/
  monateErfahrungSchulpflichtige : Nat
  /-- Nachweis einer Ausbildung nach § 5 Abs 2 Z 1 lit b und Z 2 lit b WTBG mit § 4 WTBVO (Z 1 lit b, Z 3 lit b). -/
  tagesbetreuungsAusbildung : Bool
  /-- Im letzten Jahr einer elementarpädagogischen Ausbildung (Z 1 lit c). -/
  letztesJahrElementarAusbildung : Bool
  /-- Absolvierte Ausbildung nach § 3 Abs 2 Z 7 (Assistenzpädagogin; Z 1 lit d, Z 3 lit e). -/
  assistenzpaedagogik : Bool
  /-- Abschluss einer einschlägigen pädagogischen Ausbildung (Z 3 lit c). -/
  paedagogischeAusbildung : Bool
  /-- Im letzten Jahr einer einschlägigen pädagogischen Ausbildung (Z 3 lit d). -/
  letztesJahrPaedagogischeAusbildung : Bool
  /-- Ausbildung zur Elementarpädagogin oder zum Elementarpädagogen (Z 2; Lesart 3: abgeschlossen). -/
  elementarpaedagogischeAusbildung : Bool
  /-- Ausbildung zur Hortpädagogin oder zum Hortpädagogen (Z 4; Lesart 3: abgeschlossen). -/
  hortpaedagogischeAusbildung : Bool
  /-- Vor Beginn der Tätigkeit absolvierte Unterrichtseinheiten Fortbildung (Abs 3). -/
  fortbildungsEinheiten : Nat
  deriving DecidableEq, Repr

/-- § 3b Abs 2: Erfüllt die Person die Voraussetzungen der Stelle (Z 1 bis 4)? Die Alternativen „oder“ sind eine Disjunktion. -/
def abs2Erfuellt (s : Stelle) (n : Nachweise) : Bool :=
  match s with
  | .elementar =>
    decide (12 ≤ n.monateErfahrungVorschule) || n.tagesbetreuungsAusbildung || n.letztesJahrElementarAusbildung ||
      n.assistenzpaedagogik
  | .inklusivElementar => n.elementarpaedagogischeAusbildung
  | .hort =>
    decide (12 ≤ n.monateErfahrungSchulpflichtige) || n.tagesbetreuungsAusbildung || n.paedagogischeAusbildung ||
      n.letztesJahrPaedagogischeAusbildung || n.assistenzpaedagogik
  | .inklusivHort => n.hortpaedagogischeAusbildung

/-- § 3b Abs 3 Satz 1: Mindestens 16 Unterrichtseinheiten Fortbildung vor Beginn der Tätigkeit. -/
def abs3Erfuellt (n : Nachweise) : Bool := decide (16 ≤ n.fortbildungsEinheiten)

/-- § 3b Abs 4: Die Behörde hat den Einsatz zu untersagen, wenn die Voraussetzungen nach Abs 2 und 3 nicht beide vorliegen. -/
def untersagungsPflicht (s : Stelle) (n : Nachweise) : Bool := !(abs2Erfuellt s n && abs3Erfuellt n)

/-- **Satz (16 Einheiten sind unverzichtbar):** Ohne 16 Unterrichtseinheiten Fortbildung ist der Einsatz für jede Stelle und
    jede sonstige Qualifikation zu untersagen. -/
theorem ohne_fortbildung_untersagt (s : Stelle) (n : Nachweise) (h : n.fortbildungsEinheiten < 16) :
    untersagungsPflicht s n = true := by
  have : abs3Erfuellt n = false := by simp [abs3Erfuellt]; omega
  simp [untersagungsPflicht, this]

/-- **Satz (Assistenzpädagogik genügt für die einfachen Stellen):** Mit der Ausbildung nach § 3 Abs 2 Z 7 und 16 Einheiten ist der
    Einsatz an Stelle einer Elementar- oder Hortpädagogin nicht zu untersagen. -/
theorem assistenz_genuegt (n : Nachweise) (ha : n.assistenzpaedagogik = true) (hf : 16 ≤ n.fortbildungsEinheiten) :
    untersagungsPflicht .elementar n = false ∧ untersagungsPflicht .hort n = false := by
  simp [untersagungsPflicht, abs2Erfuellt, abs3Erfuellt, ha, hf]

/-- Nachweise nur mit Assistenzpädagogik und 16 Einheiten: für die inklusiven Stellen nicht genug (Z 2 und Z 4 verlangen die
    Ausbildung zur Elementar- bzw. Hortpädagogin). -/
def nurAssistenz : Nachweise :=
  ⟨0, 0, false, false, true, false, false, false, false, 16⟩

/-- Beispiel zu `assistenz_genuegt` und zur Grenze der Inklusiven: Der Einsatz ist an der einfachen Stelle zulässig, an der
    inklusiven zu untersagen; mit der Ausbildung zur Elementar- bzw. Hortpädagogin und 16 Einheiten ist auch der Einsatz an der
    inklusiven Stelle nicht zu untersagen. -/
theorem nurAssistenz_beispiel :
    untersagungsPflicht .elementar nurAssistenz = false ∧ untersagungsPflicht .hort nurAssistenz = false ∧
    untersagungsPflicht .inklusivElementar nurAssistenz = true ∧ untersagungsPflicht .inklusivHort nurAssistenz = true ∧
    untersagungsPflicht .inklusivElementar ⟨0, 0, false, false, false, false, false, true, false, 16⟩ = false ∧
    untersagungsPflicht .inklusivHort ⟨0, 0, false, false, false, false, false, false, true, 16⟩ = false := by
  decide

/-- Beide Seiten der Fortbildung und der Erfahrung (Z 1 lit a, Z 3 lit a): ohne Ausbildungsnachweise genügen 12 Monate Erfahrung
    und 16 Einheiten; 11 Monate oder 15 Einheiten nicht. -/
theorem fortbildung_grenze :
    untersagungsPflicht .elementar ⟨12, 0, false, false, false, false, false, false, false, 16⟩ = false ∧
    untersagungsPflicht .elementar ⟨12, 0, false, false, false, false, false, false, false, 15⟩ = true := by
  decide

/-- Beide Seiten der Erfahrungsgrenze: für die Elementarpädagogin zählt die Erfahrung mit Vorschulkindern, für die
    Hortpädagogin die mit schulpflichtigen. -/
theorem erfahrung_grenze :
    untersagungsPflicht .elementar ⟨11, 0, false, false, false, false, false, false, false, 16⟩ = true ∧
    untersagungsPflicht .elementar ⟨0, 12, false, false, false, false, false, false, false, 16⟩ = true ∧
    untersagungsPflicht .hort ⟨0, 12, false, false, false, false, false, false, false, 16⟩ = false ∧
    untersagungsPflicht .hort ⟨0, 11, false, false, false, false, false, false, false, 16⟩ = true := by
  decide

/-- § 3b Abs 4: Das Ende der Sechswochenfrist, gerechnet ab der Anzeige (Lesart 7): 42 Tage danach. -/
def untersagungsfristEnde (anzeige : Datum) : Datum := Datum.plusTage anzeige 42

set_option maxRecDepth 100000 in
/-- Beispiel zur Frist: Angezeigt am Montag, 15. Juni 2026, endet die Frist am Montag, 27. Juli 2026 (sechs Wochen, gleicher
    Wochentag). -/
theorem untersagungsfrist_beispiel :
    untersagungsfristEnde ⟨2026, 6, 15⟩ = ⟨2026, 7, 27⟩ ∧ Datum.wochentag ⟨2026, 6, 15⟩ = Datum.wochentag ⟨2026, 7, 27⟩ := by
  decide

/-- § 4 Abs 2 mit § 3b Abs 5 Satz 1: Das Ende des Kindergartenjahres (31. August), in dem der Einsatz angezeigt wird. Das
    Kindergartenjahr läuft vom 1. September bis zum 31. August des Folgejahres. -/
def kindergartenjahrEnde (anzeige : Datum) : Datum :=
  if 9 ≤ anzeige.monat then ⟨anzeige.jahr + 1, 8, 31⟩ else ⟨anzeige.jahr, 8, 31⟩

/-- **Satz (Ende immer am 31. August):** Das Ende ist immer ein 31. August. -/
theorem einsatzEnde_august (d : Datum) : (kindergartenjahrEnde d).monat = 8 ∧ (kindergartenjahrEnde d).tag = 31 := by
  unfold kindergartenjahrEnde
  split <;> simp

/-- **Satz (nie vor der Anzeige):** Für jeden gültigen Tag der Anzeige liegt das Ende am selben oder einem späteren Tag. -/
theorem einsatzEnde_nach_anzeige (d : Datum) (hd : d.gueltig = true) : Datum.le d (kindergartenjahrEnde d) = true := by
  have h31 := Datum.tag_le_31 d hd
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  unfold kindergartenjahrEnde
  split <;> simp [Datum.le] <;> omega

/-- Beide Seiten der Jahresgrenze: Am 31. August 2026 angezeigt endet der Einsatz spätestens am selben Tag, am 1. September 2026
    angezeigt am 31. August 2027. -/
theorem einsatzEnde_grenze :
    kindergartenjahrEnde ⟨2026, 8, 31⟩ = ⟨2026, 8, 31⟩ ∧ kindergartenjahrEnde ⟨2026, 9, 1⟩ = ⟨2027, 8, 31⟩ := by
  decide

/-- § 3b Abs 6: Ist eine weitere Anzeige noch zulässig? Nein, wenn schon in der Hälfte aller Gruppen (Lesart 4: in mindestens der
    Hälfte) nicht entsprechend ausgebildetes Personal eingesetzt ist; für Sonderformgruppen (Lesart 5) gilt das nicht. -/
def weitereAnzeigeZulaessig (gruppenGesamt gruppenBetroffen : Nat) (sonderform : Bool) : Bool :=
  sonderform || decide (2 * gruppenBetroffen < gruppenGesamt)

/-- Beide Seiten der Hälfte-Regel: bei zehn Gruppen mit vier betroffenen noch zulässig, mit fünf nicht mehr; bei drei Gruppen mit
    einer betroffenen zulässig, mit zwei nicht (zwei von drei sind mehr als die Hälfte); Sonderform immer zulässig (auch in einem
    Randfall mit null Gruppen, den der Wortlaut nicht regelt). -/
theorem weitereAnzeige_grenzen :
    weitereAnzeigeZulaessig 10 4 false = true ∧ weitereAnzeigeZulaessig 10 5 false = false ∧
    weitereAnzeigeZulaessig 3 1 false = true ∧ weitereAnzeigeZulaessig 3 2 false = false ∧
    weitereAnzeigeZulaessig 10 10 true = true := by
  decide

/-- § 3b Abs 7: Darf eine Gruppe, die bisher `bisherInFolge` Kindergartenjahre in Folge mit nicht entsprechend ausgebildetem Personal
    besetzt war, auch im folgenden Jahr so besetzt sein? Hortgruppen (§ 3 Abs 1 Z 1 lit c) und Sonderformen sind ausgenommen. -/
def folgejahrZulaessig (art : Gruppenart) (sonderform : Bool) (bisherInFolge : Nat) : Bool :=
  art == .hort || sonderform || decide (bisherInFolge + 1 ≤ 2)

/-- Beide Seiten der Zweijahresgrenze und die Ausnahmen. -/
theorem folgejahr_grenzen :
    folgejahrZulaessig .kindergarten false 0 = true ∧ folgejahrZulaessig .kindergarten false 1 = true ∧
    folgejahrZulaessig .kindergarten false 2 = false ∧ folgejahrZulaessig .hort false 5 = true ∧
    folgejahrZulaessig .kleinkind true 5 = true := by
  decide

end AustrianLawLean.WrKGG.Personal
