import AustrianLawLean.FSG.Klassen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gesundheitliche Eignung: Gruppen, Größe, Gesundheit, Behinderungen, Hörvermögen (FSG-GV §§ 1, 3, 4, 5, 6, 9)

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Führerscheingesetz-Gesundheitsverordnung, Gesetzesnummer `10012726`: § 1 `NOR40131370`, § 3 `NOR40131372`,
§ 4 `NOR40131373`, § 5 `NOR40037062`, § 6 `NOR40174989`, § 9 `NOR12158011`.

§ 1 Z 7 bis 9 FSG-GV (Auszug): „7. Beobachtungsfahrt: eine Fahrt von mindestens 30 Minuten für die Gruppe 1 und mindestens 45 Minuten für die Gruppe 2 im Beisein eines Amtsarztes und/oder
gegebenenfalls eines technischen Sachverständigen. […] Die Beobachtungsfahrt hat insbesondere zu umfassen: a) Überqueren von mindestens vier ungeregelten Kreuzungen, […] 8. Gruppe 1:
Kraftfahrzeuge der Klassen AM, A(A1, A2), B, BE und F, 9. Gruppe 2: Kraftfahrzeuge der Klassen C(C1), CE(C1E), D(D1) und DE(D1E).“

§ 3 Abs 1 FSG-GV: „Als zum Lenken von Kraftfahrzeugen einer bestimmten Fahrzeugklasse im Sinne des § 8 FSG gesundheitlich geeignet gilt, wer für das sichere Beherrschen dieser Kraftfahrzeuge
und das Einhalten der für das Lenken dieser Kraftfahrzeuge geltenden Vorschriften 1. die nötige körperliche und psychische Gesundheit besitzt, 2. die nötige Körpergröße besitzt, 3. ausreichend
frei von Behinderungen ist und 4. aus ärztlicher Sicht über die nötige kraftfahrspezifische Leistungsfähigkeit verfügt. […]“

§ 3 Abs 4 FSG-GV: „Besitzer einer Lenkberechtigung, bei denen Erkrankungen oder Behinderungen festgestellt wurden, die nach den nachfolgenden Bestimmungen die Eignung zum Lenken von
Kraftfahrzeugen ausschließen würden, gelten dann als geeignet zum Lenken von Kraftfahrzeugen der Gruppe 1, wenn sie 1. während der, der Feststellung der Erkrankung oder Behinderungen
unmittelbar vorangehenden zwei Jahre Kraftfahrzeuge tatsächlich gelenkt haben und 2. die Annahme gerechtfertigt ist, daß ein Ausgleich des bestehenden Mangels durch erlangte Geübtheit
eingetreten ist. Der Eintritt dieses Ausgleichs und die Dauer des Vorliegens dieser Eignung ist durch das ärztliche Gutachten nötigenfalls im Zusammenhang mit einer Beobachtungsfahrt
festzustellen und darf nur auf höchstens fünf Jahre ausgesprochen werden. […]“

§ 3 Abs 5 FSG-GV: „Personen mit einer fortschreitenden Erkrankung kann eine Lenkberechtigung befristet erteilt oder belassen werden unter der Auflage ärztlicher Kontrolluntersuchungen und
amtsärztlicher Nachuntersuchungen. Die Auflage kann aufgehoben werden, sobald sich die Erkrankung oder Behinderung stabilisiert hat.“

§ 4 FSG-GV: „(1) Die Eignung einer Person zum Lenken von Kraftfahrzeugen setzt eine Körpergröße von mindestens 155 cm und bei Kraftfahrzeugen der Klassen C(C1), CE(C1E), D(D1) und DE(D1E) von
mindestens 160 cm voraus. (2) Personen, deren Körpergröße das im Abs. 1 angeführte Mindestmaß nicht erreicht, gelten unter den in § 8 Abs. 3 Z 2 oder 3 FSG angeführten Voraussetzungen als zum
Lenken von Kraftfahrzeugen geeignet, wenn dieser Mangel durch die Verwendung von Behelfen, Fahrzeugen mit bestimmten Merkmalen oder Ausgleichkraftfahrzeugen ausgeglichen werden kann.“

§ 5 Abs 1 FSG-GV: „Als zum Lenken von Kraftfahrzeugen hinreichend gesund gilt eine Person, bei der keine der folgenden Krankheiten festgestellt wurde: 1. schwere Allgemeinerkrankungen oder
schwere lokale Erkrankungen, die das sichere Beherrschen des Kraftfahrzeuges und das Einhalten der für das Lenken des Kraftfahrzeuges geltenden Vorschriften beeinträchtigen könnten, 2.
organische Erkrankungen des zentralen oder peripheren Nervensystems, die […] beeinträchtigen könnten, 3. Erkrankungen, bei denen es zu unvorhersehbaren Bewußtseinsstörungen oder -trübungen
kommt, 4. schwere psychische Erkrankungen gemäß § 13 sowie: a) Alkoholabhängigkeit oder b) andere Abhängigkeiten, die […] beeinträchtigen könnten, 5. Augenerkrankungen, die das Sehvermögen
beeinträchtigen.“

