import AustrianLawLean.StVfG.Errichtung

/-!
# Sterbeverfügung: Wirksamkeit, Erneuerung und Bezug des Präparats (§§ 8a, 10, 11, 14 StVfG)

Fassung: RIS, Sterbeverfügungsgesetz (StVfG, Gesetzesnummer 20011782), geltende Fassung am 11. Dezember 2026, CC BY 4.0.
§ 8a (`NOR40279545`), § 10 (`NOR40279543`), § 11 (`NOR40240929`), § 14 (`NOR40279544`). Zum Vergleich § 10 in der Stammfassung
(Fassung vom 1. Juni 2025, historisch, `NOR40240928`) und in der Fassung nach der Aufhebung durch den VfGH (Fassung vom
1. Juli 2026, historisch, `NOR40267600`).

Zitate:
* **§ 10 Abs 2 (geltend):** „Eine Sterbeverfügung verliert ihre Wirksamkeit, wenn sie die sterbewillige Person widerruft oder zu
  erkennen gibt, dass sie nicht mehr wirksam sein soll, sowie nach Ablauf eines Jahres nach ihrer Errichtung oder ihrer
  Erneuerung.“
* **§ 10 Abs 2 (Stammfassung, historisch):** „Eine Sterbeverfügung verliert ihre Wirksamkeit, wenn die sterbewillige Person sie
  widerruft oder zu erkennen gibt, dass sie nicht mehr wirksam sein soll, sowie nach Ablauf eines Jahres nach ihrer Errichtung.“
* **§ 10 Abs 2 (Fassung vom 1. Juli 2026, historisch):** „Eine Sterbeverfügung verliert ihre Wirksamkeit, wenn die sterbewillige
  Person sie widerruft oder zu erkennen gibt, dass sie nicht mehr wirksam sein soll.“
* **§ 8a Abs 1:** „Eine Sterbeverfügung kann wegen (drohenden) Ablaufs der Wirksamkeit oder nach Widerruf innerhalb von fünf
  Jahren ab ihrer Errichtung schriftlich erneuert werden. Dazu ist die Bestätigung einer ärztlichen Person nach § 8 Abs. 1
  dritter Satz notwendig, die nicht älter als ein Jahr ist. Eine mehrmalige Erneuerung ist zulässig.“
* **§ 8a Abs 2 (Auszug):** „Die Erneuerung hat entweder vor einer ärztlichen Person oder vor einer dokumentierenden Person zu
  erfolgen. […] Ist zum Zeitpunkt der Erneuerung noch eine Sterbeverfügung gültig, so ist auf dem Dokument mit der Erneuerung zu
  vermerken, dass diese erst mit Ablauf der Gültigkeitsdauer der bisherigen Sterbeverfügung gilt.“
* **§ 11 Abs 1 erster Satz:** „Ein Präparat (§ 3 Z 9) darf nur von einer öffentlichen Apotheke in der in der Sterbeverfügung
  angegebenen Dosierung samt der erforderlichen Begleitmedikation an die sterbewillige oder eine in der Sterbeverfügung namentlich
  genannte Hilfe leistende Person nach Vorlage einer wirksamen Sterbeverfügung abgegeben werden.“
* **§ 11 Abs 3 erster Satz:** „Wurde für eine Sterbeverfügung der sterbewilligen Person bereits ein Präparat abgeben, so ist die
  Abgabe eines weiteren Präparats nur zulässig, wenn das zuerst abgegebene Präparat gleichzeitig zurückgegeben wird oder die
  Sterbeverfügung einen Vermerk nach § 8 Abs. 4 enthält.“
* **§ 14 Abs 2 (Auszug):** „§ 8a und § 10 Abs. 2 und 3 gelten auch für Sterbeverfügungen, die vor dem Inkrafttreten der
  Sterbeverfügungsgesetz-Novelle 2026 errichtet wurden. Die Erneuerung von Sterbeverfügungen vor einer ärztlichen Person gemäß
  § 8a ist ab 1. Februar 2027 zulässig.“

## Rechtsprechung

* **VfGH 12. 12. 2024, G 229/2023 ua** (`ECLI:AT:VFGH:2024:G229.2023`, Rechtssatz `JFR_20241212_23G00229_01`): Aufhebung der
  Zeichen- und Wortfolge „, sowie nach Ablauf eines Jahres nach ihrer Errichtung“ in § 10 Abs 2 mit „Inkrafttreten dieser
  Aufhebung mit Ablauf des 31.05.2026“. Begründung: Es sei „nicht sachlich gerechtfertigt, dass die sterbewillige Person nach
  Ablauf der Wirksamkeitsdauer unter allen Umständen, dh auch unmittelbar nach dem Ende deren Wirksamkeit, (neuerlich) dasselbe
  Procedere (Aufklärung durch zwei Ärzte nach §7 StVfG und Errichtung einer Sterbeverfügung gemäß §8 StVfG) durchlaufen muss“; es
  stehe dem Gesetzgeber offen, „die Wirksamkeitsdauer einer Sterbeverfügung mit einem Jahr zu begrenzen; für diesen Fall darf
  aber der Gesetzgeber nicht verlangen, dass die sterbewillige Person sämtliche im Sterbeverfügungsgesetz vorgesehene Schritte
  neuerlich durchlaufen muss“. Zur Bedeutung der Frist: Die befristete Gültigkeit habe „(nur) insoweit Bedeutung, als nach Ablauf
  von einem Jahr nach der Errichtung das letale Präparat aus der Apotheke nicht mehr bezogen werden kann.“ Satz:
  `vfgh_vorgabe_erneuerung` (über den Wortlaut hinaus: die Vorgabe des VfGH an die Neuregelung, am Modell geprüft).
