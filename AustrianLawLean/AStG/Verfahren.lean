import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Alternative-Streitbeilegung-Gesetz (AStG): Fristen und Verfahrensrechte

Quelle: RIS, Alternative-Streitbeilegung-Gesetz (AStG), BGBl. I Nr. 105/2015, Gesetzesnummer 20009242, Fassung vom
13. Dezember 2026, CC BY 4.0. §§ 6, 12 bis 14, 17 und 18 gelten in dieser Form seit 14. August 2015 und sind seit
9. Jänner 2016 anzuwenden (§ 31 Abs 1, `NOR40202323`); § 8 in der Fassung des Materien-Datenschutz-Anpassungsgesetzes 2018
(BGBl. I Nr. 32/2018) seit 25. Mai 2018 (§ 31 Abs 2).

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

**§ 18 AStG** (`NOR40173799`): „Das Einbringen einer Beschwerde und die gehörige Fortsetzung eines Verfahrens vor einer
zuständigen AS-Stelle hemmen Anfang und Fortlauf der Verjährung sowie sonstiger Fristen zur Geltendmachung der vom Verfahren
betroffenen Rechte und Ansprüche.“

## Rechnung der Fristen (Lesarten)

* **Tagesfrist (Lesart):** „Binnen 90 Tagen nach Eingang“ endet am Tag `Eingang + 90` (`Datum.plusTage`): Nach § 902 Abs 1 ABGB
  (`NOR12018626`: „Eine durch Vertrag oder Gesetz bestimmte Frist ist vorbehaltlich anderer Festsetzung so zu berechnen, daß bei
  einer nach Tagen bestimmten Frist der Tag nicht mitgezählt wird, in welchen das Ereignis fällt, von dem der Fristenlauf
  beginnt.“) zählt der Eingangstag nicht mit. Das AStG sagt nichts über einen Fristablauf an einem Samstag, Sonntag oder
  Feiertag; das Modell verschiebt nicht (`ergebnisfristEnde` ist der letzte Tag vor jeder denkbaren Verschiebung, ebenso
  `TNG/Ruecktritt.lean`).
* **Drei Wochen (§ 6 Abs 7, Lesart):** 21 Tage ab dem Eingang der vollständigen Unterlagen, gleich gerechnet.
* **Einreichfrist (§ 6 Abs 6 Z 4, Lesart):** Eine Frist von `m` Monaten ab dem Vorbringen beim Unternehmer endet nach § 902 Abs 2
  ABGB (gleicher Tag des Zielmonats, fehlender Tag: Monatsletzter, `Datum.plusMonate`).
* **Löschzeitraum (§ 8 Abs 2, Lesart):** Der Ablauf der drei Jahre ab der Mitteilung ist der Tag, der durch seine Zahl dem Tag der
  Mitteilung entspricht (`Datum.plusJahre`); die drei Monate beginnen am Folgetag und enden mit dem entsprechenden Tag des
  dritten Monats (`Datum.plusMonate`). Ob eine frühere Löschung zulässig ist, sagt der Satz nicht; `nochNichtFaellig` heißt nur,
  dass die Pflicht zur Löschung noch nicht fällig ist.
* **Verlängerung (§ 14 Abs 2, Lesart):** Der Wortlaut lässt die Verlängerung nur bei „hochkomplexen Streitigkeiten“ zu und nennt
  keine Höchstdauer. Ob eine Mitteilung nach Ablauf der 90 Tage bei einer Verlängerung noch rechtzeitig ist, hängt von der
  gewählten, im Gesetz nicht begrenzten Frist ab und bleibt deshalb ein eigener Ausgang (`verlaengerungOhneGrenze`).

## Rechtsprechung

Nicht gefunden (Abfragen am 13. 12. 2026 und Ergebnis: siehe `AStG/Anwendungsbereich.lean`, Abschnitt Rechtsprechung). Keine
Entscheidung zu §§ 6, 8, 12, 14 oder 18 AStG 2015.

## Befunde

