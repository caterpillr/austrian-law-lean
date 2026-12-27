import AustrianLawLean.FSG.Pruefung

/-!
# Allaussagen zu Fahrprüfung, Fristen und vorläufigem Führerschein (Ergänzung zu `FSG/Pruefung.lean`)

Fassung: wie `FSG/Pruefung.lean` (RIS, Führerscheingesetz, Gesetzesnummer 10012723: § 10 `NOR40172239`, § 11 `NOR40277401`, § 12 `NOR40277338`,
§ 13 `NOR40277339`; die Wortlaute stehen im Kopf von `FSG/Pruefung.lean`). Dieses Modul fügt Sätze hinzu und ändert keine Definition von dort.
`FSG/Pruefung.lean` prüft einzelne Daten und Werte (`decide`); hier stehen Aussagen **für alle gültigen Daten ab dem Jahr 1600**, alle Klassen und alle
Wertungen.

Wortlaut, auf den sich die Sätze beziehen (Auszüge, wie im Kopf von `FSG/Pruefung.lean`): § 10 Abs 2 („vor nicht länger als 18 Monaten abgeschlossen
worden sein darf“), § 10 Abs 4 („innerhalb von 18 Monaten seit dem Erlöschen der Lenkberechtigung“), § 11 Abs 4 Z 3 („von mindestens 25 Minuten […] von
mindestens 45 Minuten“), § 11 Abs 4a („um 45 Minuten auf insgesamt mindestens 90 Minuten ausgedehnt“), § 11 Abs 6 („nicht vor Ablauf von zwölf Tagen“,
„innerhalb von 18 Monaten nach Bestehen der theoretischen Prüfung“, „nicht vor Ablauf von 18 Monaten“), § 12 Abs 2 („Die Prüfung für die Klasse C1 kann
auch auf einem Kraftfahrzeug der Klasse C und die Prüfung für die Klasse D1 kann auch auf einem Kraftfahrzeug der Klasse D abgelegt werden“), § 13 Abs 2
(„längstens für die Dauer von vier Wochen ab Aushändigung“), § 13 Abs 1 („binnen zwei Wochen nach Ablegung der praktischen Fahrprüfung“), § 13 Abs 7
(„vor dem vollendeten 18. Lebensjahr“). Alle Fristen rechnen in `Pruefung` nach den dort genannten **Lesarten** (Monatsfrist nach `Datum.plusMonate`, Tage ab dem
Folgetag); das Gesetz ordnet keine Berechnung an. Die Sätze hier sind Aussagen über diese Rechnung.

## Was bewiesen ist (Aussagen mit `∀`; Beispiele stehen bei den Sätzen und in den Fragen)

* **Prüfungsfahrt:** Die Mindestdauer fehlt genau für AM und F (`pruefungsfahrt_ohne_mindestdauer`), ist sonst 25 oder 45 Minuten (`pruefungsfahrt_25_oder_45`), und wer mit weniger Minuten genügt,
  genügt auch mit mehr (`pruefungsfahrtGenuegt_monoton`). Die 90 Minuten der Grundqualifikation sind für jede Klasse, die sie kennt, genau die 45 Minuten
  der Klasse plus 45 (`grundqualifikation_ist_45_plus_45`); sie gibt es genau für C1, C, D1 und D (`grundqualifikation_klassen`).
* **Zulassung zur Theorie:** Ein einziges „nein“ entscheidet (`zulassungTheorie_nein`), auch wenn die anderen Voraussetzungen offen sind; „ja“ nur, wenn alle drei
  „ja“ sind (`zulassungTheorie_ja_gdw`).
* **Zulassung zur Praxis:** Ohne bestandene Theorie nie (auch wenn der Nachweis offen ist, `zulassungPraxis_ohne_theorie`); nach dem 18-Monate-Ende und dem spätesten freien Tag nie, wenn die Ausbildung nach dem
  31. 5. 2020 abgeschlossen wurde (`zulassungPraxis_nach_frist`; für frühere Abschlüsse kann es wegen § 41b oder der alten Ausnahme `offen` sein); das rechnerische Ende liegt 546 bis 550 Tage nach Abschluss der Ausbildung (`frist_18_monate_laenge`, Schranken
  erreicht: `frist_18_monate_beispiele`). **Grenze des Modells (Beispiel, kein ∀):** Vor dem Abschluss der Ausbildung ist die Frist erfüllt
  (`zulassungPraxis_vor_abschluss`; allgemein folgt es daraus, dass `zulassungPraxis_ja_gdw` keine Untergrenze verlangt).
* **Wiederholung und Verfall der Theorie:** Für eine nicht bestandene Prüfung ab 1. 9. 2026 liegt der frühestens zulässige Tag genau 13 Tage nach ihr (`wiederholung_gdw`), der Wochentag ist der eine
  Tag vor dem Prüfungswochentag (`wiederholung_wochentag`); ist die Theorie ab 11. 1. 2008 bestanden bzw. die Ausbildung ab dann abgeschlossen, ist die Geltung der Theorie dieselbe 18-Monate-Rechnung wie die Zulassung zur Praxis
  (`theorie_gilt_noch_wie_zulassung`); der früheste wieder zulässige Prüfungstag nach einer Täuschung (Folgetag des Sperrendes) liegt 547 bis 551 Tage nach dem Abbruch (`taeuschung_laenge`).
* **§ 41b (Frühjahr 2020):** Die Hemmung kann ein Ende höchstens um 83 Tage hinausschieben (`hemmung41b_hoechstens`) und nie eine Frist, die nach dem 31. 5. 2020 begann (`hemmung41b_nie_nach_mai_2020`).
* **Wiedererteilung ohne Gutachten:** Fehlt eine feststehende Voraussetzung, gilt „nein“ ohne Rücksicht auf die offene Befähigung (`wiedererteilung_nein`); das rechnerische Ende der Antragsfrist
  liegt höchstens 550 und mindestens 546 Tage nach dem Erlöschen (`wiedererteilung_frist`). **Grenze des Modells (Beispiel, kein ∀):** Ein Antrag vor dem Erlöschen gilt als rechtzeitig
  (`wiedererteilung_vor_erloeschen`; allgemein folgt es aus `wiedererteilung_in_frist`). Dasselbe gilt für die Geltung der Theorie vor ihrem Bestehen
  (`theorie_gilt_vor_bestehen`).
* **Als erteilt:** Außerhalb der Klasse C spielen Alter und Lehrlingseigenschaft keine Rolle (`gilt_als_erteilt_nur_klasse_c`), und auch in Klasse C nicht ohne Lehrling
  (`gilt_als_erteilt_ohne_lehrling`); mit dem Alter wird es nie schlechter (`gilt_als_erteilt_alter_monoton`).
* **Vorläufiger Führerschein und Feststellungsantrag:** Solange der Führerschein nicht zugestellt ist und ein Lichtbildausweis vorliegt, gilt er an genau 29 Kalendertagen
  (dem Tag der Aushändigung und den 28 folgenden, `vorlaeufig_tage`), am letzten Tag am selben Wochentag wie die Aushändigung (`vorlaeufig_wochentag`); bei einer Befristung,
  Beschränkung oder Auflage ist der Antrag auf Feststellung an mindestens 15 Kalendertagen möglich (`feststellungsantrag_tage`), sonst nie.
* **Prüfungsfahrzeug:** Außer der angestrebten Klasse sind nur C für C1 und D für D1 zulässig (`pruefungsfahrzeug_nur_zwei_ausnahmen`); in beiden Ausnahmen ist
  die Mindestdauer der Prüfungsfahrt gleich (`pruefungsfahrzeug_gleiche_mindestdauer`). **Vorbehalt:** Das ist die Aussage über `pruefungsfahrzeugKlasse`, das nur die
  Klassenfrage prüft. § 12 Abs 2 Satz 1 nimmt die Klassen A1, A2, A und F ausdrücklich aus („ausgenommen für die Klassen A1, A2, A und F“); für sie verlangt das Gesetz
  die angestrebte Klasse nicht, das Modell behandelt sie aber wie alle anderen. Der Satz sagt für diese vier Klassen nichts über das Gesetz.
  Welche Fahrzeuge dort genügen, regelt § 7 Fahrprüfungsverordnung (`FSGPV/Pruefungsfahrzeug.lean`); `falsche_klasse_nie` verbindet beide Module für B, C1, C, D1 und D.