* Abfragen: `ris.py judikatur --suchworte "Sterbeverfügungsgesetz" --gericht Vfgh` (ein Treffer, der obige),
  `judikatur "SterbeverfügungsG §10" --gericht Vfgh` (derselbe Treffer; unter „StVfG §10“ keiner), `--suchworte "Sterbeverfügung"
  --gericht Justiz` (kein Treffer, Stand 11. 12. 2026).

## Materialien

ErläutRV 525 d.B. XXVIII. GP, „Zu Z 4 (§ 8a)“, mit Beispiel: „Eine Sterbeverfügung wurde am 5. Jänner 2026 errichtet und gilt bis
zum Ablauf des 5. Jänner 2027.“ Bei Erneuerung am 22. Dezember 2026 ist zu vermerken, „dass die Erneuerung erst ab 6. Jänner 2027
wirksam ist.“ Zum Beginn des Jahres: „Die einjährige Gültigkeitsdauer der Erneuerung (siehe dazu § 10 Abs. 2) läuft hingegen
nicht mit der Wirksamkeit“, sondern ab „dem Datum der Erneuerung“. Zur Fünfjahresfrist: „Eine Erneuerung ist nur innerhalb eines
Zeitraumes von fünf Jahren ab Errichtung der Sterbeverfügung zulässig.“ „Die Sterbeverfügung kann bis zum Ablauf des 5. Jänner 2031
erneuert werden.“ „Wird die Sterbeverfügung am 4. Jänner 2031 noch – allenfalls sogar ein fünftes Mal – erneuert,“ „ist sie bis
zum Ablauf des 4. Jänner 2032 wirksam.“ Der Ausschussbericht (AB 567 d.B. XXVIII. GP, „Zu § 8a Abs. 1“) stellt klar, „dass eine
Sterbeverfügung auch kurz vor dem Ablauf ihrer Wirksamkeit erneuert werden kann“. Die Erläuterungen der Regierungsvorlage nennen
für die Erneuerung vor einer ärztlichen Person den 1. Jänner 2027; das kundgemachte Gesetz (RIS) nennt den 1. Februar 2027.
Das Modell folgt dem RIS. Die Materialien sind keine Rechtsquelle; das Modell folgt ihnen, wo der Wortlaut die Zählung offenlässt.

## Befunde

* **Früh erneuern bringt nichts (`fruehe_erneuerung_nie_laenger`, `beispiel_materialien`):** Das Jahr der Erneuerung läuft ab dem
  Tag der Erneuerung (Wortlaut „nach Ablauf eines Jahres nach […] ihrer Erneuerung“, so auch die Materialien), sie gilt aber erst ab
  dem Ende der bisherigen Verfügung. Für jede Erneuerung bis zum letzten Tag gilt daher: Ihr letzter Tag liegt nie nach dem, den eine
  Erneuerung am letzten Tag ergäbe. Im Beispiel der Materialien endet die Erneuerung vom 22. 12. 2026 am 22. 12. 2027, 14 Tage vor
  dem 5. 1. 2028; sie gilt also nur vom 6. 1. 2027 bis 22. 12. 2027, nicht ein volles Jahr.
* **Lückenlos bei rechtzeitiger Erneuerung (`rechtzeitig_lueckenlos`):** Wird eine Sterbeverfügung einmal bis zum letzten Tag ihrer
  Wirksamkeit erneuert, ist sie (ohne Widerruf) an jedem Tag von der Errichtung bis zum Ende der Erneuerung wirksam, an dem die
  Novelle gilt (der Satz ist für eine Erneuerung und für Tage ab dem 30. 7. 2026 bewiesen). Wer später
  erneuert, hat eine Lücke (`spaete_erneuerung_luecke`).
* **Höchstens bis ein Jahr nach dem fünften Jahrestag (`hoechstens_sechs_jahre`):** Für jede fristgerechte Erneuerung endet ihre
  Wirksamkeit spätestens ein Jahr nach dem Tag gleicher Benennung fünf Jahre nach der Errichtung; danach braucht es eine neue
  Errichtung mit Aufklärung durch zwei ärztliche Personen.
