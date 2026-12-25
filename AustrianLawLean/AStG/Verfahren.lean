import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Alternative-Streitbeilegung-Gesetz (AStG): Fristen und Verfahrensrechte

Quelle: RIS, Alternative-Streitbeilegung-Gesetz (AStG), BGBl. I Nr. 105/2015, Gesetzesnummer 20009242, Fassung vom
16. Dezember 2026, CC BY 4.0. §§ 6, 12 und 14 gelten in dieser Form seit 14. August 2015 und sind seit
9. Jänner 2016 anzuwenden (§ 31 Abs 1, `NOR40202323`); § 8 in der Fassung des Materien-Datenschutz-Anpassungsgesetzes 2018
(BGBl. I Nr. 32/2018) seit 25. Mai 2018 (§ 31 Abs 2). Die Hemmung der Verjährung (§ 18) steht in `AStG/Verjaehrungshemmung.lean`.

**§ 6 AStG** (`NOR40173787`): Abs 6: „Gesetzlich oder durch Verfahrensregeln kann vorgesehen werden, dass die Bearbeitung einer
Beschwerde abgelehnt wird, wenn […] 4. der Verbraucher die Beschwerde nicht innerhalb einer in den Verfahrensregeln
festgesetzten Frist von zumindest einem Jahr ab dem Zeitpunkt, zu dem er die Beschwerde beim Unternehmer vorgebracht hat, bei
der AS-Stelle eingereicht hat, […] Ablehnungsgründe dürfen den Zugang der Verbraucher zu Verfahren nicht erheblich
beeinträchtigen.“ Abs 7: „Lehnt die AS-Stelle die Behandlung einer Beschwerde ab, hat sie die Parteien nach Maßgabe des § 14
innerhalb von drei Wochen nach Eingang der vollständigen Unterlagen, unter Angabe der Gründe für die Ablehnung, zu
verständigen.“

**§ 8 Abs 2 AStG** (`NOR40202322`): „AS-Stellen haben personenbezogene Daten nur insoweit zu verarbeiten, als dies für die
Durchführung eines Verfahrens erforderlich ist. Die Löschung dieser Daten ist in einem Zeitraum von drei Monaten nach Ablauf
von drei Jahren ab der Mitteilung des Ergebnisses eines Verfahrens vorzunehmen.“

**§ 12 AStG** (`NOR40173793`): Abs 2: „Die Teilnahme am Verfahren ist freiwillig. Die Parteien können das Verfahren in jedem
Stadium abbrechen. Über diese Möglichkeit sind die Parteien vor Durchführung des Verfahrens zu informieren.“ Abs 7: „Für
Unternehmer gilt Abs. 2 nur, sofern nicht vertraglich oder gesetzlich etwas anderes vorgesehen ist.“

**§ 14 AStG** (`NOR40173795`): Abs 1: „Das Ergebnis des Verfahrens ist den Parteien binnen 90 Tagen nach Eingang der vollständigen
Beschwerde schriftlich oder auf einem anderen dauerhaften Datenträger unter Darlegung der Gründe mitzuteilen.“ Abs 2: „Bei
hochkomplexen Streitigkeiten kann die AS-Stelle die Frist gemäß Abs. 1 verlängern. Darüber sind die Parteien zu informieren.“

## Rechnung der Fristen (Lesarten)

* **Tagesfrist (Lesart):** „Binnen 90 Tagen nach Eingang“ endet am Tag `Eingang + 90` (`Datum.plusTage`): Nach § 902 Abs 1 ABGB
  (`NOR12018626`: „Eine durch Vertrag oder Gesetz bestimmte Frist ist vorbehaltlich anderer Festsetzung so zu berechnen, daß bei
  einer nach Tagen bestimmten Frist der Tag nicht mitgezählt wird, in welchen das Ereignis fällt, von dem der Fristenlauf
  beginnt.“) zählt der Eingangstag nicht mit. Die Frist beginnt mit dem Eingang der **vollständigen** Beschwerde; die Hemmung nach § 18
  beginnt dagegen schon mit dem Einlangen (`AStG/Verjaehrungshemmung.lean`).
* **Fristende an einem freien Tag (§ 14 Abs 1, § 6 Abs 7; nicht entschieden):** Das AStG sagt nichts darüber, ob sich ein Ende an einem
  Samstag, Sonntag oder Feiertag verschiebt. Für eine Verschiebung: § 903 Satz 3 ABGB (`NOR12018627`: „Fällt der für die Abgabe einer
  Erklärung oder für eine Leistung bestimmte letzte Tag auf einen Sonntag oder anerkannten Feiertag, so tritt an dessen Stelle,
  vorbehaltlich gegenteiliger Vereinbarung, der nächstfolgende Werktag.“), wenn die Mitteilung der Stelle eine solche Erklärung ist, und Art 5
  des Europäischen Übereinkommens über die Berechnung von Fristen (auch der Samstag; `Grundlagen/Fristende.lean`), wenn es auf diese Frist
  anzuwenden ist. Nicht entschieden ist, ob die Mitteilung der Stelle eine „Erklärung“ im Sinn des § 903 Satz 3 ABGB ist und ob Art 5 des
  Übereinkommens für diese Höchstfrist gilt. (Die Materialien, ErläutRV 697 BlgNR XXV. GP, zu § 14, Punkt 1, sprechen unter Berufung auf Art 8 lit e
  der ADR-Richtlinie von ‚binnen 90 Kalendertagen‘; das spricht nicht gegen eine Verschiebung, denn Art 5 zählt Samstag und Sonntag mit und
  verschiebt nur das Ende.) Entscheidung dazu keine. Das Modell rechnet
  beide Lesarten (`fristende`): bis zum rechnerischen Ende rechtzeitig, nach dem verschobenen verspätet, dazwischen `offen` (wie
  `UGB/OGGesellschafterpflichten.lean` zu § 113 UGB). Nach § 903 Satz 3 ABGB allein bliebe ein Ende am Samstag stehen, nach Art 5 nicht; auch das liegt
  in diesem Bereich. `ergebnisfristEnde` und `verstaendigungsfristEnde` nennen den rechnerischen Tag.