§ 6 FSG-GV: „(1) Als zum Lenken von Kraftfahrzeugen hinreichend frei von Behinderungen gilt eine Person, bei der keine der folgenden Behinderungen vorliegt: 1. grobe Störungen des Raum- und
Muskelsinnes, des Tastgefühles oder der Koordination der Muskelbewegungen, die das sichere Beherrschen des Kraftfahrzeuges beeinträchtigen können, 2. organische Veränderungen, die eine
respiratorische Insuffizienz verursachen, 3. Defekte an Gliedmaßen, die das sichere Beherrschen des Kraftfahrzeuges beeinträchtigen können, […] 5. eingeschränkte Beweglichkeit der Gelenke,
Muskulatur und Gliedmaßen, die das sichere Beherrschen des Kraftfahrzeuges beeinträchtigen kann, 6. mangelhaftes Sehvermögen oder 7. mangelhaftes Hörvermögen oder Störungen des
Gleichgewichtes. (2) Personen, bei denen Defekte an den Gliedmaßen im Sinne des Abs. 1 Z 3 oder 5 festgestellt wurden, die durch Verwendung von Körperersatzstücken oder Behelfen oder von
Fahrzeugen mit bestimmten Merkmalen oder von Invalidenkraftfahrzeugen oder Ausgleichkraftfahrzeugen ausgeglichen werden können, gelten unter den in § 8 Abs. 3 Z 2 oder 3 FSG angeführten
Voraussetzungen als zum Lenken von Kraftfahrzeugen bedingt oder beschränkt geeignet.“

§ 9 FSG-GV (Auszug): „Das in § 6 Abs. 1 Z 7 angeführte mangelhafte Hörvermögen liegt vor, wenn ohne Verwendung von Hörbehelfen nicht erreicht wird ein Hörvermögen bei beidohriger Prüfung
1. für das Lenken von Kraftfahrzeugen der Gruppe 1 für Konversationssprache auf eine Entfernung von mindestens 1 m, 2. für das Lenken von Kraftfahrzeugen der Gruppe 2 für Konversationssprache
auf eine Entfernung von 6 m. Wird das in Z 1 oder 2 angeführte Hörvermögen nicht erreicht, so ist eine fachärztliche Stellungnahme erforderlich, […]“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH, Norm „FSG-GV 1997 §2“ (34 Treffer, 10 gelesen) und „FSG 1997 §3“ (119 Treffer, 10 gelesen) am 10. Dezember 2026.

* **VwGH Ra 2021/11/0191** (30. November 2023, `ECLI:AT:VWGH:2023:RA2021110191.L03`): »Sowohl die in § 17 Abs. 1 Z 1 FSG-GV 1997 genannte kraftfahrspezifische Leistungsfähigkeit als auch die
  in Z 2 leg. cit genannte Bereitschaft zur Verkehrsanpassung sind jeweils als Teil der gesundheitlichen Eignung zum Lenken von Kraftfahrzeugen zu verstehen«; gleichlautend Ra 2023/11/0163 L01
  (30. Jänner 2025, `ECLI:AT:VWGH:2025:RA2023110163.L01`, zu § 1 Z 3 FSG-GV): Beide sind »Teil der gesundheitlichen Eignung, die ihrerseits eine unabdingbare Voraussetzung für die Erteilung
  (vgl. § 3 Abs. 1 Z 3 FSG) und für die Beibehaltung (vgl. § 24 Abs. 1 FSG) einer Lenkerberechtigung ist«. Anwendung im Modell: Die kraftfahrspezifische Leistungsfähigkeit steht in der Eignung
  neben Gesundheit, Größe und Behinderungen (`gesamt`, Feld `leistungsfaehigkeit`); dass § 3 Abs 1 Z 4 „aus ärztlicher Sicht“ von der verkehrspsychologischen Leistungsfähigkeit spricht, ist eine
  Frage der Beweisaufnahme, nicht des Modells.
* **VwGH Ra 2020/11/0222** (11. April 2022, `ECLI:AT:VWGH:2022:RA2020110222.L07`, § 12a FSG-GV): Die Aufzählung der Auflagen in der Verordnung ist nicht abschließend, weil § 2 Abs 5 FSG-GV »die Möglichkeit zusätzlicher Einschränkungen der Lenkberechtigung als der in der FSG-GV 1997 ausdrücklich vorgesehenen offenlässt«. Anwendung: Alle Auflagen, die das Modell kennt, sind die
  ausdrücklich genannten; es gibt darüber hinaus weitere (siehe `FSG/Gutachten`).
* **VwGH 2003/11/0315** (20. April 2004, `ECLI:AT:VWGH:2004:2003110315.X01`): »§ 3 Abs. 5 zweiter Satz FSG-GV 1997 regelt, dass eine Stabilisierung der Erkrankung oder Behinderung die Grundlage für die
  Aufhebung der bei der befristeten Erteilung oder Belassung der Lenkberechtigung zu verfügenden Auflagen bildet. Damit ist im gegebenen Zusammenhang nicht schon eine vorübergehende, sondern eine
  dauerhafte Stabilisierung […] gemeint.« Im Modell nicht erfasst (die Prognose ist Sache des Sachverständigen).

