import AustrianLawLean.EMRK.Eingriff
import AustrianLawLean.PersFrBVG.Katalog
import AustrianLawLean.PersFrBVG.Genugtuung

/-!
# Freiheit und Sicherheit nach der EMRK: Art 5 EMRK und Art 1 des 4. Zusatzprotokolls

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. EMRK (BGBl. Nr. 210/1958, Gesetzesnummer 10000308): Art 5 (`NOR12016936`), § 0 (`NOR40233921`); 4. Zusatzprotokoll (BGBl. Nr. 434/1969, Gesetzesnummer 10000465): Art 1 (`NOR12016884`), § 0 (`NOR11000467`).
Keine kundgemachte künftige Fassung. **Rang:** Die EMRK ist nach ihrem § 0 „gemäß BVG BGBl. Nr. 59/1964 mit Verfassungsrang ausgestattet“; das 4. Zusatzprotokoll trägt im RIS-Kopf (`NOR11000467`) die Angabe „Verfassungsbestimmung“.
Im § 0 der EMRK steht kein Vorbehalt Österreichs zu Art 5 (geprüft am RIS-Text des § 0: nur Erklärungen zu Art 25 und 46, kein Vorbehalt zu Art 5; die Vorbehalte anderer Staaten sind ohne Belang).

Zitate:
* **Art 5 Abs 1 EMRK (Einleitung):** „Jedermann hat ein Recht auf Freiheit und Sicherheit. Die Freiheit darf einem Menschen nur in den folgenden Fällen und nur auf die gesetzlich vorgeschriebene Weise entzogen werden:“
  Die Gründe: lit a „wenn er rechtmäßig nach Verurteilung durch ein zuständiges Gericht in Haft gehalten wird“; lit b „wenn er rechtmäßig festgenommen worden ist oder in Haft gehalten wird wegen Nichtbefolgung eines rechtmäßigen Gerichtsbeschlusses oder zur Erzwingung der Erfüllung einer durch das Gesetz vorgeschriebenen Verpflichtung“;
  lit c „wenn er rechtmäßig festgenommen worden ist oder in Haft gehalten wird zum Zwecke seiner Vorführung vor die zuständige Gerichtsbehörde, sofern hinreichender Verdacht dafür besteht, daß der Betreffende eine strafbare Handlung begangen hat, oder begründeter Anlaß zu der Annahme besteht, daß es notwendig ist, den Betreffenden an der Begehung einer
  strafbaren Handlung oder an der Flucht nach Begehung einer solchen zu hindern“; lit d „wenn es sich um die rechtmäßige Haft eines Minderjährigen handelt, die zum Zwecke überwachter Erziehung angeordnet ist, oder um die rechtmäßige Haft eines solchen, die zum Zwecke seiner Vorführung vor die zuständige Behörde verhängt ist“;
  lit e „wenn er sich in rechtmäßiger Haft befindet, weil er eine Gefahrenquelle für die Ausbreitung ansteckender Krankheiten bildet, oder weil er geisteskrank, Alkoholiker, rauschgiftsüchtig oder Landstreicher ist“; lit f „wenn er rechtmäßig festgenommen worden ist oder in Haft gehalten wird, um ihn daran zu hindern, unberechtigt in das Staatsgebiet einzudringen oder
  weil er von einem gegen ihn schwebenden Ausweisungs- oder Auslieferungsverfahren betroffen ist“.
* **Art 5 Abs 5 EMRK:** „Jeder, der entgegen den Bestimmungen dieses Artikels von Festnahme oder Haft betroffen worden ist, hat Anspruch auf Schadenersatz.“
* **Art 1 des 4. Zusatzprotokolls:** „Niemandem darf die Freiheit allein deshalb entzogen werden, weil er nicht in der Lage ist, eine vertragliche Verpflichtung zu erfüllen.“
* **Art 8 Abs 3 PersFrBVG** (`NOR40093298`): „Die Konvention zum Schutze der Menschenrechte und Grundfreiheiten, BGBl. Nr. 210/1958, bleibt unberührt.“ Beide Maßstäbe gelten nebeneinander.

