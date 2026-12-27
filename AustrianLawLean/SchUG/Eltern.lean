import AustrianLawLean.Grundlagen.Meldefrist

/-!
# Eltern und Schule (§§ 60 bis 63 SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 60 (`NOR12121790`), § 61 (`NOR40273732`), § 62 (`NOR40130087`), § 63 (`NOR40212110`).

* **Wer zählt:** Erziehungsberechtigt ist, wer nach bürgerlichem Recht mit der Erziehung betraut ist, meist also mit der Obsorge.
* **Zwei Elternteile:** Jeder Erziehungsberechtigte darf allein handeln, auch mit Wirkung für den anderen. Er kann auch einen Antrag des anderen zurückziehen.
* **Änderungen:** Neue Adresse oder andere Angaben müssen die Eltern der Schule unverzüglich mitteilen, wenn die Änderung erheblich ist.
* **Klassenelternberatung:** in der 1. Stufe jeder Schulart außer der Berufsschule, sonst auf Verlangen der Eltern eines Drittels der Kinder.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §…` und `SchUG 1986 §…` beim VwGH, `SchulunterrichtsG §…` beim VfGH, `SchUG §…` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen). § 60: beim VwGH 2 und 0 Treffer, beim BVwG 6. § 62: beim VwGH je einer, beim BVwG einer. § 63: beim BVwG einer. § 61: keiner. Beim VfGH: keiner.

* **VwGH 84/10/0272, 10. 6. 1985** (`ECLI:AT:VWGH:1985:1984100272.X04`): Es genügt »die Verständigung lediglich EINES Erziehungsberechtigten« von der Zulassung zu einer kommissionellen Prüfung.
* **BVwG W203 2245294-2, 2. 9. 2021** (`ECLI:AT:BVWG:2021:W203.2245294.2.00`): Der Vater hatte beantragt, dass sein Kind die Schulstufe wechselt (§ 17 Abs 5). Die Mutter zog den Antrag vor der Entscheidung zurück. Damit gab es keinen Antrag mehr.
* **BVwG W203 2336205-1, 1. 4. 2026** (`ECLI:AT:BVWG:2026:W203.2336205.1.00`): Schulbehörden und Gericht sind an die Entscheidung des Pflegschaftsgerichts über die Obsorge gebunden.

## Zweifel

* **Zwei Eltern sind uneins (§ 60 Abs 2):** Das Modell folgt der Entscheidung aus 2021: Es gilt die letzte Erklärung vor der Entscheidung der Schule. Ob das auch für die Einwilligung oder die Abmeldung vom Unterricht gilt, hat das Gericht nicht gesagt.
* **Erhebliche Änderung (§ 61 Abs 3):** Das Gesetz nennt keine Beispiele. Gemeint sind die Angaben für die Akten der Schule. Ob eine Änderung erheblich ist, ist eine Eingabe.
* **Erklärungen des Kindes:** Gerechnet sind hier nur Erklärungen der Eltern. Ab der 9. Schulstufe kann ein minderjähriger Schüler in den Fällen des § 68 selbst handeln, etwa eine Befreiung oder das Wiederholen beantragen, wenn er entscheidungsfähig ist und die Eltern nachweislich davon wissen. Tut er das nicht, dürfen die Eltern handeln (§ 69). Das rechnet `SchUG.Handlungsfaehigkeit`.
* **Volljährige Schüler:** Sie handeln selbst. § 68 gilt nur für Minderjährige, und Erziehungsberechtigte haben Volljährige nicht mehr.

## Nicht modelliert

* @nicht-modelliert 10009600/p61/abs1: Unterstützung der Schule, Unterrichtsmittel, Mithilfe bei der Lernbegleitung.
* @nicht-modelliert 10009600/p61/abs2/satz1: Vertretung durch gewählte Eltern.
* @nicht-modelliert 10009600/p61/abs2/satz2: Einleitung der Aufzählung.
* @nicht-modelliert 10009600/p61/abs2/z1/satz1: Einleitung der Aufzählung.
* @nicht-modelliert 10009600/p61/abs2/z1/lita: Anhörung.
* @nicht-modelliert 10009600/p61/abs2/z1/litb: Information.
* @nicht-modelliert 10009600/p61/abs2/z1/litc: Vorschläge und Stellungnahmen.
* @nicht-modelliert 10009600/p61/abs2/z1/lite: Stellungnahme zu Unterrichtsmitteln.
* @nicht-modelliert 10009600/p61/abs2/z1/litf: Anhörung vor einem Ausschluss; wer anzuhören ist, steht in `SchUG.Ausschluss`.
* @nicht-modelliert 10009600/p61/abs2/z2: Mitentscheidung bei Unterrichtsmitteln.
* @nicht-modelliert 10009600/p62/abs1: Zusammenarbeit und Einzelaussprachen.
* @nicht-modelliert 10009600/p62/abs2/satz1: Klassenelternberatung als Möglichkeit.
* @nicht-modelliert 10009600/p62/abs3: Zusammenarbeit in der Nachmittagsbetreuung.
* @nicht-modelliert 10009600/p63/abs1: Förderung der Elternvereine.
* @nicht-modelliert 10009600/p63/abs2: Vorschläge und Beschwerden des Elternvereins.
* @nicht-modelliert 10009600/p63/abs3: Aufgehoben.
* @nicht-modelliert 10009600/p63/abs4: Welcher Elternverein diese Rechte hat.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 60 bis 63 SchUG: Eltern (wer handeln darf, Rücknahme eines Antrags, Meldung von Änderungen, Klassenelternberatung) | `ein_elternteil_genuegt`, `antrag_zurueckgezogen`, `letzte_erklaerung_zaehlt`, `aenderung_melden`

namespace AustrianLawLean.SchUG.Eltern

open AustrianLawLean.Grundlagen (Meldefrist)

/-! ### Wer handeln darf (§ 60) -/

/-- Eine Erklärung eines Elternteils gegenüber der Schule zu einem Antrag. Erklärungen des Schülers selbst (§ 68) gehören nicht dazu. -/
structure Erklaerung where
  /-- Wer sie abgibt, steht nach bürgerlichem Recht das Erziehungsrecht zu. -/
  erziehungsberechtigt : Bool
  /-- `true`: stellt den Antrag. `false`: zieht ihn zurück. -/
  stellt : Bool
  deriving DecidableEq, Repr

/-- § 60: Liegt nach den Erklärungen der Eltern ein wirksamer Antrag vor? Ein eigener Antrag des Schülers (§ 68) ist damit nicht ausgeschlossen. `es`: alle Erklärungen der Eltern vor der Entscheidung der Schule, die älteste zuerst. Es zählt die letzte Erklärung eines Erziehungsberechtigten, gleich welches.
    * @key 10009600/p60/abs1
    * @key 10009600/p60/abs2 -/
def antragLiegtVor (es : List Erklaerung) : Bool :=
  match (es.filter (·.erziehungsberechtigt)).getLast? with
  | some e => e.stellt
  | none => false

/-! ### Pflichten und Rechte (§ 61) -/

/-- § 61 Abs 3: Müssen die Eltern der Schule eine Änderung mitteilen und bis wann? `angabeFuerDieSchule`: Die Schule führt diese Angabe in ihren Akten, etwa die Adresse. Ob eine unerhebliche Änderung zu melden ist, sagt das Gesetz nicht; das Modell verlangt es nicht.
    * @key 10009600/p61/abs3 -/
def meldung (angabeFuerDieSchule erheblich : Bool) : Option Meldefrist := if angabeFuerDieSchule && erheblich then some .unverzueglich else none

/-- Worum es in der Lehrerkonferenz geht. -/
inductive Thema where
  /-- Noten einzelner Schüler, Aufsteigen und die anderen genannten Paragraphen (§ 20 Abs 6, §§ 25 und 31b). -/
  | leistungEinzelner
  /-- Dienstrecht der Lehrer. -/
  | dienstrecht
  /-- Wahl der Lehrervertreter. -/
  | lehrervertreterwahl
  | anderes
  deriving DecidableEq, Repr

/-- § 61 Abs 2 Z 1 lit d: Dürfen die Elternvertreter an der Lehrerkonferenz teilnehmen? An Schulen mit Klassenforen (Volksschule, Mittelschule, Sonderschule) nicht.
    * @key 10009600/p61/abs2/z1/litd -/
def elternvertreterBeiKonferenz (schuleMitKlassenforen : Bool) (t : Thema) : Bool := !schuleMitKlassenforen && t == .anderes

/-! ### Klassenelternberatung (§ 62) -/

/-- § 62 Abs 2 Satz 2: Muss es eine Klassenelternberatung geben? `ersteStufe`: Es ist die erste Stufe dieser Schulart.
    * @key 10009600/p62/abs2/satz2 -/
def klassenelternberatungPflicht (berufsschule ersteStufe : Bool) (schueler kinderVerlangend : Nat) : Bool :=
  (ersteStufe && !berufsschule) || decide (0 < kinderVerlangend ∧ schueler ≤ 3 * kinderVerlangend)

/-! ### Sätze -/

/-- **Ein Elternteil genügt:** Stellt eine erziehungsberechtigte Person den Antrag, liegt er vor. Ein Elternteil ohne Erziehungsrecht bewirkt nichts. -/
theorem ein_elternteil_genuegt :
    antragLiegtVor [⟨true, true⟩] = true ∧ antragLiegtVor [⟨false, true⟩] = false ∧ antragLiegtVor [] = false := by decide

/-- **Rücknahme durch den anderen:** Zieht der andere Elternteil den Antrag zurück, liegt keiner mehr vor. Hat er kein Erziehungsrecht, bleibt der Antrag aufrecht. -/
theorem antrag_zurueckgezogen :
    antragLiegtVor [⟨true, true⟩, ⟨true, false⟩] = false ∧ antragLiegtVor [⟨true, true⟩, ⟨false, false⟩] = true ∧
    antragLiegtVor [⟨true, true⟩, ⟨true, false⟩, ⟨true, true⟩] = true := by decide

/-- Bei Erziehungsberechtigten entscheidet immer die letzte Erklärung. -/
theorem letzte_erklaerung_zaehlt (es : List Erklaerung) (stellt : Bool) : antragLiegtVor (es ++ [⟨true, stellt⟩]) = stellt := by
  simp [antragLiegtVor]

/-- Erklärungen eines Elternteils ohne Erziehungsrecht ändern nie etwas. -/
theorem ohne_erziehungsrecht_wirkungslos (es : List Erklaerung) (stellt : Bool) : antragLiegtVor (es ++ [⟨false, stellt⟩]) = antragLiegtVor es := by
  simp [antragLiegtVor]

/-- **Umzug:** Eine erhebliche Änderung der Angaben müssen die Eltern der Schule unverzüglich melden. -/
theorem aenderung_melden : meldung true true = some .unverzueglich ∧ meldung true false = none ∧ meldung false true = none := by decide

/-- **Elternvertreter in der Konferenz:** im Gymnasium ja, aber nicht bei Noten, Dienstrecht und der Wahl der Lehrervertreter. In der Volksschule nie. -/
theorem elternvertreter_konferenz :
    elternvertreterBeiKonferenz false .anderes = true ∧ elternvertreterBeiKonferenz false .leistungEinzelner = false ∧
    elternvertreterBeiKonferenz false .dienstrecht = false ∧ elternvertreterBeiKonferenz false .lehrervertreterwahl = false ∧
    elternvertreterBeiKonferenz true .anderes = false := by decide

/-- **Klassenelternberatung:** in der 1. Klasse immer, später, wenn es die Eltern eines Drittels verlangen. An der Berufsschule nur auf Verlangen. -/
theorem klassenelternberatung_beispiele :
    klassenelternberatungPflicht false true 24 0 = true ∧ klassenelternberatungPflicht false false 24 8 = true ∧ klassenelternberatungPflicht false false 24 7 = false ∧
    klassenelternberatungPflicht true true 24 0 = false ∧ klassenelternberatungPflicht true false 24 8 = true ∧ klassenelternberatungPflicht false false 0 0 = false ∧
    klassenelternberatungPflicht false false 3 1 = true := by decide

end AustrianLawLean.SchUG.Eltern