## Befunde

* **Die Eignung ist ein „und“ aus vier Teilen** (`gesamt`, `gesamt_nicht_erfuellt_dominiert`): Fehlt ein Teil (`nichtErfuellt`), fehlt die Eignung, gleichgültig wie die anderen ausfallen; ein offener Teil
  macht das Ganze höchstens offen, nie erfüllt (`gesamt_erfuellt_nur_wenn_alle`). Bedingungen in einem Teil (`unterBedingungen`) übertragen sich auf das Ganze.
* **Körpergröße: 155 cm für Gruppe 1, 160 cm für Gruppe 2** (`groesse_grenzen`). Wer kleiner ist, ist nicht automatisch ungeeignet: Ist der Mangel durch Behelfe oder Ausgleichfahrzeuge ausgleichbar, gilt
  die Person unter den Voraussetzungen des § 8 Abs 3 Z 2 oder 3 FSG als geeignet (`unterBedingungen`).
* **„Hinreichend gesund“ ist nur die Regel** (`hinreichend_gesund_nein_ist_nicht_unbedingt_nein`): Das „nein“ des § 5 (eine der Krankheiten ist festgestellt) führt für sich zu keinem Ausgang; die
  Sonderregeln der einzelnen Krankheiten (etwa § 11 für die Zuckerkrankheit, `FSGGV/Zucker`) können eine Lenkberechtigung unter Auflagen erlauben. `gesundheitTeil` nimmt sie als Parameter; ohne Angabe bleibt der Teil offen (nicht „nicht erfüllt“).
* **Gruppe 2 hat keine Geübtheitsregel** (`geuebtheit_nur_gruppe1`): § 3 Abs 4 gilt nur für „Kraftfahrzeugen der Gruppe 1“, höchstens fünf Jahre.
* **Die Beobachtungsfahrt dauert 30 oder 45 Minuten** (`beobachtungsfahrt_grenzen`) und führt über mindestens vier ungeregelte Kreuzungen.
* **Das Hörvermögen entscheidet nur zu „erreicht“** (`hoeren_nie_erfuellt_ohne_erreichen`): 1 m (Gruppe 1) und 6 m (Gruppe 2) bei beidohriger Prüfung; wird die Entfernung nicht erreicht, schreibt § 9 eine
  fachärztliche Stellungnahme vor, und das Modell entscheidet nichts (`offen`).

## Nicht modelliert

* Die Krankheitsgruppen stehen in eigenen Modulen: § 7 und § 8 (`FSGGV/Sehen`), § 10 (`FSGGV/Herz10`), § 11 (`FSGGV/Zucker`), §§ 12 bis 12b (`FSGGV/Anfaelle12`), §§ 13 bis 16 (`FSGGV/Psyche13`).
* Der Inhalt der ärztlichen Untersuchung (§ 3 Abs 2), Beweisfragen und die Würdigung von Befunden; die Frage, ob eine Krankheit „schwer“ ist, ob ein Defekt das sichere Beherrschen „beeinträchtigen
  könnte“ und ob ein Ausgleich vertretbar ist, sind Wertungen des Gutachters (Felder von `Befund`, Voreinstellung `offen`).
* § 3 Abs 4 Satz 3 (verkehrspsychologische Stellungnahme bei Bedenken nach der Beobachtungsfahrt) und die Erkrankung „fortschreitend“ (Abs 5): Das Modell kennt weder die Aufhebung der Auflage noch die
  Prognose.
* Das Verhältnis von § 3 Abs 4 (Geübtheit) zu den Sonderregeln: Bei Mängeln des Sehvermögens (Verlust eines Auges) geht § 8 FSG-GV vor, `geuebtheit` kommt dann nicht in Frage (VwGH 2000/11/0242, siehe `FSGGV/Sehen`); `geuebtheit` weiß davon nichts.
* Die Anlage zur Verordnung (Muster des Gutachtens).
* @nicht-modelliert p1/t1: Einleitung der Begriffsbestimmungen.
* @nicht-modelliert p1/z1-6: Begriffsbestimmungen (Gutachten, Stellungnahme, Untersuchung), die Regeln dazu stehen in §§ 2, 8 und 22.
* @nicht-modelliert p1/z7/satz2: Inhalt der Beobachtungsfahrt (Beherrschung, Verhalten), Würdigung des Amtsarztes.
* @nicht-modelliert p1/z7/litb: Weiterer Inhalt der Beobachtungsfahrt ohne eigene Rechtsfolge.
* @nicht-modelliert p1/z7/litc: Weiterer Inhalt der Beobachtungsfahrt ohne eigene Rechtsfolge.
* @nicht-modelliert p1/z7/litd: Weiterer Inhalt der Beobachtungsfahrt ohne eigene Rechtsfolge.
* @nicht-modelliert p1/z7/lite: Weiterer Inhalt der Beobachtungsfahrt ohne eigene Rechtsfolge.
* @nicht-modelliert p1/z7/litf: Weiterer Inhalt der Beobachtungsfahrt ohne eigene Rechtsfolge.
* @nicht-modelliert p1/z7/litg: Weiterer Inhalt der Beobachtungsfahrt ohne eigene Rechtsfolge.
* @nicht-modelliert p1/z7/lith: Weiterer Inhalt der Beobachtungsfahrt ohne eigene Rechtsfolge.
* @nicht-modelliert p3/abs1/s1: Verweis auf die Anforderungen der Gruppe und Nachweis durch das ärztliche Gutachten (§ 8 FSG, `FSG/Gutachten`).
* @nicht-modelliert p3/abs2: Inhalt der ärztlichen Untersuchung.
* @nicht-modelliert p3/abs3: Beiziehung von Stellungnahmen bei Verdacht und deren Berücksichtigung.
* @nicht-modelliert p3/abs4/s1/satz2: Verkehrspsychologische Stellungnahme bei Bedenken nach der Beobachtungsfahrt.
* @nicht-modelliert p3/abs5: Ermessen bei fortschreitender Erkrankung (Befristung, Auflage, Aufhebung bei Stabilisierung), Prognose des Sachverständigen.
* @nicht-modelliert p9/s1/satz2-3: Gleichgewichtsorgane und Beobachtungsfahrt, Würdigung des Sachverständigen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3, 4, 5, 6, 9 FSG-GV (Gruppen, Teile der Eignung, Körpergröße, Hörvermögen, Geübtheit), VwGH Ra 2021/11/0191 | `gesamt_erfuellt_nur_wenn_alle`, `gesamt_nicht_erfuellt_dominiert`, `groesse_grenzen`, `hoeren_grenzen`, `beobachtungsfahrt_grenzen`