## Rechtsprechung

Keine eigene. Die Abfragen und Entscheidungen stehen im Kopf von `FSG/Pruefung.lean` (ergänzt am 13. 12. 2026: Zur Erteilungsfiktion des § 13 Abs 1 Satz 1, auf der `gilt_als_erteilt_nur_klasse_c` und die übrigen Sätze zu `giltAlsErteilt` aufsetzen, sagen VwGH Ra 2015/11/0072 (`ECLI:AT:VWGH:2015:RA2015110072.L01`) und Ra 2025/11/0188 (15. 9. 2026, `ECLI:AT:VWGH:2026:RA2025110188.L02`) dasselbe wie der Wortlaut: gesetzliche Fiktion, der Führerschein ist nur die Bestätigung; sie ändern am Modell nichts); die Sätze dieses Moduls sind Aussagen über das Modell (Rechnung mit
Tageszahlen), keine Rechtsprechungssätze. Zur Frist des § 10 Abs 4 Z 1 siehe VwGH 2000/11/0081 (`ECLI:AT:VWGH:2000:2000110081.X01`, im Kopf von
`Pruefung`): keine Wiedereinsetzung; dazu sagt dieses Modul nichts.

## Befunde

Alle Befunde gelten für gültige Daten ab dem Jahr 1600 und unter den Lesarten von `FSG/Pruefung.lean` (Monatsfristen nach `Datum.plusMonate`, Tagesfristen ab dem Folgetag).

* **Die 18 Monate sind je nach Datum 546 bis 550 Tage lang** (`frist_18_monate_laenge`): Wer am 31. Jänner 2026 abschließt, hat bis zum 31. Juli 2027 (546 Tage), wer am 1. März 2027 abschließt,
  bis zum 1. September 2028 (550 Tage). Das Gesetz sagt „18 Monate“ und nicht, wie sie gezählt werden (Lesart).
* **Ein „nein“ schlägt ein offenes Merkmal:** Ist die Theorie nicht bestanden oder die Frist (bei Abschluss nach dem 31. 5. 2020, mit dem spätesten freien Tag) abgelaufen, ist die Zulassung „nein“, auch wenn der Nachweis der Unterweisung noch
  offen ist (`zulassungPraxis_ohne_theorie`, `zulassungPraxis_nach_frist`); dort würde „offen“ eine Prüfung vortäuschen, die nicht mehr möglich ist.
* **Die zwölf Tage (seit 1. September 2026):** Wer am Montag nicht besteht, darf frühestens am Sonntag der nächsten Woche wiederholen (`wiederholung_wochentag`: 13 Tage später ist der Vortag des Prüfungswochentags);
  ob der Tag ein Samstag, Sonn- oder Feiertag ist, ändert daran nichts (Sperre, siehe Kopf von `FSG/Pruefung.lean`).
* **Der vorläufige Führerschein gilt längstens 29 Kalendertage**, wenn der Tag der Aushändigung mitzählt (Lesart: `vorlaeufigLetzterTag` ist der 28. Tag nach der Aushändigung); er endet früher mit der
  Zustellung des Führerscheins und gilt nur mit Lichtbildausweis (`vorlaeufig_tage` setzt beides voraus); die „vier Wochen“ enden am selben Wochentag (`vorlaeufig_wochentag`).
* **Modellgrenzen, die als Sätze stehen:** Die Frist der Zulassung nach § 10 Abs 2, die Geltung der Theorie nach § 11 Abs 6 Satz 2 und die Antragsfrist nach § 10 Abs 4 prüfen nur das Ende, nicht den Beginn. Ein Prüfungstag vor dem
  Abschluss der Ausbildung (`zulassungPraxis_vor_abschluss`), ein Prüfungstag vor dem Bestehen der Theorie (`theorie_gilt_vor_bestehen`) und ein Antrag vor dem Erlöschen der Lenkberechtigung (`wiedererteilung_vor_erloeschen`) werden nicht abgelehnt (Beispiele, kein ∀). Der Modul-Kopf
  von `Pruefung` nennt die Lesart der Wiedererteilung (die dritte) ausdrücklich; die erste ist eine Voraussetzung der Eingabe (die Ausbildung ist abgeschlossen); die zweite ist wie die dritte eine Lücke des Modells.

## Nicht modelliert

* Alles, was in `FSG/Pruefung.lean` unter „Nicht modelliert“ steht.
* Eine Rundung oder Nachfrist; die Sätze zu den Wochentagen sind Rechnungen mit der Tageszahl, kein Recht des Prüfungstermins.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10 bis 13 FSG (Ergänzung zu `FSG/Pruefung.lean`; Rechtsprechung dort) | `frist_18_monate_laenge`, `zulassungPraxis_nach_frist`, `wiederholung_gdw`, `wiederholung_wochentag`, `taeuschung_laenge`, `vorlaeufig_tage`, `feststellungsantrag_tage`

namespace AustrianLawLean.FSG.PruefungAllaussagen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.FSG.Klassen (Klasse)
open AustrianLawLean.FSG.Pruefung
open AustrianLawLean.Grundlagen.Fristende (argKalender Regel)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist inFristVerschiebungOffen neinWirdOffen)

/-! ## Hilfssätze zu Daten -/

/-- Ein gültiges Datum ab dem Jahr 1600 (der Bereich, in dem `Datum.toTag` kalendarisch richtig zählt). -/
def Brauchbar (d : Datum) : Prop := d.gueltig = true ∧ 1600 ≤ d.jahr

/-- `plusMonate` bleibt bei gültigen Daten ab 1600 gültig und ab 1600 (Hilfssatz). -/
theorem brauchbar_plusMonate (d : Datum) (n : Nat) (h : Brauchbar d) : Brauchbar (Datum.plusMonate d n) := by
  refine ⟨(Datum.plusMonate_klemmt d n h.1).1, ?_⟩
  have := h.2
  simp only [Datum.plusMonate]
  omega

/-- `plusTage` liefert ein Datum ab 1600 (Hilfssatz). -/
theorem brauchbar_plusTage (d : Datum) (n : Nat) : Brauchbar (Datum.plusTage d n) :=
  ⟨Datum.plusTage_gueltig d n, (Datum.ofTag_spec _).2.1⟩

/-- Der Folgetag eines Datums ab 1600 ist wieder ein solches, mit der nächsten Tageszahl (Hilfssatz). -/
theorem toTag_folgetag' (d : Datum) (h : Brauchbar d) : Datum.toTag (Datum.folgetag d) = Datum.toTag d + 1 :=
  Datum.toTag_folgetag d h.1 h.2

/-- Für gültige Daten ab 1600 ist `lt` der Vergleich der Tageszahlen (Hilfssatz). -/
theorem lt_iff_toTag (a b : Datum) (ha : Brauchbar a) (hb : Brauchbar b) :
    Datum.lt a b = true ↔ Datum.toTag a < Datum.toTag b :=
  ⟨fun h => Datum.toTag_lt a b ha.1 hb.1 ha.2 h, fun h => Datum.lt_of_toTag_lt a b ha.1 hb.1 hb.2 h⟩

