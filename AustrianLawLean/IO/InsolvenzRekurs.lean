import AustrianLawLean.IO.Bekanntmachung
import AustrianLawLean.IO.Entlohnungsverfahren
import AustrianLawLean.IO.FristenFruehjahr2020

/-!
# Versäumte Termine, Rekurs und Strafanzeige (§§ 259 bis 261 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 259 (`NOR40118051`), § 260 (`NOR40194070`), § 261 (`NOR40194071`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Beginn und Ende der Rekursfrist (§ 257 Abs 2, § 260 Abs 1) in `IO.Bekanntmachung`, Rekurs gegen den Lohn des Verwalters (§ 125) in `IO.Entlohnungsverfahren`, Rekurs gegen die Bestätigung eines Plans (§ 155) in `IO.SanierungsplanBestaetigung`, wer unterschreiben muss (§ 254) in `IO.InsolvenzVerfahrensregeln`.

* **§ 259 Abs 1 und 4:** Die Fristen der Insolvenzordnung „sind unerstreckbar“. Eine „Wiedereinsetzung in den vorigen Stand“ gibt es nicht, weder für einen versäumten Termin noch für eine versäumte Frist.
* **§ 259 Abs 2:** Wer geladen war und nicht kommt, kann nachher nicht mehr vorbringen, wofür der Termin da war.
* **§ 259 Abs 3:** Das Gericht kann eine Frist zur Äußerung setzen und bei Schweigen annehmen, dass jemand nichts einwendet. Darauf muss es hinweisen.
* **§ 260 Abs 1 und 2:** Die Rekursfrist beträgt 14 Tage. Neue Tatsachen sind erlaubt, „soweit sie bereits zur Zeit der Beschlussfassung in erster Instanz entstanden waren“, ebenso neue Beweismittel.
* **§ 260 Abs 3:** Das Insolvenzgericht kann dem Rekurs selbst stattgeben, wenn das niemandem schadet.
* **§ 260 Abs 4 und 6:** Meist hört das Gericht die Gegenseite zum Rekurs nicht. Ist das Rekursverfahren „mehrseitig“, haben die Gegner 14 Tage ab der Bekanntmachung, dass ein Rekurs da ist.
* **§ 260 Abs 5:** Die Entscheidung über den Rekurs wird bekannt gemacht, wenn der erste Beschluss es war und „nicht zur Gänze bestätigt“ wurde.
* **§ 261:** Das Insolvenzgericht muss Anzeige erstatten, etwa wenn der Schuldner das Vermögensverzeichnis verweigert, flüchtig ist oder einer Straftat verdächtig wird.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 259 1/4, § 260 4/78, § 261 0/2 (zur KO §§ 175, 176, 177); VwGH je 0; VfGH: § 259 2. Je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen, dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 3/11s, 8 Ob 104/11v, 8 Ob 101/24x, 8 Ob 150/25d, 8 Ob 48/26f, OLG Wien 6 R 175/25m, 6 R 380/26k, OLG Linz 2 R 81/25g, 8 Bs 106/25g, OLG Innsbruck 1 R 143/26b, 1 R 161/26z, 1 R 164/26s.

