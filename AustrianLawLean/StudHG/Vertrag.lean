import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Studentenheim: Benützungsvertrag, Dauer und Kündigung (§§ 5a, 12 StudHG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Studentenheimgesetz (StudHG, BGBl. Nr. 291/1986, Gesetzesnummer
10009618, zuletzt geändert durch BGBl. I Nr. 15/2019): § 5a (`NOR40212076`, ab 1. 9. 2019), § 12 (`NOR40212083`, ab 1. 9. 2019),
§ 5b (`NOR40212094`, ab 1. 9. 2019). Eine künftige Fassung ist im RIS nicht angekündigt (Gesamte Rechtsvorschrift, 13. 12. 2026).

Zitate:
* **§ 5a Abs 1 StudHG:** „Der Benützungsvertrag ist auf die Dauer von 12 Monaten abzuschließen. Der Studentenheimbetreiber hat
  Beginn und Ende der 12-monatigen Vertragsdauer (= Studentenheimjahr) für das jeweilige Studentenheim einheitlich im jeweiligen
  Heimstatut festzulegen.“
* **§ 5a Abs 2 StudHG:** „Abweichend von Abs. 1 ist der Benützungsvertrag mit Studienanfängern auf 24 Monate abzuschließen, wenn
  dies vom Studierenden ausdrücklich verlangt wird. […]“
* **§ 5a Abs 3 StudHG:** „Abweichend von Abs. 1 kann ein Benützungsvertrag auch während des laufenden Studentenheimjahres
  abgeschlossen werden. Die Vertragsdauer endet in diesem Fall mit dem Ende des gemäß Abs. 1 festgelegten, laufenden
  Studentenheimjahres, im Falle des Abs. 2 mit Ende des zweiten Studentenheimjahres.“
* **§ 5a Abs 4 StudHG:** „Abweichend von Abs. 1 und 3 kann im Heimstatut auch eine Vertragsdauer von 12 Monaten ab Vertragsabschluss
  vorgesehen werden (individuelle Vertragslaufzeiten).“
* **§ 5a Abs 5 StudHG:** „Auf Wunsch des Studierenden können Benützungsverträge auch für einen kürzeren Zeitraum, als in Abs. 1, 2,
  3 und 4 vorgesehen, abgeschlossen werden.“
* **§ 5b Abs 1 Satz 1 und 2 StudHG:** „Wenn ein Studentenheim nicht ausgelastet ist, können kurzfristige Gastverträge mit Personen
  abgeschlossen werden, die keine Studierenden gemäß § 4 Abs. 1 sind. Die Vertragsdauer ist längstens bis zum Ablauf des
  Studentenheimjahres zu beschränken.“
* **§ 12 Abs 1 StudHG** (Einleitung, Z 2 bis 4 und Z 6): „Der Benützungsvertrag kann vor Ablauf der Vertragsdauer durch den
  Studentenheimbetreiber frühestens zum Ablauf des nächstfolgenden Kalendermonats gekündigt werden, wenn […] 2. der Heimbewohner
  den Heimplatz nicht selbst in Anspruch nimmt; 3. der Heimbewohner eine andere Person entgegen den Festlegungen im Heimstatut in
  seinem Heimplatz wohnen lässt; 4. der Heimbewohner mit der Bezahlung des Benützungsentgelts trotz schriftlicher Mahnung und
  Androhung der Kündigung mindestens zwei Monate in Rückstand ist; […] 6. der Heimbewohner auf andere Weise gegen seine aus diesem
  Gesetz oder dem Benützungsvertrag entspringenden Verpflichtungen trotz schriftlicher Mahnung und Androhung der Kündigung grob
  verstößt.“ (Z 1: Studium beendet oder abgebrochen; Z 5: strafbare Handlung zum Nachteil von Heimbewohnern oder des Betreibers.)
* **§ 12 Abs 2 Satz 1 StudHG:** „Die Kündigung aus den Gründen der Z 2, 3 und 6 des Abs. 1 hat nach Anhörung des Vorsitzenden der
  Heimvertretung bzw. im Falle der Verhinderung eines Stellvertreters zu erfolgen.“
* **§ 12 Abs 3 StudHG:** „Der Benützungsvertrag kann vom Heimbewohner zum Ablauf des nächstfolgenden Kalendermonates gekündigt
  werden. Im Benützungsvertrag kann eine längere Kündigungsfrist vereinbart werden, jedoch ist eine Kündigung zum Semesterende
  jedenfalls wirksam, wenn diese für das Wintersemester bis zum 30. November und für das Sommersemester bis zum 30. April erfolgt.
  Das Datum des jeweiligen Semesterendes ist im Heimstatut festzulegen. Auch wenn eine längere Kündigungsfrist vereinbart wurde,
  kann ein Heimbewohner bei nachweislichem Vorliegen wichtiger Gründe den Benützungsvertrag zum Ablauf des nächstfolgenden
  Kalendermonates kündigen. Wichtige Gründe sind die Ableistung des Präsenz-, Ausbildungs- oder Zivildienstes, ein Wechsel des
  Studienortes, ein Studienabbruch, der Studienabschluss, Schwangerschaft, Pflege eines nahen Angehörigen oder eine plötzlich
  auftretende soziale Notlage.“
* **§ 12 Abs 5 und 6 StudHG:** „Macht sich der Heimbewohner einer strafbaren Handlung zum Nachteil von Heimbewohnern, des
  Studentenheimbetreibers oder von dessen Leuten schuldig oder verursacht er eine unmittelbar drohende Gefahr für das Heim, andere
  im Heim wohnende Personen oder die Leute des Studentenheimbetreibers, so kann der Studentenheimbetreiber nach Anhörung der
  Heimvertretung den Benützungsvertrag mit sofortiger Wirkung auflösen. […] In Zeiten, in denen die Heimvertretung nicht
  zusammentreten kann, darf der Studentenheimbetreiber bei Gefahr in Verzug die Kündigung oder eine Vertragsauflösung nach Abs. 5
  ohne Anhörung der Heimvertretung aussprechen. Er hat jedoch den Vorsitzenden der Heimvertretung hievon schriftlich zu
  verständigen.“

## Rechtsprechung

Abgefragt am 13. 12. 2026: `ris.py judikatur "StudHG"` beim OGH (`Justiz`), ein Treffer; beim VwGH und VfGH je 0 Treffer.
**OGH RS0133964** (4 Ob 191/21y, 23. 2. 2022, ECLI:AT:OGH0002:2022:RS0133964, Norm StudHG § 12): »Auch im Bereich des StudHG findet
§ 1117 ABGB Anwendung.« Der Rechtssatz sagt nur das; der Entscheidungstext wurde nicht gelesen. Das Modell bildet § 1117 ABGB
(Auflösung aus wichtigem Grund) nicht ab; die Definitionen unten betreffen allein § 12 StudHG und lassen eine Auflösung nach
§ 1117 ABGB daneben offen (siehe „Nicht modelliert“). Ein Rechtsprechungssatz in Lean entsteht daraus nicht, weil der Rechtssatz
über sein eigenes Wort hinaus nichts festlegt.

## Lesarten

* **Studentenheimjahr und Fristende:** Das Gesetz sagt nicht, wie „12 Monate“ gezählt werden. Das Modell lässt das Studentenheimjahr
  am Beginntag beginnen und am Tag vor dem Jahrestag enden (`studentenheimjahrEnde`: Beginn 1. 9. 2026, Ende 31. 8. 2027), also
  wie die Monatsfristen in `Grundlagen.Datum.plusMonate`. Für Beginntage nach dem 28. eines Monats greift die Klemmregel.
* **„Ende des zweiten Studentenheimjahres“ (Abs 3):** gezählt vom laufenden Studentenheimjahr als erstem.
* **„Vertragsdauer von 12 Monaten ab Vertragsabschluss“ (Abs 4):** gezählt ab dem Tag des Vertragsabschlusses.
* **„Erfolgt“ (Abs 3, Semesterfrist):** Maßgeblich ist der Tag der Kündigungserklärung; ein Hinweis auf den Zugang fehlt im Gesetz.
  Ein Semesterende, das das Heimstatut festlegt, ist Eingabe.
* **Semesterende vor dem Ablauf des Folgemonats:** Das Gesetz nennt den Fall nicht. Das Modell wendet das Semesterende nur an, wenn es
  nicht vor dem Ablauf des Folgemonats liegt, sonst bleibt es beim anderen Ende (Lesart: Satz 2 verkürzt eine vereinbarte längere Frist,
  unterschreitet aber die Frist des Satzes 1 nicht). Liegt ein Semesterende zwischen dem Tag der Kündigung und dem Ablauf des Folgemonats,
  ergibt das Modell daher das vereinbarte Ende (Beispiel in `wirksamesEnde_beispiele`); ob das Semesterende dann „jedenfalls“ wirkt, sagt der
  Wortlaut nicht. Bei den üblichen Semesterenden (Ende Jänner, Ende Juni und später) tritt der Fall nicht ein.
* **Anhörung und § 12 Abs 6:** Die Ausnahme gilt nur, wenn beides zutrifft: Die Heimvertretung kann nicht zusammentreten **und**
  Gefahr in Verzug liegt vor. Gelesen wird ‚ohne Anhörung der Heimvertretung‘ auch auf die Anhörung des Vorsitzenden nach
  Abs 2 Satz 1 bezogen, weil Abs 6 die Kündigung nennt und die Kündigung keine andere Anhörung kennt.
* **Z 6 mischt Tat- und Rechtsfrage:** `grundLiegtVor` fasst bei Z 1, 2, 3, 5 und 6 Tatsachenfeststellung und Wertung („grob“) in
  einer Wertung zusammen; das Modell trennt sie nicht.
* **Ablauf des nächstfolgenden Kalendermonats:** letzter Tag des Monats, der auf den Monat der Kündigung folgt (Kündigung am 31. 1.
  endet am 28. 2.). Eine Verschiebung eines auf einen freien Tag fallenden Endes ist nicht modelliert.
* **„Mindestens zwei Monate in Rückstand“ (Abs 1 Z 4):** gezählt in ganzen Monatsentgelten.

## Befunde

* Die Kündigung durch den Heimbewohner endet immer am letzten Tag des Folgemonats, gleich an welchem Tag des Monats sie erklärt
  wird (`kuendigungsende_gleich_im_monat`); die Zeit bis dahin schwankt zwischen 28 und 61 Tagen (`kuendigungsende_dauer`,
  Randfälle `kuendigungsende_randfaelle`).
* Das Semesterfenster ist nach vorn offen: Wer früher kündigt als am 30. 11. bzw. 30. 4., hat die Frist ebenfalls gewahrt
  (`semesterfrist_frueher_auch`, Grenzen `semesterfrist_grenzen`). Das wirksame Ende liegt im Modell nie nach dem vereinbarten Ende
  (`wirksamesEnde_le_vereinbart`, Annahme: das gesetzliche Ende liegt nicht nach dem vereinbarten) und nie vor dem Ablauf des
  Folgemonats (`wirksamesEnde_ge_gesetzlich`, Annahme: das vereinbarte Ende liegt nicht davor); bei nachweislich vorliegendem
  wichtigem Grund liegt es nie nach dem Ablauf des Folgemonats (`wirksamesEnde_wichtiger_grund`).
* Eine Betreiberkündigung wegen Zahlungsrückstands scheitert feststehend ohne Mahnung mit Androhung oder bei weniger als zwei
  Monaten Rückstand (`betreiberkuendigung_ohne_mahnung`, `betreiberkuendigung_rueckstand_zu_kurz`), auch wenn andere Fragen offen
  sind; offene Wertungen bleiben offen, nie zu `ja` oder `nein` gepresst (`betreiberkuendigung_monoton`).

## Nicht modelliert

* § 5 (Schriftform, Inhalt des Benützungsvertrags, Heimstatut als Bestandteil), § 5a Abs 6 bis 8 (Verlängerung, siehe
  `StudHG.Verlaengerung`).
* Kündigung aus Z 1 und Z 5 des § 12 Abs 1 ohne Anhörung (Abs 2 verlangt sie nur für Z 2, 3 und 6; das Modell bildet das ab:
  `anhoerungNoetig`), die Beweislast und die Zumutbarkeit.
* Die Mitwirkung nach § 8 Abs 2 bei der Kündigung (die Anhörung durch Sprecher oder Ombudsstelle bleibt nach § 8 Abs 2 Satz 3
  und § 12 Abs 2 Satz 2 bestehen); wer angehört wurde, steht in der Eingabe.
* § 12 Abs 4 (gerichtliche Kündigung nach §§ 561 ff ZPO), die Verschiebung von Fristenden auf freie Tage, die Pflicht zur
  schriftlichen Verständigung nach Abs 6 Satz 2, die Folgen einer unterlassenen Anhörung (Wirksamkeit der Kündigung).
* **§ 1117 ABGB** neben § 12 StudHG (RS0133964, siehe oben).
* § 5b Abs 2: nicht modelliert; § 5b Abs 1 Satz 1 (Gastvertrag nur bei fehlender Auslastung) in `StudHG/Ausnahmen.lean`.
* **§ 12 Abs 5 und 6** (sofortige Auflösung, Ausnahme ohne Anhörung) und **§ 5a Abs 2 Satz 1** (Verlangen für die 24-Monats-Form): in `StudHG/Ausnahmen.lean`. § 5a Abs 2 Satz 2 (Information) und Abs 5 (Wunsch des Studierenden) als Voraussetzungen der Vertragsarten bleiben nicht modelliert.
* § 12 Abs 2 Satz 2 (Anhörung durch den Sprecher der Heimvertretungen oder die Ombudsstelle, wenn keine Heimvertretung eingerichtet
  ist): Das Modell kennt nur „angehört: ja oder nein“.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5a, 5b, 12 StudHG, OGH RS0133964 | `kuendigungsende_dauer`, `semesterfrist_frueher_auch`, `wirksamesEnde_le_vereinbart`, `betreiberkuendigung_monoton`

namespace AustrianLawLean.StudHG.Vertrag

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Datum

/-! ## Vertragsdauer (§ 5a Abs 1 bis 5) -/

/-- Das Ende des `n`-ten Studentenheimjahres, das am Tag `beginn` beginnt (§ 5a Abs 1: „12 Monate“): der Tag vor dem
    `12 * n` Monate späteren Jahrestag. Lesart der Zählung: siehe Dateikopf. -/
def studentenheimjahrEnde (beginn : Datum) (n : Nat) : Datum :=
  vortag (plusMonate beginn (12 * n))

/-- Die Arten des Benützungsvertrags nach der Dauer (§ 5a Abs 1 bis 5). -/
inductive Vertragsart where
  /-- Abs 1: auf das Studentenheimjahr (12 Monate). -/
  | regel
  /-- Abs 2: Studienanfänger, auf ausdrückliches Verlangen auf 24 Monate (zwei Studentenheimjahre). -/
  | studienanfaenger24
  /-- Abs 3 Satz 1 und 2: Abschluss im laufenden Studentenheimjahr, Ende mit dem Ende dieses Jahres. -/
  | unterjaehrig
  /-- Abs 3 Satz 2, zweiter Halbsatz: Abschluss im laufenden Jahr, Studienanfänger mit Verlangen: Ende mit dem Ende des
      zweiten Studentenheimjahres. -/
  | unterjaehrig24
  /-- Abs 4: im Heimstatut vorgesehene individuelle Laufzeit, 12 Monate ab Vertragsabschluss. -/
  | individuell
  /-- Abs 5: auf Wunsch des Studierenden kürzer, mit dem vereinbarten Ende. -/
  | kuerzer (ende : Datum)
  deriving DecidableEq, Repr

/-- Das Vertragsende nach § 5a Abs 1 bis 5. `jahresbeginn` ist der Beginn des Studentenheimjahres, in dem der Vertrag beginnt
    (Heimstatut, Abs 1 Satz 2), `abschluss` der Tag des Vertragsabschlusses (nur für Abs 4). -/
def vertragsende (art : Vertragsart) (jahresbeginn abschluss : Datum) : Datum :=
  match art with
  | .regel => studentenheimjahrEnde jahresbeginn 1
  | .studienanfaenger24 => studentenheimjahrEnde jahresbeginn 2
  | .unterjaehrig => studentenheimjahrEnde jahresbeginn 1
  | .unterjaehrig24 => studentenheimjahrEnde jahresbeginn 2
  | .individuell => vortag (plusMonate abschluss 12)
  | .kuerzer ende => ende

/-- § 5b Abs 1 Satz 2: Die Dauer eines Gastvertrags reicht „längstens bis zum Ablauf des Studentenheimjahres“: Das Vertragsende
    liegt nicht nach dem Ende des Studentenheimjahres. -/
def gastvertragDauerZulaessig (ende jahresende : Datum) : Bool :=
  Datum.le ende jahresende

/-- Beispiel zu § 5a Abs 1 und 2: Studentenheimjahr ab 1. 9. 2026 endet am 31. 8. 2027, bei 24 Monaten am 31. 8. 2028. -/
theorem vertragsende_regel_und_24 :
    vertragsende .regel ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ = ⟨2027, 8, 31⟩ ∧
    vertragsende .studienanfaenger24 ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ = ⟨2028, 8, 31⟩ := by
  decide

/-- Beispiel zu § 5a Abs 3: Abschluss am 15. 1. 2027 im Studentenheimjahr ab 1. 9. 2026: Ende am 31. 8. 2027; mit Studienanfänger-
    Verlangen am 31. 8. 2028. Nach Abs 4 mit individueller Laufzeit dagegen 14. 1. 2028. -/
theorem vertragsende_unterjaehrig :
    vertragsende .unterjaehrig ⟨2026, 9, 1⟩ ⟨2027, 1, 15⟩ = ⟨2027, 8, 31⟩ ∧
    vertragsende .unterjaehrig24 ⟨2026, 9, 1⟩ ⟨2027, 1, 15⟩ = ⟨2028, 8, 31⟩ ∧
    vertragsende .individuell ⟨2026, 9, 1⟩ ⟨2027, 1, 15⟩ = ⟨2028, 1, 14⟩ ∧
    vertragsende (.kuerzer ⟨2027, 2, 28⟩) ⟨2026, 9, 1⟩ ⟨2027, 1, 15⟩ = ⟨2027, 2, 28⟩ := by
  decide

/-- Randfälle zu Abs 3 (nur diese Beispiele, kein Satz für alle Tage): Ein Abschluss am letzten Tag des Studentenheimjahres
    ab 1. 9. 2026 endet am selben Tag (31. 8. 2027, Vertragsdauer von einem Tag). Beginnt das nächste Studentenheimjahr am
    1. 9. 2027, endet ein Vertrag mit Abschluss an diesem Tag erst am 31. 8. 2028. -/
theorem vertragsende_unterjaehrig_grenzen :
    vertragsende .unterjaehrig ⟨2026, 9, 1⟩ ⟨2027, 8, 31⟩ = ⟨2027, 8, 31⟩ ∧
    vertragsende .unterjaehrig ⟨2027, 9, 1⟩ ⟨2027, 9, 1⟩ = ⟨2028, 8, 31⟩ := by
  decide

/-- § 5b Abs 1 Satz 2, beide Seiten: Ein Gastvertrag bis 31. 8. 2027 passt in das Studentenheimjahr bis 31. 8. 2027, einer bis
    1. 9. 2027 nicht. -/
theorem gastvertrag_grenze :
    gastvertragDauerZulaessig ⟨2027, 8, 31⟩ ⟨2027, 8, 31⟩ = true ∧
    gastvertragDauerZulaessig ⟨2027, 9, 1⟩ ⟨2027, 8, 31⟩ = false := by
  decide

/-! ## Kündigung durch den Heimbewohner (§ 12 Abs 3) -/

/-- Der Ablauf des nächstfolgenden Kalendermonats nach dem Tag der Kündigung `k` (§ 12 Abs 3 Satz 1, § 12 Abs 1 Einleitung):
    der letzte Tag des Folgemonats. -/
def kuendigungsende (k : Datum) : Datum :=
  if k.monat < 12 then ⟨k.jahr, k.monat + 1, tageImMonat k.jahr (k.monat + 1)⟩
  else ⟨k.jahr + 1, 1, 31⟩

/-- **Satz (§ 12 Abs 3 Satz 1):** Das Ende der Kündigung ist für jeden gültigen Kalendertag ein gültiger Kalendertag, der letzte
    Tag eines Monats. -/
theorem kuendigungsende_gueltig (k : Datum) (hk : k.gueltig = true) :
    (kuendigungsende k).gueltig = true ∧
    (kuendigungsende k).tag = tageImMonat (kuendigungsende k).jahr (kuendigungsende k).monat := by
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hk
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hk
  unfold kuendigungsende
  split
  · have hp := tageImMonat_pos k.jahr (k.monat + 1) (by omega) (by omega)
    refine ⟨?_, rfl⟩
    simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq]
    exact ⟨⟨⟨by omega, by omega⟩, hp⟩, Nat.le_refl _⟩
  · refine ⟨?_, rfl⟩
    simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq, tageImMonat]
    exact ⟨⟨⟨by omega, by omega⟩, by omega⟩, by omega⟩