* **Drei Wochen (§ 6 Abs 7, Lesart):** 21 Tage ab dem Eingang der vollständigen Unterlagen, gleich gerechnet.
* **Einreichfrist (§ 6 Abs 6 Z 4, Lesart):** Eine Frist von `m` Monaten ab dem Vorbringen beim Unternehmer endet nach § 902 Abs 2
  ABGB (gleicher Tag des Zielmonats, fehlender Tag: Monatsletzter, `Datum.plusMonate`). Setzen die Verfahrensregeln eine Frist unter
  zwölf Monaten fest, ist das keine Frist „von zumindest einem Jahr“; das Modell lässt dann keine Ablehnung wegen der Frist zu (Lesart,
  `unzulaessige_frist_nie_ablehnbar`). **Vorbehalt:** § 6 Abs 6 letzter Satz („Ablehnungsgründe dürfen den Zugang der Verbraucher zu Verfahren
  nicht erheblich beeinträchtigen.“) begrenzt auch eine zulässige Frist; `ablehnbarWegenFrist = true` heißt deshalb nur, dass die Frist
  den Ablehnungsgrund der Z 4 trägt, nicht, dass die Ablehnung im Einzelfall zulässig ist (nicht modelliert).
* **Löschzeitraum (§ 8 Abs 2, Lesart):** Der Ablauf der drei Jahre ab der Mitteilung ist der Tag, der durch seine Zahl dem Tag der
  Mitteilung entspricht (`Datum.plusJahre`); die drei Monate beginnen am Folgetag und enden mit dem entsprechenden Tag des
  dritten Monats (`Datum.plusMonate`). Ob eine frühere Löschung zulässig ist, sagt der Satz nicht; `nochNichtFaellig` heißt nur,
  dass die Pflicht zur Löschung noch nicht fällig ist.
* **Verlängerung (§ 14 Abs 2, Lesart):** Der Wortlaut lässt die Verlängerung nur bei „hochkomplexen Streitigkeiten“ zu und nennt
  keine Höchstdauer. Ob eine Mitteilung nach Ablauf der 90 Tage bei einer Verlängerung noch rechtzeitig ist, hängt von der
  gewählten, im Gesetz nicht begrenzten Frist ab und bleibt deshalb ein eigener Ausgang (`verlaengerungOhneGrenze`).

## Rechtsprechung

Nicht gefunden (Abfragen am 13. 12. 2026 und Ergebnis: siehe `AStG/Anwendungsbereich.lean`, Abschnitt Rechtsprechung). Keine
Entscheidung zu §§ 6, 8, 12 oder 14 AStG 2015.

## Befunde

* **Neunzig Tage sind Tage (`ergebnisfristEnde_toTag`, `mitteilung_rechtzeitig_gdw`):** Für jedes Datum ab 2000 liegt das rechnerische Ende
  der Frist des § 14 Abs 1 genau 90 Tage nach dem Eingang; bis dahin ist eine Mitteilung feststehend rechtzeitig, später nie feststehend.
  Das Ende fällt auf den Wochentag, der dem des Eingangs vorangeht (`ergebnisfristEnde_wochentag`): Ein Eingang am Sonntag oder Montag gibt ein
  Ende am Samstag oder Sonntag.
* **Beide Lesarten zum freien Tag (`ergebnislage_lesarten`, `fristende_werktag`):** Das Ergebnis steht genau dann fest, wenn es mit und ohne
  Verschiebung dasselbe ist. Endet die Frist an einem Werktag (kein Samstag, Sonntag, Feiertag oder Karfreitag), gibt es keinen
  Unterschied.
* **Wann die Lage offen ist (`ergebnislage_offen_gdw`):** Wenn die Mitteilung zwischen dem rechnerischen und dem verschobenen Ende liegt, oder wenn sie danach
  liegt, die Stelle verlängert hat und offen ist, ob die Streitigkeit hochkomplex ist. Ohne Verlängerung spielt „hochkomplex“ keine Rolle
  (`ohne_verlaengerung_hochkomplex_egal`). Entscheidet man „hochkomplex“, verfeinert sich das Ergebnis (`ergebnislage_monoton`); nach dem verschobenen
  Ende ist der Offen-Ausgang exakt (`ergebnislage_exakt`).
* **Ein Jahr ist das Minimum (`einreichfrist_ein_jahr_nie_abgelehnt`, `ablehnbar_mono_monate`):** Für jede zulässige Frist (mindestens
  zwölf Monate) und jedes Vorbringen ab 2000 darf eine Beschwerde, die höchstens ein Jahr nach dem Vorbringen eingeht, nicht wegen
  Fristversäumnis abgelehnt werden; unter den zulässigen Fristen lehnt eine längere nie mehr ab als eine kürzere. Eine Frist unter
  zwölf Monaten trägt nach der Lesart des Modells in keinem Fall eine Ablehnung (`unzulaessige_frist_nie_ablehnbar`; ob eine zu kurze
  Frist der Verfahrensregeln stattdessen als Frist von einem Jahr gilt, sagt der Wortlaut nicht).
* **Drei Wochen enden am selben Wochentag (`verstaendigungsfrist_wochentag`).**

## Nicht modelliert

* Die Information der Parteien über eine Verlängerung (§ 14 Abs 2 Satz 2) sowie Form und Begründung der Verständigung über die
  Ablehnung (§ 6 Abs 7): Das Modell rechnet nur die Fristen.
* Was als „vollständige Beschwerde“ gilt (§ 14 Abs 1) und wann Unterlagen „vollständig“ sind (§ 6 Abs 7); die Mitteilung gilt hier als
  Eingabe-Datum.
* Der Fristablauf an freien Tagen bei `AStG.Verfahren.ablehnbarWegenFrist` (§ 6 Abs 6 Z 4; offen geführt in
  `AStG.Ablehnung.versaeumt`) und beim Löschzeitraum (§ 8 Abs 2): Dort rechnet das Modell nur den Kalendertag.
* § 6 Abs 6 letzter Satz (Zugang der Verbraucher nicht erheblich beeinträchtigen) wird hier bei der Einreichfrist nicht geprüft; die
  Prüfung aller Ablehnungsgründe samt diesem Satz steht in `AStG.Ablehnung.ablehnbar`, das Verfahrensende (§ 17) ebenda, die Kosten
  (§§ 6 Abs 5, 13) ebenda.
