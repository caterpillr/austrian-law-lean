import AustrianLawLean.FSGGV.Eignung
import AustrianLawLean.Grundlagen.Datum

/-!
# Zuckerkrankheit: Befristung und Kontrolluntersuchungen (FSG-GV § 11, § 2 Abs 1)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Führerscheingesetz-Gesundheitsverordnung, Gesetzesnummer `10012726`: § 11 `NOR40200969`, § 2 `NOR40131371`.

§ 11 Abs 1 FSG-GV: „Zuckerkranken darf eine Lenkberechtigung nur nach einer befürwortenden fachärztlichen Stellungnahme erteilt oder belassen werden, aus der insbesondere auch hervorgeht, dass der
Zuckerkranke die mit Hypoglykämie verbundenen Risiken versteht und seinen Zustand angemessen beherrscht.“

§ 11 Abs 2: „Zuckerkranken, die mit Insulin oder bestimmten Tabletten behandelt werden müssen, darf eine Lenkberechtigung der Gruppe 1 nur für einen Zeitraum von höchstens fünf Jahren unter der
Auflage ärztlicher Kontrolluntersuchungen und amtsärztlicher Nachuntersuchungen erteilt oder belassen werden.“

§ 11 Abs 3: „Zuckerkranken, die mit Insulin oder bestimmten Tabletten behandelt werden müssen, darf eine Lenkberechtigung der Gruppe 2 nur für einen Zeitraum von höchstens drei Jahren unter der
Auflage ärztlicher Kontrolluntersuchungen und amtsärztlicher Nachuntersuchungen und unter Einhaltung folgender Voraussetzungen erteilt oder belassen werden: 1. der Lenker gibt eine Erklärung ab,
dass in den letzten 12 Monaten keine Hypoglykämie aufgetreten ist, die eine Hilfe durch eine andere Person erforderlich macht (schwere Hypoglykämie); 2. es besteht keine
Hypoglykämie-Wahrnehmungsstörung; 3. der Lenker weist eine angemessene Überwachung der Krankheit durch regelmäßige Blutzuckertests nach, die mindestens zweimal täglich sowie zu jenen Zeiten
vorgenommen werden, zu denen die Person üblicherweise Kraftfahrzeuge lenkt; 4. der Lenker zeigt, dass er die mit Hypoglykämie verbundenen Risiken versteht; 5. es liegen keine anderen Komplikationen
der Zuckerkrankheit vor, die das Lenken von Fahrzeugen ausschließen.“

§ 11 Abs 4: „Zuckerkranken, bei denen innerhalb von 12 Monaten zwei Mal eine Hypoglykämie aufgetreten ist, die eine Hilfe durch eine andere Person erforderlich macht (wiederholte schwere
Hypoglykämie) sowie Zuckerkranken, die an Hypoglykämie-Wahrnehmungsstörung leiden, darf eine Lenkberechtigung nur nach einer befürwortenden fachärztlichen Stellungnahme sowie unter der Auflage von
Kontrolluntersuchungen und Nachuntersuchungen erteilt oder belassen werden. Bei wiederholten schweren Hypoglykämien im Wachzustand darf eine Lenkberechtigung erst drei Monate nach der letzten
Episode erteilt oder verlängert werden.“

§ 2 Abs 1 FSG-GV: „Das ärztliche Gutachten hat gegebenenfalls auszusprechen: 1. ob und nach welchem Zeitraum eine amtsärztliche Nachuntersuchung erforderlich ist, 2. ob und in welchen Zeitabständen ärztliche
Kontrolluntersuchungen erforderlich sind, […] Werden in den Fällen der §§ 5 bis 16 ärztliche Kontrolluntersuchungen als Auflage vorgeschrieben, so dürfen diese niemals alleine, sondern immer nur in Verbindung
mit einer Befristung der Lenkberechtigung und einer amtsärztlichen Nachuntersuchung bei Ablauf dieser Befristung verfügt werden.“

§ 2 Abs 5 FSG-GV: „Soweit in dieser Verordnung bestimmte Beschränkungen der Lenkberechtigung wie beispielsweise Auflagen vorgesehen sind, wird dadurch das Recht der Behörde, erforderlichenfalls zusätzliche
Einschränkungen, wie beispielsweise Befristungen zu verfügen, nicht berührt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH, Norm „FSG-GV 1997 §11“ und „§2“ am 10. Dezember 2026 (gelesen: Rechtssätze und, für Ra 2020/11/0052, der Entscheidungstext).

* **VwGH Ra 2020/11/0052** (23. März 2021, `ECLI:AT:VWGH:2021:RA2020110052.L01`): »Damit normiert § 11 Abs. 2 FSG-GV 1997 zwar kein bestimmtes Untersuchungsintervall, aber implizit mindestens zwei
  Kontrolluntersuchungen im genannten fünfjährigen Zeitraum, also im Zeitabstand von 2,5 Jahren. Die Vorschreibung häufigerer Kontrolluntersuchungen oder anderer Zeitabstände bedarf daher einer näheren
  Begründung.« Das ist die Grundlage der Rechenregel `regelAbstandMonate` und von `begruendungNoetig`; siehe Praxisfall 16.