* **Drei Fassungen, ein abrupter Übergang (`altverfuegung_uebergang`):** Eine Sterbeverfügung, die am 29. 7. 2025 errichtet wurde,
  war im Juni 2026 ohne Frist wirksam (die Jahresfrist war aufgehoben) und verlor sie am 30. 7. 2026, dem ersten Tag der Novelle,
  weil § 10 Abs 2 nach § 14 Abs 2 auch für vor der Novelle errichtete Verfügungen gilt. Eine am 30. 7. 2025 errichtete war an diesem
  Tag noch wirksam, am 31. 7. 2026 nicht mehr. Die erste ist bis 29. 7. 2030 erneuerbar, am 30. 7. 2030 nicht mehr (fünf Jahre ab
  Errichtung).
* **Die Vorgabe des VfGH (`vfgh_vorgabe_erneuerung`):** Unmittelbar nach dem Ablauf genügt seit der Novelle die Bestätigung einer
  ärztlichen Person, in der Stammfassung brauchte es zwei; ausgewiesen: Der Satz folgt aus der Definition `aerztlichePersonen` und
  hält nur fest, wie das Modell die Vorgabe umsetzt.
* **Zweites Präparat (`kein_zweites_praeparat`):** Ohne Rückgabe des ersten und ohne Vermerk nach § 8 Abs 4 gibt die Apotheke kein
  weiteres Präparat ab, auch nicht mit wirksamer Verfügung; ausgewiesen (folgt aus `abgabeZulaessig`).

**Annahmen (Lesarten):** (1) „Nach Ablauf eines Jahres nach“ dem Tag `t`: wirksam bis einschließlich zum Tag gleicher Benennung ein
Jahr später (`Datum.plusJahre`), wie im Beispiel der Materialien („gilt bis zum Ablauf des 5. Jänner 2027“). (2) „Innerhalb von
fünf Jahren ab ihrer Errichtung“ zählt ab der ursprünglichen Errichtung, nicht ab der letzten Erneuerung (so die Materialien;
§ 10 Abs 3 Satz 2 ordnet den Neubeginn nur für die zehnjährige Aufbewahrung an). (3) Ein Widerruf am Tag `w` beendet die
Wirksamkeit jeder Errichtung oder Erneuerung, die am Tag `w` oder davor vorgenommen wurde, ab dem Tag `w`; eine spätere Erneuerung
„nach Widerruf“ wirkt wieder. (4) Zwischen 1. 6. 2026 und 29. 7. 2026 (Fassung nach der Aufhebung) gilt keine Jahresfrist; eine
Verfügung, deren Jahr schon vor dem 1. 6. 2026 abgelaufen war, lebt dadurch nicht wieder auf (Lesart: die Aufhebung wirkt nur für
die Zukunft). (5) Die Erneuerung ist nur ab dem Inkrafttreten der Novelle möglich; eine Erneuerung, die das Modell als Tag in der
Liste führt, prüft der Aufrufer mit `pruefeErneuerung`.

## Nicht modelliert

* Der Anlass der Erneuerung (§ 8a Abs 1: „wegen (drohenden) Ablaufs der Wirksamkeit oder nach Widerruf“): Ob ein Ablauf „droht“, ist
  eine Wertung; `pruefeErneuerung` prüft nur die Fristen, auch eine Erneuerung einen Tag nach der Errichtung ist dort fristgerecht.
* Ob eine vor dem 30. 7. 2026 ausgestellte Bestätigung für eine Erneuerung genügt: § 14 Abs 2 lässt den neuen dritten Satz von § 8
  Abs 1 nur für später ausgestellte Bestätigungen gelten, die Erläuterungen sagen nur, ältere Bestätigungen sollen für die
  Errichtung weiter hinreichen. Das Modell gibt dafür `bestaetigungVorNovelleOffen` aus.
* Die Wertungen bei der Erneuerung (§ 6 Abs 1 und 2, Bestätigung der Entscheidungsfähigkeit), ihre Form und Dokumentation
  (§ 8a Abs 2 Satz 2 und 4, Abs 3 und 4), das Register (§ 9).
* Die Unwirksamkeit nach § 10 Abs 1, die Aufbewahrung und Vernichtung der Abschrift (§ 10 Abs 3 bis 5).
* § 11 Abs 2, 4 bis 7 (Identitätsprüfung, Sicherung, Rückgabe, Verlassenschaft, Verordnung), Werbeverbot und Strafen (§§ 12, 13).
* Die Einnahme des Präparats: Nach dem VfGH ist sie an die Wirksamkeit nicht gebunden; das Modell sagt über sie nichts.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StVfG.Wirksamkeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.StVfG.Errichtung (bestaetigungGueltig inkrafttretenNovelle)

/-! ## Hilfssätze zum Kalender -/

/-- Ein Jahr nach `d` (Klemmregel für den 29. Februar), ausgeschrieben für gültige Monate. -/
theorem plusJahre_eins (d : Datum) (h1 : 1 ≤ d.monat) (h2 : d.monat ≤ 12) :
    Datum.plusJahre d 1 = ⟨d.jahr + 1, d.monat, min d.tag (Datum.tageImMonat (d.jahr + 1) d.monat)⟩ := by
  have hj : (d.monat - 1 + 12 * 1) / 12 = 1 := by omega
  have hm : (d.monat - 1 + 12 * 1) % 12 + 1 = d.monat := by omega
  simp only [Datum.plusJahre, Datum.plusMonate, hj, hm]