* §§ 7, 9 bis 11 stehen in `AStG.Stellen`, die §§ 12 Abs 1 und 3 bis 6, 15 und 16 in `AStG.Parteien`.
* §§ 6 Abs 1 bis 4 (Vorgaben für die Verfahrensregeln), 20 bis 28 (Zusammenarbeit, Behörden, Berichte).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 8, 12, 14 AStG (keine Rechtsprechung im RIS; Fristende an freien Tagen mit beiden Lesarten) | `mitteilung_rechtzeitig_gdw`, `ergebnislage_offen_gdw`, `ergebnislage_lesarten`, `einreichfrist_ein_jahr_nie_abgelehnt`

namespace AustrianLawLean.AStG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)
open AustrianLawLean.AVG.Fristen (Tag)

/-! ## Fristende an einem freien Tag -/

/-- Der letzte Tag, wenn das Ende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt: nach `Regel.zivilrecht` (Art 5 EuFrÜb; weiter
    als § 903 Satz 3 ABGB), beim Karfreitag der spätere der beiden möglichen Tage. -/
def verschobenesEnde (rechnerisch : Datum) : Tag := (Regel.zivilrecht.ende (argKalender .offen) rechnerisch.toTag).spaet

/-- Das Fristende, wenn offen ist, ob es an einem freien Tag auf den nächsten Werktag rückt: der rechnerische Tag oder der verschobene. -/
def fristende (rechnerisch : Datum) : Ende := Ende.aus rechnerisch.toTag (verschobenesEnde rechnerisch)

/-- Hilfssatz: Das verschobene Ende liegt nie vor dem rechnerischen. -/
theorem verschobenesEnde_nie_frueher (rechnerisch : Datum) : rechnerisch.toTag ≤ verschobenesEnde rechnerisch :=
  Nat.le_trans (Fristende.ende_frueh_nie_frueher _ _ _) (Fristende.ende_frueh_le_spaet _ _ _)

/-- **Satz (Rechtzeitigkeit nach beiden Lesarten):** `ja` bis zum rechnerischen Ende, `nein` nach dem verschobenen, dazwischen `offen`. -/
theorem fristende_rechtzeitig (rechnerisch tag : Datum) :
    (fristende rechnerisch).rechtzeitig tag.toTag =
      if tag.toTag ≤ rechnerisch.toTag then .ja else if verschobenesEnde rechnerisch < tag.toTag then .nein else .offen := by
  have h := verschobenesEnde_nie_frueher rechnerisch
  unfold fristende Ende.aus
  by_cases hab : rechnerisch.toTag = verschobenesEnde rechnerisch
  · rw [← hab]
    by_cases h1 : tag.toTag ≤ rechnerisch.toTag
    · simp [Ende.rechtzeitig, Wertung.ofBool, h1]
    · simp [Ende.rechtzeitig, Wertung.ofBool, h1, Nat.lt_of_not_le h1]
  · simp [hab, Ende.rechtzeitig]

/-- **Satz (Werktag):** Ist das rechnerische Ende kein Samstag, Sonntag, Feiertag oder Karfreitag, steht es fest. -/
theorem fristende_werktag (rechnerisch : Datum) (h : Regel.zivilrecht.frei (argKalender .offen) true rechnerisch.toTag = false) :
    fristende rechnerisch = .am rechnerisch.toTag := by
  have h' : Regel.zivilrecht.frei (argKalender .offen) false rechnerisch.toTag = false := by
    cases hf : Regel.zivilrecht.frei (argKalender .offen) false rechnerisch.toTag
    · rfl
    · rw [Fristende.frei_mono_karfreitag _ _ _ hf] at h; exact h
  have e1 : Regel.zivilrecht.verschiebe (argKalender .offen) true rechnerisch.toTag = rechnerisch.toTag :=
    Fristende.verschiebeP_werktag_bleibt _ 13 _ h
  have e2 : Regel.zivilrecht.verschiebe (argKalender .offen) false rechnerisch.toTag = rechnerisch.toTag :=
    Fristende.verschiebeP_werktag_bleibt _ 13 _ h'
  have e3 : verschobenesEnde rechnerisch = rechnerisch.toTag := by
    show (Ende.aus _ _).spaet = _
    rw [Fristende.aus_spaet, e1]
  simp [fristende, e3, Ende.aus]

/-! ## § 14: Frist für das Ergebnis -/

/-- **§ 14 Abs 1 AStG:** Rechnerisch letzter Tag der Frist von 90 Tagen nach dem Eingang der vollständigen Beschwerde (Eingangstag nicht
    mitgezählt, § 902 Abs 1 ABGB), vor einer Verschiebung über freie Tage (`fristende`). -/
def ergebnisfristEnde (eingang : Datum) : Datum := Datum.plusTage eingang 90

/-- Lage der Mitteilung des Ergebnisses (§ 14). `verspaetet` heißt nur, dass die Frist des Abs 1 überschritten ist (das Gesetz
    nennt keine Rechtsfolge); `verlaengerungOhneGrenze`: Die AS-Stelle hat bei einer hochkomplexen Streitigkeit verlängert, und
    das Gesetz begrenzt die Verlängerung nicht (ob die Mitteilung noch rechtzeitig ist, hängt von der gewählten Frist ab). -/
inductive Ergebnislage where
  /-- Mitteilung spätestens am letzten Tag der Frist des Abs 1. -/
  | rechtzeitig
  /-- Nach der Frist, ohne zulässige Verlängerung. -/
  | verspaetet
  /-- Nach der Frist, Verlängerung zulässig, Länge nicht geregelt. -/
  | verlaengerungOhneGrenze
  /-- Es ist offen, ob die Streitigkeit hochkomplex ist, oder ob das Fristende an einem freien Tag auf den nächsten Werktag rückt. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Ergebnislage := Verfeinerbar.flach Ergebnislage.offen

/-- **§ 14 Abs 2 AStG:** Lage einer Mitteilung nach Ablauf der Frist des Abs 1: ohne Verlängerung verspätet; mit Verlängerung entscheidet die
    Wertung zu „hochkomplexe Streitigkeit“. -/
def lageNachFrist (verlaengert : Bool) (hochkomplex : Wertung) : Ergebnislage :=
  if verlaengert = false then .verspaetet
  else match hochkomplex with
    | .ja => .verlaengerungOhneGrenze
    | .nein => .verspaetet
    | .offen => .offen