## Rechtsprechung

* **OGH RS0037896, RS0050017** (siehe `PersFrBVG.Genugtuung`): Art 5 Abs 5 EMRK gewährt einen vom Verschulden unabhängigen Schadenersatzanspruch einschließlich des immateriellen Schadens, im Amtshaftungsverfahren geltend zu machen.
* **VfGH G235/2015** (ECLI:AT:VFGH:2016:G235.2015): Aus Art 5 Abs 5 EMRK ergibt sich kein Anspruch auf Entschädigung nach Freispruch für eine zunächst gesetzmäßige, nachträglich als ungerechtfertigt erkannte Untersuchungshaft (`PersFrBVG.Genugtuung.nachtraeglich_kein_anspruch`).
* Rechtsprechung des EGMR zu Art 5 (die Auslegung der Gründe im Einzelnen, zum Beispiel die Höchstdauer bis zur Vorführung) ist hier **nicht geprüft** und nicht modelliert.

## Modell

Art 5 Abs 1 EMRK ist ein Schema der Gesetzesvorbehalts-Schablone `EMRK.Eingriff` (Schutzbereich, Eingriff, gesetzliche Grundlage, Ziel aus einem geschlossenen Katalog, Zielverfolgung, Verhältnismäßigkeit): Der Katalog sind die elf Gründe (`EmrkGrund`), die Wertungen stehen in
`EMRK.Eingriff.Sachverhalt`; die Prüfung ist `EMRK.Eingriff.pruefe`, nicht gedoppelt. Zu `PersFrBVG.Katalog` gibt es die Zuordnung `Freiheitsgrund.emrk` (jeder Grund des Art 2 PersFrBVG hat einen Grund nach Art 5 Abs 1 EMRK, Lesart) und die Verknüpfung `beideMassstaebe`.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* `beideMassstaebe` verbindet die Ergebnisse beider Prüfungen mit Kleene-„und“: ein feststehender Mangel in einem Maßstab schlägt ein `offen` im anderen; `ja` nur, wenn beide `ja` sind (`beide_ja_iff`). **`ja` heißt nur, dass beide Maßstäbe in diesen Stufen erfüllt sind,** nicht, dass die Festnahme insgesamt
  rechtmäßig ist (Befehl, Fristen und Rechte stehen in `PersFrBVG.Festnahme`).
* `nichtBetroffen` und `keinEingriff` der Schablone (Art 5 nicht berührt) werden in `beideMassstaebe` als `offen` gelesen, nicht als `ja`: Wer einen Entzug prüft, hat den Schutzbereich schon bejaht; das Ergebnis meint dann einen Eingabefehler.

## Befunde

* **Die EMRK nennt mehr Gründe als das PersFrBVG (`emrk_weiter_als_persfr`):** Alkoholiker, Rauschgiftsüchtige, Landstreicher (lit e) und die Verhinderung unberechtigten Eindringens ins Staatsgebiet (lit f erste Alternative) haben im Katalog des Art 2 PersFrBVG keine Entsprechung. Wird jemand allein als Landstreicher angehalten, ist das nach der EMRK
  als Grund genannt, nach dem PersFrBVG aber nicht zulässig (`landstreicher_nur_emrk`): Der strengere Maßstab entscheidet (`strengerer_massstab_gilt`).
