import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BAO.Fristen

/-!
# Abgabenbescheid, formlose Zahlungsaufforderung, Gesamtschuldner, vorläufige Festsetzung (§§ 198 bis 200 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. BAO § 198 (`NOR12043972`), § 198a (`NOR40254856`), § 199
(`NOR12043973`), § 200 (`NOR40246302`), Gesetzesnummer `10003940`.

Zitate:
* **§ 198 Abs 2:** „Abgabenbescheide haben im Spruch die Art und Höhe der Abgaben, den Zeitpunkt ihrer Fälligkeit und die Grundlagen der
  Abgabenfestsetzung (Bemessungsgrundlagen) zu enthalten.“
* **§ 198a:** „Die Festsetzung einer Abgabe im Ausmaß von höchstens 300 Euro kann durch eine formlose Zahlungsaufforderung erfolgen.“
  „Die Bestreitung der Zahlungsaufforderung gilt als Antrag auf Erlassung eines Bescheides gemäß Z 2.“
* **§ 199:** „so kann gegen sie ein einheitlicher Abgabenbescheid erlassen werden“.
* **§ 200 Abs 1:** „Die Abgabenbehörde kann die Abgabe vorläufig festsetzen, wenn nach den Ergebnissen des Ermittlungsverfahrens die
  Abgabepflicht zwar noch ungewiß, aber wahrscheinlich oder wenn der Umfang der Abgabepflicht noch ungewiß ist.“
* **§ 200 Abs 2:** „Wenn die Ungewissheit beseitigt oder das Rechtsmittel rechtskräftig entschieden ist, ist die vorläufige durch eine
  endgültige Festsetzung zu ersetzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH über `ris.py judikatur "BAO §198"`, `"BAO §199"` (je die ersten fünf) und `"BAO §200"` (die ersten zehn) abgefragt; zu § 198a kein Treffer. Ausgewählt:

* **VwGH Ra 2024/13/0097** (`ECLI:AT:VWGH:2025:RA2024130097.L01`): »Es liegt also im Ermessen der Abgabenbehörde, ob Abgabenbescheide gegen alle Gesamtschuldner einheitlich erlassen werden.«
* **VwGH Ra 2022/15/0093** (`ECLI:AT:VWGH:2023:RA2022150093.L05`): »auch im Falle einer Vermietung einer Eigentumswohnung eine Ungewissheit iSd § 200 Abs. 1 BAO vorliegen, welche die Erlassung vorläufiger Bescheide rechtfertigt.«
* **VwGH 2010/15/0073** (`ECLI:AT:VWGH:2014:2010150073.X03`): »keinesfalls vor dem Zeitpunkt der Erlassung des vorläufigen Abgabenbescheides liegen kann«.
* **OGH RS0053350** (`ECLI:AT:OGH0002:1992:RS0053350`): »Liegen die Voraussetzungen nach § 200 BAO vor, so steht es im freien Ermessen der Behörde, ob sie einen vorläufigen Bescheid auch tatsächlich erläßt.«
* **OGH RS0052445** (`ECLI:AT:OGH0002:1967:RS0052445`): »so ist diese Lastschriftanzeige insoweit ein Teil des Steuerbescheides«.


* **VfGH B37/98** (`ECLI:AT:VFGH:1998:B37.1998`): »Mit ihr wird der vorläufige Bescheid aus dem Rechtsbestand beseitigt (§200 Abs2 BAO, vgl Stoll, BAO-Kommentar, Bd 2 (1994) 2112).«

VfGH zu § 200 abgefragt (acht Treffer, die ersten drei gelesen), zu den §§ 198 bis 199 nicht. Nicht abgefragt: BFG (im RIS nicht enthalten).

## Spannungen

Keine belegte Spannung in diesem Modul.

## Befunde

* **Befund:** Bis genau 300 Euro reicht bei Landes- und Gemeindeabgaben eine formlose Zahlungsaufforderung; wer sie bestreitet, bekommt
  einen Bescheid (`bao_formlos_grenze`, `bao_bestreiten_gilt_als_antrag`).

**Annahmen:** ‚ungewiss‘ und ‚wahrscheinlich‘ sind Wertungen. § 198a gilt seit 1. Jänner 2024. Die Verjährung nach vorläufiger
Festsetzung (§ 208 Abs 1 lit d) ist in `BAO.Verjaehrung` nicht modelliert; hier auch nicht. § 323c unterbrach nur Fristen im
Rechtsmittelverfahren, die Frist des § 198a ist keine solche.

## Nicht modelliert

* Die Berechnung der Abgabe, die Fälligkeit selbst (§ 210), die Zustellung des Bescheids, die Wirkung des vorläufigen Bescheids auf
  abgeleitete Bescheide.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 198–200 BAO (Abgabenbescheid, Zahlungsaufforderung, vorläufige Festsetzung) | `bao_formlos_grenze`, `bao_bestreiten_gilt_als_antrag`, `bao_vorlaeufig_beispiele`, `bao_bescheidinhalt_beispiele`