/-- **Satz (§ 12 Abs 3 Satz 1):** Der Tag der Kündigung innerhalb eines Monats ändert das Ende nicht: Wer am 1. und wer am 31.
    eines Monats kündigt, kündigt zum selben Tag. -/
theorem kuendigungsende_gleich_im_monat (k k' : Datum) (hj : k.jahr = k'.jahr) (hm : k.monat = k'.monat) :
    kuendigungsende k = kuendigungsende k' := by
  unfold kuendigungsende
  rw [hj, hm]

/-- **Satz (§ 12 Abs 3 Satz 1):** Von der Kündigung bis zum Ende vergehen mindestens 28 und höchstens 61 Tage (Jahre ab 2000). -/
theorem kuendigungsende_dauer (k : Datum) (hk : k.gueltig = true) (h2000 : 2000 ≤ k.jahr) :
    toTag k + 28 ≤ toTag (kuendigungsende k) ∧ toTag (kuendigungsende k) ≤ toTag k + 61 := by
  have hk' := hk
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hk'
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hk'
  have hl := tageImMonat_28_31 k.jahr k.monat h1 h2
  unfold kuendigungsende
  by_cases hm : k.monat < 12
  · simp only [hm, ↓reduceIte]
    have hs := tageVorMonat_succ k.jahr k.monat h1 (by omega)
    have hl2 := tageImMonat_28_31 k.jahr (k.monat + 1) (by omega) (by omega)
    simp only [toTag]
    omega
  · simp only [hm, ↓reduceIte]
    have hm' : k.monat = 12 := by omega
    have hs := tageVorJahr_succ k.jahr h2000
    have hz := tageVorMonat_dezember k.jahr
    have h0 : tageVorMonat (k.jahr + 1) 1 = 0 := by simp [tageVorMonat]
    simp only [toTag, h0, hm']
    rw [hm'] at h4
    simp only [tageImMonat] at h4
    split at hs <;> split at hz <;> omega

/-- Randfälle zu `kuendigungsende_dauer`: Kündigung am 31. 1. 2027 endet am 28. 2. 2027 (28 Tage), Kündigung am 1. 1. 2027 am
    28. 2. 2027 (58 Tage), Kündigung am 1. 12. 2026 am 31. 1. 2027 (61 Tage). -/
theorem kuendigungsende_randfaelle :
    kuendigungsende ⟨2027, 1, 31⟩ = ⟨2027, 2, 28⟩ ∧
    toTag (kuendigungsende ⟨2027, 1, 31⟩) = toTag ⟨2027, 1, 31⟩ + 28 ∧
    toTag (kuendigungsende ⟨2027, 1, 1⟩) = toTag ⟨2027, 1, 1⟩ + 58 ∧
    toTag (kuendigungsende ⟨2026, 12, 1⟩) = toTag ⟨2026, 12, 1⟩ + 61 := by
  decide

/-- Die beiden Semesterarten für die Kündigungsfrist des § 12 Abs 3 Satz 2. -/
inductive Semester where
  | winter
  | sommer
  deriving DecidableEq, Repr

/-- Der letzte Tag der Frist für die Kündigung zum Semesterende im Jahr `jahr` (§ 12 Abs 3 Satz 2): 30. November
    (Wintersemester) bzw. 30. April (Sommersemester). -/
def semesterfristEnde (s : Semester) (jahr : Nat) : Datum :=
  match s with
  | .winter => ⟨jahr, 11, 30⟩
  | .sommer => ⟨jahr, 4, 30⟩

/-- Ist die Kündigung am Tag `k` für das Semesterende rechtzeitig (§ 12 Abs 3 Satz 2: „bis zum 30. November“ bzw. „bis zum
    30. April“, einschließlich dieses Tages)? Das Jahr der Frist ist das Jahr, in dem sie abläuft (`jahr`). -/
def semesterfristGewahrt (s : Semester) (jahr : Nat) (k : Datum) : Bool :=
  Datum.le k (semesterfristEnde s jahr)

/-- Beide Seiten der Fristgrenzen: Kündigung am 30. 11. 2026 wahrt die Wintersemesterfrist, am 1. 12. 2026 nicht; am 30. 4. 2027
    wahrt sie die Sommersemesterfrist, am 1. 5. 2027 nicht. -/
theorem semesterfrist_grenzen :
    semesterfristGewahrt .winter 2026 ⟨2026, 11, 30⟩ = true ∧
    semesterfristGewahrt .winter 2026 ⟨2026, 12, 1⟩ = false ∧
    semesterfristGewahrt .sommer 2027 ⟨2027, 4, 30⟩ = true ∧
    semesterfristGewahrt .sommer 2027 ⟨2027, 5, 1⟩ = false := by
  decide

/-- **Satz (§ 12 Abs 3 Satz 2, „bis zum“):** Wer früher kündigt als am letzten Tag der Frist, hat die Frist ebenfalls gewahrt. -/
theorem semesterfrist_frueher_auch (s : Semester) (jahr : Nat) (k k' : Datum)
    (h : Datum.le k k' = true) (hk' : semesterfristGewahrt s jahr k' = true) :
    semesterfristGewahrt s jahr k = true := by
  simp only [semesterfristGewahrt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h hk' ⊢
  omega

/-- Die Wichtigen Gründe des § 12 Abs 3 Satz 4 und 5 (Aufzählung im Gesetz). -/
inductive WichtigerGrund where
  | dienst
  | studienortwechsel
  | studienabbruch
  | studienabschluss
  | schwangerschaft
  | pflegeAngehoeriger
  | sozialeNotlage
  deriving DecidableEq, Repr

/-- Das Ende ohne Semesterfrist: bei nachweislich vorliegendem wichtigem Grund der Ablauf des Folgemonats (§ 12 Abs 3 Satz 4),
    sonst das vereinbarte Ende (Satz 2). -/
def basisEnde (k vereinbart : Datum) (grund : Option WichtigerGrund) : Datum :=
  if grund.isSome then kuendigungsende k else vereinbart

/-- Das früheste Ende, das die Kündigung des Heimbewohners bewirkt (§ 12 Abs 3). `vereinbart` ist das Ende, das die im
    Vertrag vereinbarte längere Frist ergäbe, `semesterende` das im Heimstatut festgelegte Datum des Semesterendes und
    `semesterfrist` die Antwort von `semesterfristGewahrt`. Ein wichtiger Grund (`some _`) muss nachweislich vorliegen (Satz 4:
    „nachweislich“). Das Ende ist das früheste, das ein Satz dem Heimbewohner gibt: Ablauf des Folgemonats bei wichtigem Grund,
    das Semesterende bei gewahrter Semesterfrist (wenn es nicht vor dem Ablauf des Folgemonats liegt und nicht nach dem Ende
    ohne Semesterfrist), sonst die vereinbarte Frist. -/
def wirksamesEnde (k vereinbart semesterende : Datum) (semesterfrist : Bool)
    (grund : Option WichtigerGrund) : Datum :=
  let a := basisEnde k vereinbart grund
  if semesterfrist && Datum.le (kuendigungsende k) semesterende && Datum.le semesterende a then semesterende else a

/-- Hilfssatz: Die kalendarische Ordnung `Datum.le` ist transitiv. -/
theorem le_trans' (a b c : Datum) (h1 : Datum.le a b = true) (h2 : Datum.le b c = true) :
    Datum.le a c = true := by
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h1 h2 ⊢
  omega

/-- **Satz (§ 12 Abs 3 Satz 2):** Die vereinbarte längere Frist wird nie überschritten: Das wirksame Ende liegt nicht nach dem
    vereinbarten Ende, wenn der Vertrag nur verlängert (das gesetzliche Ende nicht nach dem vereinbarten Ende liegt). -/
theorem wirksamesEnde_le_vereinbart (k vereinbart semesterende : Datum) (sf : Bool)
    (grund : Option WichtigerGrund) (h : Datum.le (kuendigungsende k) vereinbart = true) :
    Datum.le (wirksamesEnde k vereinbart semesterende sf grund) vereinbart = true := by
  have hv : Datum.le vereinbart vereinbart = true := by simp [Datum.le]
  have ha : Datum.le (basisEnde k vereinbart grund) vereinbart = true := by
    unfold basisEnde
    split
    · exact h
    · exact hv
  unfold wirksamesEnde
  dsimp only
  split
  · rename_i hc
    simp only [Bool.and_eq_true] at hc
    exact le_trans' _ _ _ hc.2 ha
  · exact ha

/-- **Satz (§ 12 Abs 3 Satz 1):** Die Kündigung wirkt nie vor dem Ablauf des nächstfolgenden Kalendermonats, wenn die vereinbarte
    Frist nicht kürzer ist als diese gesetzliche. -/
theorem wirksamesEnde_ge_gesetzlich (k vereinbart semesterende : Datum) (sf : Bool)
    (grund : Option WichtigerGrund) (h : Datum.le (kuendigungsende k) vereinbart = true) :
    Datum.le (kuendigungsende k) (wirksamesEnde k vereinbart semesterende sf grund) = true := by
  have hv : Datum.le (kuendigungsende k) (kuendigungsende k) = true := by simp [Datum.le]
  have ha : Datum.le (kuendigungsende k) (basisEnde k vereinbart grund) = true := by
    unfold basisEnde
    split
    · exact hv
    · exact h
  unfold wirksamesEnde
  dsimp only
  split
  · rename_i hc
    simp only [Bool.and_eq_true] at hc
    exact hc.1.2
  · exact ha

/-- **Satz (§ 12 Abs 3 Satz 4):** Bei nachweislich vorliegendem wichtigem Grund liegt das wirksame Ende nie nach dem Ablauf des
    nächstfolgenden Kalendermonats, auch wenn eine längere Frist vereinbart ist. -/
theorem wirksamesEnde_wichtiger_grund (k vereinbart semesterende : Datum) (sf : Bool) (g : WichtigerGrund) :
    Datum.le (wirksamesEnde k vereinbart semesterende sf (some g)) (kuendigungsende k) = true := by
  unfold wirksamesEnde
  dsimp only
  have hv : Datum.le (kuendigungsende k) (kuendigungsende k) = true := by simp [Datum.le]
  have hb : basisEnde k vereinbart (some g) = kuendigungsende k := by simp [basisEnde]
  rw [hb]
  split
  · rename_i hc
    simp only [Bool.and_eq_true] at hc
    exact hc.2
  · exact hv

/-- Beispiel: Vertrag mit längerer Frist (Ende 31. 7. 2027), Kündigung am 30. 11. 2026 (gesetzliches Ende 31. 12. 2026) und im
    Heimstatut festgelegtem Semesterende 31. 1. 2027: Ohne Grund und ohne gewahrte Semesterfrist wirkt das vereinbarte Ende; mit
    Studienortwechsel der 31. 12. 2026; mit gewahrter Semesterfrist das Semesterende 31. 1. 2027. Läge das Semesterende vor dem
    Ablauf des Folgemonats (hier 15. 12. 2026), bliebe es beim vereinbarten Ende. -/
theorem wirksamesEnde_beispiele :
    wirksamesEnde ⟨2026, 11, 30⟩ ⟨2027, 7, 31⟩ ⟨2027, 1, 31⟩ false none = ⟨2027, 7, 31⟩ ∧
    wirksamesEnde ⟨2026, 11, 30⟩ ⟨2027, 7, 31⟩ ⟨2027, 1, 31⟩ false (some .studienortwechsel) = ⟨2026, 12, 31⟩ ∧
    wirksamesEnde ⟨2026, 11, 30⟩ ⟨2027, 7, 31⟩ ⟨2027, 1, 31⟩ true none = ⟨2027, 1, 31⟩ ∧
    wirksamesEnde ⟨2026, 11, 30⟩ ⟨2027, 7, 31⟩ ⟨2026, 12, 15⟩ true none = ⟨2027, 7, 31⟩ := by
  decide

/-! ## Kündigung und Auflösung durch den Betreiber (§ 12 Abs 1, 2, 5, 6) -/

/-- Die Kündigungsgründe des Betreibers nach § 12 Abs 1 Z 1 bis 6 (Z 5, die strafbare Handlung, ist zugleich Grund der
    Auflösung nach Abs 5). -/
inductive Kuendigungsgrund where
  | studiumBeendet
  | heimplatzNichtSelbst
  | fremdePerson
  | zahlungsrueckstand
  | strafbareHandlung
  | grobePflichtverletzung
  deriving DecidableEq, Repr

/-- § 12 Abs 2 Satz 1: Die Kündigung aus den Gründen der Z 2, 3 und 6 hat nach Anhörung zu erfolgen. -/
def anhoerungNoetig : Kuendigungsgrund → Bool
  | .heimplatzNichtSelbst | .fremdePerson | .grobePflichtverletzung => true
  | _ => false

/-- § 12 Abs 1 Z 4 und 6: Die Kündigung setzt eine schriftliche Mahnung mit Androhung der Kündigung voraus. -/
def mahnungNoetig : Kuendigungsgrund → Bool
  | .zahlungsrueckstand | .grobePflichtverletzung => true
  | _ => false

/-- Die Tatsachen einer Betreiberkündigung. Alle Felder sind Pflichtfelder. -/
structure Kuendigungslage where
  /-- Der geltend gemachte Grund. -/
  grund : Kuendigungsgrund
  /-- Rückstand mit dem Benützungsentgelt in ganzen Monatsentgelten (nur für Z 4). -/
  rueckstandMonate : Nat
  /-- Hat der Betreiber schriftlich gemahnt und die Kündigung angedroht? -/
  gemahnt : Bool
  /-- Hat der Betreiber vor der Kündigung den Vorsitzenden der Heimvertretung (usw.) angehört? -/
  angehoert : Bool
  /-- Kann die Heimvertretung in dieser Zeit nicht zusammentreten (§ 12 Abs 6 Satz 1, Tatsache)? -/
  heimvertretungVerhindert : Bool
  /-- Liegt Gefahr in Verzug vor (§ 12 Abs 6 Satz 1, Wertung)? -/
  gefahrInVerzug : Wertung
  /-- Liegt der Grund selbst vor, soweit er nicht aus den Feldern oben folgt (Z 1, 2, 3, 5: Tatsachenfeststellung; Z 6: ob der
      Verstoß grob ist, eine Wertung)? -/
  grundLiegtVor : Wertung

/-- Ob die Betreiberkündigung nach § 12 Abs 1, 2 und 6 zulässig ist: `ja`, `nein` oder `offen`. Feststehende Mängel (fehlende
    Mahnung mit Androhung, Rückstand unter zwei Monaten, fehlende Anhörung ohne Ausnahme) schlagen eine offene Wertung. Die
    Anhörung entfällt nach Abs 6 nur, wenn die Heimvertretung nicht zusammentreten kann **und** Gefahr in Verzug vorliegt. Für
    Z 4 ersetzt der Rückstand die Wertung `grundLiegtVor`. -/
def betreiberkuendigung (l : Kuendigungslage) : Wertung :=
  let grund :=
    match l.grund with
    | .zahlungsrueckstand => Wertung.ofBool (2 ≤ l.rueckstandMonate)
    | _ => l.grundLiegtVor
  let mahnung := if mahnungNoetig l.grund then Wertung.ofBool l.gemahnt else Wertung.ja
  let anhoerung :=
    if anhoerungNoetig l.grund then
      Wertung.oder (Wertung.ofBool l.angehoert)
        (Wertung.und (Wertung.ofBool l.heimvertretungVerhindert) l.gefahrInVerzug)
    else Wertung.ja
  Wertung.und (Wertung.und mahnung anhoerung) grund

/-- **Satz (§ 12 Abs 1 Z 4):** Ohne schriftliche Mahnung mit Androhung der Kündigung ist die Kündigung wegen Zahlungsrückstands
    nicht zulässig, gleich wie hoch der Rückstand ist. -/
theorem betreiberkuendigung_ohne_mahnung (n : Nat) (a v : Bool) (w g : Wertung) :
    betreiberkuendigung ⟨.zahlungsrueckstand, n, false, a, v, g, w⟩ = .nein := by
  by_cases h : 2 ≤ n <;>
    simp [betreiberkuendigung, mahnungNoetig, anhoerungNoetig, Wertung.ofBool, Wertung.und, h]

/-- **Satz (§ 12 Abs 1 Z 4):** Bei weniger als zwei Monaten Rückstand ist die Kündigung wegen Zahlungsrückstands nicht
    zulässig, auch mit Mahnung und Androhung. -/
theorem betreiberkuendigung_rueckstand_zu_kurz (n : Nat) (hn : n < 2) (a v : Bool) (w g : Wertung) :
    betreiberkuendigung ⟨.zahlungsrueckstand, n, true, a, v, g, w⟩ = .nein := by
  have h : ¬ (2 ≤ n) := by omega
  simp [betreiberkuendigung, mahnungNoetig, anhoerungNoetig, Wertung.ofBool, Wertung.und, h]

/-- **Satz (§ 12 Abs 2 Satz 1):** Ohne Anhörung und ohne verhinderte Heimvertretung ist die Kündigung aus Z 3 (fremde Person)
    nicht zulässig, auch wenn der Grund feststeht oder Gefahr in Verzug vorliegt. -/
theorem betreiberkuendigung_ohne_anhoerung (n : Nat) (m : Bool) (w g : Wertung) :
    betreiberkuendigung ⟨.fremdePerson, n, m, false, false, g, w⟩ = .nein := by
  cases w <;> cases g <;>
    simp [betreiberkuendigung, mahnungNoetig, anhoerungNoetig, Wertung.ofBool, Wertung.und, Wertung.oder]

/-- **Satz (§ 12 Abs 6):** Die Ausnahme braucht beides: nur verhindert (keine Gefahr) oder nur Gefahr (nicht verhindert)
    genügt nicht, beides zusammen ja. -/
theorem betreiberkuendigung_abs6 :
    betreiberkuendigung ⟨.fremdePerson, 0, false, false, true, .ja, .ja⟩ = .ja ∧
    betreiberkuendigung ⟨.fremdePerson, 0, false, false, true, .nein, .ja⟩ = .nein ∧
    betreiberkuendigung ⟨.fremdePerson, 0, false, false, false, .ja, .ja⟩ = .nein ∧
    betreiberkuendigung ⟨.fremdePerson, 0, false, false, true, .offen, .ja⟩ = .offen := by
  decide

/-- Beispiele für jeden Ausgang: Zahlungsrückstand von zwei Monaten mit Mahnung und Androhung: `ja`; grobe Pflichtverletzung mit
    Mahnung und Anhörung, aber offener Wertung „grob“: `offen`; fremde Person ohne Anhörung: `nein`. -/
theorem betreiberkuendigung_beispiele :
    betreiberkuendigung ⟨.zahlungsrueckstand, 2, true, false, false, .nein, .offen⟩ = .ja ∧
    betreiberkuendigung ⟨.grobePflichtverletzung, 0, true, true, false, .nein, .offen⟩ = .offen ∧
    betreiberkuendigung ⟨.fremdePerson, 0, false, false, false, .nein, .ja⟩ = .nein := by
  decide

/-- **Satz (Monotonie):** Wird eine offene Wertung (Grund oder Gefahr in Verzug) entschieden, ändert das nie ein schon
    entschiedenes Ergebnis. -/
theorem betreiberkuendigung_monoton (g : Kuendigungsgrund) (n : Nat) (m a v : Bool) (w w' u u' : Wertung)
    (h : Wertung.Verfeinert w w') (hu : Wertung.Verfeinert u u') :
    Wertung.Verfeinert (betreiberkuendigung ⟨g, n, m, a, v, u, w⟩) (betreiberkuendigung ⟨g, n, m, a, v, u', w'⟩) := by
  unfold betreiberkuendigung
  have ha : Wertung.Verfeinert (Wertung.oder (Wertung.ofBool a) (Wertung.und (Wertung.ofBool v) u))
      (Wertung.oder (Wertung.ofBool a) (Wertung.und (Wertung.ofBool v) u')) :=
    Wertung.oder_mono (Wertung.verfeinert_refl _) (Wertung.und_mono (Wertung.verfeinert_refl _) hu)
  cases g <;> dsimp only [anhoerungNoetig, mahnungNoetig] <;>
    first
    | exact Wertung.und_mono (Wertung.und_mono (Wertung.verfeinert_refl _) ha) h
    | exact Wertung.und_mono (Wertung.verfeinert_refl _) h
    | exact Wertung.verfeinert_refl _

end AustrianLawLean.StudHG.Vertrag