* **VwGH Ra 2015/11/0072** (11. November 2015, `ECLI:AT:VWGH:2015:RA2015110072.L02`): § 11 Abs 2 sehe »neben der Befristung der Lenkberechtigung (zwingend) die Auflage ärztlicher Kontrolluntersuchungen und amtsärztlicher Nachuntersuchungen« vor, »ohne ein bestimmtes Untersuchungsintervall zu normieren«; bei fünfjähriger Befristung seien »mindestens zwei Kontrolluntersuchungen im genannten fünfjährigen
  Zeitraum« vorzuschreiben.
* **VwGH Ra 2020/11/0152** (12. September 2022, `ECLI:AT:VWGH:2022:RA2020110152.L01`, Stammrechtssatz Ra 2014/11/0099): Kontrolluntersuchungen dürfen »niemals alleine, sondern immer nur in Verbindung mit einer Befristung der Lenkberechtigung und einer amtsärztlichen Nachuntersuchung bei Ablauf dieser Befristung verfügt werden«; »die Gründe für häufigere als zweimalige Kontrolluntersuchungen - in der Mitte
  und am Ende der Befristungszeit - darzulegen sind«. Die Rechenregel nimmt beides auf: `kontrolleOhneBefristung` und `begruendungNoetig`.

## Befunde

* **Die Befristung ist 60 Monate für Gruppe 1, 36 für Gruppe 2** (`hoechstdauer_grenzen`), jeweils nur bei Behandlung mit Insulin oder „bestimmten Tabletten“; ohne solche Behandlung regelt § 11 Abs 2 und 3 keine
  Höchstdauer (`befristung_ohne_insulin_nicht_geregelt`): `none` heißt „nicht von § 11 geregelt“, nicht „unbefristet erlaubt“; andere Vorschriften (§ 3 Abs 5, § 5 Abs 5 FSG) können befristen. **Abs 4 gilt
  auch ohne Insulin**: Wiederholte schwere Hypoglykämie oder Wahrnehmungsstörung verlangen Stellungnahme, Kontrollen und Nachuntersuchungen, im Wachzustand zusätzlich die Wartefrist (ebenfalls in
  `befristung_ohne_insulin_nicht_geregelt`).
* **Gruppe 2 hat fünf kumulative Voraussetzungen** (`gruppe2_alle_fuenf`): Fehlt eine, ist die Erteilung nicht möglich. Eine schwere Hypoglykämie in den letzten 12 Monaten oder eine
  Wahrnehmungsstörung schließen Gruppe 2 aus (`gruppe2_hypoglykaemie_schliesst_aus`), Gruppe 1 nicht: Dort bringt Abs 4 nur Stellungnahme, Kontrollen und Nachuntersuchungen.
* **Rechenregel für die Kontrollen** (`regelAbstandMonate`, `begruendungNoetig_grenzen`): Bei Befristung auf n Monate sind mindestens zwei Kontrollen vorzuschreiben, regelmäßig im Abstand von n/2 Monaten (60 →
  30; 36 → 18). Mehr als zwei oder ein anderer Abstand verlangen eine Begründung. **Lesart**: Der VwGH sagt „häufiger“ und „andere Zeitabstände“; ob auch „seltener als zweimal“ eine Begründung verlangt, steht im
  Rechtssatz nicht, das Modell behandelt jede Abweichung gleich (Begründung nötig). **Umkehrschluss**: Dass zwei Kontrollen im Regelabstand *keine* Begründung brauchen, sagt der Rechtssatz nicht ausdrücklich;
  nach dem Stammrechtssatz Ra 2014/11/0099 (Ra 2020/11/0152) sind „Zeitabstände zwischen Kontrolluntersuchungen“ allgemein nachvollziehbar zu begründen. Das Ergebnis „keine Begründung nötig“ von `begruendungNoetig` heißt daher nur: keine
  *nähere* Begründung im Sinn von Ra 2020/11/0052.
* **Drei Monate Wartefrist nach wiederholter schwerer Hypoglykämie im Wachzustand** (`wartefrist_grenzen`). **Lesart**: Die Frist wird wie eine Monatsfrist gezählt, frühester Tag ist der Folgetag des Tages, der dem
  Tag der letzten Episode zahlenmäßig entspricht (wie `Sehen.einaeugigkeitFruehestens`). Im Gesetz und, soweit gefunden, in der Rechtsprechung nicht geregelt.
* **Keine Befristung ohne Kontrolle, keine Kontrolle ohne Befristung** (`kontrolleOhneBefristung`): Eine Auflage der Kontrolluntersuchungen allein ist rechtswidrig (§ 2 Abs 1 letzter Satz).
* **Ohne Entscheidung nie erteilbar** (`entscheidung_offen_nie_erteilbar`): Das Ergebnis `unterBedingungen` hat die befürwortende fachärztliche Stellungnahme zur Voraussetzung.