/-- Ein Jahr später erhält die Reihenfolge: Liegt `a` nicht nach `b`, liegt auch `a` plus ein Jahr nicht nach `b` plus ein Jahr. -/
theorem plusJahre_eins_mono (a b : Datum) (ha1 : 1 ≤ a.monat) (ha2 : a.monat ≤ 12) (hb1 : 1 ≤ b.monat) (hb2 : b.monat ≤ 12)
    (h : Datum.le a b = true) : Datum.le (Datum.plusJahre a 1) (Datum.plusJahre b 1) = true := by
  rw [plusJahre_eins a ha1 ha2, plusJahre_eins b hb1 hb2]
  obtain ⟨aj, am, ad⟩ := a
  obtain ⟨bj, bm, bd⟩ := b
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h ⊢
  rcases h with h | ⟨rfl, h | ⟨rfl, h⟩⟩
  · left; omega
  · right; exact ⟨rfl, Or.inl h⟩
  · right; exact ⟨rfl, Or.inr ⟨rfl, by omega⟩⟩

/-- Die kalendarische Ordnung ist transitiv. -/
theorem le_trans' (a b c : Datum) (h1 : Datum.le a b = true) (h2 : Datum.le b c = true) : Datum.le a c = true := by
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h1 h2 ⊢
  omega

/-- Die kalendarische Ordnung ist total: Liegt `a` nicht vor oder auf `b`, liegt `b` vor oder auf `a`. -/
theorem le_total' (a b : Datum) (h : Datum.le a b = false) : Datum.le b a = true := by
  simp only [Datum.le, Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_eq_false_iff_ne] at h
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
  omega

/-! ## Fassungen und Wirksamkeit -/

/-- § 10 Abs 2 in drei zeitlichen Fassungen. -/
inductive Fassung where
  /-- Stammfassung bis 31. 5. 2026: Wirksamkeit bis ein Jahr nach der Errichtung. -/
  | stammfassung
  /-- 1. 6. 2026 bis 29. 7. 2026: nach der Aufhebung durch den VfGH keine Jahresfrist. -/
  | nachAufhebung
  /-- Ab 30. 7. 2026 (Novelle 2026): ein Jahr nach der Errichtung oder Erneuerung. -/
  | novelle2026
  deriving DecidableEq, Repr

/-- Letzter Tag der Stammfassung (VfGH: „Inkrafttreten dieser Aufhebung mit Ablauf des 31.05.2026“). -/
def letzterTagStammfassung : Datum := ⟨2026, 5, 31⟩

/-- Die am Tag `d` geltende Fassung von § 10 Abs 2. -/
def fassungAm (d : Datum) : Fassung :=
  if Datum.le d letzterTagStammfassung then .stammfassung
  else if Datum.lt d inkrafttretenNovelle then .nachAufhebung
  else .novelle2026

/-- § 10 Abs 2: letzter Tag der Wirksamkeit nach einer Errichtung oder Erneuerung am Tag `t` (Annahme 1). -/
def jahresende (t : Datum) : Datum := Datum.plusJahre t 1

/-- Eine Sterbeverfügung mit ihren Erneuerungen und einem allfälligen Widerruf. -/
structure Sterbeverfuegung where
  /-- Tag der (ursprünglichen) Errichtung. -/
  errichtung : Datum
  /-- Tage der Erneuerungen nach § 8a (der Aufrufer prüft sie mit `pruefeErneuerung`). -/
  erneuerungen : List Datum
  /-- § 10 Abs 2: Tag eines Widerrufs, falls es einen gibt. -/
  widerruf : Option Datum
  deriving DecidableEq, Repr

/-- Eine Errichtung oder Erneuerung am Tag `s` deckt den Tag `d` (Annahmen 1 und 3): `d` liegt zwischen `s` und dem Jahresende, und
    kein Widerruf am Tag `s` oder danach und spätestens am Tag `d`. -/
def deckt (widerruf : Option Datum) (s d : Datum) : Bool :=
  Datum.le s d && Datum.le d (jahresende s) &&
    match widerruf with
    | some w => !(Datum.le s w && Datum.le w d)
    | none => true

/-- § 10 Abs 2 in der am Tag `d` geltenden Fassung: Ist die Sterbeverfügung am Tag `d` wirksam?
    Stammfassung: nur das Jahr nach der Errichtung (Erneuerungen gab es nicht). Nach der Aufhebung: ab der Errichtung ohne Frist, wenn
    das Jahr am 31. 5. 2026 noch nicht abgelaufen war (Annahme 4), bis zu einem Widerruf. Novelle 2026: das Jahr nach der Errichtung
    oder nach einer Erneuerung (§ 14 Abs 2: auch für vorher errichtete Verfügungen). -/