* **Neunzig Tage sind Tage (`ergebnisfristEnde_toTag`, `mitteilung_rechtzeitig_gdw`):** Für jedes Datum ab 2000 liegt das Ende der
  Frist des § 14 Abs 1 genau 90 Tage nach dem Eingang; eine Mitteilung ist ohne Verlängerung genau dann rechtzeitig, wenn sie spätestens an
  diesem Tag erfolgt. Das Ende fällt auf den Wochentag, der dem des Eingangs vorangeht (`ergebnisfristEnde_wochentag`).
* **Ohne Verlängerung ist die Antwort nie offen (`ohne_verlaengerung_nie_offen`):** Hat die AS-Stelle nicht verlängert, ist die
  Mitteilung rechtzeitig oder verspätet, unabhängig von der Wertung „hochkomplex“; nur wer verlängert hat und dessen Streit
  „hochkomplex“ offen ist, bekommt kein Ergebnis (`ergebnislage_monoton_exakt`).
* **Ein Jahr ist das Minimum (`einreichfrist_ein_jahr_nie_abgelehnt`, `ablehnbar_mono_monate`):** Für jede zulässige Frist (mindestens
  zwölf Monate) und jedes Vorbringen ab 2000 darf eine Beschwerde, die höchstens ein Jahr nach dem Vorbringen eingeht, nicht wegen
  Fristversäumnis abgelehnt werden; eine längere Frist lehnt nie mehr ab als eine kürzere.
* **Drei Wochen enden am selben Wochentag (`verstaendigungsfrist_wochentag`).**
* **Hemmung nur bei zuständiger Stelle (`hemmung_feststehend`):** Ohne Beschwerde oder bei unzuständiger Stelle steht fest, dass
  § 18 nicht hemmt, was immer die Wertung zur „gehörigen Fortsetzung“ ergibt.

## Nicht modelliert

* Was als „vollständige Beschwerde“ gilt (§ 14 Abs 1) und wann Unterlagen „vollständig“ sind (§ 6 Abs 7); die Mitteilung gilt hier als
  Eingabe-Datum.
* Der Fristablauf an freien Tagen (Samstag, Sonntag, Feiertag, Art 5 des Europäischen Übereinkommens über die Berechnung von Fristen);
  das Modell rechnet den Tag vor jeder Verschiebung.
* Die Länge der Verjährung selbst und die Wirkung der Hemmung auf einzelne Verjährungsfristen (§ 18; Berechnung nach den
  allgemeinen Regeln, `ABGB/VerjaehrungHemmung.lean`); das Modell sagt nur, ob § 18 hemmt.
* §§ 6 Abs 1 bis 6 (übrige Ablehnungsgründe), 6 Abs 5 und 13 (Kostenbeitrag), 7 (Informationspflichten der AS-Stellen), 9 (Tätigkeitsbericht),
  10 (Schlichter), 11 (Kollegialorgane), 12 Abs 1 und 3 bis 6, 15 (Vertraulichkeit), 16 (Lösungsvorschlag), 17 (Beendigung des Verfahrens
  durch Schließung), 20 bis 28 (Zusammenarbeit, Behörden, Berichte).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AStG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-! ## § 14: Frist für das Ergebnis -/

/-- **§ 14 Abs 1 AStG:** Letzter Tag der Frist von 90 Tagen nach dem Eingang der vollständigen Beschwerde (Lesart der Rechnung:
    Eingangstag nicht mitgezählt, § 902 Abs 1 ABGB; keine Verschiebung über freie Tage). -/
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
  /-- Es ist offen, ob die Streitigkeit hochkomplex ist. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Ergebnislage := Verfeinerbar.flach Ergebnislage.offen

/-- **§ 14 Abs 1 und 2 AStG:** `eingang` und `mitteilung` sind Tage; `verlaengert`: Die AS-Stelle hat die Frist nach Abs 2
    verlängert; `hochkomplex`: Wertung zu „hochkomplexe Streitigkeit“ (Abs 2). Spätere Mitteilung ohne Verlängerung ist
    feststehend verspätet; nur bei Verlängerung entscheidet die Wertung. -/
def ergebnislage (eingang mitteilung : Datum) (verlaengert : Bool) (hochkomplex : Wertung) : Ergebnislage :=
  if Datum.toTag mitteilung ≤ Datum.toTag (ergebnisfristEnde eingang) then .rechtzeitig
  else if verlaengert = false then .verspaetet
  else match hochkomplex with
    | .ja => .verlaengerungOhneGrenze
    | .nein => .verspaetet
    | .offen => .offen