namespace AustrianLawLean.FSGGV.Eignung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG.Klassen (Klasse)

/-- § 1 Z 8 und 9 FSG-GV: Gruppe 1 (AM, A1, A2, A, B, BE, F) und Gruppe 2 (C1, C, CE, C1E, D1, D, D1E, DE).
    * @key p1/z8, p1/z9 -/
inductive Gruppe where
  | eins
  | zwei
  deriving DecidableEq, Repr

/-- § 1 Z 8 und 9 FSG-GV: Die Gruppe einer Klasse. -/
def gruppe : Klasse → Gruppe
  | .C1 | .C1E | .C | .CE | .D1 | .D1E | .D | .DE => .zwei
  | .AM | .A1 | .A2 | .A | .B | .BE | .F => .eins

/-- § 1 Z 7 FSG-GV: Mindestdauer der Beobachtungsfahrt in Minuten (30 für Gruppe 1, 45 für Gruppe 2).
    * @key p1/z7/satz1 -/
def beobachtungsfahrtMinuten : Gruppe → Nat
  | .eins => 30
  | .zwei => 45

/-- § 1 Z 7 FSG-GV: Genügt die Beobachtungsfahrt? Mindestens die Dauer der Gruppe und mindestens vier überquerte ungeregelte Kreuzungen (lit a); die übrigen Inhalte (lit b bis h) sind nicht geprüft.
    * @key p1/z7/satz3, p1/z7/lita -/
def beobachtungsfahrtGenuegt (g : Gruppe) (minuten kreuzungen : Nat) : Bool :=
  beobachtungsfahrtMinuten g ≤ minuten && 4 ≤ kreuzungen

/-- § 1 Z 7 an den Grenzen: 30 Minuten (Gruppe 1) und 45 Minuten (Gruppe 2) genügen, eine Minute weniger nicht; vier Kreuzungen genügen, drei nicht. -/
theorem beobachtungsfahrt_grenzen :
    beobachtungsfahrtGenuegt .eins 30 4 = true ∧ beobachtungsfahrtGenuegt .eins 29 4 = false ∧
    beobachtungsfahrtGenuegt .zwei 45 4 = true ∧ beobachtungsfahrtGenuegt .zwei 44 4 = false ∧
    beobachtungsfahrtGenuegt .zwei 45 3 = false := by
  decide

/-- Ein Teil der Eignung nach § 3 Abs 1 FSG-GV. `unterBedingungen` heißt: nach der Verordnung vertretbar, aber nur mit Auflagen, Befristung oder Beschränkung (§ 8 Abs 3 Z 2 oder 3 FSG);
    `offen` heißt: nicht entschieden, nie „erfüllt“. -/
inductive Teil where
  /-- Der Teil ist erfüllt. -/
  | erfuellt
  /-- Der Teil ist nur unter Bedingungen (Befristung, Auflage, Beschränkung) vertretbar. -/
  | unterBedingungen
  /-- Der Teil ist nicht erfüllt. -/
  | nichtErfuellt
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Verknüpfung zweier Teile: `nichtErfuellt` entscheidet; sonst `offen`, sonst `unterBedingungen`, sonst `erfuellt`. -/
def Teil.und : Teil → Teil → Teil
  | .nichtErfuellt, _ => .nichtErfuellt
  | _, .nichtErfuellt => .nichtErfuellt
  | .offen, _ => .offen
  | _, .offen => .offen
  | .unterBedingungen, _ => .unterBedingungen
  | _, .unterBedingungen => .unterBedingungen
  | .erfuellt, .erfuellt => .erfuellt