def wirksamAm (sv : Sterbeverfuegung) (d : Datum) : Bool :=
  match fassungAm d with
  | .stammfassung => deckt sv.widerruf sv.errichtung d
  | .nachAufhebung =>
      Datum.le sv.errichtung d && Datum.le letzterTagStammfassung (jahresende sv.errichtung) &&
        match sv.widerruf with
        | some w => !Datum.le w d
        | none => true
  | .novelle2026 => (sv.errichtung :: sv.erneuerungen).any fun s => deckt sv.widerruf s d

/-! ## Erneuerung (§ 8a) -/

/-- Ergebnis der Prüfung einer Erneuerung nach den Fristen des § 8a und § 14 Abs 2. Die Wertungen (§ 6 Abs 1 und 2) prüft das
    Modell nicht; `fristgerecht` heißt nur: Die Fristen sind eingehalten. -/
inductive ErneuerungsErgebnis where
  /-- Vor dem Inkrafttreten der Novelle gab es keine Erneuerung. -/
  | vorNovelle
  /-- § 8a Abs 1 erster Satz: mehr als fünf Jahre nach der Errichtung (Annahme 2). -/
  | fuenfJahreVerstrichen
  /-- § 8a Abs 1 zweiter Satz: Die ärztliche Bestätigung ist älter als ein Jahr (oder später ausgestellt). -/
  | bestaetigungUngueltig
  /-- § 14 Abs 2: Die Bestätigung wurde vor dem Inkrafttreten der Novelle ausgestellt; ob sie für eine Erneuerung genügt, entscheidet
      das Modell nicht (siehe „Nicht modelliert“). -/
  | bestaetigungVorNovelleOffen
  /-- § 14 Abs 2 letzter Satz: vor einer ärztlichen Person erst ab 1. 2. 2027. -/
  | vorAerztlicherPersonNochNicht
  /-- Die Fristen sind eingehalten. -/
  | fristgerecht
  deriving DecidableEq, Repr

/-- § 14 Abs 2 letzter Satz: ab diesem Tag ist die Erneuerung vor einer ärztlichen Person zulässig. -/
def erneuerungVorAerztinAb : Datum := ⟨2027, 2, 1⟩

/-- § 8a Abs 1 und 2, § 14 Abs 2: Prüfung einer Erneuerung am Tag `r` einer am Tag `e` errichteten Sterbeverfügung, mit einer
    Bestätigung vom Tag `b`, vor einer ärztlichen Person (`vorAerztlicherPerson`) oder vor einer dokumentierenden Person. -/
def pruefeErneuerung (e r b : Datum) (vorAerztlicherPerson : Bool) : ErneuerungsErgebnis :=
  if Datum.lt r inkrafttretenNovelle then .vorNovelle
  else if !Datum.le r (Datum.plusJahre e 5) then .fuenfJahreVerstrichen
  else if !bestaetigungGueltig b r then .bestaetigungUngueltig
  else if Datum.lt b inkrafttretenNovelle then .bestaetigungVorNovelleOffen
  else if vorAerztlicherPerson && Datum.lt r erneuerungVorAerztinAb then .vorAerztlicherPersonNochNicht
  else .fristgerecht

/-- Annahme 2: Eine fristgerechte Erneuerung liegt höchstens fünf Jahre (Tag gleicher Benennung) nach der Errichtung. -/
theorem fristgerecht_fuenf_jahre (e r b : Datum) (v : Bool) (h : pruefeErneuerung e r b v = .fristgerecht) :
    Datum.le r (Datum.plusJahre e 5) = true := by
  unfold pruefeErneuerung at h
  split at h
  · cases h
  · split at h
    · cases h
    · rename_i h2; simpa using h2

/-! ## Allgemeine Sätze -/

/-- § 8a Abs 2 mit § 10 Abs 2 (Annahme 1, Materialien): Eine Erneuerung am Tag `r`, solange die bisherige Wirksamkeit noch läuft
    (`r` liegt nicht nach `ende`), endet nie später als eine Erneuerung am letzten Tag `ende`. Dass sie echt früher endet, zeigt
    `beispiel_materialien` an einem Fall (am 29. Februar kann die Klemmregel beide Enden zusammenfallen lassen). -/
theorem fruehe_erneuerung_nie_laenger (r ende : Datum) (hr1 : 1 ≤ r.monat) (hr2 : r.monat ≤ 12)
    (he1 : 1 ≤ ende.monat) (he2 : ende.monat ≤ 12) (h : Datum.le r ende = true) :
    Datum.le (jahresende r) (jahresende ende) = true :=
  plusJahre_eins_mono r ende hr1 hr2 he1 he2 h

/-- § 8a Abs 1 erster Satz (Annahme 2): Für jede fristgerechte Erneuerung einer am Tag `e` errichteten Sterbeverfügung endet ihre
    Wirksamkeit spätestens ein Jahr nach dem Tag gleicher Benennung fünf Jahre nach der Errichtung. -/