/-- **Satz (neunzig Tage):** Für jedes Datum ab 2000 liegt das Ende der Frist des § 14 Abs 1 genau 90 Tage nach dem Eingang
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

/-- **Satz (rechtzeitig genau bis zum 90. Tag):** Ohne Verlängerung (für jede Wertung) ist die Mitteilung genau dann rechtzeitig,
    wenn sie spätestens 90 Tage nach dem Eingang erfolgt. -/
theorem mitteilung_rechtzeitig_gdw (eingang mitteilung : Datum) (h : Bool) (w : Wertung) :
    ergebnislage eingang mitteilung h w = .rechtzeitig ↔
      Datum.toTag mitteilung ≤ Datum.toTag eingang + 90 := by
  unfold ergebnislage
  rw [ergebnisfristEnde_toTag]
  by_cases hle : Datum.toTag mitteilung ≤ Datum.toTag eingang + 90
  · simp [hle]
  · simp only [hle, ite_false]
    cases h <;> cases w <;> simp

/-- **Satz (ohne Verlängerung nie offen):** Hat die AS-Stelle nicht verlängert, ist das Ergebnis für jede Wertung zu
    „hochkomplex“ dasselbe und nicht offen. -/
theorem ohne_verlaengerung_nie_offen (eingang mitteilung : Datum) (w : Wertung) :
    ergebnislage eingang mitteilung false w = ergebnislage eingang mitteilung false .nein ∧
      ergebnislage eingang mitteilung false w ≠ .offen := by
  unfold ergebnislage
  split <;> simp

/-- **Satz (Monotonie und Exaktheit):** Entscheidet man die Wertung zu „hochkomplex“, verfeinert sich das Ergebnis; ist es offen,
    gibt es zwei Entscheidungen mit verschiedenen Ergebnissen (`ja`: `verlaengerungOhneGrenze`, `nein`: `verspaetet`). -/
theorem ergebnislage_monoton_exakt (eingang mitteilung : Datum) (v : Bool) :
    Monoton (fun w : Wertung => ergebnislage eingang mitteilung v w) ∧
    Exakt (fun w : Wertung => ergebnislage eingang mitteilung v w) := by
  by_cases hle : Datum.toTag mitteilung ≤ Datum.toTag (ergebnisfristEnde eingang)
  · have e : ∀ w, ergebnislage eingang mitteilung v w = .rechtzeitig := fun w => by simp [ergebnislage, hle]
    refine ⟨fun a b _ => ?_, fun a ha => ?_⟩
    · show _ = _ ∨ _ = _
      right; simp only [e]
    · exact (ha (by show _ ≠ _; simp only [e]; decide)).elim
  · cases v
    · have e : ∀ w, ergebnislage eingang mitteilung false w = .verspaetet := fun w => by simp [ergebnislage, hle]
      refine ⟨fun a b _ => ?_, fun a ha => ?_⟩
      · show _ = _ ∨ _ = _
        right; simp only [e]
      · exact (ha (by show _ ≠ _; simp only [e]; decide)).elim
    · have e : ∀ w, ergebnislage eingang mitteilung true w =
          (match w with | .ja => .verlaengerungOhneGrenze | .nein => .verspaetet | .offen => .offen) :=
        fun w => by cases w <;> simp [ergebnislage, hle]
      refine ⟨fun a b h => ?_, fun a ha => ?_⟩
      · rcases h with rfl | rfl
        · show _ = _ ∨ _ = _
          left; simp only [e]
        · exact Or.inr rfl
      · cases a
        · exact (ha (by show _ ≠ _; simp only [e]; decide)).elim
        · exact (ha (by show _ ≠ _; simp only [e]; decide)).elim
        · refine ⟨.ja, .nein, Or.inl rfl, Or.inl rfl, ?_, ?_, ?_⟩
          · show _ ≠ _
            simp only [e]; decide
          · show _ ≠ _
            simp only [e]; decide
          · show ¬ (_ = _ ∨ _ = _)
            simp only [e]; decide