## Nicht modelliert

* Welche Tabletten „bestimmte Tabletten“ sind: die Verordnung sagt es nicht; das Modell fragt nur die Wertung `mitInsulinOderTabletten`.
* Der Inhalt der fachärztlichen Stellungnahme und die Würdigung der Erklärung nach Abs 3 Z 1 (Beweisfragen), Abs 3 Z 3 (angemessene Überwachung).
* Der Beginn der Gruppe-2-Frist (Befristung ab Ausfertigung des Gutachtens, § 8 Abs 3a FSG, siehe `FSG/Gutachten`) und der Zeitpunkt der Kontrolltermine im Kalender.
* Welche weiteren Auflagen (etwa Blutzuckermessgerät) zulässig sind (§ 2 Abs 5 lässt weitere Einschränkungen zu, Ra 2020/11/0222).
* @nicht-modelliert p2/abs1/satz1: Aussprüche des Gutachtens (Nachuntersuchung, Kontrollen, Behelfe, Beschränkungen).
* @nicht-modelliert p2/abs1/z1-4: Aussprüche des Gutachtens, siehe `FSG/Gutachten`.
* @nicht-modelliert p2/abs2: Verkehrspsychologische Untersuchung; das Screening steht in `FSGGV/Verkehrspsychologie17`. Satz 2 verweist auf § 17 Abs 3 Z 1 und 2, Z 2 ist aufgehoben.
* @nicht-modelliert p2/abs3: Befristung oder Auflage nach dem Gutachten und Eintragung in den Führerschein; Befristung ab Ausfertigung siehe `FSG/Gutachten`.
* @nicht-modelliert p2/abs4: Alter der Stellungnahmen (höchstens sechs Monate) und Vorbefunde; das Alter rechnet `FSG/Gutachten`.
* @nicht-modelliert p2/abs5: Vorbehalt zusätzlicher Einschränkungen (Ermessen der Behörde).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 11 FSG-GV (Zuckerkrankheit: 60 und 36 Monate, Kontrollen, Wartefrist), § 2 Abs 1 FSG-GV, VwGH Ra 2020/11/0052, Ra 2015/11/0072 | `hoechstdauer_grenzen`, `gruppe2_alle_fuenf`, `begruendungNoetig_grenzen`, `kontrolle_nie_allein`, `wartefrist_grenzen`

namespace AustrianLawLean.FSGGV.Zucker

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.FSGGV.Eignung (Gruppe Teil)

/-- Ob eine Auflage nur in besonderen Ausnahmefällen in Betracht kommt (§ 10 Abs 2, § 15 Abs 2 FSG-GV) oder im Regelfall. -/
inductive Umfang where
  /-- Keine besondere Einschränkung auf Ausnahmefälle. -/
  | regel
  /-- Erteilbar nur in besonderen oder außergewöhnlichen, begründeten Fällen. -/
  | nurAusnahmefall
  deriving DecidableEq, Repr

/-- Kontrolluntersuchungen, die die Verordnung nur „erforderlichenfalls“ oder „gegebenenfalls“ vorsieht (§ 10 Abs 1 und 3, § 16 Abs 1); die zwingende Auflage steht in `Folge.kontrollAuflage`. -/
inductive Ermessen where
  /-- Keine Ermessensauflage. -/
  | keine
  /-- Auflage ärztlicher Kontrolluntersuchungen (mit amtsärztlichen Nachuntersuchungen), soweit erforderlich. -/
  | erforderlichenfalls
  deriving DecidableEq, Repr

/-- Höchster Abstand zwischen Kontrolluntersuchungen (§ 12b Abs 3 FSG-GV). -/
inductive Abstand where
  /-- Die Verordnung nennt an der Stelle keinen Abstand. -/
  | ohne
  /-- Höchstens so viele Monate. -/
  | hoechstens (monate : Nat)
  deriving DecidableEq, Repr

/-- Was § 11 für den Zuckerkranken anordnet: eine Höchstdauer der Lenkberechtigung in Monaten (`none`: § 11 regelt keine Höchstdauer), ob die Auflage ärztlicher Kontrolluntersuchungen und
    amtsärztlicher Nachuntersuchungen zu erteilen ist, und eine Wartefrist in Monaten nach der letzten schweren Hypoglykämie (`none`: keine). -/