/-- § 3 Abs 1 FSG-GV: Die Eignung gilt, wer alle vier Teile erfüllt: Gesundheit (Z 1), Körpergröße (Z 2), Freiheit von Behinderungen (Z 3) und kraftfahrspezifische Leistungsfähigkeit (Z 4).
    * @key p3/abs1/satz1, p3/abs1/z1, p3/abs1/z2, p3/abs1/z3, p3/abs1/z4 -/
def gesamt (gesundheit groesse behinderungen leistung : Teil) : Teil :=
  gesundheit.und (groesse.und (behinderungen.und leistung))

/-- § 3 Abs 1: Ein fehlender Teil entscheidet, gleichgültig wie die anderen drei ausfallen. -/
theorem gesamt_nicht_erfuellt_dominiert (a b c d : Teil) :
    gesamt .nichtErfuellt b c d = .nichtErfuellt ∧ gesamt a .nichtErfuellt c d = .nichtErfuellt ∧
    gesamt a b .nichtErfuellt d = .nichtErfuellt ∧ gesamt a b c .nichtErfuellt = .nichtErfuellt := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- § 3 Abs 1: Die Eignung ist ohne Bedingungen nur erfüllt, wenn jeder Teil erfüllt ist; ein offener oder bedingter Teil macht sie nie unbedingt erfüllt. -/
theorem gesamt_erfuellt_nur_wenn_alle (a b c d : Teil) (h : gesamt a b c d = .erfuellt) :
    a = .erfuellt ∧ b = .erfuellt ∧ c = .erfuellt ∧ d = .erfuellt := by
  cases a <;> cases b <;> cases c <;> cases d <;> first | exact absurd h (by decide) | exact ⟨rfl, rfl, rfl, rfl⟩

/-- Nicht-Leerheit: Alle vier Ausgänge von `gesamt` kommen vor. -/
theorem gesamt_ausgaenge :
    gesamt .erfuellt .erfuellt .erfuellt .erfuellt = .erfuellt ∧
    gesamt .erfuellt .unterBedingungen .erfuellt .erfuellt = .unterBedingungen ∧
    gesamt .erfuellt .erfuellt .nichtErfuellt .unterBedingungen = .nichtErfuellt ∧
    gesamt .erfuellt .offen .erfuellt .unterBedingungen = .offen := by
  decide

/-- § 4 Abs 1: Mindestkörpergröße in cm (155 für Gruppe 1, 160 für Gruppe 2).
    * @key p4/abs1 -/
def mindestgroesse : Gruppe → Nat
  | .eins => 155
  | .zwei => 160

/-- § 4: Körpergröße. Erreicht sie das Mindestmaß, ist der Teil erfüllt (Abs 1); sonst nur unter Bedingungen, wenn der Mangel durch Behelfe, Fahrzeuge mit bestimmten Merkmalen oder
    Ausgleichkraftfahrzeuge ausgeglichen werden kann (Abs 2; Wertung `ausgleichMoeglich`), sonst nicht erfüllt; offen bleibt offen.
    * @key p4/abs2 -/
def koerpergroesse (g : Gruppe) (cm : Nat) (ausgleichMoeglich : Wertung) : Teil :=
  if mindestgroesse g ≤ cm then .erfuellt
  else match ausgleichMoeglich with
    | .ja => .unterBedingungen
    | .nein => .nichtErfuellt
    | .offen => .offen

/-- § 4 Abs 1 an den Grenzen: 155 cm (Gruppe 1) bzw. 160 cm (Gruppe 2) genügen, ein Zentimeter weniger nicht; unter dem Mindestmaß entscheidet der Ausgleich (Abs 2). -/
theorem groesse_grenzen :
    koerpergroesse .eins 155 .nein = .erfuellt ∧ koerpergroesse .eins 154 .nein = .nichtErfuellt ∧
    koerpergroesse .zwei 160 .nein = .erfuellt ∧ koerpergroesse .zwei 159 .nein = .nichtErfuellt ∧
    koerpergroesse .zwei 159 .ja = .unterBedingungen ∧ koerpergroesse .eins 154 .offen = .offen := by
  decide