theorem hoechstens_sechs_jahre (e r b : Datum) (v : Bool) (hr1 : 1 ≤ r.monat) (hr2 : r.monat ≤ 12)
    (h : pruefeErneuerung e r b v = .fristgerecht) :
    Datum.le (jahresende r) (jahresende (Datum.plusJahre e 5)) = true := by
  have h5 := fristgerecht_fuenf_jahre e r b v h
  have hm : 1 ≤ (Datum.plusJahre e 5).monat ∧ (Datum.plusJahre e 5).monat ≤ 12 := by
    simp only [Datum.plusJahre, Datum.plusMonate]; omega
  exact plusJahre_eins_mono r _ hr1 hr2 hm.1 hm.2 h5

/-- § 8a Abs 2 mit § 10 Abs 2 (Novelle): Wird eine Sterbeverfügung, errichtet am Tag `e`, am Tag `r` bis zu ihrem letzten Tag
    erneuert, ist sie ohne Widerruf an jedem Tag `d` von `e` bis zum Ende der Erneuerung wirksam, wenn an diesem Tag die Novelle
    gilt. -/
theorem rechtzeitig_lueckenlos (e r d : Datum) (h2 : Datum.le r (jahresende e) = true)
    (hd1 : Datum.le e d = true) (hd2 : Datum.le d (jahresende r) = true) (hf : fassungAm d = .novelle2026) :
    wirksamAm ⟨e, [r], none⟩ d = true := by
  simp only [wirksamAm, hf, List.any_cons, List.any_nil, Bool.or_false, deckt, Bool.and_true, Bool.or_eq_true,
    Bool.and_eq_true]
  cases hc : Datum.le d (jahresende e)
  · exact Or.inr ⟨le_trans' r (jahresende e) d h2 (le_total' d (jahresende e) hc), hd2⟩
  · exact Or.inl ⟨hd1, rfl⟩

/-- Die Vorgabe des VfGH (G 229/2023) an eine Jahresfrist: Zahl der ärztlichen Personen, deren Aufklärung oder Bestätigung nötig
    ist, um nach dem Ablauf der Wirksamkeit am Tag `d` wieder eine wirksame Verfügung zu haben (Errichtung am Tag `e`).
    Stammfassung: neue Aufklärung durch zwei ärztliche Personen (§ 7 Abs 1), so der VfGH. Novelle: innerhalb von fünf Jahren eine
    Bestätigung (§ 8a Abs 1), danach neue Errichtung mit zwei. Nach der Aufhebung gab es keinen Ablauf (`none`). -/
def aerztlichePersonen (f : Fassung) (e d : Datum) : Option Nat :=
  match f with
  | .stammfassung => some 2
  | .nachAufhebung => none
  | .novelle2026 => if Datum.le d (Datum.plusJahre e 5) then some 1 else some 2

/-- VfGH G 229/2023: Unmittelbar nach dem Ende der Wirksamkeit darf nicht dasselbe Verfahren wie bei der Errichtung verlangt
    werden. Ausgewiesen (folgt aus `aerztlichePersonen`): Im Modell genügt nach der Novelle für jeden Tag bis fünf Jahre nach der
    Errichtung eine ärztliche Person, in der Stammfassung brauchte es zwei. -/
theorem vfgh_vorgabe_erneuerung (e d : Datum) (h : Datum.le d (Datum.plusJahre e 5) = true) :
    aerztlichePersonen .novelle2026 e d = some 1 ∧ aerztlichePersonen .stammfassung e d = some 2 := by
  simp [aerztlichePersonen, h]

/-! ## Bezug des Präparats (§ 11) -/

/-- § 11 Abs 1 erster Satz und Abs 3 erster Satz: Die Apotheke darf ein Präparat abgeben, wenn die Sterbeverfügung wirksam ist und
    entweder noch keines abgegeben wurde, oder das erste gleichzeitig zurückgegeben wird, oder ein Vermerk nach § 8 Abs 4 vorliegt. -/
def abgabeZulaessig (wirksam bereitsAbgegeben zurueckgegeben vermerk : Bool) : Bool :=
  wirksam && (!bereitsAbgegeben || zurueckgegeben || vermerk)

/-- § 11 Abs 3: Ohne Rückgabe und ohne Vermerk kein zweites Präparat, auch mit wirksamer Verfügung. Ausgewiesen. -/
theorem kein_zweites_praeparat (w : Bool) : abgabeZulaessig w true false false = false := by
  cases w <;> rfl

/-- § 11 Abs 1: Ohne wirksame Verfügung keine Abgabe, gleich was sonst vorliegt. Ausgewiesen. -/
theorem ohne_wirksamkeit_keine_abgabe (b z v : Bool) : abgabeZulaessig false b z v = false := rfl

/-- Jeder Ausgang von `abgabeZulaessig`. -/
theorem abgabe_beispiele :
    abgabeZulaessig true false false false = true ∧ abgabeZulaessig true true true false = true ∧
    abgabeZulaessig true true false true = true ∧ abgabeZulaessig true true false false = false := by
  decide