* **Jeder Grund des PersFrBVG hat einen Grund der EMRK (`persfr_in_emrk_katalog`):** In dieser Richtung ist das PersFrBVG enger; ob jeder der zehn Gründe der EMRK im Einzelnen genügt (Z 3: „zuständige Behörde“ gegen „Gerichtsbehörde“ in lit c), entscheidet die Wertung der Zielverfolgung (Spannung unten).
* **Art 2 Abs 2 PersFrBVG und Art 1 des 4. Zusatzprotokolls sind gleichwertig (`zp4_art1_gleichwertig`):** Wer allein wegen einer Schuld festgehalten wird, hat nie einen zulässigen Entzug nach `PersFrBVG.Katalog` (entweder ist kein Grund eingeordnet oder die Stufe der Schuldhaft scheitert).
* **Ein Verstoß gegen Art 5 begründet den Anspruch nach Art 5 Abs 5 und Art 7 PersFrBVG (`emrk_verletzt_gibt_anspruch`).** (Lesart: „rechtswidrig“ in Art 7 PersFrBVG umfasst auch einen Verstoß gegen Art 5 EMRK; der Wortlaut des Art 7 sagt das nicht, siehe Spannung Analogie in `PersFrBVG.Genugtuung`.)

## Nicht modelliert

* Die Auslegung der Gründe im Einzelnen (autonome Begriffe: „hinreichender Verdacht“, „rechtmäßig“, Willkürverbot), die Zahl der Tage bis zur Vorführung nach Abs 3 und die Frist des Abs 4 („ehetunlich“): keine Rechenregel (national `PersFrBVG.Festnahme`, `PersFrBVG.Verfahren`).
* Art 5 Abs 2 bis 4 EMRK als eigene Prüfung (Unterrichtung, Vorführung, Haftprüfung): Das Modell nimmt die entsprechenden Rechte des Art 4 und 6 PersFrBVG (`PersFrBVG.Festnahme`, `PersFrBVG.Verfahren`); die EMRK-Rechte im Einzelnen stehen nicht daneben.
* Art 15 EMRK (Abweichen im Notstand), Art 2 und 3 und Art 6 EMRK (Lauf B), das Verhältnis zum Unionsrecht.

## Spannungen

* **Art: Einschränkung.** Art 2 Abs 1 PersFrBVG kennt weniger Gründe als Art 5 Abs 1 EMRK (Alkoholiker, Rauschgiftsüchtige, Landstreicher, Verhinderung unberechtigten Eindringens). Das PersFrBVG schränkt die nach der EMRK zulässigen Gründe ein; Art 8 Abs 3 PersFrBVG lässt die EMRK „unberührt“, beides gilt, der engere Katalog entscheidet im Ergebnis.
* **Art: Einschränkung.** Art 2 Abs 1 Z 3 PersFrBVG erlaubt die Vorführung vor die „zuständige Behörde“ wegen des Verdachts einer Verwaltungsübertretung; lit c verlangt die Vorführung vor die „zuständige Gerichtsbehörde“. Ob und wann eine Vorführung vor eine Verwaltungsbehörde unter lit c fällt, hängt von der Rechtsprechung des EGMR ab (hier nicht geprüft).
  Das Modell ordnet Z 3 dem Grund lit c zu (Lesart) und überlässt die Frage der Wertung `zielVerfolgt`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EMRK.Freiheit

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.PersFrBVG
open AustrianLawLean.PersFrBVG.Katalog (Freiheitsgrund)

/-- Die Gründe des Art 5 Abs 1 EMRK, aufgelöst nach Buchstaben und Alternativen (elf Gründe). -/
inductive EmrkGrund where
  /-- lit a: Haft nach Verurteilung durch ein zuständiges Gericht. -/
  | verurteilung
  /-- lit b: Nichtbefolgung eines rechtmäßigen Gerichtsbeschlusses oder Erzwingung einer gesetzlichen Verpflichtung. -/
  | erzwingung
  /-- lit c: Vorführung vor die zuständige Gerichtsbehörde bei hinreichendem Verdacht oder zur Verhinderung einer Tat oder der Flucht. -/
  | vorfuehrungBeiVerdacht
  /-- lit d: Minderjähriger, überwachte Erziehung oder Vorführung. -/
  | minderjaehriger
  /-- lit e: Gefahrenquelle für die Ausbreitung ansteckender Krankheiten. -/
  | ansteckendeKrankheit
  /-- lit e: „geisteskrank“ (psychische Erkrankung). -/
  | psychischeErkrankung
  /-- lit e: Alkoholiker. -/
  | alkoholiker
  /-- lit e: rauschgiftsüchtig. -/
  | rauschgiftsuechtig
  /-- lit e: Landstreicher. -/
  | landstreicher
  /-- lit f erste Alternative: Verhinderung unberechtigten Eindringens in das Staatsgebiet. -/
  | einreiseVerhindern
  /-- lit f zweite Alternative: Ausweisungs- oder Auslieferungsverfahren. -/
  | ausweisungOderAuslieferung
  deriving DecidableEq, Repr