* **OGH 8 Ob 3/11s, RS0126575** (2011): Bewilligt das Gericht trotzdem eine Wiedereinsetzung, ist das »für das Rechtsmittelgericht unbeachtlich«.
* **OGH RS0110967, RS0115313** (zur KO), **OLG Linz 2 R 81/25g** (2025): Wer zur Tagsatzung über den Antrag auf Eröffnung nicht kommt, kann auch im Rekurs nicht mehr vorbringen, dass er zahlen kann.
* **OLG Wien 6 R 380/26k** (2026): Gab es keine Tagsatzung, sondern nur eine schriftliche Aufforderung, bleiben neue Tatsachen im Rekurs erlaubt. OLG Innsbruck 1 R 164/26s sieht es nebenbei anders (siehe Spannungen), das Modell sagt `offen`.
* **OGH RS0065013** (zuletzt mit Beisatz): Ob jemand zahlungsunfähig ist, beurteilt sich nach der Lage am Tag des Beschlusses erster Instanz. Wer erst danach zahlt, kann damit im Rekurs nichts erreichen.
* **OGH RS0065135** (zur KO): Rekurs erheben kann, wer in seinem Recht verletzt sein kann; »ein bloß wirtschaftliches Interesse genügt nicht«. **8 Ob 104/11v, RS0127328** (2011): Dazu gehören Gläubiger, deren Stellung »substanziell verändert« werden soll.
* **OGH RS0116129** (zur KO, mit späteren Beisätzen), **OLG Innsbruck 1 R 161/26z** (2026): Mehrseitig ist der Rekurs bei der Eröffnung, beim Lohn des Verwalters und bei der Bestätigung eines Sanierungsplans, sonst einseitig. Zum Zahlungsplan ist keine Entscheidung gefunden.
* **OGH 8 Ob 48/26f** (2026): Eine Ausnahme aus Gründen der »Waffengleichheit« lehnte der OGH dort ab, schloss sie aber nicht für jeden Fall aus.
* **OGH 8 Ob 150/25d** (2025): Das Gericht hatte vergessen, das Rechtsmittel bekannt zu machen. Die Antwort am 15. Tag, nachdem der Gegner es bekommen hatte, war trotzdem rechtzeitig, weil es nur auf die Bekanntmachung ankommt.
* **OGH 8 Ob 101/24x** (2025), **8 Ob 150/25d** (2025): Weist die zweite Instanz den Rekurs zurück, ist das keine Bestätigung; auch das wird bekannt gemacht.
* **OGH RS0044101** (zuletzt 2026), **RS0120776** (zur KO, zuletzt 2022): Gegen eine Bestätigung gibt es kein weiteres Rechtsmittel, gegen eine Aufhebung nur, wenn die zweite Instanz es zulässt.
* **OGH 15 Os 75/04, RS0119506** (zur KO, 2004): Weiß das Insolvenzgericht von der Tat, kann der Täter den Schaden trotzdem noch rechtzeitig gutmachen, um straffrei zu werden (tätige Reue).

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP zu § 260 Abs 5 und 6: ‚Das Rekursverfahren im Konkurs ist großteils einseitig.‘ Die Bekanntmachung des Rekurses soll die Frist für die Antwort für alle am selben Tag beginnen lassen.

## Befunde

* **Urlaub, Krankheit, verlorener Brief: Die Frist bleibt versäumt** (`io_rekurs_frist_versaeumt`).
* **Auch im August läuft die Frist** (`io_rekurs_sommer`).
* **Wer zum Termin nicht kommt, verliert mehr als den Termin** (`io_rekurs_neues`): Auch im Rekurs ist es dann zu spät.
* **Nachträglich zahlen hilft im Rekurs nicht** (`io_rekurs_neues`).

## Auslegung

* **Hinweis vergessen** (§ 259 Abs 3): Ohne Hinweis auf die Folgen darf das Gericht Schweigen im Modell nicht als Zustimmung werten.
* **Verspätete Äußerung:** Sie steht im Modell dem Schweigen gleich. Das Gericht kann annehmen, dass nichts eingewendet wird; es muss nicht.
* **Tatsache vom selben Tag wie der Beschluss:** `offen`, weil es auf die Uhrzeit ankommt.
* **Frist, die das Gericht setzt:** Sie ist keine „in diesem Bundesgesetz bestimmte“; ob sie verlängert wird, sagt die Zivilprozessordnung (`nichtGeregelt`).
* **Bestätigung eines Zahlungsplans:** Für sie gelten die Bestimmungen über den Sanierungsplan, soweit nichts anderes angeordnet ist (§ 193 Abs 1). Ob der Rekurs dagegen deshalb auch mehrseitig ist, ist nicht geklärt. Eine Antwort binnen 14 Tagen ist daher `offen`, eine spätere nach beiden Lesarten zu spät.
* **Straftat eines anderen** (§ 261 Z 3): Der Satz nennt nur den Schuldner. Für andere Verdächtige antwortet das Modell `nichtGeregelt`; die allgemeine Anzeigepflicht der Strafprozessordnung ist hier nicht gerechnet.

## Spannungen