/-- Für gültige Daten ab 1600 ist `le` der Vergleich der Tageszahlen (Hilfssatz). -/
theorem le_iff_toTag (a b : Datum) (ha : Brauchbar a) (hb : Brauchbar b) :
    Datum.le a b = true ↔ Datum.toTag a ≤ Datum.toTag b := by
  have h1 : Datum.le a b = true ↔ ¬ Datum.lt b a = true := by
    simp only [Datum.le, Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
    omega
  rw [h1, lt_iff_toTag b a hb ha]
  omega

/-- Der letzte Tag, an dem eine Frist mit dem rechnerischen Ende `ende` nach einer Verschiebung enden kann (Karfreitag eingerechnet), als Tageszahl. -/
def spaetestesEnde (ende : Datum) : Nat := (Regel.zivilrecht.ende (argKalender .offen) ende.toTag).spaet

/-- Nach dem spätesten Ende ist die Frist abgelaufen (Hilfssatz; gültige Daten, Fristende ab 2000). -/
theorem inFrist_nein (ende tag : Datum) (he : Brauchbar ende) (ht : Brauchbar tag) (h2000 : 2000 ≤ ende.jahr)
    (h : spaetestesEnde ende < Datum.toTag tag) :
    inFrist (argKalender .offen) ende tag = .nein := by
  have h1 := Grundlagen.Fristende.ende_frueh_nie_frueher Regel.zivilrecht (argKalender .offen) ende.toTag
  have h2 := Grundlagen.Fristende.ende_frueh_le_spaet Regel.zivilrecht (argKalender .offen) ende.toTag
  have hlt : Datum.lt ende tag = true := (lt_iff_toTag _ _ he ht).2 (Nat.lt_of_le_of_lt (Nat.le_trans h1 h2) h)
  exact Grundlagen.MaterielleFrist.nach_verschiebung_abgelaufen _ _ _ h2000 hlt h

/-- Für Fristen, die nach dem 31. 5. 2020 beginnen, spielt § 41b keine Rolle (für alle Daten). -/
theorem hemmung41b_nie_nach_mai_2020 (beginn ende tag : Datum) (h : Datum.le beginn ⟨2020, 5, 31⟩ = false) :
    hemmung41bMoeglich beginn ende tag = false := by
  simp [hemmung41bMoeglich, h]

/-- Obergrenze der Hemmung: Kann eine Frist wegen § 41b am Tag `tag` noch offen sein, liegt `tag` höchstens 83 Tage nach dem rechnerischen Ende (gültiger Tag ab 1600): die 79 Tage vom 14. 3. bis 31. 5. 2020 und vier für einen freien letzten Tag. -/
theorem hemmung41b_hoechstens (beginn ende tag : Datum) (ht : Brauchbar tag) (h : hemmung41bMoeglich beginn ende tag = true) :
    Datum.toTag tag ≤ Datum.toTag ende + 83 := by
  simp only [hemmung41bMoeglich, Bool.and_eq_true] at h
  have := (le_iff_toTag _ _ ht (brauchbar_plusTage ende 83)).1 h.2
  rwa [Datum.toTag_plusTage] at this

/-- Die Zahl 79: Vom 13. 3. bis 31. 5. 2020 sind es 79 Tage. -/
example : Datum.toTag ⟨2020, 5, 31⟩ = Datum.toTag ⟨2020, 3, 13⟩ + 79 := by
  decide +kernel

/-- Ist nicht geklärt, ob das Ende rückt, ist die Frist genau bis zum rechnerischen Ende sicher gewahrt (Hilfssatz, für alle Daten). -/
theorem fristVerschiebungOffen_ja_gdw (beginn ende tag : Datum) :
    fristVerschiebungOffen beginn ende tag = .ja ↔ Datum.le tag ende = true := by
  unfold fristVerschiebungOffen inFristVerschiebungOffen
  cases h : Datum.le tag ende
  · cases inFrist (argKalender .offen) ende tag <;> cases hemmung41bMoeglich beginn ende tag <;> simp [neinWirdOffen]
  · simp [neinWirdOffen]

/-- Die Frist von 18 Monaten, als Tageszahlen (Hilfssatz aus `Datum.monate_laenge`): 546 bis 550 Tage. -/
theorem tage_18_monate (d : Datum) (h : Brauchbar d) :
    Datum.toTag d + 546 ≤ Datum.toTag (Datum.plusMonate d 18) ∧
    Datum.toTag (Datum.plusMonate d 18) ≤ Datum.toTag d + 550 := by
  have := Datum.monate_laenge d 18 h.1 h.2
  have e1 : Datum.monateUntergrenze 18 = 546 := by decide
  have e2 : Datum.monateObergrenze 18 = 550 := by decide
  omega

/-! ## Prüfungsfahrt (§ 11 Abs 4 Z 3 und Abs 4a) -/

/-- § 11 Abs 4 Z 3: Die Mindestdauer fehlt genau für AM und F (die andere Richtung: `pruefungsfahrt_25_oder_45`). -/
theorem pruefungsfahrt_ohne_mindestdauer (k : Klasse) :
    pruefungsfahrtMinuten k = none ↔ (k = .AM ∨ k = .F) := by
  cases k <;> simp [pruefungsfahrtMinuten]

/-- § 11 Abs 4 Z 3: Für jede andere Klasse als AM und F ist die Mindestdauer 25 oder 45 Minuten. -/
theorem pruefungsfahrt_25_oder_45 (k : Klasse) (h1 : k ≠ .AM) (h2 : k ≠ .F) :
    pruefungsfahrtMinuten k = some 25 ∨ pruefungsfahrtMinuten k = some 45 := by
  cases k <;> simp_all [pruefungsfahrtMinuten]

/-- § 11 Abs 4a: Die verlängerte Prüfungsfahrt gibt es genau für die Klassen C1, C, D1 und D. -/
theorem grundqualifikation_klassen (k : Klasse) :
    (pruefungsfahrtMitGrundqualifikation k).isSome = true ↔ (k = .C1 ∨ k = .C ∨ k = .D1 ∨ k = .D) := by
  cases k <;> simp [pruefungsfahrtMitGrundqualifikation]

/-- § 11 Abs 4 Z 3: Wer eine Prüfungsfahrt genügt, genügt auch mit mehr Minuten (für jede Klasse und jede Dauer). -/
theorem pruefungsfahrtGenuegt_monoton (k : Klasse) (m m' : Nat) (h : m ≤ m') (hg : pruefungsfahrtGenuegt k m = true) :
    pruefungsfahrtGenuegt k m' = true := by
  unfold pruefungsfahrtGenuegt at *
  cases hk : pruefungsfahrtMinuten k with
  | none => rfl
  | some x =>
    rw [hk] at hg
    simp only [decide_eq_true_eq] at hg ⊢
    omega

/-- § 11 Abs 4a Satz 1: Die verlängerte Prüfungsfahrt ist die Prüfungsfahrt der Klasse „um 45 Minuten“ ausgedehnt: für jede Klasse, die sie kennt,
    ist die Dauer die Mindestdauer nach Abs 4 Z 3 plus 45 Minuten (und das sind 90 Minuten bei den Klassen C1, C, D1, D). -/
theorem grundqualifikation_ist_45_plus_45 (k : Klasse) (x : Nat) (h : pruefungsfahrtMitGrundqualifikation k = some x) :
    pruefungsfahrtMinuten k = some 45 ∧ x = 45 + 45 := by
  cases k <;> simp_all [pruefungsfahrtMitGrundqualifikation, pruefungsfahrtMinuten]

/-- Ausgewiesen (Beispiele): AM ohne Mindestdauer (F deckt `pruefungsfahrt_ohne_mindestdauer` ab), B 25, C 45, C mit Grundqualifikation 90 (alle drei Zweige). -/
example :
    pruefungsfahrtMinuten .AM = none ∧ pruefungsfahrtMinuten .B = some 25 ∧ pruefungsfahrtMinuten .C = some 45 ∧
    pruefungsfahrtMitGrundqualifikation .C = some 90 ∧ pruefungsfahrtGenuegt .B 26 = true ∧ pruefungsfahrtGenuegt .B 24 = false := by
  decide

/-! ## Zulassung zu Theorie und Praxis (§ 10 Abs 2) -/

/-- § 10 Abs 2 Satz 1: Fehlt auch nur eine der drei Voraussetzungen feststehend, ist die Zulassung „nein“, gleich wie die anderen ausfallen
    (auch bei offenen Wertungen). -/
theorem zulassungTheorie_nein (a b c : Wertung) (h : a = .nein ∨ b = .nein ∨ c = .nein) :
    zulassungTheorie a b c = .nein := by
  unfold zulassungTheorie
  cases a <;> cases b <;> cases c <;> first | decide | (exfalso; simp at h)

/-- § 10 Abs 2 Satz 1: „Ja“ genau dann, wenn alle drei Voraussetzungen „ja“ sind (für alle Wertungen). -/
theorem zulassungTheorie_ja_gdw (a b c : Wertung) :
    zulassungTheorie a b c = .ja ↔ (a = .ja ∧ b = .ja ∧ c = .ja) := by
  unfold zulassungTheorie
  cases a <;> cases b <;> cases c <;> decide

/-- Ausgewiesen (Beispiele): ein „nein“ vor offenen Wertungen; alle drei „ja“. -/
example : zulassungTheorie .nein .offen .offen = .nein ∧ zulassungTheorie .ja .ja .ja = .ja ∧
    zulassungTheorie .offen .ja .ja = .offen := by
  decide

/-- § 10 Abs 2 Satz 3 und § 11 Abs 3: Ohne bestandene Theorie ist die Zulassung zur Praxis „nein“, **auch wenn der Nachweis offen ist** (für alle Daten). -/
theorem zulassungPraxis_ohne_theorie (u : Wertung) (abschluss heute : Datum) :
    zulassungPraxis false u abschluss heute = .nein := by
  unfold zulassungPraxis
  cases u <;> simp [Wertung.und, Wertung.ofBool]

/-- § 10 Abs 2 Satz 3: Nach dem Ende der 18 Monate, auch wenn es wegen eines freien Tages noch rücken könnte (`spaetestesEnde`), ist die Zulassung „nein“, auch wenn der Nachweis der Unterweisung offen ist
    (gültige Daten; Ausbildung nach dem 31. 5. 2020 abgeschlossen, damit weder § 41b noch die alte Ausnahme eine Rolle spielt). -/
theorem zulassungPraxis_nach_frist (th : Bool) (u : Wertung) (abschluss heute : Datum) (ha : Brauchbar abschluss) (hh : Brauchbar heute)
    (h41b : Datum.le abschluss ⟨2020, 5, 31⟩ = false)
    (h : spaetestesEnde (Datum.plusMonate abschluss 18) < Datum.toTag heute) :
    zulassungPraxis th u abschluss heute = .nein := by
  have h08 : Datum.lt abschluss ⟨2008, 1, 11⟩ = false := by
    cases hc : Datum.lt abschluss ⟨2008, 1, 11⟩
    · rfl
    · have h1 := (lt_iff_toTag _ _ ha ⟨by decide, by decide⟩).1 hc
      have h2 : ¬ Datum.toTag abschluss ≤ Datum.toTag ⟨2020, 5, 31⟩ := fun hle =>
        by rw [(le_iff_toTag _ _ ha ⟨by decide, by decide⟩).2 hle] at h41b; cases h41b
      have h3 : Datum.toTag ⟨2008, 1, 11⟩ ≤ Datum.toTag ⟨2020, 5, 31⟩ := by decide
      omega
  have hm := brauchbar_plusMonate abschluss 18 ha
  have h2000 : 2000 ≤ (Datum.plusMonate abschluss 18).jahr := by
    have : 2020 ≤ abschluss.jahr := by
      simp [Datum.le] at h41b
      omega
    simp only [Datum.plusMonate]
    omega
  have hn := inFrist_nein _ _ hm hh h2000 h
  have hle : Datum.le heute (Datum.plusMonate abschluss 18) = false := by
    cases hc : Datum.le heute (Datum.plusMonate abschluss 18)
    · rfl
    · rw [Grundlagen.MaterielleFrist.bis_zum_ende_in_frist _ _ _ hc] at hn
      cases hn
  unfold zulassungPraxis fristVerschiebungOffen inFristVerschiebungOffen
  rw [hemmung41b_nie_nach_mai_2020 _ _ _ h41b, h08]
  simp only [hle, hn, neinWirdOffen]
  cases th <;> cases u <;> simp [Wertung.und, Wertung.ofBool]

/-- § 10 Abs 2 Satz 3: Am Tag des Fristendes oder davor (gültige Daten ab 1600) kommt es nur noch auf Theorie und Nachweis an: „ja“ genau dann, wenn die Theorie bestanden und der Nachweis „ja“ ist. -/
theorem zulassungPraxis_ja_gdw (th : Bool) (u : Wertung) (abschluss heute : Datum) (ha : Brauchbar abschluss) (hh : Brauchbar heute)
    (h : Datum.toTag heute ≤ Datum.toTag (Datum.plusMonate abschluss 18)) :
    zulassungPraxis th u abschluss heute = .ja ↔ (th = true ∧ u = .ja) := by
  have hm := brauchbar_plusMonate abschluss 18 ha
  have hle : Datum.le heute (Datum.plusMonate abschluss 18) = true := (le_iff_toTag _ _ hh hm).2 h
  unfold zulassungPraxis
  rw [(fristVerschiebungOffen_ja_gdw _ _ _).2 hle]
  cases th <;> cases u <;> cases Datum.lt abschluss ⟨2008, 1, 11⟩ <;> decide

/-- § 10 Abs 2 Satz 3: Das Ende der 18 Monate liegt für jedes gültige Datum ab 1600 546 bis 550 Tage nach dem Abschluss der Ausbildung
    (Lesart: Monatsfrist nach `Datum.plusMonate`; Folge von `Datum.monate_laenge`). -/
theorem frist_18_monate_laenge (abschluss : Datum) (ha : Brauchbar abschluss) :
    Datum.toTag abschluss + 546 ≤ Datum.toTag (Datum.plusMonate abschluss 18) ∧
    Datum.toTag (Datum.plusMonate abschluss 18) ≤ Datum.toTag abschluss + 550 :=
  tage_18_monate abschluss ha

/-- Beide Schranken werden erreicht: Abschluss am 31. Jänner 2026 (546 Tage bis zum 31. Juli 2027: der Zeitraum enthält zwei Februare mit je 28 Tagen), am 1. März 2027 (550 Tage, bis 1. September 2028);
    am Ende noch zulässig, einen Tag später nicht. -/
theorem frist_18_monate_beispiele :
    Datum.toTag (Datum.plusMonate ⟨2026, 1, 31⟩ 18) = Datum.toTag ⟨2026, 1, 31⟩ + 546 ∧
    Datum.toTag (Datum.plusMonate ⟨2027, 3, 1⟩ 18) = Datum.toTag ⟨2027, 3, 1⟩ + 550 ∧
    zulassungPraxis true .ja ⟨2027, 3, 1⟩ ⟨2028, 9, 1⟩ = .ja ∧
    zulassungPraxis true .ja ⟨2027, 3, 1⟩ ⟨2028, 9, 2⟩ = .nein ∧
    zulassungPraxis true .offen ⟨2027, 3, 1⟩ ⟨2028, 9, 2⟩ = .nein ∧
    zulassungPraxis false .offen ⟨2027, 3, 1⟩ ⟨2028, 9, 1⟩ = .nein := by
  decide +kernel

/-- **Grenze des Modells:** Die Frist prüft nur das Ende. Ein Prüfungstag vor dem Abschluss der Ausbildung wird nicht abgelehnt (`ja`); die Eingabe setzt voraus, dass die Ausbildung abgeschlossen ist. -/
theorem zulassungPraxis_vor_abschluss :
    zulassungPraxis true .ja ⟨2026, 12, 10⟩ ⟨2026, 1, 1⟩ = .ja := by
  decide +kernel

/-! ## Wiederholung, Geltung der Theorie, Täuschung (§ 11 Abs 6) -/

/-- § 11 Abs 6 Satz 1 (Lesart: zwölf Tage ab dem Tag nach der Prüfung): Wer ab dem 1. September 2026 nicht bestanden hat, darf den Prüfungsteil am Tag `heute` genau dann wiederholen, wenn
    `heute` mindestens 13 Tage nach der nicht bestandenen Prüfung liegt (gültige Daten). -/
theorem wiederholung_gdw (nb heute : Datum) (hn : Brauchbar nb) (hh : Brauchbar heute) (h26 : Datum.le geltung2026 nb = true) :
    wiederholungErlaubt nb heute = .ja ↔ Datum.toTag nb + 13 ≤ Datum.toTag heute := by
  have hg : Brauchbar geltung2026 := ⟨by decide, by decide⟩
  have h1 := (le_iff_toTag _ _ hg hn).1 h26
  have hneu : Datum.le (wiederholungFruehestens nb) heute = true ↔ Datum.toTag nb + 13 ≤ Datum.toTag heute := by
    unfold wiederholungFruehestens
    rw [le_iff_toTag _ _ (brauchbar_plusTage nb 13) hh, Datum.toTag_plusTage]
  have halt : Datum.le (Datum.plusTage nb 15) heute = true ↔ Datum.toTag nb + 15 ≤ Datum.toTag heute := by
    rw [le_iff_toTag _ _ (brauchbar_plusTage nb 15) hh, Datum.toTag_plusTage]
  unfold wiederholungErlaubt sperreAbgelaufen
  cases hc : Datum.lt heute geltung2026
  · simp only [h26, Bool.false_eq_true, ite_false, ite_true]
    rw [← hneu]
    cases Datum.le (wiederholungFruehestens nb) heute <;> simp [Wertung.ofBool]
  · have h2 := (lt_iff_toTag _ _ hh hg).1 hc
    have h3 : Datum.le (Datum.plusTage nb 15) heute = false := by
      cases h4 : Datum.le (Datum.plusTage nb 15) heute
      · rfl
      · have := halt.1 h4
        omega
    simp only [h3, ite_true, Wertung.ofBool]
    constructor
    · intro h5
      simp at h5
    · intro h5
      omega

/-- § 11 Abs 6 Satz 1: Wer wiederholen darf, darf es an jedem späteren Tag (nicht bestanden ab 1. September 2026, gültige Daten). -/
theorem wiederholung_monoton (nb h h' : Datum) (hn : Brauchbar nb) (hh : Brauchbar h) (hh' : Brauchbar h') (h26 : Datum.le geltung2026 nb = true)
    (hle : Datum.toTag h ≤ Datum.toTag h') (herl : wiederholungErlaubt nb h = .ja) :
    wiederholungErlaubt nb h' = .ja := by
  rw [wiederholung_gdw nb h hn hh h26] at herl
  rw [wiederholung_gdw nb h' hn hh' h26]
  omega

/-- § 11 Abs 6 Satz 1: Der früheste Tag der Wiederholung ist der Wochentag **vor** dem Prüfungswochentag (13 Tage sind zwei Wochen weniger einen Tag):
    nach einer Prüfung am Montag (Wochentag 0) der Sonntag (6), am Dienstag der Montag usw. (Rechnung mit der Tageszahl, für jedes Datum). -/
theorem wiederholung_wochentag (nb : Datum) :
    Datum.wochentag (wiederholungFruehestens nb) = (Datum.wochentag nb + 6) % 7 := by
  unfold wiederholungFruehestens
  rw [Datum.wochentag_plusTage]
  omega

/-- Ausgewiesen (Beispiel): Prüfung am Donnerstag, dem 10. Dezember 2026: frühestens am Mittwoch, dem 23. Dezember (Wochentage 3 und 2). -/
example : Datum.wochentag ⟨2026, 12, 10⟩ = 3 ∧ Datum.wochentag (wiederholungFruehestens ⟨2026, 12, 10⟩) = 2 ∧
    wiederholungFruehestens ⟨2026, 12, 10⟩ = ⟨2026, 12, 23⟩ := by
  decide +kernel

/-- § 11 Abs 6 Satz 2: Für eine Theorie ab dem 1. 10. 2006 ist „gilt noch“ genau dann „ja“, wenn der Prüfungstag höchstens am rechnerischen Ende der 18 Monate liegt (gültige Daten). -/
theorem theorieGiltNoch_ja_gdw (t h : Datum) (ht : Brauchbar t) (hh : Brauchbar h) (h06 : Datum.lt t ⟨2006, 10, 1⟩ = false) :
    theorieGiltNoch t h = .ja ↔ Datum.toTag h ≤ Datum.toTag (Datum.plusMonate t 18) := by
  have hm18 := brauchbar_plusMonate t 18 ht
  have hm12 := brauchbar_plusMonate t 12 ht
  have h12 := Datum.monate_laenge t 12 ht.1 ht.2
  have h18 := tage_18_monate t ht
  have e1 : Datum.monateUntergrenze 12 = 365 := by decide
  have e2 : Datum.monateObergrenze 12 = 366 := by decide
  have h0 := (not_congr (lt_iff_toTag t ⟨2006, 10, 1⟩ ht ⟨by decide, by decide⟩)).1 (by simp [h06])
  have h1 : Datum.toTag ⟨2006, 10, 1⟩ ≥ Datum.toTag ⟨2002, 10, 1⟩ := by decide
  rw [← le_iff_toTag _ _ hh hm18, ← fristVerschiebungOffen_ja_gdw t]
  unfold theorieGiltNoch
  cases hc : Datum.le h (Datum.plusMonate t 12)
  · have hgt : ¬ Datum.toTag h ≤ Datum.toTag (Datum.plusMonate t 12) := fun hle => by
      rw [(le_iff_toTag _ _ hh hm12).2 hle] at hc; cases hc
    have a02 : Datum.lt h ⟨2002, 10, 1⟩ = false := by
      cases hx : Datum.lt h ⟨2002, 10, 1⟩
      · rfl
      · have := (lt_iff_toTag _ _ hh ⟨by decide, by decide⟩).1 hx
        omega
    have a06 : Datum.lt h ⟨2006, 10, 1⟩ = false := by
      cases hx : Datum.lt h ⟨2006, 10, 1⟩
      · rfl
      · have := (lt_iff_toTag _ _ hh ⟨by decide, by decide⟩).1 hx
        omega
    simp only [Bool.false_eq_true, ite_false, a02, a06, h06]
  · have hle := (le_iff_toTag _ _ hh hm12).1 hc
    have : Datum.le h (Datum.plusMonate t 18) = true := (le_iff_toTag _ _ hh hm18).2 (by omega)
    simp only [ite_true, (fristVerschiebungOffen_ja_gdw _ _ _).2 this]

/-- § 11 Abs 6 Satz 2 mit § 10 Abs 2 Satz 3: Die beiden 18-Monate-Fristen sind im Modell dieselbe Rechnung. Ist der Nachweis „ja“ und die Theorie bestanden, ist die Zulassung zur Praxis dieselbe Wertung wie die
    Geltung der Theorie (gleicher Anfangstag ab 11. Jänner 2008, gültige Daten). -/
theorem theorie_gilt_noch_wie_zulassung (d heute : Datum) (hd : Brauchbar d) (hh : Brauchbar heute) (h08 : Datum.lt d ⟨2008, 1, 11⟩ = false) :
    zulassungPraxis true .ja d heute = theorieGiltNoch d heute := by
  have h0 := (not_congr (lt_iff_toTag d ⟨2008, 1, 11⟩ hd ⟨by decide, by decide⟩)).1 (by simp [h08])
  have k1 : Datum.toTag ⟨2008, 1, 11⟩ ≥ Datum.toTag ⟨2006, 10, 1⟩ := by decide
  have k2 : Datum.toTag ⟨2006, 10, 1⟩ ≥ Datum.toTag ⟨2002, 10, 1⟩ := by decide
  have hm12 := brauchbar_plusMonate d 12 hd
  have h12 := Datum.monate_laenge d 12 hd.1 hd.2
  have h18 := tage_18_monate d hd
  have e1 : Datum.monateUntergrenze 12 = 365 := by decide
  have e2 : Datum.monateObergrenze 12 = 366 := by decide
  have h06 : Datum.lt d ⟨2006, 10, 1⟩ = false := by
    cases hx : Datum.lt d ⟨2006, 10, 1⟩
    · rfl
    · have := (lt_iff_toTag _ _ hd ⟨by decide, by decide⟩).1 hx
      omega
  unfold zulassungPraxis theorieGiltNoch
  rw [h08]
  cases hc : Datum.le heute (Datum.plusMonate d 12)
  · have hgt : ¬ Datum.toTag heute ≤ Datum.toTag (Datum.plusMonate d 12) := fun hle => by
      rw [(le_iff_toTag _ _ hh hm12).2 hle] at hc; cases hc
    have a02 : Datum.lt heute ⟨2002, 10, 1⟩ = false := by
      cases hx : Datum.lt heute ⟨2002, 10, 1⟩
      · rfl
      · have := (lt_iff_toTag _ _ hh ⟨by decide, by decide⟩).1 hx
        omega
    have a06 : Datum.lt heute ⟨2006, 10, 1⟩ = false := by
      cases hx : Datum.lt heute ⟨2006, 10, 1⟩
      · rfl
      · have := (lt_iff_toTag _ _ hh ⟨by decide, by decide⟩).1 hx
        omega
    simp only [Bool.false_eq_true, ite_false, a02, a06, h06, neinWirdOffen]
    cases fristVerschiebungOffen d (Datum.plusMonate d 18) heute <;> decide
  · have hle := (le_iff_toTag _ _ hh hm12).1 hc
    have : Datum.le heute (Datum.plusMonate d 18) = true := (le_iff_toTag _ _ hh (brauchbar_plusMonate d 18 hd)).2 (by omega)
    simp only [ite_true, (fristVerschiebungOffen_ja_gdw _ _ _).2 this]
    decide

/-- § 11 Abs 6 Satz 2: Die Theorie gilt an jedem früheren Tag auch (Theorie ab 1. Oktober 2006, gültige Daten): wer die Praxis am Tag `h'` ablegen darf, durfte es an jedem Tag `h` davor
    (die Eingabe setzt voraus, dass die Theorie schon bestanden war: `theorieGiltNoch` prüft nur das Ende, siehe `theorie_gilt_vor_bestehen`). -/
theorem theorie_gilt_frueher (t h h' : Datum) (ht : Brauchbar t) (hh : Brauchbar h) (hh' : Brauchbar h')
    (h06 : Datum.lt t ⟨2006, 10, 1⟩ = false) (hle : Datum.toTag h ≤ Datum.toTag h') (g : theorieGiltNoch t h' = .ja) : theorieGiltNoch t h = .ja := by
  rw [theorieGiltNoch_ja_gdw t h' ht hh' h06] at g
  rw [theorieGiltNoch_ja_gdw t h ht hh h06]
  omega

/-- **Grenze des Modells:** `theorieGiltNoch` prüft nur das Ende: Für einen Praxistag vor dem Bestehen der Theorie ist es „ja“ (Beispiel; die Eingabe setzt voraus, dass die Theorie bestanden ist). -/
theorem theorie_gilt_vor_bestehen : theorieGiltNoch ⟨2026, 12, 10⟩ ⟨2026, 1, 1⟩ = .ja := by
  decide +kernel

/-- § 11 Abs 6 Satz 3 (Lesart: frühester Tag ist der Folgetag des Endes der Monatsfrist `Datum.plusMonate`): Der früheste Tag der Wiederholung nach Täuschung liegt 547 bis 551 Tage nach dem Abbruch,
    für jedes gültige Datum ab 1600 (die 18 Monate, 546 bis 550 Tage, plus der Folgetag). -/
theorem taeuschung_laenge (abbruch : Datum) (h : Brauchbar abbruch) :
    Datum.toTag abbruch + 547 ≤ Datum.toTag (taeuschungWiederholungFruehestens abbruch) ∧
    Datum.toTag (taeuschungWiederholungFruehestens abbruch) ≤ Datum.toTag abbruch + 551 := by
  have h18 := tage_18_monate abbruch h
  have hb := brauchbar_plusMonate abbruch 18 h
  unfold taeuschungWiederholungFruehestens
  rw [toTag_folgetag' _ hb]
  omega

/-- Beide Schranken erreicht: Abbruch am 31. Jänner 2026 (547 Tage: 1. August 2027), am 1. März 2027 (551 Tage: 2. September 2028). -/
theorem taeuschung_beispiele :
    taeuschungWiederholungFruehestens ⟨2026, 1, 31⟩ = ⟨2027, 8, 1⟩ ∧
    Datum.toTag (taeuschungWiederholungFruehestens ⟨2026, 1, 31⟩) = Datum.toTag ⟨2026, 1, 31⟩ + 547 ∧
    taeuschungWiederholungFruehestens ⟨2027, 3, 1⟩ = ⟨2028, 9, 2⟩ ∧
    Datum.toTag (taeuschungWiederholungFruehestens ⟨2027, 3, 1⟩) = Datum.toTag ⟨2027, 3, 1⟩ + 551 := by
  decide +kernel

/-! ## Wiedererteilung ohne Gutachten (§ 10 Abs 4) -/

/-- § 10 Abs 4: Ist die Lenkberechtigung nicht durch Fristablauf oder Verzicht erloschen oder wird eine andere Klasse beantragt, ist das Ergebnis „nein“,
    **auch wenn die Annahme der Befähigung offen ist** (für alle Daten). -/
theorem wiedererteilung_nein (f : Bool) (erloschen antrag : Datum) (k : Bool) (b : Wertung) (h : f = false ∨ k = false) :
    ohneGutachtenWiedererteilung f erloschen antrag k b = .nein := by
  unfold ohneGutachtenWiedererteilung
  rcases h with h | h <;> subst h <;> cases handlungsfrist erloschen (Datum.plusMonate erloschen 18) antrag <;> cases b <;>
    simp [Wertung.und, Wertung.ofBool]

/-- § 10 Abs 4 Z 1: Nach Ablauf der 18 Monate, einen freien letzten Tag eingerechnet (`spaetestesEnde`), ist das Ergebnis „nein“, bei offener Befähigung ebenso (gültige Daten; erloschen nach dem 31. 5. 2020, damit § 41b keine Rolle spielt). -/
theorem wiedererteilung_zu_spaet (f k : Bool) (erloschen antrag : Datum) (b : Wertung) (he : Brauchbar erloschen) (ha : Brauchbar antrag)
    (h41b : Datum.le erloschen ⟨2020, 5, 31⟩ = false)
    (h : spaetestesEnde (Datum.plusMonate erloschen 18) < Datum.toTag antrag) :
    ohneGutachtenWiedererteilung f erloschen antrag k b = .nein := by
  have h2000 : 2000 ≤ (Datum.plusMonate erloschen 18).jahr := by
    have : 2020 ≤ erloschen.jahr := by
      simp [Datum.le] at h41b
      omega
    simp only [Datum.plusMonate]
    omega
  have hn := inFrist_nein _ _ (brauchbar_plusMonate erloschen 18 he) ha h2000 h
  unfold ohneGutachtenWiedererteilung handlungsfrist
  rw [hemmung41b_nie_nach_mai_2020 _ _ _ h41b, hn]
  cases f <;> cases k <;> cases b <;> simp [Wertung.und, Wertung.ofBool, neinWirdOffen]

/-- § 10 Abs 4: Innerhalb der Frist ist das Ergebnis genau die Befähigungsannahme (bei Fristablauf oder Verzicht und gleicher Klasse; gültige Daten ab 1600). -/
theorem wiedererteilung_in_frist (erloschen antrag : Datum) (b : Wertung) (he : Brauchbar erloschen) (ha : Brauchbar antrag)
    (h : Datum.toTag antrag ≤ Datum.toTag (Datum.plusMonate erloschen 18)) :
    ohneGutachtenWiedererteilung true erloschen antrag true b = b := by
  have hm := brauchbar_plusMonate erloschen 18 he
  have hle : Datum.le antrag (Datum.plusMonate erloschen 18) = true := (le_iff_toTag _ _ ha hm).2 h
  unfold ohneGutachtenWiedererteilung handlungsfrist
  rw [Grundlagen.MaterielleFrist.bis_zum_ende_in_frist _ _ _ hle]
  cases b <;> simp [Wertung.und, Wertung.ofBool, neinWirdOffen]

/-- § 10 Abs 4 Z 1: Das Ende der Antragsfrist liegt 546 bis 550 Tage nach dem Erlöschen (gültige Daten ab 1600; Lesart: Monatsfrist nach `Datum.plusMonate`). -/
theorem wiedererteilung_frist (erloschen : Datum) (he : Brauchbar erloschen) :
    Datum.toTag erloschen + 546 ≤ Datum.toTag (Datum.plusMonate erloschen 18) ∧
    Datum.toTag (Datum.plusMonate erloschen 18) ≤ Datum.toTag erloschen + 550 :=
  tage_18_monate erloschen he

/-- **Grenze des Modells (Lesart von `ohneGutachtenWiedererteilung`):** Ein Antrag vor dem Erlöschen gilt als rechtzeitig. -/
theorem wiedererteilung_vor_erloeschen :
    ohneGutachtenWiedererteilung true ⟨2023, 7, 12⟩ ⟨2023, 1, 1⟩ true .ja = .ja := by
  decide +kernel

/-! ## Als erteilt, vorläufiger Führerschein, Feststellungsantrag (§ 13) -/

/-- § 13 Abs 7: Für jede andere Klasse als C ist das Ergebnis unabhängig von Alter und Lehrlingseigenschaft. -/
theorem gilt_als_erteilt_nur_klasse_c (k : Klasse) (p : Bool) (a a' : Nat) (l l' ae : Bool) (hk : k ≠ .C) :
    giltAlsErteilt k p a l ae = giltAlsErteilt k p a' l' ae := by
  unfold giltAlsErteilt
  simp [hk]

/-- § 13 Abs 7: Ohne Lehrling (`l = false`) ist das Ergebnis in jeder Klasse unabhängig vom Alter. -/
theorem gilt_als_erteilt_ohne_lehrling (k : Klasse) (p : Bool) (a a' : Nat) (ae : Bool) :
    giltAlsErteilt k p a false ae = giltAlsErteilt k p a' false ae := by
  unfold giltAlsErteilt
  simp

/-- § 13 Abs 7: Mit dem Alter wird es nie schlechter: Gilt die Lenkberechtigung mit dem Alter `a` als erteilt, dann auch mit jedem höheren Alter. -/
theorem gilt_als_erteilt_alter_monoton (k : Klasse) (p : Bool) (a a' : Nat) (l ae : Bool) (h : a ≤ a')
    (hg : giltAlsErteilt k p a l ae = true) : giltAlsErteilt k p a' l ae = true := by
  unfold giltAlsErteilt at *
  by_cases hk : k = .C <;> cases p <;> cases l <;> cases ae <;> simp [hk] at hg ⊢ <;> omega

/-- § 13 Abs 7, Nicht-Leerheit: Der Lehrling in Klasse C mit 17 Jahren (nein) und mit 18 Jahren (ja); Klasse B mit 17 (ja). -/
example : giltAlsErteilt .C true 17 true false = false ∧ giltAlsErteilt .C true 18 true false = true ∧
    giltAlsErteilt .B true 17 true false = true := by
  decide

/-- § 13 Abs 2: Der vorläufige Führerschein gilt (ohne Zustellung, mit Ausweis) genau an den Tagen, deren Tageszahl von der der Aushändigung bis 28 Tage danach reicht:
    **29 Kalendertage**, wenn der Tag der Aushändigung mitzählt (gültige Daten ab 1600; Lesart von `vorlaeufigLetzterTag`). -/
theorem vorlaeufig_tage (aush heute : Datum) (ha : Brauchbar aush) (hh : Brauchbar heute) :
    vorlaeufigGilt aush heute false true = true ↔
      (Datum.toTag aush ≤ Datum.toTag heute ∧ Datum.toTag heute ≤ Datum.toTag aush + 28) := by
  unfold vorlaeufigGilt vorlaeufigLetzterTag
  rw [Bool.not_false, Bool.and_true, Bool.and_true, Bool.and_eq_true,
    le_iff_toTag _ _ ha hh, le_iff_toTag _ _ hh (brauchbar_plusTage aush 28), Datum.toTag_plusTage]

/-- § 13 Abs 2: Nach der Zustellung des Führerscheins gilt er nie, ohne Lichtbildausweis nie (für alle Daten). -/
theorem vorlaeufig_nie_ohne (aush heute : Datum) (z a : Bool) (h : z = true ∨ a = false) :
    vorlaeufigGilt aush heute z a = false := by
  unfold vorlaeufigGilt
  rcases h with h | h <;> subst h <;> simp

/-- § 13 Abs 2: Der letzte Tag hat denselben Wochentag wie die Aushändigung (vier Wochen sind 28 Tage; für jedes Datum). -/
theorem vorlaeufig_wochentag (aush : Datum) :
    Datum.wochentag (vorlaeufigLetzterTag aush) = Datum.wochentag aush := by
  unfold vorlaeufigLetzterTag
  simp only [Datum.wochentag, Datum.toTag_plusTage]
  omega

/-- § 13 Abs 1 Satz 4: Der Antrag auf Feststellung ist (bei einer Einschränkung) jedenfalls an den Tagen von der Prüfung bis 14 Tage danach möglich, also an **mindestens 15 Kalendertagen**
    einschließlich des Prüfungstags (Prüfung ab 11. Jänner 2008, gültige Daten); ein freier letzter Tag verlängert das. -/
theorem feststellungsantrag_tage (pruefung antrag : Datum) (hp : Brauchbar pruefung) (ha : Brauchbar antrag)
    (h08 : Datum.lt pruefung ⟨2008, 1, 11⟩ = false)
    (h1 : Datum.toTag pruefung ≤ Datum.toTag antrag) (h2 : Datum.toTag antrag ≤ Datum.toTag pruefung + 14) :
    feststellungsantragRechtzeitig true pruefung antrag = .ja := by
  have hlt : Datum.lt antrag pruefung = false := by
    cases hc : Datum.lt antrag pruefung
    · rfl
    · have := (lt_iff_toTag _ _ ha hp).1 hc
      omega
  have hr : Grundlagen.Fristende.rechtzeitigAvgOderArt5 (Datum.plusTage pruefung 14) antrag = .ja := by
    unfold Grundlagen.Fristende.rechtzeitigAvgOderArt5 Grundlagen.Fristende.endeAvgOderArt5
    apply Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh
    rw [Grundlagen.Fristende.aus_frueh, Datum.toTag_plusTage]
    have a1 := Grundlagen.Fristende.ende_frueh_nie_frueher Regel.avg33 (argKalender .offen) (pruefung.toTag + 14)
    have a2 := Grundlagen.Fristende.ende_frueh_nie_frueher Regel.art5 (argKalender .offen) (pruefung.toTag + 14)
    exact Nat.le_trans h2 (Nat.le_min.2 ⟨a1, a2⟩)
  have h06 : Datum.lt pruefung ⟨2006, 3, 1⟩ = false := by
    cases hc : Datum.lt pruefung ⟨2006, 3, 1⟩
    · rfl
    · have h3 := (lt_iff_toTag _ _ hp ⟨by decide, by decide⟩).1 hc
      have h4 := (not_congr (lt_iff_toTag pruefung ⟨2008, 1, 11⟩ hp ⟨by decide, by decide⟩)).1 (by simp [h08])
      have h5 : Datum.toTag ⟨2006, 3, 1⟩ ≤ Datum.toTag ⟨2008, 1, 11⟩ := by decide
      omega
  have ha08 : Datum.lt antrag ⟨2008, 1, 11⟩ = false := by
    cases hc : Datum.lt antrag ⟨2008, 1, 11⟩
    · rfl
    · have h3 := (lt_iff_toTag _ _ ha ⟨by decide, by decide⟩).1 hc
      have h4 := (not_congr (lt_iff_toTag pruefung ⟨2008, 1, 11⟩ hp ⟨by decide, by decide⟩)).1 (by simp [h08])
      omega
  unfold feststellungsantragRechtzeitig
  simp [hlt, h06, ha08, h08, hr, neinWirdOffen]

/-- § 13 Abs 1 Satz 4: Ohne Befristung, Beschränkung oder Auflage gibt es den Antrag nie. -/
theorem feststellungsantrag_ohne_einschraenkung (pruefung antrag : Datum) :
    feststellungsantragRechtzeitig false pruefung antrag = .nein := by
  simp [feststellungsantragRechtzeitig]

/-- Beispiele für die Länge: Vorläufiger Führerschein am 10. Dezember 2026 ausgehändigt: gilt am 7. Jänner 2027 (28 Tage später), nicht am 8. Jänner; beide Tage sind
    Donnerstage (Wochentag 3); der Antrag auf Feststellung am 24. Dezember 2026 noch, danach bis 28. Dezember offen, am 29. nicht mehr. -/
theorem vorlaeufig_beispiele :
    vorlaeufigGilt ⟨2026, 12, 10⟩ ⟨2027, 1, 7⟩ false true = true ∧
    vorlaeufigGilt ⟨2026, 12, 10⟩ ⟨2027, 1, 8⟩ false true = false ∧
    Datum.wochentag ⟨2026, 12, 10⟩ = 3 ∧ Datum.wochentag ⟨2027, 1, 7⟩ = 3 ∧
    feststellungsantragRechtzeitig true ⟨2026, 12, 10⟩ ⟨2026, 12, 24⟩ = .ja ∧
    feststellungsantragRechtzeitig true ⟨2026, 12, 10⟩ ⟨2026, 12, 25⟩ = .offen ∧
    feststellungsantragRechtzeitig true ⟨2026, 12, 10⟩ ⟨2026, 12, 29⟩ = .nein := by
  decide +kernel

/-! ## Prüfungsfahrzeug (§ 12 Abs 2) -/

/-- § 12 Abs 2 Satz 2: Außer der angestrebten Klasse sind nur C für C1 und D für D1 zulässig (für alle Klassenpaare des Modells `pruefungsfahrzeugKlasse`).
    Vorbehalt: Für A1, A2, A und F verlangt § 12 Abs 2 Satz 1 die angestrebte Klasse nicht („ausgenommen für die Klassen A1, A2, A und F“); der Satz sagt dort nichts über das Gesetz. -/
theorem pruefungsfahrzeug_nur_zwei_ausnahmen (a f : Klasse) (h : pruefungsfahrzeugKlasse a f = true) (hne : f ≠ a) :
    (a = .C1 ∧ f = .C) ∨ (a = .D1 ∧ f = .D) := by
  cases a <;> cases f <;> simp_all [pruefungsfahrzeugKlasse]

/-- § 12 Abs 2 Satz 1: Die angestrebte Klasse ist immer zulässig (für jede Klasse). -/
theorem pruefungsfahrzeug_selbst (k : Klasse) : pruefungsfahrzeugKlasse k k = true := by
  simp [pruefungsfahrzeugKlasse]

/-- § 12 Abs 2 mit § 11 Abs 4 Z 3: In den beiden Ausnahmen (C1 auf C, D1 auf D) ist die Mindestdauer der Prüfungsfahrt für beide Klassen gleich (45 Minuten); das Fahrzeug der größeren Klasse macht
    die Prüfungsfahrt nicht länger. -/
theorem pruefungsfahrzeug_gleiche_mindestdauer (a f : Klasse) (h : pruefungsfahrzeugKlasse a f = true) :
    pruefungsfahrtMinuten a = pruefungsfahrtMinuten f := by
  cases a <;> cases f <;> simp_all [pruefungsfahrzeugKlasse, pruefungsfahrtMinuten]

/-- Nicht-Leerheit: C1 auf C und D1 auf D zulässig; nicht umgekehrt, nicht B auf C. -/
example : pruefungsfahrzeugKlasse .C1 .C = true ∧ pruefungsfahrzeugKlasse .D1 .D = true ∧
    pruefungsfahrzeugKlasse .C .C1 = false ∧ pruefungsfahrzeugKlasse .B .C = false := by
  decide

/-! ## Anwendungen der Allaussagen auf konkrete Daten -/

/-- Anwendung von `zulassungTheorie_nein`: Ein „nein“ in der zweiten Voraussetzung entscheidet, auch wenn die anderen offen sind. -/
example : zulassungTheorie .offen .nein .offen = .nein := zulassungTheorie_nein _ _ _ (Or.inr (Or.inl rfl))

/-- Anwendung von `pruefungsfahrt_25_oder_45` auf die Klasse C1 (sie ist weder AM noch F). -/
example : pruefungsfahrtMinuten .C1 = some 25 ∨ pruefungsfahrtMinuten .C1 = some 45 :=
  pruefungsfahrt_25_oder_45 .C1 (by intro h; cases h) (by intro h; cases h)

/-- Anwendung von `pruefungsfahrzeug_nur_zwei_ausnahmen`: Die Prüfung für B auf einem Fahrzeug der Klasse C ist nicht zulässig. -/
example : pruefungsfahrzeugKlasse .B .C ≠ true := fun h => by
  rcases pruefungsfahrzeug_nur_zwei_ausnahmen .B .C h (by intro h; cases h) with ⟨h1, _⟩ | ⟨h1, _⟩ <;> cases h1

/-- Anwendung von `wiederholung_monoton`: Nach der Prüfung am 10. Dezember 2026 ist die Wiederholung ab dem 23. Dezember erlaubt, also
    auch am 15. Jänner 2027. -/
example : wiederholungErlaubt ⟨2026, 12, 10⟩ ⟨2027, 1, 15⟩ = .ja :=
  wiederholung_monoton ⟨2026, 12, 10⟩ ⟨2026, 12, 23⟩ ⟨2027, 1, 15⟩ ⟨by decide, by decide⟩ ⟨by decide, by decide⟩
    ⟨by decide, by decide⟩ (by decide) (by decide +kernel) (by decide +kernel)

/-- Anwendung von `theorie_gilt_frueher`: Theorie am 1. Februar 2026 bestanden, gilt am 1. August 2027 noch, also auch am 10. Dezember 2026. -/
example : theorieGiltNoch ⟨2026, 2, 1⟩ ⟨2026, 12, 10⟩ = .ja :=
  theorie_gilt_frueher ⟨2026, 2, 1⟩ ⟨2026, 12, 10⟩ ⟨2027, 8, 1⟩ ⟨by decide, by decide⟩ ⟨by decide, by decide⟩
    ⟨by decide, by decide⟩ (by decide) (by decide +kernel) (by decide +kernel)

/-- Anwendung von `wiedererteilung_zu_spaet`: Lenkberechtigung am 12. Juli 2023 erloschen, Antrag am 14. Jänner 2025 (die 18 Monate enden am
    Sonntag, dem 12., und rücken auf Montag): „nein“, auch bei offener Befähigung. -/
example : ohneGutachtenWiedererteilung true ⟨2023, 7, 12⟩ ⟨2025, 1, 14⟩ true .offen = .nein :=
  wiedererteilung_zu_spaet true true ⟨2023, 7, 12⟩ ⟨2025, 1, 14⟩ .offen ⟨by decide, by decide⟩ ⟨by decide, by decide⟩
    (by decide) (by decide +kernel)

/-- Anwendung von `wiedererteilung_nein`: Nicht durch Fristablauf oder Verzicht erloschen: „nein“, auch bei offener Befähigung und rechtzeitigem Antrag. -/
example : ohneGutachtenWiedererteilung false ⟨2023, 7, 12⟩ ⟨2023, 8, 1⟩ true .offen = .nein :=
  wiedererteilung_nein _ _ _ _ _ (Or.inl rfl)

/-- Anwendung von `vorlaeufig_nie_ohne`: Nach der Zustellung des Führerscheins gilt der vorläufige nicht mehr, auch innerhalb der vier Wochen. -/
example : vorlaeufigGilt ⟨2026, 12, 10⟩ ⟨2026, 12, 20⟩ true true = false := vorlaeufig_nie_ohne _ _ _ _ (Or.inl rfl)

/-- Anwendung von `gilt_als_erteilt_nur_klasse_c`: In Klasse B ist es gleich, ob ein Lehrling mit 17 oder jemand anderer mit 30 Jahren die Prüfung besteht. -/
example : giltAlsErteilt .B true 17 true false = giltAlsErteilt .B true 30 false false :=
  gilt_als_erteilt_nur_klasse_c .B true 17 30 true false false (by intro h; cases h)

end AustrianLawLean.FSG.PruefungAllaussagen