/-- Alle Gründe des Art 5 Abs 1 EMRK. -/
def EmrkGrund.alle : List EmrkGrund :=
  [.verurteilung, .erzwingung, .vorfuehrungBeiVerdacht, .minderjaehriger, .ansteckendeKrankheit, .psychischeErkrankung, .alkoholiker,
   .rauschgiftsuechtig, .landstreicher, .einreiseVerhindern, .ausweisungOderAuslieferung]

/-- Art 5 Abs 1 EMRK als Schema der Gesetzesvorbehalts-Schablone: Der Katalog sind die elf Gründe. -/
def art5 : Eingriff.Schema EmrkGrund := ⟨EmrkGrund.alle⟩

/-- **Satz (der Katalog ist geschlossen):** Jeder Grund steht im Katalog des Schemas (und es gibt keinen anderen). -/
theorem art5_katalog_vollstaendig (g : EmrkGrund) : g ∈ art5.ziele := by
  cases g <;> simp [art5, EmrkGrund.alle]

/-- Die Zuordnung der Gründe des Art 2 PersFrBVG zu denen des Art 5 EMRK (Lesart): Z 1 lit a; Z 2 und Z 3 lit c; Z 4 lit b; Z 5 lit e (Krankheit, psychische Erkrankung); Z 6 lit d; Z 7 lit f zweite Alternative. -/
def _root_.AustrianLawLean.PersFrBVG.Katalog.Freiheitsgrund.emrk : Freiheitsgrund → EmrkGrund
  | .strafurteil => .verurteilung
  | .beendigungDesAngriffs => .vorfuehrungBeiVerdacht
  | .verfahrensentziehung => .vorfuehrungBeiVerdacht
  | .tatverhinderung => .vorfuehrungBeiVerdacht
  | .vorfuehrungWegenVerwaltungsuebertretung => .vorfuehrungBeiVerdacht
  | .erzwingung => .erzwingung
  | .ansteckendeKrankheit => .ansteckendeKrankheit
  | .psychischeErkrankung => .psychischeErkrankung
  | .erziehungMinderjaehriger => .minderjaehriger
  | .ausweisungOderAuslieferung => .ausweisungOderAuslieferung

/-- **Satz (jeder Grund des PersFrBVG steht im Katalog der EMRK):** Jeder Grund des Art 2 PersFrBVG hat einen Grund nach Art 5 Abs 1 EMRK. -/
theorem persfr_in_emrk_katalog (g : Freiheitsgrund) : g.emrk ∈ art5.ziele := art5_katalog_vollstaendig _

/-- **Satz (die EMRK nennt mehr):** Es gibt Gründe der EMRK, denen kein Grund des PersFrBVG zugeordnet ist: Alkoholiker, Rauschgiftsüchtige, Landstreicher und die Verhinderung unberechtigten Eindringens. -/
theorem emrk_weiter_als_persfr :
    ∀ x : EmrkGrund, (x = .alkoholiker ∨ x = .rauschgiftsuechtig ∨ x = .landstreicher ∨ x = .einreiseVerhindern) →
      x ∈ art5.ziele ∧ ∀ g : Freiheitsgrund, g.emrk ≠ x := by
  intro x hx
  refine ⟨art5_katalog_vollstaendig x, fun g => ?_⟩
  rcases hx with rfl | rfl | rfl | rfl <;> cases g <;> simp [Freiheitsgrund.emrk]