### Wer auf eine schriftliche Aufforderung schweigt, kann im Rekurs vielleicht noch Neues bringen
**Art:** Gerichte

**Wortlaut:** § 260 Abs 2 IO: „In Rekursen können neue Tatsachen, soweit sie bereits zur Zeit der Beschlussfassung in erster Instanz entstanden waren, und neue Beweismittel angeführt werden.“ (`NOR40194070`)

**Rechtsprechung:** OLG Wien 6 R 380/26k, 10. Oktober 2026: »Hier wurde keine Tagsatzung durchgeführt, sondern der Schuldnerin auf schriftlichem Weg Gehör gewährt.« Die Neuerungen waren »uneingeschränkt« erlaubt. OLG Innsbruck 1 R 164/26s, 9. September 2026, nebenbei: Es wäre »inhaltlich nicht auf die Rekursausführungen (auf Tatsachenebene) einzugehen gewesen, weil es die Schuldnerin in erster Instanz trotz ihr eingeräumter Äußerungsmöglichkeit zum Schließungsantrag unterlassen hat, sich zu äußern (§ 259 Abs 3 IO«.

**Modell:** `neuesImRekurs` antwortet bei Schweigen auf eine schriftliche Aufforderung `offen` (`io_rekurs_neues`).

## Zeitlicher Bereich

* §§ 259 und 260 gelten auch für Verfahren, die am 30. Juni 2010 schon liefen (§ 273 Abs 8, `NOR40118062`). Die späteren Änderungen (Rekurs zu Protokoll, Verweise in § 261) ändern die Ergebnisse nicht.

**Frühjahr 2020:** Die Äußerung auf eine Aufforderung und die Beantwortung des Rekurses rechnen über `IO.FristenFruehjahr2020.tagesfristEnde`: In Insolvenzverfahren gilt die Unterbrechung des § 1 1. COVID-19-JuBG nicht; eine davon erfasste Frist läuft ab der Kundmachung des 2. COVID-19-JuBG am 4. April 2020 neu (§ 7 Abs 1 2. COVID-19-JuBG, `NOR40222511`).

## Nicht modelliert

* Rekurse nach den besonderen Regeln für Pläne und Entlohnung, Formfehler des Rekurses, aufschiebende Wirkung, Wertgrenzen für den Weg zum Obersten Gerichtshof (§ 528 ZPO).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 259, 260, 261 IO (Versäumung, Rekurs, Neuerungen, Antwort der Gegner, Strafanzeige), OGH RS0126575, RS0110967, RS0065135, RS0116129, RS0044101, RS0120776, 8 Ob 101/24x, 8 Ob 48/26f, OLG Wien 6 R 380/26k, OLG Linz 2 R 81/25g, OLG Innsbruck 1 R 164/26s | `io_rekurs_frist_versaeumt`, `io_rekurs_sommer`, `io_rekurs_schweigen`, `io_rekurs_neues`, `io_rekurs_befugt`, `io_rekurs_selbst_stattgeben`, `io_rekurs_antwort`, `io_rekurs_entscheidung`, `io_strafanzeige`

namespace AustrianLawLean.IO.InsolvenzRekurs

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Bekanntmachung (rekursRechtzeitig)
open AustrianLawLean.IO.FristenFruehjahr2020 (tagesfristEnde)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Versäumt (§ 259) -/

/-- Wie jemand eine Frist retten will. -/
inductive Rettung where
  /-- Durch Verlängerung. `imGesetz`: Die Frist steht in der Insolvenzordnung; sonst hat das Gericht sie gesetzt. -/
  | verlaengerung (imGesetz : Bool)
  /-- Durch Wiedereinsetzung, weil er ohne eigene Schuld verhindert war. Auch bei einem versäumten Termin. -/
  | wiedereinsetzung
  deriving DecidableEq, Repr

/-- § 259 Abs 1 und 4: Geht das?
    * @key p259/abs1
    * @key p259/abs4 -/
def Rettung.moeglich : Rettung → Ausgang
  | .verlaengerung true | .wiedereinsetzung => .ausgeschlossen
  | .verlaengerung false => .nichtGeregelt

/-- Wer die Rekursfrist wegen einer Krankheit versäumt, bekommt keine zweite Chance. -/
theorem io_rekurs_frist_versaeumt : Rettung.wiedereinsetzung.moeglich = .ausgeschlossen ∧ (Rettung.verlaengerung true).moeglich = .ausgeschlossen ∧ (Rettung.verlaengerung false).moeglich = .nichtGeregelt := by
  decide

/-- Wie in OLG Innsbruck 1 R 143/26b und 1 R 164/26s: Bekannt gemacht am 8. Juli 2026, letzter Tag 22. Juli. Bekannt gemacht am 17. August 2026, letzter Tag 31. August. Der Sommer verlängert nichts. -/
theorem io_rekurs_sommer :
    rekursRechtzeitig true (some ⟨2026, 7, 8⟩) none ⟨2026, 7, 22⟩ = .ja ∧ rekursRechtzeitig true (some ⟨2026, 7, 8⟩) none ⟨2026, 7, 23⟩ = .nein ∧ rekursRechtzeitig true (some ⟨2026, 8, 17⟩) none ⟨2026, 8, 31⟩ = .ja ∧ rekursRechtzeitig true (some ⟨2026, 8, 17⟩) none ⟨2026, 9, 1⟩ = .nein := by
  decide +kernel

/-- Das Gericht fordert einen Beteiligten schriftlich auf, sich zu einem Antrag zu äußern. -/
structure Aufforderung where
  /-- Tag, an dem er sie bekam. -/
  zugestellt : Datum
  /-- Frist in Tagen. -/
  tage : Nat
  /-- Die Frist ist angemessen. -/
  angemessen : Wertung
  /-- Das Gericht weist darauf hin, was Schweigen bedeutet. -/
  hinweis : Bool
  deriving DecidableEq, Repr

/-- § 259 Abs 3: Darf das Gericht annehmen, dass er nichts einwendet? `antwort`: Tag seiner Äußerung.
    * @key p259/abs3/satz1
    * @key p259/abs3/satz2 -/
def Aufforderung.schweigenZaehlt (a : Aufforderung) (antwort : Option Datum) : Ausgang :=
  if antwort.any fun t => t.toTag ≤ tagesfristEnde (argKalender .offen) a.zugestellt.toTag a.tage then .ausgeschlossen
  else befugnis ((Wertung.ofBool a.hinweis).und a.angemessen)

/-- Zehn Tage ab Montag, 1. März 2027: bis 11. März. Wer dann nichts sagt, muss damit rechnen, dass das als Zustimmung gilt, aber nur, wenn es in der Aufforderung stand. -/
theorem io_rekurs_schweigen :
    let a : Aufforderung := ⟨⟨2027, 3, 1⟩, 10, .ja, true⟩
    a.schweigenZaehlt none = .besteht ∧ a.schweigenZaehlt (some ⟨2027, 3, 11⟩) = .ausgeschlossen ∧ a.schweigenZaehlt (some ⟨2027, 3, 12⟩) = .besteht ∧ ({ a with hinweis := false }).schweigenZaehlt none = .ausgeschlossen ∧ ({ a with angemessen := .nein }).schweigenZaehlt none = .ausgeschlossen ∧ ({ a with angemessen := .offen }).schweigenZaehlt none = .offen := by
  decide +kernel

/-! ## Der Rekurs (§ 260) -/

/-- Was jemand in erster Instanz versäumt hat. -/
inductive Versaeumnis where
  /-- Nichts. -/
  | nichts
  /-- Er war ordnungsgemäß zu der Tagsatzung geladen, in der darüber zu reden war, und kam nicht. -/
  | tagsatzung
  /-- Er hat auf eine schriftliche Aufforderung geschwiegen. -/
  | schriftlich
  deriving DecidableEq, Repr

/-- § 260 Abs 2 mit § 259 Abs 2, RS0110967 und OLG Linz 2 R 81/25g: Darf er sich im Rekurs auf eine Tatsache berufen, die er vorher nicht genannt hat? `entstanden`: Tag, an dem sie eintrat; auf neue Beweise dafür kommt es nicht an. `beschluss`: Tag des Beschlusses erster Instanz.
    * @key p259/abs2
    * @key p260/abs2 -/
def neuesImRekurs (v : Versaeumnis) (entstanden beschluss : Datum) : Ausgang :=
  if Datum.lt beschluss entstanden || v = .tagsatzung then .ausgeschlossen
  else if v = .schriftlich || entstanden = beschluss then .offen else .besteht

/-- Beschluss am 10. März 2027. Eine Stundung vom 5. März zählt noch, eine Zahlung vom 11. März nicht mehr. Wer nicht zur Tagsatzung kam, kann beides nicht mehr bringen. -/
theorem io_rekurs_neues :
    let n := fun v e => neuesImRekurs v e ⟨2027, 3, 10⟩
    n .nichts ⟨2027, 3, 5⟩ = .besteht ∧ n .nichts ⟨2027, 3, 10⟩ = .offen ∧ n .nichts ⟨2027, 3, 11⟩ = .ausgeschlossen ∧ n .tagsatzung ⟨2027, 3, 5⟩ = .ausgeschlossen ∧ n .schriftlich ⟨2027, 3, 5⟩ = .offen ∧ n .schriftlich ⟨2027, 3, 11⟩ = .ausgeschlossen := by
  decide

/-- Wie der Beschluss jemanden trifft. -/
inductive Betroffenheit where
  /-- Er kann in seinem Recht verletzt sein, etwa ein Gläubiger, dessen Forderung gekürzt wird. -/
  | imRecht
  /-- Er hat nur einen wirtschaftlichen Nachteil. -/
  | nurWirtschaftlich
  deriving DecidableEq, Repr

/-- RS0065135: Kann er Rekurs erheben, wenn das Gesetz für diesen Beschluss nichts anderes sagt? -/
def Betroffenheit.befugt : Betroffenheit → Ausgang
  | .imRecht => .besteht
  | .nurWirtschaftlich => .ausgeschlossen

/-- Ein wirtschaftlicher Nachteil allein genügt nicht. -/
theorem io_rekurs_befugt : Betroffenheit.imRecht.befugt = .besteht ∧ Betroffenheit.nurWirtschaftlich.befugt = .ausgeschlossen := by
  decide

/-- § 260 Abs 3: Kann das Insolvenzgericht dem Rekurs selbst stattgeben? `nachZPO`: Es liegt ein Fall des § 522 ZPO vor. `nachteil`: Ein Beteiligter hätte davon einen Nachteil.
    * @key p260/abs3 -/
def selbstStattgeben (nachZPO : Bool) (nachteil : Wertung) : Ausgang := befugnis ((Wertung.ofBool nachZPO).oder nachteil.nicht)

/-- Ein Fehler, dessen Korrektur niemandem schadet, wird gleich beim Insolvenzgericht behoben. -/
theorem io_rekurs_selbst_stattgeben : selbstStattgeben false .nein = .besteht ∧ selbstStattgeben false .ja = .ausgeschlossen ∧ selbstStattgeben true .ja = .besteht ∧ selbstStattgeben false .offen = .offen := by
  decide

/-- Worum es im Rekurs geht. -/
inductive Gegenstand where
  /-- Ob das Verfahren eröffnet wird. -/
  | eroeffnung
  /-- Die Bestätigung eines Sanierungsplans. -/
  | sanierungsplan
  /-- Die Bestätigung eines Zahlungsplans. § 193 Abs 1 verweist auf den Sanierungsplan, soweit nichts anderes angeordnet ist. Ob auch hier der Gegner antworten darf, ist nicht entschieden. -/
  | zahlungsplan
  /-- Der Lohn des Verwalters (§ 125). -/
  | verwalterlohn
  /-- Etwas anderes. `waffengleichheit`: Ohne Antwort wäre das Verfahren ausnahmsweise nicht fair (8 Ob 48/26f). -/
  | anderes (waffengleichheit : Wertung)
  deriving DecidableEq, Repr

/-- § 260 Abs 4 und 6 mit 8 Ob 150/25d und RS0116129: Darf der Gegner am Tag `antwort` noch auf den Rekurs antworten? `bekannt`: Tag, an dem in der Insolvenzdatei stand, dass ein Rekurs da ist; `none`, wenn das Gericht das vergessen hat, dann läuft keine Frist. `zugestellt`: Tag, an dem er den Rekurs bekam; er zählt nur beim Lohn des Verwalters (§ 125 Abs 2).
    * @key p260/abs4
    * @nicht-modelliert p260/abs6/satz1: Zustellung des Rekurses an Schuldner und Verwalter.
    * @nicht-modelliert p260/abs6/satz2: Pflicht zur Bekanntmachung.
    * @key p260/abs6/satz3 -/
def Gegenstand.antworten (g : Gegenstand) (bekannt zugestellt : Option Datum) (antwort : Datum) : Ausgang :=
  let binnen14 := bekannt.all fun b => decide (antwort.toTag ≤ tagesfristEnde (argKalender .offen) b.toTag 14)
  match g with
  | .eroeffnung | .sanierungsplan => if binnen14 then .besteht else .ausgeschlossen
  | .zahlungsplan => if binnen14 then .offen else .ausgeschlossen
  | .verwalterlohn => if zugestellt.all fun z => Entlohnungsverfahren.antwortRechtzeitig z antwort then .besteht else .ausgeschlossen
  | .anderes .nein => .ausgeschlossen
  | .anderes _ => .offen

/-- Der Rekurs gegen die Eröffnung steht am 1. März 2027 in der Insolvenzdatei: Antwort bis 15. März. Steht er am Freitag, 12. März, dort, endet die Frist am Karfreitag, also erst am Dienstag nach Ostern. Beim Zahlungsplan ist nur sicher, dass es nach den 14 Tagen zu spät ist. Zur Schließung des Unternehmens darf die Gegenseite in der Regel gar nicht antworten. -/
theorem io_rekurs_antwort :
    let b := some (⟨2027, 3, 1⟩ : Datum)
    let z := some (⟨2027, 3, 4⟩ : Datum)
    Gegenstand.eroeffnung.antworten b z ⟨2027, 3, 15⟩ = .besteht ∧ Gegenstand.eroeffnung.antworten b z ⟨2027, 3, 16⟩ = .ausgeschlossen ∧ Gegenstand.sanierungsplan.antworten b z ⟨2027, 3, 16⟩ = .ausgeschlossen ∧ Gegenstand.eroeffnung.antworten none z ⟨2027, 5, 3⟩ = .besteht ∧ Gegenstand.zahlungsplan.antworten b z ⟨2027, 3, 15⟩ = .offen ∧ Gegenstand.zahlungsplan.antworten b z ⟨2027, 3, 16⟩ = .ausgeschlossen ∧ Gegenstand.eroeffnung.antworten (some ⟨2027, 3, 2⟩) z ⟨2027, 3, 16⟩ = .besteht ∧ Gegenstand.eroeffnung.antworten (some ⟨2027, 3, 12⟩) z ⟨2027, 3, 30⟩ = .besteht ∧ Gegenstand.verwalterlohn.antworten b z ⟨2027, 3, 18⟩ = .besteht ∧ Gegenstand.verwalterlohn.antworten b z ⟨2027, 3, 19⟩ = .ausgeschlossen ∧
    (Gegenstand.anderes .nein).antworten b z ⟨2027, 3, 2⟩ = .ausgeschlossen ∧ (Gegenstand.anderes .ja).antworten b z ⟨2027, 3, 2⟩ = .offen ∧ (Gegenstand.anderes .offen).antworten b z ⟨2027, 3, 2⟩ = .offen := by
  decide +kernel

/-- Was das Gericht zweiter Instanz entschieden hat. -/
inductive Rekursentscheidung where
  /-- Es bestätigt den ganzen Beschluss. -/
  | bestaetigt
  /-- Es ändert den Beschluss ganz oder zum Teil. -/
  | geaendert
  /-- Es hebt ihn auf, die erste Instanz muss neu entscheiden. `zugelassen`: Es lässt den Rekurs an den Obersten Gerichtshof zu. -/
  | aufgehoben (zugelassen : Bool)
  /-- Es weist den Rekurs zurück, etwa als verspätet. -/
  | zurueckgewiesen
  deriving DecidableEq, Repr

/-- § 260 Abs 5 mit 8 Ob 101/24x: Ist die Entscheidung öffentlich bekannt zu machen? `ersteWar`: Der Beschluss erster Instanz war bekannt zu machen.
    * @key p260/abs5 -/
def Rekursentscheidung.bekanntMachen (ersteWar : Bool) (e : Rekursentscheidung) : Ausgang := if ersteWar && e ≠ .bestaetigt then .besteht else .nichtGeregelt

/-- § 252 mit § 528 ZPO, RS0044101 und RS0120776: Ist der Weg zum Obersten Gerichtshof schon deshalb versperrt? `nichtGeregelt`: nein; ob er offen steht, sagt die Zivilprozessordnung. -/
def Rekursentscheidung.weitererRekurs : Rekursentscheidung → Ausgang
  | .bestaetigt | .aufgehoben false => .ausgeschlossen
  | .geaendert | .aufgehoben true | .zurueckgewiesen => .nichtGeregelt

/-- Zwei gleiche Entscheidungen beenden den Streit. Alles andere wird bekannt gemacht, wenn schon der erste Beschluss bekannt gemacht wurde. -/
theorem io_rekurs_entscheidung :
    let alle : List Rekursentscheidung := [.bestaetigt, .geaendert, .aufgehoben true, .aufgehoben false, .zurueckgewiesen]
    alle.map (·.bekanntMachen true) = [.nichtGeregelt, .besteht, .besteht, .besteht, .besteht] ∧ alle.map (·.bekanntMachen false) = [.nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt] ∧ alle.map (·.weitererRekurs) = [.ausgeschlossen, .nichtGeregelt, .nichtGeregelt, .ausgeschlossen, .nichtGeregelt] := by
  decide

/-! ## Strafanzeige (§ 261) -/

/-- Wer das Vermögensverzeichnis nicht vorlegen oder nicht unterschreiben will. -/
inductive Verweigernder where
  /-- Der Schuldner. -/
  | schuldner
  /-- Wer eine juristische Person als Organ vertritt, etwa der Geschäftsführer einer GmbH. -/
  | vertreter
  /-- Ein Gesellschafter, der nach § 72d dazu verpflichtet ist. -/
  | gesellschafter
  /-- Jemand anderer, etwa der Buchhalter. -/
  | andere
  deriving DecidableEq, Repr

/-- Was das Insolvenzgericht bemerkt. -/
inductive Anlass where
  /-- Jemand verweigert das Vermögensverzeichnis oder die Unterschrift darauf vor Gericht. -/
  | verzeichnisVerweigert (v : Verweigernder)
  /-- Der Schuldner ist flüchtig. -/
  | fluechtig
  /-- Es besteht der Verdacht einer strafbaren Handlung. `vomSchuldner`: Verdächtig ist der Schuldner. -/
  | verdacht (vomSchuldner : Bool) (besteht : Wertung)
  deriving DecidableEq, Repr

/-- § 261: Muss das Insolvenzgericht der Staatsanwaltschaft Anzeige erstatten?
    * @key p261/t1
    * @key p261/z1
    * @key p261/z2
    * @key p261/z3 -/
def Anlass.anzeigen : Anlass → Ausgang
  | .verzeichnisVerweigert v => if v = .andere then .nichtGeregelt else .besteht
  | .fluechtig => .besteht
  | .verdacht vomSchuldner besteht => if vomSchuldner then folgeWenn besteht else .nichtGeregelt

/-- Wer das Vermögensverzeichnis verweigert, riskiert eine Anzeige durch das Gericht selbst. -/
theorem io_strafanzeige :
    [Verweigernder.schuldner, .vertreter, .gesellschafter, .andere].map (Anlass.verzeichnisVerweigert · |>.anzeigen) = [.besteht, .besteht, .besteht, .nichtGeregelt] ∧ Anlass.fluechtig.anzeigen = .besteht ∧ (Anlass.verdacht true .ja).anzeigen = .besteht ∧ (Anlass.verdacht true .nein).anzeigen = .nichtGeregelt ∧ (Anlass.verdacht true .offen).anzeigen = .offen ∧ (Anlass.verdacht false .ja).anzeigen = .nichtGeregelt := by
  decide

end AustrianLawLean.IO.InsolvenzRekurs