structure Folge where
  /-- Höchstdauer in Monaten, gerechnet ab Ausfertigung des Gutachtens (§ 8 Abs 3a FSG, siehe `FSG/Gutachten`) (Gruppe 1: 60; Gruppe 2: 36). -/
  hoechstMonate : Option Nat := none
  /-- Auflage ärztlicher Kontrolluntersuchungen und amtsärztlicher Nachuntersuchungen. -/
  kontrollAuflage : Bool := false
  /-- Wartefrist in Monaten nach der letzten Episode (Abs 4 Satz 2: 3). -/
  wartefristMonate : Option Nat := none
  /-- Nur in Ausnahmefällen erteilbar (andere Krankheiten). -/
  umfang : Umfang := .regel
  /-- Kontrolluntersuchungen nach Ermessen (andere Krankheiten). -/
  ermessen : Ermessen := .keine
  /-- Höchster Abstand der Kontrolluntersuchungen (§ 12b Abs 3). -/
  abstand : Abstand := .ohne
  deriving DecidableEq, Repr

/-- Der Ausgang nach § 11 FSG-GV: nicht erteilbar, unter den Bedingungen der `Folge` erteilbar oder offen. `unterBedingungen` ist nie ein „ja“ ohne Folgen; die leere `Folge` heißt: erteilbar nur auf Grund der
    befürwortenden Stellungnahme nach Abs 1, die dafür vorliegen muss. -/
inductive Ausgang where
  /-- Die Lenkberechtigung darf nicht erteilt oder belassen werden. -/
  | nichtErteilbar
  /-- Erteilbar, aber nur mit den genannten Folgen (Befristung, Auflage, Wartefrist). -/
  | unterBedingungen (folge : Folge)
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Ausgang als Ergebnis für die Eignungsprüfung (`Eignung.gesundheitTeil`, Eingabe `sonderregel`): nicht erteilbar ist nicht erfüllt, unter Bedingungen ist unter Bedingungen, offen bleibt offen. -/
def Ausgang.teil : Ausgang → Teil
  | .nichtErteilbar => .nichtErfuellt
  | .unterBedingungen _ => .unterBedingungen
  | .offen => .offen

/-- Zwei notwendige Bedingungen für dieselbe Lenkberechtigung zusammen: Schließt eine aus, ist nichts erteilbar; ist eine offen, bleibt es offen; sonst gelten beide Folgen, wobei die strengere Höchstdauer, jede Auflage, die Ausnahmefall-Beschränkung und der kürzere Abstand zählen. -/
def Ausgang.und : Ausgang → Ausgang → Ausgang
  | .nichtErteilbar, _ => .nichtErteilbar
  | _, .nichtErteilbar => .nichtErteilbar
  | .offen, _ => .offen
  | _, .offen => .offen
  | .unterBedingungen a, .unterBedingungen b =>
      .unterBedingungen
        { hoechstMonate := match a.hoechstMonate, b.hoechstMonate with
            | some x, some y => some (min x y)
            | some x, none => some x
            | none, y => y
          kontrollAuflage := a.kontrollAuflage || b.kontrollAuflage
          wartefristMonate := match a.wartefristMonate, b.wartefristMonate with
            | some x, some y => some (max x y)
            | some x, none => some x
            | none, y => y
          umfang := if a.umfang = .nurAusnahmefall ∨ b.umfang = .nurAusnahmefall then .nurAusnahmefall else .regel
          ermessen := if a.ermessen = .erforderlichenfalls ∨ b.ermessen = .erforderlichenfalls then .erforderlichenfalls else .keine
          abstand := match a.abstand, b.abstand with
            | .hoechstens x, .hoechstens y => .hoechstens (min x y)
            | .hoechstens x, .ohne => .hoechstens x
            | .ohne, y => y }

/-- Eine neue Regel antwortet erst ab ihrem Stichtag; davor ist der Ausgang offen (alte Fassungen sind nicht gelesen). -/
def Ausgang.seit (stichtag tag : Datum) (a : Ausgang) : Ausgang := if tag.lt stichtag then .offen else a

/-- Ausschluss schlägt offen, offen schlägt erteilbar, und die strengeren Folgen gelten; vor dem Stichtag ist alles offen, der Stichtag selbst zählt schon. -/
theorem ausgang_und_faelle :
    Ausgang.und .offen .nichtErteilbar = .nichtErteilbar ∧ Ausgang.und .nichtErteilbar .offen = .nichtErteilbar ∧
    Ausgang.und .offen (.unterBedingungen {}) = .offen ∧ Ausgang.und (.unterBedingungen {}) .offen = .offen ∧
    Ausgang.und (.unterBedingungen { hoechstMonate := some 60, abstand := .hoechstens 36 })
      (.unterBedingungen { hoechstMonate := some 36, kontrollAuflage := true, wartefristMonate := some 3, umfang := .nurAusnahmefall, abstand := .hoechstens 12 }) =
      .unterBedingungen { hoechstMonate := some 36, kontrollAuflage := true, wartefristMonate := some 3, umfang := .nurAusnahmefall, abstand := .hoechstens 12 } ∧
    Ausgang.und (.unterBedingungen { hoechstMonate := some 36, ermessen := .erforderlichenfalls }) (.unterBedingungen {}) =
      .unterBedingungen { hoechstMonate := some 36, ermessen := .erforderlichenfalls } ∧
    Ausgang.seit ⟨2018, 3, 1⟩ ⟨2018, 2, 28⟩ (.unterBedingungen {}) = .offen ∧
    Ausgang.seit ⟨2018, 3, 1⟩ ⟨2018, 3, 1⟩ .nichtErteilbar = .nichtErteilbar := by
  decide