/-- Der Befund der ärztlichen Untersuchung als Grundlage der Beurteilung. Jedes Feld ist eine Wertung des Gutachters; die Voreinstellung ist `offen` (nicht entschieden), nie `nein` („keine Krankheit“). -/
structure Befund where
  /-- § 5 Abs 1 Z 1: schwere Allgemeinerkrankung oder schwere lokale Erkrankung, die das sichere Beherrschen und das Einhalten der Vorschriften beeinträchtigen könnte (festgestellt: `ja`). -/
  schwereErkrankung : Wertung := .offen
  /-- § 5 Abs 1 Z 2: organische Erkrankung des zentralen oder peripheren Nervensystems mit solcher Wirkung. -/
  nervensystem : Wertung := .offen
  /-- § 5 Abs 1 Z 3: Erkrankung mit unvorhersehbaren Bewusstseinsstörungen oder -trübungen. -/
  bewusstseinsstoerung : Wertung := .offen
  /-- § 5 Abs 1 Z 4: schwere psychische Erkrankung (§ 13), Alkoholabhängigkeit oder andere Abhängigkeit. -/
  psychischeErkrankungOderAbhaengigkeit : Wertung := .offen
  /-- § 5 Abs 1 Z 5: Augenerkrankung, die das Sehvermögen beeinträchtigt. -/
  augenerkrankung : Wertung := .offen
  /-- § 6 Abs 1 Z 1: grobe Störung des Raum- und Muskelsinnes, des Tastgefühles oder der Koordination. -/
  koordinationsstoerung : Wertung := .offen
  /-- § 6 Abs 1 Z 2: organische Veränderung mit respiratorischer Insuffizienz. -/
  respiratorischeInsuffizienz : Wertung := .offen
  /-- § 6 Abs 1 Z 3: Defekt an Gliedmaßen, der das sichere Beherrschen beeinträchtigen kann. -/
  gliedmassendefekt : Wertung := .offen
  /-- § 6 Abs 1 Z 5: eingeschränkte Beweglichkeit der Gelenke, Muskulatur und Gliedmaßen, die das sichere Beherrschen beeinträchtigen kann. -/
  eingeschraenkteBeweglichkeit : Wertung := .offen
  /-- § 6 Abs 1 Z 7: Störung des Gleichgewichtes. -/
  gleichgewichtsstoerung : Wertung := .offen
  /-- § 3 Abs 1 Z 4: Der Gutachter bejaht die nötige kraftfahrspezifische Leistungsfähigkeit (`ja` = vorhanden). -/
  leistungsfaehigkeit : Wertung := .offen
  deriving DecidableEq, Repr

/-- Eine Wertung als Teil der Eignung: `ja` ist erfüllt, `nein` nicht erfüllt, `offen` offen. Für Teile, die als eine einzige Wertung des Gutachters vorliegen (etwa die kraftfahrspezifische Leistungsfähigkeit). -/
def Teil.ofWertung : Wertung → Teil
  | .ja => .erfuellt
  | .nein => .nichtErfuellt
  | .offen => .offen

/-- § 3 Abs 1 Z 4: Der Teil kraftfahrspezifische Leistungsfähigkeit aus dem Befund; ohne Beurteilung offen (Voreinstellung `Befund.leistungsfaehigkeit`). -/
def leistungTeil (b : Befund) : Teil := Teil.ofWertung b.leistungsfaehigkeit

/-- Die Leistungsfähigkeit ist nur erfüllt, wenn der Gutachter sie bejaht; ein Befund ohne Angabe ist offen, nie erfüllt. -/
theorem leistung_teil_faelle :
    leistungTeil { leistungsfaehigkeit := .ja } = .erfuellt ∧ leistungTeil { leistungsfaehigkeit := .nein } = .nichtErfuellt ∧
    leistungTeil { } = .offen := by
  decide

/-- § 5 Abs 1: „Hinreichend gesund“ ist, bei wem keine der fünf Krankheiten festgestellt wurde. `ja` heißt hinreichend gesund (keine Krankheit festgestellt), `nein`: mindestens eine festgestellt, `offen`: nicht
    entschieden. Das `nein` führt nicht von selbst zur Ablehnung (`gesundheitTeil`).
    * @key p5/abs1 -/
def hinreichendGesund (b : Befund) : Wertung :=
  nicht (oder (oder (oder b.schwereErkrankung b.nervensystem) (oder b.bewusstseinsstoerung b.psychischeErkrankungOderAbhaengigkeit)) b.augenerkrankung)

/-- § 5 und § 3 Abs 1 Z 1: Der Teil Gesundheit. Hinreichend gesund: erfüllt. Nicht hinreichend gesund: das Ergebnis der Sonderregel für die festgestellte Krankheit (etwa § 11 Zuckerkrankheit); ohne
    Sonderregel (Voreinstellung `offen`: eine nicht berücksichtigte Sonderregel macht den Teil weder erfüllt noch nicht erfüllt) offen. Offen: offen. -/
def gesundheitTeil (b : Befund) (sonderregel : Teil := .offen) : Teil :=
  match hinreichendGesund b with
  | .ja => .erfuellt
  | .nein => sonderregel
  | .offen => .offen

/-- § 5 Abs 1: Ein einziges festgestelltes „ja“ macht die Person nicht hinreichend gesund, gleichgültig, was die übrigen Felder sagen; sind alle fünf verneint, ist sie es; ohne Entscheidung bleibt es offen. -/
theorem hinreichend_gesund_nein_ist_nicht_unbedingt_nein :
    hinreichendGesund { nervensystem := .ja } = .nein ∧
    hinreichendGesund { schwereErkrankung := .nein, nervensystem := .nein, bewusstseinsstoerung := .nein,
                        psychischeErkrankungOderAbhaengigkeit := .nein, augenerkrankung := .nein } = .ja ∧
    hinreichendGesund { schwereErkrankung := .nein } = .offen ∧
    gesundheitTeil { nervensystem := .ja } = .offen ∧
    gesundheitTeil { nervensystem := .ja } .nichtErfuellt = .nichtErfuellt ∧
    gesundheitTeil { nervensystem := .ja } .unterBedingungen = .unterBedingungen := by
  decide