/-! ## Grenzen und Beispiele -/

/-- § 10 Abs 2, Beispiel der Materialien: errichtet am 5. 1. 2026, wirksam bis einschließlich 5. 1. 2027, am 6. 1. 2027 nicht mehr.
    Mit einer Erneuerung am 22. 12. 2026 ist sie am 6. 1. 2027 wirksam, am 22. 12. 2027 noch, am 23. 12. 2027 nicht mehr. -/
theorem beispiel_materialien :
    wirksamAm ⟨⟨2026, 1, 5⟩, [], none⟩ ⟨2027, 1, 5⟩ = true ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [], none⟩ ⟨2027, 1, 6⟩ = false ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨2026, 12, 22⟩], none⟩ ⟨2027, 1, 6⟩ = true ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨2026, 12, 22⟩], none⟩ ⟨2027, 12, 22⟩ = true ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨2026, 12, 22⟩], none⟩ ⟨2027, 12, 23⟩ = false := by
  decide +kernel

/-- Nicht-Leerheit von `rechtzeitig_lueckenlos` und `fruehe_erneuerung_nie_laenger`: das Beispiel der Materialien erfüllt die
    Annahmen. -/
theorem lueckenlos_annahmen :
    Datum.le ⟨2026, 1, 5⟩ ⟨2026, 12, 22⟩ = true ∧ Datum.le ⟨2026, 12, 22⟩ (jahresende ⟨2026, 1, 5⟩) = true ∧
    Datum.le ⟨2026, 1, 5⟩ ⟨2027, 6, 1⟩ = true ∧ Datum.le ⟨2027, 6, 1⟩ (jahresende ⟨2026, 12, 22⟩) = true ∧
    fassungAm ⟨2027, 6, 1⟩ = .novelle2026 := by
  decide +kernel

/-- Spätere Erneuerung: errichtet am 5. 1. 2026, erneuert erst am 1. 3. 2027; vom 6. 1. 2027 bis 28. 2. 2027 ist sie nicht wirksam,
    ab 1. 3. 2027 wieder. -/
theorem spaete_erneuerung_luecke :
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨2027, 3, 1⟩], none⟩ ⟨2027, 2, 28⟩ = false ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨2027, 3, 1⟩], none⟩ ⟨2027, 3, 1⟩ = true := by
  decide +kernel

/-- § 10 Abs 2: Widerruf am 1. 3. 2026 beendet die Wirksamkeit an diesem Tag; eine Erneuerung „nach Widerruf“ am 1. 9. 2026 macht
    sie wieder wirksam (Annahme 3). -/
theorem widerruf_und_erneuerung :
    wirksamAm ⟨⟨2026, 1, 5⟩, [], some ⟨2026, 3, 1⟩⟩ ⟨2026, 2, 28⟩ = true ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [], some ⟨2026, 3, 1⟩⟩ ⟨2026, 3, 1⟩ = false ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨2026, 9, 1⟩], some ⟨2026, 3, 1⟩⟩ ⟨2026, 9, 1⟩ = true := by
  decide +kernel

/-- § 10 Abs 2 in drei Fassungen, § 14 Abs 2: Eine am 29. 7. 2025 errichtete Verfügung war am 15. 6. 2026 wirksam (keine
    Jahresfrist) und verlor die Wirksamkeit am 30. 7. 2026; eine am 30. 7. 2025 errichtete war am 30. 7. 2026 noch wirksam, am
    31. 7. 2026 nicht mehr. Eine am 1. 3. 2025 errichtete war im Juni 2026 nicht wirksam (Annahme 4). Die erste ist bis 29. 7. 2030
    erneuerbar, am 30. 7. 2030 nicht mehr. -/
theorem altverfuegung_uebergang :
    wirksamAm ⟨⟨2025, 7, 29⟩, [], none⟩ ⟨2026, 6, 15⟩ = true ∧
    wirksamAm ⟨⟨2025, 7, 29⟩, [], none⟩ ⟨2026, 7, 29⟩ = true ∧
    wirksamAm ⟨⟨2025, 7, 29⟩, [], none⟩ ⟨2026, 7, 30⟩ = false ∧
    wirksamAm ⟨⟨2025, 7, 30⟩, [], none⟩ ⟨2026, 7, 30⟩ = true ∧
    wirksamAm ⟨⟨2025, 7, 30⟩, [], none⟩ ⟨2026, 7, 31⟩ = false ∧
    wirksamAm ⟨⟨2025, 3, 1⟩, [], none⟩ ⟨2026, 6, 15⟩ = false ∧
    pruefeErneuerung ⟨2025, 7, 29⟩ ⟨2030, 7, 29⟩ ⟨2030, 7, 1⟩ false = .fristgerecht ∧
    pruefeErneuerung ⟨2025, 7, 29⟩ ⟨2030, 7, 30⟩ ⟨2030, 7, 1⟩ false = .fuenfJahreVerstrichen := by
  decide +kernel