/-- **Satz (Landstreicher nur nach der EMRK):** Wird jemand allein als Landstreicher angehalten, ordnet der Aufrufer den Entzug keinem Grund des Art 2 PersFrBVG zu (`keinGrund`): Nach `Katalog.pruefeEntzug` ist der Entzug unzulässig, gleich was Art 5 Abs 1 lit e EMRK sagt. -/
theorem landstreicher_nur_emrk (l : Katalog.Entzugslage) (h : l.zuordnung = .keinGrund) :
    Katalog.pruefeEntzug l = .unzulaessig .grund := Katalog.kein_grund_verboten l h

/-- Das Ergebnis der Prüfung nach dem PersFrBVG als Wertung: `zulaessig` ist `ja`, `unzulaessig` `nein`, `offen` `offen`. -/
def katalogWertung : Katalog.EntzugsErgebnis → Wertung
  | .zulaessig => .ja
  | .unzulaessig _ => .nein
  | .offen _ => .offen

/-- Das Ergebnis der Prüfung nach Art 5 EMRK als Wertung: `gerechtfertigt` ist `ja`, `verletzt` `nein`, `offen` `offen`; `nichtBetroffen` und `keinEingriff` sind `offen` (siehe Kopf). -/
def emrkWertung : Eingriff.Ergebnis → Wertung
  | .gerechtfertigt => .ja
  | .verletzt _ => .nein
  | .offen _ => .offen
  | .nichtBetroffen => .offen
  | .keinEingriff => .offen

/-- Beide Maßstäbe gelten nebeneinander (Art 8 Abs 3 PersFrBVG): Kleene-„und“ der beiden Ergebnisse. -/
def beideMassstaebe (k : Katalog.EntzugsErgebnis) (e : Eingriff.Ergebnis) : Wertung :=
  Wertung.und (katalogWertung k) (emrkWertung e)

/-- **Satz (der strengere Maßstab entscheidet):** Ist der Entzug nach dem PersFrBVG feststehend unzulässig, ist er es auch insgesamt, gleich wie die Prüfung nach Art 5 EMRK ausgeht (auch bei `gerechtfertigt`). Umgekehrt ebenso. -/
theorem strengerer_massstab_gilt (k : Katalog.EntzugsErgebnis) (e : Eingriff.Ergebnis) (s : Katalog.EntzugsStufe)
    (hk : k = .unzulaessig s) : beideMassstaebe k e = .nein := by
  subst hk; cases e <;> simp [beideMassstaebe, katalogWertung, emrkWertung, Wertung.und]

/-- **Satz (EMRK-Verletzung schlägt, Umkehr):** Ist Art 5 EMRK feststehend verletzt, ist der Entzug insgesamt unzulässig, auch wenn das PersFrBVG `zulaessig` sagt. -/
theorem emrk_verletzung_schlaegt (k : Katalog.EntzugsErgebnis) (m : Eingriff.Mangel) : beideMassstaebe k (.verletzt m) = .nein := by
  cases k <;> simp [beideMassstaebe, katalogWertung, emrkWertung, Wertung.und]

/-- **Satz (ja nur bei beiden ja):** Beide Maßstäbe zusammen sind `ja` nur, wenn das PersFrBVG `zulaessig` und die EMRK `gerechtfertigt` ergibt. -/
theorem beide_ja_iff (k : Katalog.EntzugsErgebnis) (e : Eingriff.Ergebnis) :
    beideMassstaebe k e = .ja ↔ k = .zulaessig ∧ e = .gerechtfertigt := by
  cases k <;> cases e <;> simp [beideMassstaebe, katalogWertung, emrkWertung, Wertung.und]

/-- **Satz (offen bleibt offen):** Ist einer der beiden Maßstäbe offen und der andere nicht feststehend verneint, ist auch das Ergebnis offen; nie `ja`. -/
theorem beide_offen_nie_ja (s : Katalog.EntzugsStufe) (st : Eingriff.Stufe) :
    beideMassstaebe (.offen s) .gerechtfertigt = .offen ∧ beideMassstaebe .zulaessig (.offen st) = .offen := by
  simp [beideMassstaebe, katalogWertung, emrkWertung, Wertung.und]