/-- Die Verdachtsfälle des § 5 Abs 2, nach der Ziffer (und lit) des § 5 Abs 1. -/
inductive Verdacht5 where
  /-- Z 1: schwere Allgemein- oder lokale Erkrankung. -/
  | allgemein
  /-- Z 2: Nervensystem. -/
  | nervensystem
  /-- Z 3: unvorhersehbare Bewusstseinsstörungen. -/
  | bewusstsein
  /-- Z 4 ohne lit a und b: schwere psychische Erkrankung. -/
  | psychisch
  /-- Z 4 lit a und b: Alkohol- oder andere Abhängigkeit. -/
  | abhaengigkeit
  deriving DecidableEq, Repr

/-- Welche Stellungnahmen § 5 Abs 2 bei einem Verdacht verlangt. -/
structure Verlangt where
  /-- Fachärztliche Stellungnahme: `ja` zwingend, `offen` nur „gegebenenfalls“. -/
  facharzt : Wertung
  /-- Sie hat die kraftfahrspezifische Leistungsfähigkeit mitzubeurteilen. -/
  leistungMitbeurteilt : Wertung
  /-- Zusätzlich eine verkehrspsychologische Stellungnahme. -/
  verkehrspsychologisch : Wertung
  deriving DecidableEq, Repr

/-- § 5 Abs 2: Bei Z 1 ist gegebenenfalls eine fachärztliche Stellungnahme einzuholen; bei Z 2 bis 4 eine, die die Leistungsfähigkeit mitbeurteilt; bei Abhängigkeiten (Z 4 lit a und b) zusätzlich eine verkehrspsychologische. `offen` heißt: § 5 Abs 2 verlangt es nicht zwingend.
    * @key p5/abs2/satz1, p5/abs2/satz2 -/
def stellungnahmenBeiVerdacht : Verdacht5 → Verlangt
  | .allgemein => ⟨.offen, .offen, .offen⟩
  | .nervensystem => ⟨.ja, .ja, .offen⟩
  | .bewusstsein => ⟨.ja, .ja, .offen⟩
  | .psychisch => ⟨.ja, .ja, .offen⟩
  | .abhaengigkeit => ⟨.ja, .ja, .ja⟩

/-- § 5 Abs 2: Die fachärztliche Stellungnahme ist bei Z 2 bis 4 zwingend, die verkehrspsychologische nur bei Abhängigkeiten. -/
theorem fsggv_verdacht_stellungnahmen :
    stellungnahmenBeiVerdacht .allgemein = ⟨.offen, .offen, .offen⟩ ∧
    stellungnahmenBeiVerdacht .nervensystem = ⟨.ja, .ja, .offen⟩ ∧
    stellungnahmenBeiVerdacht .abhaengigkeit = ⟨.ja, .ja, .ja⟩ := by decide

/-- § 6 Abs 1 Z 1, 2 und 7 (Gleichgewicht) und Z 6, 7 (Sehen, Hören): Gibt es eine Behinderung, die kein Gliedmaßendefekt ist? `sehmangel` und `hoermangel` kommen aus `FSGGV/Sehen` und `hoeren`. -/
def andereBehinderung (b : Befund) (sehmangel hoermangel : Wertung) : Wertung :=
  oder (oder b.koordinationsstoerung b.respiratorischeInsuffizienz) (oder (oder sehmangel hoermangel) b.gleichgewichtsstoerung)

/-- § 6 Abs 1 Z 3 und 5: Gibt es einen Gliedmaßendefekt oder eine eingeschränkte Beweglichkeit? -/
def gliedmassenmangel (b : Befund) : Wertung :=
  oder b.gliedmassendefekt b.eingeschraenkteBeweglichkeit

/-- § 6 und § 3 Abs 1 Z 3: Der Teil „frei von Behinderungen“. Ohne jede Behinderung erfüllt. Eine andere Behinderung als ein Gliedmaßenmangel macht ihn nicht erfüllt. Ein Gliedmaßenmangel ist, wenn er durch Körperersatzstücke,
    Behelfe oder bestimmte Fahrzeuge ausgleichbar ist (`ausgleichbar`), nur unter Bedingungen vertretbar (Abs 2: „bedingt oder beschränkt geeignet“), sonst nicht erfüllt. Offene Wertungen führen zu `offen`.
    * @key p6/abs1, p6/abs2 -/
def behinderungenTeil (b : Befund) (sehmangel hoermangel ausgleichbar : Wertung) : Teil :=
  match andereBehinderung b sehmangel hoermangel with
  | .ja => .nichtErfuellt
  | .offen => .offen
  | .nein =>
    match gliedmassenmangel b with
    | .nein => .erfuellt
    | .offen => .offen
    | .ja =>
      match ausgleichbar with
      | .ja => .unterBedingungen
      | .nein => .nichtErfuellt
      | .offen => .offen