/-- Die Wertungen des Gutachters und Facharztes zur Zuckerkrankheit; Voreinstellung bei allen `offen`. -/
structure Eingabe where
  /-- Gruppe der beantragten Klasse. -/
  gruppe : Gruppe
  /-- Abs 1: Eine befürwortende fachärztliche Stellungnahme (Risikoverständnis, Beherrschung des Zustands) liegt vor (`ja`). -/
  stellungnahmeBefuerwortend : Wertung := .offen
  /-- Abs 2 und 3: Der Zuckerkranke muss mit Insulin oder „bestimmten Tabletten“ behandelt werden (`ja`). -/
  mitInsulinOderTabletten : Wertung := .offen
  /-- Abs 3 Z 1: Es ist in den letzten 12 Monaten keine schwere Hypoglykämie aufgetreten (`ja` = keine). -/
  keineSchwereHypoglykaemie12Monate : Wertung := .offen
  /-- Abs 3 Z 2: Es besteht keine Hypoglykämie-Wahrnehmungsstörung (`ja` = keine). -/
  keineWahrnehmungsstoerung : Wertung := .offen
  /-- Abs 3 Z 3: Angemessene Überwachung durch Blutzuckertests (mindestens zweimal täglich und zu den Fahrzeiten) ist nachgewiesen (`ja`). -/
  ueberwachungNachgewiesen : Wertung := .offen
  /-- Abs 3 Z 4: Der Lenker zeigt, dass er die Risiken versteht (`ja`). -/
  risikenVerstanden : Wertung := .offen
  /-- Abs 3 Z 5: Es liegen keine anderen Komplikationen vor, die das Lenken ausschließen (`ja` = keine). -/
  keineAnderenKomplikationen : Wertung := .offen
  /-- Abs 4: Wiederholte schwere Hypoglykämie im Wachzustand (zwei Mal in 12 Monaten, `ja` = ja). -/
  wiederholteSchwereHypoglykaemieWach : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 11 Abs 3 Z 1 bis 5: Alle fünf Voraussetzungen der Gruppe 2 zusammen.
    * @key p11/abs3/satz1, p11/abs3/z1, p11/abs3/z2, p11/abs3/z3, p11/abs3/z4, p11/abs3/z5 -/
def gruppe2Voraussetzungen (e : Eingabe) : Wertung :=
  und e.keineSchwereHypoglykaemie12Monate
    (und e.keineWahrnehmungsstoerung
      (und e.ueberwachungNachgewiesen (und e.risikenVerstanden e.keineAnderenKomplikationen)))

/-- Höchstdauer der Lenkberechtigung in Monaten bei Behandlung mit Insulin oder Tabletten: 60 (Gruppe 1, Abs 2) und 36 (Gruppe 2, Abs 3). -/
def hoechstMonate : Gruppe → Nat
  | .eins => 60
  | .zwei => 36

/-- Die Entscheidung nach § 11. Zuerst Abs 1 (befürwortende Stellungnahme), dann die Behandlung (Abs 2/3): mit Behandlung Gruppe 1 mit 60 Monaten und Auflage (und, bei wiederholter schwerer Hypoglykämie im
    Wachzustand, Wartefrist von 3 Monaten), Gruppe 2 nur bei allen fünf Voraussetzungen mit 36 Monaten und Auflage. Ohne Insulin oder Tabletten gilt Abs 4 für alle Zuckerkranken: Wiederholte schwere Hypoglykämie im
    Wachzustand ergibt Auflage und Wartefrist, eine Wahrnehmungsstörung die Auflage (jeweils ohne Höchstdauer, weil Abs 2 und 3 nur die Behandelten betreffen); nur wenn beides ausgeschlossen ist, bleibt es bei der
    schon vorliegenden Stellungnahme nach Abs 1 (`Folge` leer). Ist eines davon offen, bleibt der Ausgang offen. Erfasst ist nur die wiederholte schwere Hypoglykämie im Wachzustand (`wiederholteSchwereHypoglykaemieWach`);
    die wiederholte schwere Hypoglykämie außerhalb des Wachzustands (Abs 4 Satz 1) rechnet `abs4Auflage`.
    * @key p11/abs1, p11/abs2, p11/abs4/satz2 -/