namespace AustrianLawLean.BAO.Festsetzung198

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen

/-! ## Abgabenbescheid (§ 198) -/

-- @nicht-modelliert p198/abs1: die Abgaben werden durch Bescheid festgesetzt, soweit nichts anderes vorgeschrieben ist

/-- § 198 Abs 2: Muss im Spruch ein Fälligkeitszeitpunkt näher angegeben werden? Nicht, wenn es keine Nachforderung gibt oder die
    Fälligkeit schon eingetreten ist und darauf hingewiesen wird.
    @key p198/abs2/satz2, p198/abs2/satz3 -/
def faelligkeitAnzugeben (nachforderung bereitsFaellig hingewiesen : Bool) : Bool :=
  nachforderung && !(bereitsFaellig && hingewiesen)

/-- § 198 Abs 2 Satz 1: Enthält der Spruch Art und Höhe, Fälligkeit (soweit nötig) und Bemessungsgrundlagen?
    @key p198/abs2/satz1 -/
def spruchVollstaendig (art hoehe faelligkeit grundlagen faelligkeitNoetig : Bool) : Bool :=
  art && hoehe && (!faelligkeitNoetig || faelligkeit) && grundlagen

/-! ## Formlose Zahlungsaufforderung (§ 198a) -/

/-- § 198a Satz 1: Ist eine formlose Zahlungsaufforderung zulässig? Bei Landes- und Gemeindeabgaben von höchstens 300 Euro
    (`betrag` in Cent).
    @key p198a/t1/satz1 -/
def formlosZulaessig (betrag : Nat) (landesOderGemeindeabgabe : Bool) : Bool := landesOderGemeindeabgabe && decide (betrag ≤ 30000)

/-- Was nach der formlosen Zahlungsaufforderung geschieht. -/
inductive Bescheid where
  /-- Ein Bescheid ist zu erlassen. -/
  | muss
  /-- Ein Bescheid ist zu erlassen, es kann aber davon abgesehen werden. -/
  | kannAbsehen
  /-- Kein Bescheid. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 198a Satz 2 und Schlussteil: `antragBinnenDreiMonaten`: rechtzeitiger Antrag; `bestritten`: Bestreitung (gilt als Antrag);
    `vollFristgerecht`: fristgerecht zur Gänze entrichtet; `binnenDreiMonatenEntrichtet`: spätere Entrichtung.
    @key p198a/t1/satz2, p198a/z1, p198a/z2, p198a/s1/satz1, p198a/s1/satz2 -/
def bescheidNachAufforderung (antragBinnenDreiMonaten bestritten vollFristgerecht binnenDreiMonatenEntrichtet : Bool) : Bescheid :=
  if antragBinnenDreiMonaten || bestritten then .muss
  else if vollFristgerecht then .keiner
  else if binnenDreiMonatenEntrichtet then .kannAbsehen
  else .muss

/-- § 198a Z 2: Ist der Antrag rechtzeitig? Drei Monate ab Bekanntgabe der Aufforderung; Postlauf wird nicht eingerechnet.
    @key p198a/z2 -/
def antragRechtzeitig (k : Kalender) (bekanntgabe : Datum) (e : Einbringung) : Rechtzeitig :=
  rechtzeitig (fristEnde k (.monate 3) bekanntgabe) e false

-- @nicht-modelliert p198a/s1/satz3: der Bescheid hat den Fälligkeitstag der Aufforderung

/-! ## Gesamtschuldner (§ 199) -/

/-- § 199: Darf ein einheitlicher Bescheid ergehen? Gegen mehrere Gesamtschuldner, auch wenn nicht alle die Abgabe im Innenverhältnis
    tragen. Ob, steht im Ermessen.
    @key p199/t1 -/
def einheitlicherBescheidZulaessig (gesamtschuldner : Nat) : Bool := decide (2 ≤ gesamtschuldner)

/-! ## Vorläufige Festsetzung (§ 200) -/

/-- § 200 Abs 1 Satz 1 und 2: Darf vorläufig festgesetzt werden? Abgabepflicht ungewiss, aber wahrscheinlich; Umfang ungewiss; oder
    wegen einer offenen Rechtsfrage in einer anhängigen Beschwerde derselben Partei ungewiss. Ob, steht im Ermessen.
    @key p200/abs1/satz1, p200/abs1/satz2 -/
def vorlaeufigZulaessig (pflichtUngewissWahrscheinlich umfangUngewiss rechtsfrageInBeschwerdeDerPartei : Wertung) : Wertung :=
  Wertung.oder pflichtUngewissWahrscheinlich (Wertung.oder umfangUngewiss rechtsfrageInBeschwerdeDerPartei)

/-- § 200 Abs 1 Satz 3: Darf ein vorläufiger durch einen anderen vorläufigen Bescheid ersetzt werden? Bei teilweiser Beseitigung der
    Ungewissheit.
    @key p200/abs1/satz3 -/