/-- Die Lage nach einer Lesart, bei der der letzte Tag der Frist feststeht (`ende`). -/
def ergebnislageBis (ende : Tag) (mitteilung : Datum) (verlaengert : Bool) (hochkomplex : Wertung) : Ergebnislage :=
  if mitteilung.toTag ≤ ende then .rechtzeitig else lageNachFrist verlaengert hochkomplex

/-- **§ 14 Abs 1 und 2 AStG:** `eingang` und `mitteilung` sind Tage; `verlaengert`: Die AS-Stelle hat die Frist nach Abs 2
    verlängert; `hochkomplex`: Wertung zu „hochkomplexe Streitigkeit“ (Abs 2). Liegt die Mitteilung zwischen dem rechnerischen und dem
    verschobenen Ende der Frist, ist die Lage offen (beide Lesarten, siehe Kopf). -/
def ergebnislage (eingang mitteilung : Datum) (verlaengert : Bool) (hochkomplex : Wertung) : Ergebnislage :=
  match (fristende (ergebnisfristEnde eingang)).rechtzeitig mitteilung.toTag with
  | .ja => .rechtzeitig
  | .nein => lageNachFrist verlaengert hochkomplex
  | .offen => .offen

/-- **Satz (beide Lesarten):** Die Lage ist die, in der die Rechnung ohne und die mit Verschiebung übereinstimmen; stimmen sie nicht
    überein, ist sie offen. -/
theorem ergebnislage_lesarten (eingang mitteilung : Datum) (v : Bool) (w : Wertung) :
    ergebnislage eingang mitteilung v w =
      if ergebnislageBis (ergebnisfristEnde eingang).toTag mitteilung v w =
          ergebnislageBis (verschobenesEnde (ergebnisfristEnde eingang)) mitteilung v w
      then ergebnislageBis (ergebnisfristEnde eingang).toTag mitteilung v w else .offen := by
  have h := verschobenesEnde_nie_frueher (ergebnisfristEnde eingang)
  unfold ergebnislage ergebnislageBis
  rw [fristende_rechtzeitig]
  by_cases h1 : mitteilung.toTag ≤ (ergebnisfristEnde eingang).toTag
  · simp [h1, Nat.le_trans h1 h]
  · by_cases h2 : verschobenesEnde (ergebnisfristEnde eingang) < mitteilung.toTag
    · simp [h1, h2, Nat.not_le.mpr h2]
    · have h3 : mitteilung.toTag ≤ verschobenesEnde (ergebnisfristEnde eingang) := Nat.le_of_not_lt h2
      cases v <;> cases w <;> simp [h1, h2, h3, lageNachFrist]

/-- **Satz (neunzig Tage; ausgewiesen: Entfaltung der Definition):** Für jedes Datum ab 2000 liegt das Ende der Frist des § 14 Abs 1 genau 90 Tage nach dem Eingang
    (Tageszahlen, `Datum.toTag`). -/
theorem ergebnisfristEnde_toTag (eingang : Datum) :
    Datum.toTag (ergebnisfristEnde eingang) = Datum.toTag eingang + 90 :=
  Datum.toTag_plusTage eingang 90

/-- **Satz (Wochentag):** Das Ende der 90-Tage-Frist fällt auf den Wochentag vor dem Wochentag des Eingangs (90 Tage sind
    zwölf Wochen und sechs Tage). -/
theorem ergebnisfristEnde_wochentag (eingang : Datum) :
    Datum.wochentag (ergebnisfristEnde eingang) = (Datum.wochentag eingang + 6) % 7 := by
  unfold ergebnisfristEnde
  rw [Datum.wochentag_plusTage]
  omega

/-- **Satz (feststehend rechtzeitig genau bis zum 90. Tag):** Für jede Wertung und mit oder ohne Verlängerung ist die Mitteilung genau dann
    feststehend rechtzeitig, wenn sie spätestens 90 Tage nach dem Eingang erfolgt. -/
theorem mitteilung_rechtzeitig_gdw (eingang mitteilung : Datum) (v : Bool) (w : Wertung) :
    ergebnislage eingang mitteilung v w = .rechtzeitig ↔
      Datum.toTag mitteilung ≤ Datum.toTag eingang + 90 := by
  unfold ergebnislage
  rw [fristende_rechtzeitig, ergebnisfristEnde_toTag]
  by_cases h1 : mitteilung.toTag ≤ eingang.toTag + 90
  · simp [h1]
  · by_cases h2 : verschobenesEnde (ergebnisfristEnde eingang) < mitteilung.toTag
    · cases v <;> cases w <;> simp [h1, h2, lageNachFrist]
    · simp [h1, h2]

/-- **Satz (ohne Verlängerung):** Hat die AS-Stelle nicht verlängert, ist die Lage für jede Wertung zu „hochkomplex“ dieselbe; nach dem
    verschobenen Ende ist sie verspätet, nie offen. -/
theorem ohne_verlaengerung_hochkomplex_egal (eingang mitteilung : Datum) (w : Wertung) :
    ergebnislage eingang mitteilung false w = ergebnislage eingang mitteilung false .nein ∧
      (verschobenesEnde (ergebnisfristEnde eingang) < mitteilung.toTag → ergebnislage eingang mitteilung false w = .verspaetet) := by
  refine ⟨rfl, fun h2 => ?_⟩
  have h1 : ¬ mitteilung.toTag ≤ (ergebnisfristEnde eingang).toTag :=
    Nat.not_le.mpr (Nat.lt_of_le_of_lt (verschobenesEnde_nie_frueher _) h2)
  unfold ergebnislage
  rw [fristende_rechtzeitig]
  simp [h1, h2, lageNachFrist]

/-- **Satz (wann offen):** Die Lage ist genau dann offen, wenn die Mitteilung nach dem 90. Tag, aber nicht nach dem verschobenen Ende liegt, oder
    wenn sie danach liegt, die AS-Stelle verlängert hat und offen ist, ob die Streitigkeit hochkomplex ist. -/