def entscheidung (e : Eingabe) : Ausgang :=
  match e.stellungnahmeBefuerwortend with
  | .nein => .nichtErteilbar
  | .offen => .offen
  | .ja =>
    match e.mitInsulinOderTabletten with
    | .offen => .offen
    | .nein =>
      -- Abs 4 gilt für alle Zuckerkranken, nicht nur bei Insulin oder Tabletten.
      match e.wiederholteSchwereHypoglykaemieWach, e.keineWahrnehmungsstoerung with
      | .ja, _ => .unterBedingungen { kontrollAuflage := true, wartefristMonate := some 3 }
      | _, .nein => .unterBedingungen { kontrollAuflage := true }
      | .nein, .ja => .unterBedingungen {}
      | _, _ => .offen
    | .ja =>
      match e.gruppe with
      | .eins =>
        match e.wiederholteSchwereHypoglykaemieWach with
        | .ja => .unterBedingungen { hoechstMonate := some 60, kontrollAuflage := true, wartefristMonate := some 3 }
        | .nein => .unterBedingungen { hoechstMonate := some 60, kontrollAuflage := true }
        | .offen => .offen
      | .zwei =>
        match gruppe2Voraussetzungen e with
        | .ja => .unterBedingungen { hoechstMonate := some 36, kontrollAuflage := true }
        | .nein => .nichtErteilbar
        | .offen => .offen

/-- § 11 Abs 4 Satz 1 für alle Zuckerkranken: Bei zwei schweren Hypoglykämien innerhalb von zwölf Monaten (ob im Wachzustand oder nicht) oder einer Wahrnehmungsstörung nur nach befürwortender Stellungnahme und unter der Auflage
    der Kontrolluntersuchungen. Ohne eines davon sagt der Satz nichts.
    * @key p11/abs4/satz1 -/
def abs4Auflage (wiederholteSchwere wahrnehmungsstoerung stellungnahme : Wertung) : Ausgang :=
  match oder wiederholteSchwere wahrnehmungsstoerung with
  | .ja => match stellungnahme with
    | .nein => .nichtErteilbar
    | .offen => .offen
    | .ja => .unterBedingungen { kontrollAuflage := true }
  | _ => .offen

theorem abs4_auflage_faelle :
    abs4Auflage .ja .nein .ja = .unterBedingungen { kontrollAuflage := true } ∧ abs4Auflage .nein .ja .ja = .unterBedingungen { kontrollAuflage := true } ∧
    abs4Auflage .ja .nein .nein = .nichtErteilbar ∧ abs4Auflage .ja .nein .offen = .offen ∧ abs4Auflage .nein .nein .ja = .offen ∧
    abs4Auflage .offen .nein .ja = .offen := by
  decide

/-- Ohne befürwortende fachärztliche Stellungnahme (Abs 1) und ohne Entscheidung über sie ist nie etwas erteilbar: `nein` ergibt `nichtErteilbar`, `offen` bleibt `offen`. -/
theorem entscheidung_offen_nie_erteilbar (e : Eingabe) :
    (e.stellungnahmeBefuerwortend = .nein → entscheidung e = .nichtErteilbar) ∧
    (e.stellungnahmeBefuerwortend = .offen → entscheidung e = .offen) := by
  constructor <;> intro h <;> simp [entscheidung, h]

/-- Abs 2 und 3, Grenzen: Gruppe 1 mit Insulin bekommt 60 Monate und Auflage, Gruppe 2 mit allen fünf Voraussetzungen 36 Monate; ohne Insulin keine Höchstdauer; Gruppe 2 mit einer Wahrnehmungsstörung nicht erteilbar. -/
theorem hoechstdauer_grenzen :
    hoechstMonate .eins = 60 ∧ hoechstMonate .zwei = 36 ∧
    entscheidung { gruppe := .eins, stellungnahmeBefuerwortend := .ja, mitInsulinOderTabletten := .ja, wiederholteSchwereHypoglykaemieWach := .nein } =
      .unterBedingungen { hoechstMonate := some 60, kontrollAuflage := true } ∧
    entscheidung { gruppe := .zwei, stellungnahmeBefuerwortend := .ja, mitInsulinOderTabletten := .ja,
                   keineSchwereHypoglykaemie12Monate := .ja, keineWahrnehmungsstoerung := .ja, ueberwachungNachgewiesen := .ja,
                   risikenVerstanden := .ja, keineAnderenKomplikationen := .ja } =
      .unterBedingungen { hoechstMonate := some 36, kontrollAuflage := true } := by
  decide

/-- Ohne Behandlung mit Insulin oder Tabletten regelt § 11 Abs 2 und 3 keine Höchstdauer (`none` bedeutet „nicht geregelt“, nicht „unbefristet erlaubt“); Abs 4 gilt aber trotzdem: Wiederholte schwere
    Hypoglykämie im Wachzustand bringt Auflage und Wartefrist, eine Wahrnehmungsstörung die Auflage, und fehlt eine der beiden Angaben, ist der Ausgang offen. -/