/-! ## § 6 Abs 6 Z 4 und Abs 7: Ablehnung und Verständigung -/

/-- **§ 6 Abs 6 Z 4 AStG:** Eine Einreichfrist der Verfahrensregeln ist zulässig, wenn sie „zumindest“ ein Jahr, also zwölf
    Monate, beträgt. -/
def einreichfristZulaessig (monate : Nat) : Bool := 12 ≤ monate

/-- **§ 6 Abs 6 Z 4 AStG:** Die Beschwerde darf wegen Versäumens der Einreichfrist abgelehnt werden, wenn sie nach dem Ende der
    Frist von `monate` Monaten ab dem Vorbringen beim Unternehmer eingereicht wird (Lesart der Rechnung: `Datum.plusMonate`).
    Dass die Verfahrensregeln die Ablehnung vorsehen, ist vorausgesetzt („kann vorgesehen werden“). -/
def ablehnbarWegenFrist (vorgebracht eingereicht : Datum) (monate : Nat) : Bool :=
  Datum.toTag (Datum.plusMonate vorgebracht monate) < Datum.toTag eingereicht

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
  simp only [decide_eq_false_iff_not, Nat.not_lt]
  omega

/-- **Satz (längere Frist lehnt nie mehr ab):** Lehnt eine Frist von `m'` Monaten die Beschwerde ab, lehnt jede kürzere Frist
    sie auch ab (Daten ab 2000). -/