def ersatzVorlaeufig (teilweiseBeseitigt : Bool) : Bool := teilweiseBeseitigt

/-- Der nächste Schritt nach einem vorläufigen Bescheid. -/
inductive Schritt where
  /-- Die vorläufige Festsetzung bleibt. -/
  | bleibtVorlaeufig
  /-- Sie ist durch eine endgültige zu ersetzen. -/
  | ersetzen
  /-- Der vorläufige Bescheid ist zum endgültigen zu erklären. -/
  | erklaeren
  deriving DecidableEq, Repr

/-- § 200 Abs 2: `erledigt`: die Ungewissheit ist beseitigt oder das Rechtsmittel rechtskräftig entschieden; `berichtigungsgrund`: es
    ergibt sich ein Grund zur Berichtigung.
    @key p200/abs2/satz1, p200/abs2/satz2 -/
def nachVorlaeufigem (erledigt berichtigungsgrund : Bool) : Schritt :=
  if !erledigt then .bleibtVorlaeufig else if berichtigungsgrund then .ersetzen else .erklaeren

-- @nicht-modelliert p200/abs2/satz3: Anmerkung zum aufgehobenen Abs 3
-- @nicht-modelliert p200/abs4: Abs 1 und 2 gelten sinngemäß für Nichtveranlagungs- und Nichtfestsetzungsbescheide

/-- Welche Behörde den endgültigen Bescheid erlässt. -/
inductive Behoerde where
  /-- Die für den vorläufigen Bescheid zuständige (oder ohne Beschwerde zuständig gewesene). -/
  | fuerVorlaeufigenZustaendige
  /-- Die zuletzt zuständig gewordene. -/
  | zuletztZustaendige
  deriving DecidableEq, Repr

/-- § 200 Abs 5: Zuständigkeit für den endgültigen oder endgültig erklärenden Bescheid.
    @key p200/abs5/satz1, p200/abs5/satz2 -/
def endgueltigZustaendig (zustaendigkeitUebergegangen : Bool) : Behoerde :=
  if zustaendigkeitUebergegangen then .zuletztZustaendige else .fuerVorlaeufigenZustaendige

/-! ## Beispiele -/

theorem bao_formlos_grenze :
    formlosZulaessig 30000 true = true ∧ formlosZulaessig 30001 true = false ∧ formlosZulaessig 30000 false = false := by
  decide

theorem bao_bestreiten_gilt_als_antrag :
    bescheidNachAufforderung false true true false = .muss ∧ bescheidNachAufforderung true false true false = .muss ∧
    bescheidNachAufforderung false false true false = .keiner ∧ bescheidNachAufforderung false false false true = .kannAbsehen ∧
    bescheidNachAufforderung false false false false = .muss ∧
    antragRechtzeitig kalender2026 ⟨2026, 3, 2⟩ ⟨tagNr 2026 6 2, some (tagNr 2026 6 5)⟩ = .rechtzeitig ∧
    antragRechtzeitig kalender2026 ⟨2026, 3, 2⟩ ⟨tagNr 2026 6 3, some (tagNr 2026 6 5)⟩ = .verspaetet := by
  decide

theorem bao_vorlaeufig_beispiele :
    vorlaeufigZulaessig .nein .nein .nein = .nein ∧ vorlaeufigZulaessig .ja .nein .nein = .ja ∧
    vorlaeufigZulaessig .nein .ja .nein = .ja ∧ vorlaeufigZulaessig .nein .nein .ja = .ja ∧
    vorlaeufigZulaessig .offen .nein .nein = .offen ∧ ersatzVorlaeufig true = true ∧ ersatzVorlaeufig false = false ∧
    nachVorlaeufigem false false = .bleibtVorlaeufig ∧ nachVorlaeufigem false true = .bleibtVorlaeufig ∧
    nachVorlaeufigem true true = .ersetzen ∧ nachVorlaeufigem true false = .erklaeren ∧
    endgueltigZustaendig true = .zuletztZustaendige ∧ endgueltigZustaendig false = .fuerVorlaeufigenZustaendige := by
  decide

theorem bao_bescheidinhalt_beispiele :
    faelligkeitAnzugeben true false false = true ∧ faelligkeitAnzugeben false false false = false ∧
    faelligkeitAnzugeben true true true = false ∧ faelligkeitAnzugeben true true false = true ∧
    faelligkeitAnzugeben true false true = true ∧ spruchVollstaendig true true false true false = true ∧
    spruchVollstaendig true true false true true = false ∧ spruchVollstaendig true true true false true = false ∧
    spruchVollstaendig false true true true true = false ∧ spruchVollstaendig true false true true true = false ∧
    einheitlicherBescheidZulaessig 2 = true ∧ einheitlicherBescheidZulaessig 1 = false := by
  decide

end AustrianLawLean.BAO.Festsetzung198