theorem befristung_ohne_insulin_nicht_geregelt :
    entscheidung { gruppe := .eins, stellungnahmeBefuerwortend := .ja, mitInsulinOderTabletten := .nein,
                   wiederholteSchwereHypoglykaemieWach := .nein, keineWahrnehmungsstoerung := .ja } = .unterBedingungen {} ∧
    entscheidung { gruppe := .zwei, stellungnahmeBefuerwortend := .ja, mitInsulinOderTabletten := .nein,
                   wiederholteSchwereHypoglykaemieWach := .nein, keineWahrnehmungsstoerung := .ja } = .unterBedingungen {} ∧
    entscheidung { gruppe := .eins, stellungnahmeBefuerwortend := .ja, mitInsulinOderTabletten := .nein,
                   wiederholteSchwereHypoglykaemieWach := .ja, keineWahrnehmungsstoerung := .ja } =
      .unterBedingungen { kontrollAuflage := true, wartefristMonate := some 3 } ∧
    entscheidung { gruppe := .eins, stellungnahmeBefuerwortend := .ja, mitInsulinOderTabletten := .nein,
                   wiederholteSchwereHypoglykaemieWach := .nein, keineWahrnehmungsstoerung := .nein } =
      .unterBedingungen { kontrollAuflage := true } ∧
    entscheidung { gruppe := .eins, stellungnahmeBefuerwortend := .ja, mitInsulinOderTabletten := .nein } = .offen ∧
    (Folge.hoechstMonate {} = none) := by
  decide

/-- Abs 3 Z 1 bis 5: Fehlt bei Gruppe 2 mit Insulin eine einzige der fünf Voraussetzungen, ist die Lenkberechtigung nicht erteilbar; je ein Beispiel für jede Ziffer. -/
theorem gruppe2_alle_fuenf :
    entscheidung { gruppe := .zwei, stellungnahmeBefuerwortend := .ja, mitInsulinOderTabletten := .ja,
                   keineSchwereHypoglykaemie12Monate := .nein, keineWahrnehmungsstoerung := .ja, ueberwachungNachgewiesen := .ja,
                   risikenVerstanden := .ja, keineAnderenKomplikationen := .ja } = .nichtErteilbar ∧
    entscheidung { gruppe := .zwei, stellungnahmeBefuerwortend := .ja, mitInsulinOderTabletten := .ja,
                   keineSchwereHypoglykaemie12Monate := .ja, keineWahrnehmungsstoerung := .nein, ueberwachungNachgewiesen := .ja,
                   risikenVerstanden := .ja, keineAnderenKomplikationen := .ja } = .nichtErteilbar ∧
    entscheidung { gruppe := .zwei, stellungnahmeBefuerwortend := .ja, mitInsulinOderTabletten := .ja,
                   keineSchwereHypoglykaemie12Monate := .ja, keineWahrnehmungsstoerung := .ja, ueberwachungNachgewiesen := .nein,
                   risikenVerstanden := .ja, keineAnderenKomplikationen := .ja } = .nichtErteilbar ∧
    entscheidung { gruppe := .zwei, stellungnahmeBefuerwortend := .ja, mitInsulinOderTabletten := .ja,
                   keineSchwereHypoglykaemie12Monate := .ja, keineWahrnehmungsstoerung := .ja, ueberwachungNachgewiesen := .ja,
                   risikenVerstanden := .nein, keineAnderenKomplikationen := .ja } = .nichtErteilbar ∧
    entscheidung { gruppe := .zwei, stellungnahmeBefuerwortend := .ja, mitInsulinOderTabletten := .ja,
                   keineSchwereHypoglykaemie12Monate := .ja, keineWahrnehmungsstoerung := .ja, ueberwachungNachgewiesen := .ja,
                   risikenVerstanden := .ja, keineAnderenKomplikationen := .nein } = .nichtErteilbar ∧
    entscheidung { gruppe := .zwei, stellungnahmeBefuerwortend := .ja, mitInsulinOderTabletten := .ja,
                   keineSchwereHypoglykaemie12Monate := .ja, keineWahrnehmungsstoerung := .ja, ueberwachungNachgewiesen := .ja,
                   risikenVerstanden := .offen, keineAnderenKomplikationen := .ja } = .offen := by
  decide

/-- Abs 3 und 4: Eine Wahrnehmungsstörung oder eine schwere Hypoglykämie in den letzten 12 Monaten schließt Gruppe 2 aus; bei Gruppe 1 mit Insulin bleibt die Lenkberechtigung nach Abs 2 und 4 mit Auflage möglich. -/
theorem gruppe2_hypoglykaemie_schliesst_aus :
    entscheidung { gruppe := .zwei, stellungnahmeBefuerwortend := .ja, mitInsulinOderTabletten := .ja, keineWahrnehmungsstoerung := .nein } = .nichtErteilbar ∧
    entscheidung { gruppe := .eins, stellungnahmeBefuerwortend := .ja, mitInsulinOderTabletten := .ja, keineWahrnehmungsstoerung := .nein,
                   wiederholteSchwereHypoglykaemieWach := .nein } =
      .unterBedingungen { hoechstMonate := some 60, kontrollAuflage := true } := by
  decide