theorem ergebnislage_offen_gdw (eingang mitteilung : Datum) (v : Bool) (w : Wertung) :
    ergebnislage eingang mitteilung v w = .offen ↔
      (Datum.toTag eingang + 90 < Datum.toTag mitteilung ∧ mitteilung.toTag ≤ verschobenesEnde (ergebnisfristEnde eingang)) ∨
      (verschobenesEnde (ergebnisfristEnde eingang) < mitteilung.toTag ∧ v = true ∧ w = .offen) := by
  have h := verschobenesEnde_nie_frueher (ergebnisfristEnde eingang)
  rw [ergebnisfristEnde_toTag] at h
  unfold ergebnislage
  rw [fristende_rechtzeitig, ergebnisfristEnde_toTag]
  by_cases h1 : mitteilung.toTag ≤ eingang.toTag + 90
  · simp [h1, Nat.not_lt.mpr h1, Nat.not_lt.mpr (Nat.le_trans h1 h)]
  · by_cases h2 : verschobenesEnde (ergebnisfristEnde eingang) < mitteilung.toTag
    · cases v <;> cases w <;> simp [h1, h2, Nat.not_le.mpr h2, lageNachFrist]
    · simp [h1, h2, Nat.lt_of_not_le h1, Nat.le_of_not_lt h2]

/-- **Satz (Monotonie):** Entscheidet man die Wertung zu „hochkomplex“, verfeinert sich das Ergebnis. -/
theorem ergebnislage_monoton (eingang mitteilung : Datum) (v : Bool) :
    Monoton (fun w : Wertung => ergebnislage eingang mitteilung v w) := by
  intro a b h
  show _ = _ ∨ _ = _
  rcases h with rfl | rfl
  · dsimp only [ergebnislage]
    cases (fristende (ergebnisfristEnde eingang)).rechtzeitig mitteilung.toTag
    · exact Or.inr rfl
    · cases v
      · exact Or.inr rfl
      · exact Or.inl rfl
    · exact Or.inl rfl
  · exact Or.inr rfl

/-- **Satz (Exaktheit nach dem verschobenen Ende):** Liegt die Mitteilung nach dem verschobenen Ende und ist die Lage offen, gibt es zwei
    Entscheidungen zu „hochkomplex“ mit verschiedenen Ergebnissen (`ja`: `verlaengerungOhneGrenze`, `nein`: `verspaetet`). Davor liegt das Offene nicht
    an dieser Wertung, sondern an der Lesart zum freien Tag (`ergebnislage_lesarten`). -/