/-- Rechtswidrigkeit aus der EMRK: Eine feststehende Verletzung ergibt `ja`; sonst `offen`, nie `nein`. -/
def rechtswidrigAusEmrk : Eingriff.Ergebnis → Wertung
  | .verletzt _ => .ja
  | _ => .offen

/-- **Satz (Art 5 Abs 5 EMRK und Art 7 PersFrBVG):** Ist Art 5 EMRK feststehend verletzt, besteht der Anspruch auf volle Genugtuung (soweit die Haft nicht nur nachträglich ungerechtfertigt war). -/
theorem emrk_verletzt_gibt_anspruch (m : Eingriff.Mangel) :
    Genugtuung.pruefe { rechtswidrig := rechtswidrigAusEmrk (.verletzt m) } = .anspruch Genugtuung.vollerUmfang := by
  simp [Genugtuung.pruefe, rechtswidrigAusEmrk]

/-- **Satz (Art 1 des 4. Zusatzprotokolls = Art 2 Abs 2 PersFrBVG):** Wird jemand allein wegen einer nicht erfüllbaren vertraglichen Verpflichtung festgehalten (`alleinWegenVertragsschuld = ja`), ist der Entzug nach `Katalog.pruefeEntzug` nie zulässig: er scheitert entweder am Grund oder an der Stufe der Schuldhaft. -/
theorem zp4_art1_gleichwertig (l : Katalog.Entzugslage) (h : l.alleinWegenVertragsschuld = .ja) :
    ∃ s, Katalog.pruefeEntzug l = .unzulaessig s := by
  by_cases hk : l.zuordnung = .keinGrund
  · exact ⟨_, Katalog.kein_grund_verboten l hk⟩
  · exact ⟨_, Katalog.vertragsschuld_verboten l h hk⟩

/-- Beispiel: Eine Festnahme zur Vorführung nach Z 2 lit b (Entziehen), eingeordnet unter Art 5 Abs 1 lit c, mit allen Stufen `ja`: nach der EMRK gerechtfertigt. -/
example : Eingriff.pruefe art5
    { schutzbereich := .ja, eingriff := .ja, gesetzlicheGrundlage := .ja, ziel := some Freiheitsgrund.verfahrensentziehung.emrk, zielVerfolgt := .ja,
      verhaeltnismaessig := .ja } = .gerechtfertigt := by decide

/-- Beispiel: Eine Anhaltung als Landstreicher: Die EMRK nennt den Grund; das PersFrBVG nicht (kein Grund): insgesamt nein. -/
example : beideMassstaebe (.unzulaessig .grund)
    (Eingriff.pruefe art5 { schutzbereich := .ja, eingriff := .ja, gesetzlicheGrundlage := .ja, ziel := some .landstreicher, zielVerfolgt := .ja,
                            verhaeltnismaessig := .ja }) = .nein := by decide

/-- Beispiel (zum vorigen): Die Seite der EMRK ist dort wirklich `gerechtfertigt` (der Landstreicher ist in Art 5 Abs 1 lit e genannt); das `nein` kommt allein vom PersFrBVG,
    nicht vom Eingriff. Mit `nein` beim Eingriff wäre die EMRK-Seite `keinEingriff`. -/
example : Eingriff.pruefe art5 { schutzbereich := .ja, eingriff := .ja, gesetzlicheGrundlage := .ja, ziel := some .landstreicher, zielVerfolgt := .ja,
                                 verhaeltnismaessig := .ja } = .gerechtfertigt ∧
    Eingriff.pruefe art5 { schutzbereich := .ja, eingriff := .nein, gesetzlicheGrundlage := .ja, ziel := some .landstreicher, zielVerfolgt := .ja,
                           verhaeltnismaessig := .ja } = .keinEingriff := by decide

end AustrianLawLean.EMRK.Freiheit