/-- Abs 4 Satz 2: Mit wiederholter schwerer Hypoglykämie im Wachzustand tritt bei Gruppe 1 die Wartefrist von drei Monaten zur Befristung und Auflage. -/
theorem wartefrist_folge :
    entscheidung { gruppe := .eins, stellungnahmeBefuerwortend := .ja, mitInsulinOderTabletten := .ja, wiederholteSchwereHypoglykaemieWach := .ja } =
      .unterBedingungen { hoechstMonate := some 60, kontrollAuflage := true, wartefristMonate := some 3 } := by
  decide

/-- Frühester Tag nach einer Wartezeit in ganzen Monaten (Lesart wie `Sehen.einaeugigkeitFruehestens`): der Folgetag des Tages, dessen Zahl dem Beginn entspricht. Gemeinsamer Rechenkern der Wartezeiten dieser Verordnung. -/
def fruehestensNach (beginn : Datum) (monate : Nat) : Datum :=
  Datum.folgetag (Datum.plusMonate beginn monate)

/-- Abs 4 Satz 2: Frühester Tag der Erteilung oder Verlängerung nach der letzten schweren Hypoglykämie. **Lesart**: Die Drei-Monate-Frist endet mit Ablauf des Tages, der durch seine Zahl dem Tag der letzten
    Episode entspricht; frühester Erteilungstag ist der Folgetag. -/
def wartefristFruehestens (letzteEpisode : Datum) : Datum :=
  fruehestensNach letzteEpisode 3

/-- Abs 4 Satz 2 an der Grenze: Letzte Episode am 10. 9. 2026: Am 10. 12. 2026 noch nicht, am 11. 12. 2026 ja (Lesart). -/
theorem wartefrist_grenzen :
    Datum.le (wartefristFruehestens ⟨2026, 9, 10⟩) ⟨2026, 12, 10⟩ = false ∧
    Datum.le (wartefristFruehestens ⟨2026, 9, 10⟩) ⟨2026, 12, 11⟩ = true := by
  decide

/-- Rechenregel zum Rechtssatz des VwGH (Ra 2020/11/0052): Bei einer Befristung auf n Monate sind implizit mindestens zwei Kontrolluntersuchungen vorzuschreiben, also im Abstand von n/2 Monaten (60 Monate: 30 Monate = 2,5 Jahre). -/
def regelAbstandMonate (befristungMonate : Nat) : Nat := befristungMonate / 2

/-- Mindestzahl der Kontrolluntersuchungen im Befristungszeitraum nach dem Rechtssatz: zwei. -/
def mindestKontrollen : Nat := 2

/-- Eine „nähere Begründung“ ist nötig, wenn mehr als zwei Kontrolluntersuchungen oder ein anderer Abstand als `regelAbstandMonate` vorgeschrieben werden (**Lesart**: jede Abweichung). -/
def begruendungNoetig (befristungMonate anzahlKontrollen abstandMonate : Nat) : Bool :=
  decide (mindestKontrollen < anzahlKontrollen) || decide (abstandMonate ≠ regelAbstandMonate befristungMonate)

/-- Rechenregel, beidseitig: Bei 60 Monaten Befristung ist der Regelabstand 30 Monate (2,5 Jahre); zwei Kontrollen im Abstand 30 brauchen keine Begründung; drei Kontrollen oder ein Abstand von 29 oder 12 Monaten brauchen sie;
    bei 36 Monaten (Gruppe 2) ist der Regelabstand 18 Monate. -/
theorem begruendungNoetig_grenzen :
    regelAbstandMonate 60 = 30 ∧ regelAbstandMonate 36 = 18 ∧
    begruendungNoetig 60 2 30 = false ∧ begruendungNoetig 60 3 30 = true ∧
    begruendungNoetig 60 2 29 = true ∧ begruendungNoetig 60 4 12 = true ∧ begruendungNoetig 36 2 18 = false := by
  decide

/-- § 2 Abs 1 letzter Satz FSG-GV (nach dem Stammrechtssatz Ra 2014/11/0099): Eine Auflage ärztlicher Kontrolluntersuchungen allein, also ohne Befristung oder ohne amtsärztliche Nachuntersuchung bei Ablauf, ist unzulässig.
    * @key p2/abs1/s1 -/
def kontrolleOhneBefristung (kontrollAuflage befristet nachuntersuchungBeiAblauf : Bool) : Bool :=
  kontrollAuflage && !(befristet && nachuntersuchungBeiAblauf)

/-- Die Auflage von Kontrolluntersuchungen allein ist unzulässig; mit Befristung und Nachuntersuchung ist sie es nicht. -/
theorem kontrolle_nie_allein :
    kontrolleOhneBefristung true false false = true ∧ kontrolleOhneBefristung true true false = true ∧
    kontrolleOhneBefristung true false true = true ∧ kontrolleOhneBefristung true true true = false ∧
    kontrolleOhneBefristung false false false = false := by
  decide

end AustrianLawLean.FSGGV.Zucker