theorem ablehnbar_mono_monate (vorgebracht eingereicht : Datum) (m m' : Nat)
    (hd : vorgebracht.gueltig = true) (h2000 : 2000 ≤ vorgebracht.jahr) (h : m ≤ m')
    (hab : ablehnbarWegenFrist vorgebracht eingereicht m' = true) :
    ablehnbarWegenFrist vorgebracht eingereicht m = true := by
  have hm := Datum.plusMonate_mono_monate vorgebracht m m' hd h2000 h
  unfold ablehnbarWegenFrist at hab ⊢
  have hab' := of_decide_eq_true hab
  exact decide_eq_true (Nat.lt_of_le_of_lt hm hab')

/-- **§ 6 Abs 7 AStG:** Letzter Tag der Frist von drei Wochen (21 Tage) ab dem Eingang der vollständigen Unterlagen, innerhalb
    derer die Parteien von der Ablehnung zu verständigen sind (Lesart der Rechnung wie bei § 14). -/
def verstaendigungsfristEnde (vollstaendig : Datum) : Datum := Datum.plusTage vollstaendig 21

/-- **§ 6 Abs 7 AStG:** Die Verständigung am Tag `verstaendigt` ist rechtzeitig, wenn sie spätestens am Ende der Frist erfolgt. -/
def verstaendigungRechtzeitig (vollstaendig verstaendigt : Datum) : Bool :=
  Datum.toTag verstaendigt ≤ Datum.toTag (verstaendigungsfristEnde vollstaendig)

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

/-! ## § 18: Hemmung -/

/-- **§ 18 AStG:** Hemmt die Beschwerde die Verjährung? Das Einbringen bei einer zuständigen AS-Stelle und die gehörige
    Fortsetzung (Wertung) sind Voraussetzungen (Lesart: für Anfang und Fortlauf zusammen); fehlt eine feststehende
    Voraussetzung, ist die Antwort `nein`, nicht offen. -/
def hemmung (beschwerdeEingebracht zustaendigeStelle : Bool) (gehoerigeFortsetzung : Wertung) : Wertung :=
  if beschwerdeEingebracht && zustaendigeStelle then gehoerigeFortsetzung else .nein

/-- **Satz (Hemmung, feststehend schlägt offen):** Ohne Beschwerde oder bei unzuständiger Stelle hemmt § 18 für jede Wertung zur
    Fortsetzung nicht. -/
theorem hemmung_feststehend (b z : Bool) (h : b = false ∨ z = false) (w : Wertung) : hemmung b z w = .nein := by
  rcases h with rfl | rfl <;> simp [hemmung]

/-- **Satz (Monotonie):** Entscheidet man die Wertung zur gehörigen Fortsetzung, verfeinert sich das Ergebnis. -/
theorem hemmung_monoton (b z : Bool) : Monoton (fun w : Wertung => hemmung b z w) := by
  intro w w' h
  unfold hemmung
  split
  · exact h
  · exact Wertung.verfeinert_refl _

/-! ## Beispiele -/

/-- Eingang am Montag, 4. Jänner 2027. -/
def eingangBsp : Datum := ⟨2027, 1, 4⟩

/-- Die 90 Tage nach dem 4. Jänner 2027 enden am 4. April 2027; am 4. April noch rechtzeitig, am 5. April nicht mehr; mit
    Verlängerung bei offener Wertung offen, bei `ja` ohne Grenze, bei `nein` verspätet. -/
theorem ergebnislage_beispiele :
    ergebnisfristEnde eingangBsp = ⟨2027, 4, 4⟩ ∧
    ergebnislage eingangBsp ⟨2027, 4, 4⟩ false .nein = .rechtzeitig ∧
    ergebnislage eingangBsp ⟨2027, 4, 5⟩ false .offen = .verspaetet ∧
    ergebnislage eingangBsp ⟨2027, 4, 5⟩ true .ja = .verlaengerungOhneGrenze ∧
    ergebnislage eingangBsp ⟨2027, 4, 5⟩ true .nein = .verspaetet ∧
    ergebnislage eingangBsp ⟨2027, 4, 5⟩ true .offen = .offen := by decide +kernel

/-- Einreichfrist: Vorbringen am 31. Jänner 2027, Frist zwölf Monate: letzter Tag 31. Jänner 2028 (nicht ablehnbar), erster
    Tag danach ablehnbar; elf Monate sind unzulässig; Klemmregel: Vorbringen am 29. Februar 2028 endet am 28. Februar 2029. -/
theorem einreichfrist_beispiele :
    einreichfristZulaessig 12 = true ∧ einreichfristZulaessig 11 = false ∧
    ablehnbarWegenFrist ⟨2027, 1, 31⟩ ⟨2028, 1, 31⟩ 12 = false ∧
    ablehnbarWegenFrist ⟨2027, 1, 31⟩ ⟨2028, 2, 1⟩ 12 = true ∧
    ablehnbarWegenFrist ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ 12 = false ∧
    ablehnbarWegenFrist ⟨2028, 2, 29⟩ ⟨2029, 3, 1⟩ 12 = true ∧
    ablehnbarWegenFrist ⟨2027, 1, 31⟩ ⟨2028, 2, 1⟩ 13 = false := by decide +kernel

/-- Der allgemeine Satz an Daten: Vorbringen am 15. März 2027, Einreichung am 15. März 2028 mit einer Frist von 12 und von 18
    Monaten: nicht ablehnbar. -/
example : ablehnbarWegenFrist ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ 12 = false ∧
    ablehnbarWegenFrist ⟨2027, 3, 15⟩ ⟨2028, 3, 15⟩ 18 = false :=
  ⟨einreichfrist_ein_jahr_nie_abgelehnt _ _ 12 (by decide) (by decide) (by decide) (by decide),
   einreichfrist_ein_jahr_nie_abgelehnt _ _ 18 (by decide) (by decide) (by decide) (by decide)⟩

/-- Drei Wochen: Unterlagen vollständig am Montag, 4. Jänner 2027, Ende Montag, 25. Jänner 2027. -/
theorem verstaendigung_beispiel :
    verstaendigungsfristEnde ⟨2027, 1, 4⟩ = ⟨2027, 1, 25⟩ := by decide +kernel

/-- Drei Wochen, beide Seiten der Grenze: am 25. Jänner 2027 noch rechtzeitig, am 26. Jänner nicht mehr. -/
theorem verstaendigung_grenze :
    verstaendigungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ = true ∧
    verstaendigungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 26⟩ = false := by decide +kernel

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

/-- Hemmung: alle Ausgänge (nein ohne Beschwerde, nein bei unzuständiger Stelle, ja, offen). -/
theorem hemmung_beispiele :
    hemmung true true .ja = .ja ∧ hemmung true true .offen = .offen ∧ hemmung true true .nein = .nein ∧
    hemmung false true .ja = .nein ∧ hemmung true false .offen = .nein := by decide

end AustrianLawLean.AStG.Verfahren