/-- Annahme 4, Grenze: Eine am 31. 5. 2025 errichtete Verfügung war am 31. 5. 2026 noch wirksam und blieb es im Juni 2026; eine am
    30. 5. 2025 errichtete war mit Ablauf des 30. 5. 2026 unwirksam und lebte im Juni 2026 nicht wieder auf. -/
theorem aufhebung_grenze :
    wirksamAm ⟨⟨2025, 5, 31⟩, [], none⟩ ⟨2026, 6, 15⟩ = true ∧
    wirksamAm ⟨⟨2025, 5, 30⟩, [], none⟩ ⟨2026, 6, 15⟩ = false := by
  decide +kernel

/-- Jeder Ausgang von `aerztlichePersonen`: nach der Novelle bis zum Tag gleicher Benennung fünf Jahre nach der Errichtung eine
    ärztliche Person, am Tag danach zwei; nach der Aufhebung kein Ablauf. -/
theorem aerztliche_personen_beispiele :
    aerztlichePersonen .novelle2026 ⟨2026, 1, 5⟩ ⟨2031, 1, 5⟩ = some 1 ∧
    aerztlichePersonen .novelle2026 ⟨2026, 1, 5⟩ ⟨2031, 1, 6⟩ = some 2 ∧
    aerztlichePersonen .nachAufhebung ⟨2026, 1, 5⟩ ⟨2026, 6, 15⟩ = none := by
  decide +kernel

/-- Stammfassung: errichtet am 1. 3. 2025, am 1. 3. 2026 noch wirksam, am 2. 3. 2026 nicht mehr. -/
theorem stammfassung_grenze :
    wirksamAm ⟨⟨2025, 3, 1⟩, [], none⟩ ⟨2026, 3, 1⟩ = true ∧ wirksamAm ⟨⟨2025, 3, 1⟩, [], none⟩ ⟨2026, 3, 2⟩ = false := by
  decide +kernel

/-- Grenzen der Fassungen: 31. 5. 2026 Stammfassung, 1. 6. 2026 nach der Aufhebung, 29. 7. 2026 noch, 30. 7. 2026 Novelle. -/
theorem fassung_grenzen :
    fassungAm ⟨2026, 5, 31⟩ = .stammfassung ∧ fassungAm ⟨2026, 6, 1⟩ = .nachAufhebung ∧
    fassungAm ⟨2026, 7, 29⟩ = .nachAufhebung ∧ fassungAm ⟨2026, 7, 30⟩ = .novelle2026 := by
  decide +kernel

/-- § 8a Abs 1, Beispiel der Materialien: errichtet am 5. 1. 2026, Erneuerung bis 5. 1. 2031 fristgerecht, am 6. 1. 2031 nicht mehr;
    die Erneuerung am 4. 1. 2031 wirkt bis einschließlich 4. 1. 2032. -/
theorem fuenf_jahre_grenze :
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2031, 1, 5⟩ ⟨2030, 12, 1⟩ false = .fristgerecht ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2031, 1, 6⟩ ⟨2030, 12, 1⟩ false = .fuenfJahreVerstrichen ∧
    jahresende ⟨2031, 1, 4⟩ = ⟨2032, 1, 4⟩ := by
  decide +kernel

/-- § 8a Abs 1 zweiter Satz, Grenze: Bestätigung vom 1. 12. 2026, Erneuerung am 1. 12. 2027 noch, am 2. 12. 2027 nicht mehr;
    § 14 Abs 2: vor einer ärztlichen Person am 31. 1. 2027 noch nicht, am 1. 2. 2027 schon; vor der Novelle keine Erneuerung; eine
    Bestätigung vom 29. 7. 2026 lässt das Modell offen, eine vom 30. 7. 2026 genügt. -/
theorem erneuerung_grenzen :
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2027, 12, 1⟩ ⟨2026, 12, 1⟩ false = .fristgerecht ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2027, 12, 2⟩ ⟨2026, 12, 1⟩ false = .bestaetigungUngueltig ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2027, 1, 31⟩ ⟨2026, 12, 1⟩ true = .vorAerztlicherPersonNochNicht ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2027, 2, 1⟩ ⟨2026, 12, 1⟩ true = .fristgerecht ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2026, 7, 29⟩ ⟨2026, 7, 1⟩ false = .vorNovelle ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2026, 7, 30⟩ ⟨2026, 7, 29⟩ false = .bestaetigungVorNovelleOffen ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2026, 7, 30⟩ ⟨2026, 7, 30⟩ false = .fristgerecht := by
  decide +kernel

/-- Nicht-Leerheit von `hoechstens_sechs_jahre`: Die Erneuerung am 4. 1. 2031 ist fristgerecht. -/
theorem sechs_jahre_annahmen : pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2031, 1, 4⟩ ⟨2030, 12, 1⟩ false = .fristgerecht := by
  decide +kernel

end AustrianLawLean.StVfG.Wirksamkeit