theorem ergebnislage_exakt (eingang mitteilung : Datum) (v : Bool)
    (h2 : verschobenesEnde (ergebnisfristEnde eingang) < mitteilung.toTag) :
    Exakt (fun w : Wertung => ergebnislage eingang mitteilung v w) := by
  have h1 : ¬ mitteilung.toTag ≤ (ergebnisfristEnde eingang).toTag :=
    Nat.not_le.mpr (Nat.lt_of_le_of_lt (verschobenesEnde_nie_frueher _) h2)
  have e : ∀ w, ergebnislage eingang mitteilung v w = lageNachFrist v w := fun w => by
    unfold ergebnislage; rw [fristende_rechtzeitig]; simp [h1, h2]
  intro a ha
  have ha' : ¬ lageNachFrist v a ≠ .offen := by rw [← e]; exact ha
  cases v
  · exact (ha' (by cases a <;> decide)).elim
  · cases a
    · exact (ha' (by decide)).elim
    · exact (ha' (by decide)).elim
    · refine ⟨.ja, .nein, Or.inl rfl, Or.inl rfl, ?_, ?_, ?_⟩
      · show ergebnislage _ _ _ _ ≠ _
        rw [e]; decide
      · show ergebnislage _ _ _ _ ≠ _
        rw [e]; decide
      · show ¬ (ergebnislage _ _ _ _ = _ ∨ ergebnislage _ _ _ _ = ergebnislage _ _ _ _)
        rw [e, e]; decide

/-! ## § 6 Abs 6 Z 4 und Abs 7: Ablehnung und Verständigung -/

/-- **§ 6 Abs 6 Z 4 AStG:** Eine Einreichfrist der Verfahrensregeln ist zulässig, wenn sie „zumindest“ ein Jahr, also zwölf
    Monate, beträgt. -/
def einreichfristZulaessig (monate : Nat) : Bool := 12 ≤ monate

/-- **§ 6 Abs 6 Z 4 AStG:** Die Beschwerde darf wegen Versäumens der Einreichfrist abgelehnt werden, wenn die Frist von `monate`
    Monaten zulässig ist (`einreichfristZulaessig`: „zumindest“ ein Jahr; Lesart: eine kürzere Frist ist keine Frist im Sinn der Z 4 und trägt
    überhaupt keine Ablehnung, auch nicht nach Ablauf eines Jahres) und die
    Beschwerde nach dem Ende dieser Frist ab dem Vorbringen beim Unternehmer eingereicht wird (Lesart der Rechnung:
    `Datum.plusMonate`). Dass die Verfahrensregeln die Ablehnung vorsehen, ist vorausgesetzt („kann vorgesehen werden“). `true` heißt nur,
    dass die Frist den Grund der Z 4 trägt; der letzte Satz des Abs 6 („Ablehnungsgründe dürfen den Zugang der Verbraucher zu Verfahren nicht
    erheblich beeinträchtigen“) ist nicht geprüft. Verglichen wird nur der rechnerische Tag; die offene Verschiebung über freie Tage
    führt `AStG.Ablehnung.versaeumt`. -/
def ablehnbarWegenFrist (vorgebracht eingereicht : Datum) (monate : Nat) : Bool :=
  einreichfristZulaessig monate && decide (Datum.toTag (Datum.plusMonate vorgebracht monate) < Datum.toTag eingereicht)

/-- **Satz (ein Jahr nie abgelehnt):** Ist die Einreichfrist zulässig, wird eine Beschwerde, die höchstens ein Jahr nach dem
    Vorbringen eingeht, nicht wegen der Frist abgelehnt (Daten ab 2000). -/
theorem einreichfrist_ein_jahr_nie_abgelehnt (vorgebracht eingereicht : Datum) (monate : Nat)
    (hd : vorgebracht.gueltig = true) (h2000 : 2000 ≤ vorgebracht.jahr)
    (hz : einreichfristZulaessig monate = true)
    (hein : Datum.toTag eingereicht ≤ Datum.toTag (Datum.plusJahre vorgebracht 1)) :
    ablehnbarWegenFrist vorgebracht eingereicht monate = false := by
  unfold einreichfristZulaessig at hz
  have h12 : 12 ≤ monate := of_decide_eq_true hz
  have hm := Datum.plusMonate_mono_monate vorgebracht 12 monate hd h2000 h12
  unfold ablehnbarWegenFrist
  have hein' : Datum.toTag eingereicht ≤ Datum.toTag (Datum.plusMonate vorgebracht 12) := hein
  have hne : ¬ (Datum.toTag (Datum.plusMonate vorgebracht monate) < Datum.toTag eingereicht) := by omega
  simp [hne]

/-- **Satz (unzulässige Frist trägt keine Ablehnung; ausgewiesen: Entfaltung der Definition, Lesart siehe `ablehnbarWegenFrist`):**
    Ist die Frist der Verfahrensregeln kürzer als zwölf Monate, ist die Beschwerde nie wegen dieser Frist ablehnbar, gleich wann sie
    eingeht. -/
theorem unzulaessige_frist_nie_ablehnbar (vorgebracht eingereicht : Datum) (monate : Nat) (h : monate < 12) :
    ablehnbarWegenFrist vorgebracht eingereicht monate = false := by
  have hz : einreichfristZulaessig monate = false := by
    unfold einreichfristZulaessig; exact decide_eq_false (by omega)
  simp [ablehnbarWegenFrist, hz]

/-- **Satz (längere Frist lehnt nie mehr ab):** Lehnt eine Frist von `m'` Monaten die Beschwerde ab, lehnt jede kürzere
    zulässige Frist (`m` mindestens zwölf Monate) sie auch ab (Daten ab 2000). -/
theorem ablehnbar_mono_monate (vorgebracht eingereicht : Datum) (m m' : Nat)
    (hd : vorgebracht.gueltig = true) (h2000 : 2000 ≤ vorgebracht.jahr) (hz : einreichfristZulaessig m = true) (h : m ≤ m')
    (hab : ablehnbarWegenFrist vorgebracht eingereicht m' = true) :
    ablehnbarWegenFrist vorgebracht eingereicht m = true := by
  have hm := Datum.plusMonate_mono_monate vorgebracht m m' hd h2000 h
  unfold ablehnbarWegenFrist at hab ⊢
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hab ⊢
  exact ⟨hz, Nat.lt_of_le_of_lt hm hab.2⟩

/-- **§ 6 Abs 7 AStG:** Rechnerisch letzter Tag der Frist von drei Wochen (21 Tage) ab dem Eingang der vollständigen Unterlagen, innerhalb
    derer die Parteien von der Ablehnung zu verständigen sind (Rechnung wie bei § 14, vor einer Verschiebung über freie Tage). -/
def verstaendigungsfristEnde (vollstaendig : Datum) : Datum := Datum.plusTage vollstaendig 21

/-- **§ 6 Abs 7 AStG:** Ist die Verständigung am Tag `verstaendigt` rechtzeitig? `ja` bis zum rechnerischen Ende, `nein` nach dem verschobenen,
    dazwischen `offen` (beide Lesarten zum freien Tag, siehe Kopf). -/
def verstaendigungRechtzeitig (vollstaendig verstaendigt : Datum) : Wertung :=
  (fristende (verstaendigungsfristEnde vollstaendig)).rechtzeitig verstaendigt.toTag

/-- **Satz (einundzwanzig Tage):** Die Verständigung ist genau dann feststehend rechtzeitig, wenn sie spätestens 21 Tage nach dem Eingang der
    vollständigen Unterlagen erfolgt, und genau dann feststehend verspätet, wenn sie nach dem verschobenen Ende erfolgt. -/
theorem verstaendigung_gdw (vollstaendig verstaendigt : Datum) :
    (verstaendigungRechtzeitig vollstaendig verstaendigt = .ja ↔ verstaendigt.toTag ≤ vollstaendig.toTag + 21) ∧
    (verstaendigungRechtzeitig vollstaendig verstaendigt = .nein ↔
      verschobenesEnde (verstaendigungsfristEnde vollstaendig) < verstaendigt.toTag) := by
  have e : (verstaendigungsfristEnde vollstaendig).toTag = vollstaendig.toTag + 21 := Datum.toTag_plusTage vollstaendig 21
  have h := verschobenesEnde_nie_frueher (verstaendigungsfristEnde vollstaendig)
  unfold verstaendigungRechtzeitig
  rw [fristende_rechtzeitig, e]
  rw [e] at h
  by_cases h1 : verstaendigt.toTag ≤ vollstaendig.toTag + 21
  · simp [h1, Nat.not_lt.mpr (Nat.le_trans h1 h)]
  · by_cases h2 : verschobenesEnde (verstaendigungsfristEnde vollstaendig) < verstaendigt.toTag
    · simp [h1, h2]
    · simp [h1, h2]

/-- **Satz (drei Wochen, selber Wochentag):** Die Frist endet am selben Wochentag, an dem die Unterlagen vollständig wurden. -/
theorem verstaendigungsfrist_wochentag (vollstaendig : Datum) :
    Datum.wochentag (verstaendigungsfristEnde vollstaendig) = Datum.wochentag vollstaendig := by
  unfold verstaendigungsfristEnde
  rw [Datum.wochentag_plusTage]
  have : Datum.wochentag vollstaendig < 7 := by
    unfold Datum.wochentag; omega
  omega

/-! ## § 8 Abs 2: Löschung der Daten -/

/-- **§ 8 Abs 2 Satz 2 AStG:** Erster Tag des Zeitraums von drei Monaten: der Tag nach dem Ablauf der drei Jahre ab der Mitteilung. -/
def loeschzeitraumBeginn (mitteilung : Datum) : Datum := Datum.folgetag (Datum.plusJahre mitteilung 3)

/-- **§ 8 Abs 2 Satz 2 AStG:** Letzter Tag des Zeitraums von drei Monaten nach dem Ablauf der drei Jahre. -/
def loeschzeitraumEnde (mitteilung : Datum) : Datum := Datum.plusMonate (Datum.plusJahre mitteilung 3) 3

/-- Lage der Löschung am Tag `heute`: Die drei Jahre laufen noch, der Zeitraum von drei Monaten läuft, er ist abgelaufen. -/
inductive Loeschlage where
  /-- Die drei Jahre ab der Mitteilung sind noch nicht abgelaufen: die Pflicht zur Löschung ist nicht fällig. -/
  | nochNichtFaellig
  /-- Heute liegt im Zeitraum von drei Monaten. -/
  | imZeitraum
  /-- Der Zeitraum ist abgelaufen, die Daten hätten gelöscht sein müssen. -/
  | ueberfaellig
  deriving DecidableEq, Repr

/-- **§ 8 Abs 2 Satz 2 AStG** (Lesart der Rechnung, siehe Kopf). -/
def loeschlage (mitteilung heute : Datum) : Loeschlage :=
  if Datum.toTag heute < Datum.toTag (loeschzeitraumBeginn mitteilung) then .nochNichtFaellig
  else if Datum.toTag heute ≤ Datum.toTag (loeschzeitraumEnde mitteilung) then .imZeitraum
  else .ueberfaellig

/-! ## § 12 Abs 2 und 7: Freiwilligkeit -/

/-- Partei des Verfahrens. -/
inductive Partei where
  /-- Der Verbraucher (Beschwerdeführer). -/
  | verbraucher
  /-- Der Unternehmer. -/
  | unternehmer
  deriving DecidableEq, Repr

/-- **§ 12 Abs 2 und 7 AStG:** Teilnahme und Abbruch sind frei; für den Unternehmer nur, sofern nicht „vertraglich oder gesetzlich
    etwas anderes vorgesehen ist“ (`andersVorgesehen`, Tatsache). -/
def teilnahmeFrei (p : Partei) (andersVorgesehen : Bool) : Bool :=
  match p with
  | .verbraucher => true
  | .unternehmer => !andersVorgesehen

/-- **Satz (ausgewiesen, Entfaltung der Definition):** Für den Verbraucher ist die Teilnahme in jedem Fall frei (§ 12 Abs 2; die
    Einschränkung des Abs 7 gilt nur für Unternehmer). -/
theorem verbraucher_stets_frei (a : Bool) : teilnahmeFrei .verbraucher a = true := rfl

/-! ## Beispiele -/

/-- Eingang am Mittwoch, 6. Jänner 2027. -/
def eingangBsp : Datum := ⟨2027, 1, 6⟩

/-- Das Beispieldatum ist ein gültiges Datum und ein Mittwoch (Tagesnummer 2 bei Wochentag ab Montag gleich 0). -/
theorem eingangBsp_gueltig : eingangBsp.gueltig = true ∧ Datum.wochentag eingangBsp = 2 := by decide

/-- **Werktag:** Die 90 Tage nach dem 6. Jänner 2027 enden am Dienstag, 6. April 2027, einem Werktag: am 6. April noch rechtzeitig, am 7. April
    nicht mehr; mit Verlängerung bei offener Wertung offen, bei `ja` ohne Grenze, bei `nein` verspätet. -/
theorem ergebnislage_beispiele :
    ergebnisfristEnde eingangBsp = ⟨2027, 4, 6⟩ ∧
    ergebnislage eingangBsp ⟨2027, 4, 6⟩ false .nein = .rechtzeitig ∧
    ergebnislage eingangBsp ⟨2027, 4, 7⟩ false .offen = .verspaetet ∧
    ergebnislage eingangBsp ⟨2027, 4, 7⟩ true .ja = .verlaengerungOhneGrenze ∧
    ergebnislage eingangBsp ⟨2027, 4, 7⟩ true .nein = .verspaetet ∧
    ergebnislage eingangBsp ⟨2027, 4, 7⟩ true .offen = .offen := by decide +kernel

/-- **Samstag:** Eingang am Sonntag, 7. Februar 2027, rechnerisches Ende am Samstag, 8. Mai 2027: am Samstag rechtzeitig, am Montag, 10. Mai, offen
    (ohne Verschiebung verspätet, mit ihr rechtzeitig), am Dienstag, 11. Mai, verspätet. Offen am Montag auch, wenn verlängert wurde. -/
theorem ergebnislage_samstag :
    ergebnisfristEnde ⟨2027, 2, 7⟩ = ⟨2027, 5, 8⟩ ∧ Datum.wochentag ⟨2027, 5, 8⟩ = 5 ∧
    ergebnislage ⟨2027, 2, 7⟩ ⟨2027, 5, 8⟩ false .nein = .rechtzeitig ∧
    ergebnislage ⟨2027, 2, 7⟩ ⟨2027, 5, 10⟩ false .nein = .offen ∧
    ergebnislage ⟨2027, 2, 7⟩ ⟨2027, 5, 10⟩ true .ja = .offen ∧
    ergebnislageBis (ergebnisfristEnde ⟨2027, 2, 7⟩).toTag ⟨2027, 5, 10⟩ false .nein = .verspaetet ∧
    ergebnislageBis (verschobenesEnde (ergebnisfristEnde ⟨2027, 2, 7⟩)) ⟨2027, 5, 10⟩ false .nein = .rechtzeitig ∧
    ergebnislage ⟨2027, 2, 7⟩ ⟨2027, 5, 11⟩ false .nein = .verspaetet := by decide +kernel

/-- **Feiertag:** Eingang am Freitag, 5. Februar 2027, rechnerisches Ende an Christi Himmelfahrt, Donnerstag, 6. Mai 2027: am Donnerstag rechtzeitig, am
    Freitag, 7. Mai, offen, am Samstag, 8. Mai, verspätet. Karfreitag (26. März 2027, Eingang 26. Dezember 2026): offen bis Dienstag nach Ostern. -/
theorem ergebnislage_feiertag :
    ergebnisfristEnde ⟨2027, 2, 5⟩ = ⟨2027, 5, 6⟩ ∧
    ergebnislage ⟨2027, 2, 5⟩ ⟨2027, 5, 6⟩ false .nein = .rechtzeitig ∧
    ergebnislage ⟨2027, 2, 5⟩ ⟨2027, 5, 7⟩ false .nein = .offen ∧
    ergebnislage ⟨2027, 2, 5⟩ ⟨2027, 5, 8⟩ false .nein = .verspaetet ∧
    ergebnisfristEnde ⟨2026, 12, 26⟩ = ⟨2027, 3, 26⟩ ∧
    ergebnislage ⟨2026, 12, 26⟩ ⟨2027, 3, 30⟩ false .nein = .offen ∧
    ergebnislage ⟨2026, 12, 26⟩ ⟨2027, 3, 31⟩ false .nein = .verspaetet := by decide +kernel

/-- Nicht-Leerheit zu `fristende_werktag`: Der 6. April 2027 ist ein Werktag. -/
example : fristende ⟨2027, 4, 6⟩ = .am (Datum.toTag ⟨2027, 4, 6⟩) := fristende_werktag _ (by decide +kernel)

/-- Einreichfrist: Vorbringen am 31. Jänner 2027, Frist zwölf Monate: letzter Tag 31. Jänner 2028 (nicht ablehnbar), erster
    Tag danach ablehnbar; elf Monate sind unzulässig; Klemmregel: Vorbringen am 29. Februar 2028 endet am 28. Februar 2029. -/
theorem einreichfrist_beispiele :
    einreichfristZulaessig 12 = true ∧ einreichfristZulaessig 11 = false ∧
    ablehnbarWegenFrist ⟨2027, 1, 31⟩ ⟨2028, 1, 31⟩ 12 = false ∧
    ablehnbarWegenFrist ⟨2027, 1, 31⟩ ⟨2028, 2, 1⟩ 12 = true ∧
    ablehnbarWegenFrist ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ 12 = false ∧
    ablehnbarWegenFrist ⟨2028, 2, 29⟩ ⟨2029, 3, 1⟩ 12 = true ∧
    ablehnbarWegenFrist ⟨2027, 1, 31⟩ ⟨2028, 2, 1⟩ 13 = false ∧
    ablehnbarWegenFrist ⟨2027, 1, 31⟩ ⟨2027, 9, 1⟩ 6 = false := by decide +kernel

/-- Der allgemeine Satz an Daten: Vorbringen am 15. März 2027, Einreichung am 15. März 2028 mit einer Frist von 12 und von 18
    Monaten: nicht ablehnbar. -/
example : ablehnbarWegenFrist ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ 12 = false ∧
    ablehnbarWegenFrist ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ 18 = false :=
  ⟨einreichfrist_ein_jahr_nie_abgelehnt _ _ 12 (by decide) (by decide) (by decide) (by decide),
   einreichfrist_ein_jahr_nie_abgelehnt _ _ 18 (by decide) (by decide) (by decide) (by decide)⟩

/-- Drei Wochen: Unterlagen vollständig am Montag, 4. Jänner 2027, Ende Montag, 25. Jänner 2027. -/
theorem verstaendigung_beispiel :
    verstaendigungsfristEnde ⟨2027, 1, 4⟩ = ⟨2027, 1, 25⟩ := by decide +kernel

/-- Drei Wochen, beide Seiten der Grenze. **Werktag:** Ende Montag, 25. Jänner 2027: an diesem Tag rechtzeitig, am 26. nicht mehr. **Samstag:**
    Unterlagen vollständig am 2. Jänner, Ende Samstag, 23. Jänner 2027: am Samstag rechtzeitig, am Montag, 25., offen, am Dienstag, 26., verspätet.
    **Feiertag:** Unterlagen vollständig am 16. Dezember 2026, Ende Mittwoch, 6. Jänner 2027 (Heilige Drei Könige): an diesem Tag rechtzeitig, am
    7. offen, am 8. verspätet. -/
theorem verstaendigung_grenze :
    verstaendigungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ = .ja ∧
    verstaendigungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 26⟩ = .nein ∧
    verstaendigungsfristEnde ⟨2027, 1, 2⟩ = ⟨2027, 1, 23⟩ ∧
    verstaendigungRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 1, 23⟩ = .ja ∧
    verstaendigungRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 1, 25⟩ = .offen ∧
    verstaendigungRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 1, 26⟩ = .nein ∧
    verstaendigungsfristEnde ⟨2026, 12, 16⟩ = ⟨2027, 1, 6⟩ ∧
    verstaendigungRechtzeitig ⟨2026, 12, 16⟩ ⟨2027, 1, 6⟩ = .ja ∧
    verstaendigungRechtzeitig ⟨2026, 12, 16⟩ ⟨2027, 1, 7⟩ = .offen ∧
    verstaendigungRechtzeitig ⟨2026, 12, 16⟩ ⟨2027, 1, 8⟩ = .nein := by decide +kernel

/-- Löschung: Mitteilung am 15. März 2027; drei Jahre laufen bis 15. März 2030, der Zeitraum von drei Monaten vom 16. März bis
    15. Juni 2030; alle drei Ausgänge an den Grenzen. -/
theorem loeschlage_beispiele :
    loeschzeitraumBeginn ⟨2027, 3, 15⟩ = ⟨2030, 3, 16⟩ ∧ loeschzeitraumEnde ⟨2027, 3, 15⟩ = ⟨2030, 6, 15⟩ ∧
    loeschlage ⟨2027, 3, 15⟩ ⟨2030, 3, 15⟩ = .nochNichtFaellig ∧
    loeschlage ⟨2027, 3, 15⟩ ⟨2030, 3, 16⟩ = .imZeitraum ∧
    loeschlage ⟨2027, 3, 15⟩ ⟨2030, 6, 15⟩ = .imZeitraum ∧
    loeschlage ⟨2027, 3, 15⟩ ⟨2030, 6, 16⟩ = .ueberfaellig := by decide +kernel

/-- Löschung bei Mitteilung am 29. Februar 2028: die drei Jahre laufen nach der Klemmregel bis 28. Februar 2031. -/
theorem loeschlage_klemmregel :
    loeschzeitraumBeginn ⟨2028, 2, 29⟩ = ⟨2031, 3, 1⟩ ∧ loeschzeitraumEnde ⟨2028, 2, 29⟩ = ⟨2031, 5, 28⟩ := by decide +kernel

/-- Freiwilligkeit: Verbraucher immer frei; Unternehmer nur, wenn nichts anderes vorgesehen ist (beide Ausgänge). -/
theorem teilnahme_beispiele :
    teilnahmeFrei .unternehmer false = true ∧ teilnahmeFrei .unternehmer true = false ∧
    teilnahmeFrei .verbraucher true = true := by decide

end AustrianLawLean.AStG.Verfahren