/-- § 6 Abs 2: Ein ausgleichbarer Gliedmaßendefekt (etwa mit Prothese) ergibt eine bedingte Eignung, ein nicht ausgleichbarer keine; neben einem Sehmangel hilft der Ausgleich des Gliedmaßendefekts nicht. -/
theorem behinderungen_beispiele :
    behinderungenTeil { gliedmassendefekt := .ja, koordinationsstoerung := .nein, respiratorischeInsuffizienz := .nein,
                        gleichgewichtsstoerung := .nein, eingeschraenkteBeweglichkeit := .nein } .nein .nein .ja = .unterBedingungen ∧
    behinderungenTeil { gliedmassendefekt := .ja, koordinationsstoerung := .nein, respiratorischeInsuffizienz := .nein,
                        gleichgewichtsstoerung := .nein, eingeschraenkteBeweglichkeit := .nein } .nein .nein .nein = .nichtErfuellt ∧
    behinderungenTeil { gliedmassendefekt := .ja, koordinationsstoerung := .nein, respiratorischeInsuffizienz := .nein,
                        gleichgewichtsstoerung := .nein, eingeschraenkteBeweglichkeit := .nein } .ja .nein .ja = .nichtErfuellt ∧
    behinderungenTeil { gliedmassendefekt := .nein, koordinationsstoerung := .nein, respiratorischeInsuffizienz := .nein,
                        gleichgewichtsstoerung := .nein, eingeschraenkteBeweglichkeit := .nein } .nein .nein .offen = .erfuellt ∧
    behinderungenTeil { } .nein .nein .ja = .offen := by
  decide

/-- § 9: Wird das Hörvermögen ohne Hörbehelf erreicht? Beidohrige Prüfung, Konversationssprache auf mindestens 1 m (Gruppe 1) bzw. 6 m (Gruppe 2); die Entfernung in cm.
    * @key p9/t1/satz1, p9/z1, p9/z2 -/
def hoerenErreicht (g : Gruppe) (entfernungCm : Nat) : Bool :=
  match g with
  | .eins => 100 ≤ entfernungCm
  | .zwei => 600 ≤ entfernungCm

/-- § 9: Der Teil Hörvermögen für § 6 Abs 1 Z 7. Erreicht: erfüllt. Nicht erreicht: `offen`, denn § 9 verlangt dann eine fachärztliche Stellungnahme (Tonaudiometrie, Gleichgewichtsprüfung) und
    erforderlichenfalls eine Beobachtungsfahrt; das Modell entscheidet das nicht.
    * @key p9/s1/satz1 -/
def hoeren (g : Gruppe) (entfernungCm : Nat) : Teil :=
  if hoerenErreicht g entfernungCm then .erfuellt else .offen

/-- § 9 an den Grenzen: 1 m (Gruppe 1) und 6 m (Gruppe 2) genügen, ein Zentimeter weniger nicht (dann offen). -/
theorem hoeren_grenzen :
    hoerenErreicht .eins 100 = true ∧ hoerenErreicht .eins 99 = false ∧
    hoerenErreicht .zwei 600 = true ∧ hoerenErreicht .zwei 599 = false := by
  decide

/-- § 9: Ohne Erreichen der Entfernung ist das Hörvermögen nie „erfüllt“. -/
theorem hoeren_nie_erfuellt_ohne_erreichen (g : Gruppe) (cm : Nat) (h : hoerenErreicht g cm = false) :
    hoeren g cm = .offen := by
  simp [hoeren, h]

/-- § 3 Abs 4: Geübtheit. Besitzer einer Lenkberechtigung, bei denen eine Erkrankung oder Behinderung festgestellt wurde, die die Eignung ausschließen würde, gelten für Gruppe 1 als geeignet, wenn sie in den zwei Jahren vor der
    Feststellung tatsächlich Kraftfahrzeuge gelenkt haben und ein Ausgleich durch Geübtheit gerechtfertigt ist (Wertung). Für Gruppe 2 gilt die Regel nicht (`nein`).
    * @key p3/abs4/satz1, p3/abs4/z1, p3/abs4/z2, p3/abs4/s1/satz1 -/
def geuebtheit (g : Gruppe) (zweiJahreGelenkt : Bool) (ausgleichGerechtfertigt : Wertung) : Wertung :=
  match g with
  | .zwei => .nein
  | .eins => und (ofBool zweiJahreGelenkt) ausgleichGerechtfertigt

/-- § 3 Abs 4 Satz 2: Die Eignung durch Geübtheit darf nur auf höchstens fünf Jahre (60 Monate) ausgesprochen werden. -/
def geuebtheitHoechstMonate : Nat := 60

/-- § 3 Abs 4: Für Gruppe 2 nie; für Gruppe 1 braucht es beides (das „nein“ in einem der beiden entscheidet, ein offener Ausgleich lässt das Ergebnis offen); höchstens 60 Monate. -/
theorem geuebtheit_nur_gruppe1 :
    geuebtheit .zwei true .ja = .nein ∧ geuebtheit .eins true .ja = .ja ∧ geuebtheit .eins false .ja = .nein ∧
    geuebtheit .eins true .offen = .offen ∧ geuebtheit .eins false .offen = .nein ∧ geuebtheitHoechstMonate = 60 := by
  decide

end AustrianLawLean.FSGGV.Eignung
