import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.BAO.Fristen

/-!
# Kalender der freien Tage nach § 33 Abs 2 AVG aus dem Feiertagsruhegesetz 1957

Fassung: RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Feiertagsruhegesetz 1957 Art. 1 § 1
(`NOR40213432`), AVG § 33 (`NOR40254631`). Frühere Fassungen zum Vergleich: AVG § 33 (`NOR40148217`,
`NOR40095824`), Feiertagsruhegesetz 1957 Art. 1 § 1 (`NOR12094414`).

Zitate:
* **Art. 1 § 1 Abs 1 Feiertagsruhegesetz 1957:** „Als Feiertage im Sinne dieses Bundesgesetzes gelten
  folgende Tage: 1. Jänner (Neujahr), 6. Jänner (Heilige Drei Könige), Ostermontag, 1. Mai
  (Staatsfeiertag), Christi Himmelfahrt, Pfingstmontag, Fronleichnam, 15. August (Mariä Himmelfahrt),
  26. Oktober (Nationalfeiertag), 1. November (Allerheiligen), 8. Dezember (Mariä Empfängnis),
  25. Dezember (Weihnachten) und 26. Dezember (Stephanstag).“
* **§ 33 Abs 2 AVG:** „Fällt das Ende einer Frist auf einen Samstag, Sonntag, gesetzlichen Feiertag,
  Karfreitag oder 24. Dezember, so ist der nächste Tag, der nicht einer der vorgenannten Tage ist, als
  letzter Tag der Frist anzusehen.“
* **§ 33 Abs 2 AVG in der Fassung bis 28. Februar 2013** (`NOR40095824`): „Fällt das Ende einer Frist auf
  einen Samstag, Sonntag, gesetzlichen Feiertag oder den Karfreitag, so ist der nächste Werktag letzter
  Tag der Frist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zeitlicher Geltungsbereich:** § 33 Abs 2 AVG lautet seit 1. März 2013 wie oben zitiert (`NOR40148217`,
in Kraft 1. März 2013 bis 20. Juli 2023, Abs 2 wortgleich mit der geltenden Fassung). Die Fassung davor
nannte den 24. Dezember nicht. Der Kalender dieses Moduls gilt deshalb nur für Fristenden ab dem 1. März
2013. Die dreizehn Feiertage nennt Art. 1 § 1 Abs 1 des Feiertagsruhegesetzes auch in der Fassung davor
(`NOR12094414`, 26. Juli 1967 bis 21. März 2019).

## Rechtsprechung

Abfrage: `ris.py judikatur "FeiertagsruheG 1957 §1" --gericht Vwgh` (4 Treffer am 10. Dezember 2026, alle
gelesen; zwei betreffen § 33 Abs 2 AVG, beide ohne Rechtssatz, die Stellen stehen im Volltext der
Entscheidung).
* **VwGH 95/18/0497** (7. September 1995, ECLI:AT:VWGH:1995:1995180497.X00, `JWT_1995180497_19950907X00`),
  im Wortlaut: „Da der zuletzt
  genannte Tag Christi Himmelfahrt und somit gemäß § 1 Feiertagsruhegesetz ein gesetzlicher Feiertag im
  Sinne des § 33 Abs. 2 AVG war, trat im Grunde dieser Bestimmung eine Hemmung des Fristablaufes mit der
  Wirkung ein, daß der nächste Werktag, also Freitag, der 13. Mai 1994, als letzter Tag der Berufungsfrist
  zu gelten hatte.“ Die Entscheidung erging zur damaligen Fassung des § 33 Abs 2 AVG und gibt sie ohne den
  24. Dezember wieder („Samstag, Sonntag, gesetzlichen Feiertag oder den Karfreitag“).
* **VwGH 95/18/1043** (21. Dezember 1995, ECLI:AT:VWGH:1995:1995181043.X00, `JWT_1995181043_19951221X00`),
  im Wortlaut: „Gemäß § 63 Abs. 5 AVG
  begann daher die zweiwöchige Berufungsfrist am Montag, den 1. August 1994 und endete am Montag, den
  15. August 1994. Dieser Tag war gemäß § 1 des Feiertagsruhegesetzes, BGBl. Nr. 153/1957, idF 264/1967, ein
  gesetzlicher Feiertag. Gemäß § 33 Abs. 2 AVG war letzter Tag der Berufungsfrist somit der 16. August
  1994.“

Was die beiden Entscheidungen tragen und was nicht:
* Sie tragen eine Richtung: Ein Tag des § 1 Feiertagsruhegesetz ist ein gesetzlicher Feiertag im Sinn des
  § 33 Abs 2 AVG. Entschieden ist das für Christi Himmelfahrt und für den 15. August; die Übertragung auf
  die übrigen elf Tage der Liste ist **Anwendung**.
* Die Gegenrichtung ist **Lesart** dieses Moduls (Umkehrschluss): dass § 33 Abs 2 AVG keine weiteren
  gesetzlichen Feiertage meint, etwa Landesfeiertage. Abfrage dazu:
  `ris.py judikatur "AVG §33 Abs2" --suchworte "Landesfeiertag" --gericht Vwgh`, 0 Treffer am 10. Dezember
  2026; nicht gefunden heißt nicht, dass es keine Entscheidung gibt.
* Karfreitag und 24. Dezember stehen im Wortlaut des § 33 Abs 2 AVG selbst, nicht in den Entscheidungen.
* Das Modell zählt die Tage erst ab dem Jahr 2000 und kann die beiden Fälle aus 1994 nicht nachrechnen.
  `mariae_himmelfahrt_montag` rechnet dieselbe Lage im Jahr 2022 (der 1. und der 15. August sind dort wie
  1994 Montage), `christi_himmelfahrt_verschiebt` eine gleichartige im Jahr 2026; beides ist **Anwendung**,
  nicht der entschiedene Fall.

## Befunde

* **Der Beispielkalender stimmt mit dem Gesetz überein (`kalender2026_aus_gesetz`).** Die von Hand
  geschriebene Liste `AVG.Fristen.kalender2026` ist genau der Kalender, den dieses Modul für 2026 und 2027
  aus der Liste des Feiertagsruhegesetzes, dem Karfreitag und dem 24. Dezember ableitet.
* **Wann das Ergebnis von `AVG.Fristen.verschiebe` „der nächste Tag“ ist (`verschiebe_nicht_frei`,
  `verschiebe_eindeutig`, `verschiebe_grenze_egal`).** Für jeden Kalender gilt: Alle Tage zwischen dem
  rechnerischen Ende und dem Ergebnis sind frei (`verschiebe_uebersprungene_frei`, eine Umformung des
  schon vorhandenen `BAO.Fristen.verschiebe_le_werktag`). Neu ist: Liegt innerhalb der Grenze `n` ein Tag,
  der nicht frei ist, so ist das Ergebnis selbst nicht frei, es ist der einzige Tag mit diesen beiden
  Eigenschaften, und eine größere Grenze ändert es nicht mehr. Ohne diese Voraussetzung gilt das nicht:
  Mit der Grenze 2 endet die Suche ab Neujahr 2027 auf dem Sonntag (`grenze_zu_klein`).
* **Die Grenze von 14 Tagen reicht, wenn der Kalender eine Prüfung besteht (`grenze_reicht`).** Folgt in
  einem Kalender auf jeden gelisteten Tag binnen sieben Tagen ein Tag, der nicht frei ist
  (`lueckeNachJedemFreienTag`), so ist das Ergebnis von `verschiebe` mit `maxVerschiebung` nie ein Tag, den
  dieser Kalender als frei führt. Ohne die Prüfung gilt das nicht (`grenze_reicht_braucht_pruefung`). Im
  Kernel gerechnet ist die Prüfung für `kalender2026`, für den Fünfjahreskalender 2026 bis 2030
  (`grenze_reicht_2026_2030`) und für die Kalender der Beispiele (`grenze_reicht_beispielkalender`); für
  alle Jahre ist sie **nicht bewiesen** (siehe unten).
* **Tages- und Wochenfristen: Ein späteres Ereignis führt nie zu einem früheren Fristende
  (`fristEndeTage_monoton`, `fristEndeWochen_monoton`).** Folgt aus dem schon vorhandenen
  `BAO.Fristen.verschiebe_mono`. Für Monatsfristen ist das hier nicht gezeigt.
* **Fünf freie Tage hintereinander (`weihnachten_2025_fuenf_tage`).** Im Jahr 2025 ist der 24. Dezember
  ein Mittwoch: Der 24. bis 28. Dezember sind frei, ein Fristende am 24. Dezember 2025 rückt auf Montag,
  den 29. Dezember 2025. Ebenso 2029 (24. Dezember ein Montag, frei sind der 22. bis 26. Dezember).
* **Ein Kalender, der das Folgejahr nicht kennt, rechnet über den Jahreswechsel falsch
  (`kalender_ohne_folgejahr`).** Der Kalender nur für 2026 hält den 1. Jänner 2027 für einen Werktag.
  Wer `kalenderJahre` verwendet, muss alle Jahre aufnehmen, in die ein Fristende und seine Verschiebung
  fallen können.

**Annahmen:** Tageszählung und Wochentag wie in `AVG.Fristen` (Tag 0 ist der 1. Jänner 2000). Das
Osterdatum liefert `ARG.Feiertage.osterTag`; dass es ein Sonntag ist, ist dort für die Jahre 2000 bis 2060
gezeigt (`ARG.Feiertage.ostern_ist_sonntag`). Der Karfreitag ist der Tag zwei Tage vor dem Ostersonntag.
Gerechnet wird mit § 33 Abs 2 AVG und der Liste des Feiertagsruhegesetzes in der Fassung vom 10. Dezember
2026 (siehe oben den Absatz zum zeitlichen Geltungsbereich).

## Nicht modelliert

* **Kein Beweis für alle Jahre.** Dass die Prüfung `lueckeNachJedemFreienTag` für jedes Jahr gelingt
  (und damit 14 Tage immer reichen), ist nicht bewiesen. Außerhalb der Bibliothek mit `#eval` gerechnet
  (kein Beweis): Für jedes Jahr von 2000 bis 2399 besteht der Kalender aus diesem und dem folgenden Jahr
  die Prüfung, und die längste Folge freier Tage hat in diesen Jahren fünf Tage.
* **Fristenden vor dem 1. März 2013** (frühere Fassung des § 33 Abs 2 AVG ohne 24. Dezember) und Jahre vor
  2000 (dort liefert die Tageszählung keine brauchbaren Werte).
* Landesfeiertage und Feiertage nach Kollektivvertrag (sie stehen nicht in der Liste des
  Feiertagsruhegesetzes; siehe die Lesart oben), Art. 1 § 1 Abs 2 und 3 des Feiertagsruhegesetzes
  (öffentlich Bedienstete).
* Monatsfristen in den Sätzen zur Monotonie.
* Ob eine Vorschrift außerhalb des AVG dieselben Tage meint (etwa das Europäische Übereinkommen über die
  Berechnung von Fristen), entscheidet dieses Modul nicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AVG.Feiertagskalender

open AVG.Fristen
open ARG.Feiertage (osterTag feiertage)

/-! ### Der Kalender aus dem Gesetz -/

/-- Karfreitag des Jahres `j` (§ 33 Abs 2 AVG nennt ihn neben den gesetzlichen Feiertagen): der Tag zwei
    Tage vor dem Ostersonntag. -/
def karfreitag (j : Nat) : Tag := osterTag j - 2

/-- Der 24. Dezember des Jahres `j` (§ 33 Abs 2 AVG). -/
def heiligerAbend (j : Nat) : Tag := tagNr j 12 24

/-- § 33 Abs 2 AVG mit Art. 1 § 1 Abs 1 Feiertagsruhegesetz 1957: die Tage des Jahres `j`, die neben
    Samstag und Sonntag das Fristende verschieben: die dreizehn Feiertage des Feiertagsruhegesetzes, der
    Karfreitag und der 24. Dezember. Dass die Tage des Feiertagsruhegesetzes gesetzliche Feiertage im Sinn
    des § 33 Abs 2 AVG sind, stützt sich auf VwGH 95/18/0497 und 95/18/1043; dass es keine weiteren gibt,
    ist Lesart (siehe Dateikopf). Die Reihenfolge der Liste hat keine Bedeutung. -/
def freieTageJahr (j : Nat) : List Tag :=
  [ tagNr j 1 1, tagNr j 1 6, karfreitag j, osterTag j + 1, tagNr j 5 1, osterTag j + 39,
    osterTag j + 50, osterTag j + 60, tagNr j 8 15, tagNr j 10 26, tagNr j 11 1, tagNr j 12 8,
    heiligerAbend j, tagNr j 12 25, tagNr j 12 26 ]

/-- Die Tage des Jahres `j`, die nach § 33 Abs 2 AVG frei, aber keine gesetzlichen Feiertage sind:
    Karfreitag und 24. Dezember (Feld `keineFeiertage` des Kalenders). -/
def keineFeiertageJahr (j : Nat) : List Tag := [karfreitag j, heiligerAbend j]

/-- Der Kalender nach § 33 Abs 2 AVG (Fassung seit 1. März 2013) für die `n` Jahre ab dem Jahr `von`,
    gedacht für Jahre ab 2013. Außerhalb dieser Jahre kennt er nur Samstag und Sonntag (siehe
    `kalender_ohne_folgejahr`). -/
def kalenderJahre (von n : Nat) : Kalender where
  freieTage := (List.range n).flatMap fun i => freieTageJahr (von + i)
  keineFeiertage := (List.range n).flatMap fun i => keineFeiertageJahr (von + i)

/-- Ausgewiesen: Die Liste `freieTageJahr` enthält genau die dreizehn Feiertage, die
    `ARG.Feiertage.feiertage` aus § 7 Abs 2 ARG nimmt (dieselben dreizehn Tage wie in Art. 1 § 1 Abs 1
    des Feiertagsruhegesetzes 1957), den Karfreitag und den 24. Dezember, und sonst keinen Tag. -/
theorem freieTageJahr_genau (j : Nat) (t : Tag) :
    t ∈ freieTageJahr j ↔ t ∈ feiertage j ∨ t = karfreitag j ∨ t = heiligerAbend j := by
  simp only [freieTageJahr, feiertage, List.mem_cons, List.not_mem_nil, or_false]
  constructor
  · rintro (h | h | h | h | h | h | h | h | h | h | h | h | h | h | h) <;> simp [h]
  · rintro ((h | h | h | h | h | h | h | h | h | h | h | h | h) | h | h) <;> simp [h]

/-- Befund: Der von Hand geschriebene Beispielkalender `AVG.Fristen.kalender2026` ist genau der
    Kalender, den dieses Modul für die Jahre 2026 und 2027 aus dem Gesetz ableitet. -/
theorem kalender2026_aus_gesetz :
    (kalenderJahre 2026 2).freieTage = kalender2026.freieTage ∧
    (kalenderJahre 2026 2).keineFeiertage = kalender2026.keineFeiertage := by
  decide

/-! ### „Der nächste Tag“: Sätze über `verschiebe` für jeden Kalender -/

/-- Das Ergebnis liegt höchstens `n` Tage nach dem rechnerischen Ende (ausgewiesen: Die Grenze `n`
    beschränkt die Suche). -/
theorem verschiebe_hoechstens (k : Kalender) : ∀ (n t : Nat), verschiebe k n t ≤ t + n := by
  intro n
  induction n with
  | zero => intro t; simp [verschiebe]
  | succ n ih =>
    intro t
    by_cases h : frei k t = true
    · have := ih (t + 1)
      simp only [verschiebe, h, ite_true, Tag] at *
      omega
    · simp [verschiebe, h]

/-- § 33 Abs 2 AVG, „der nächste Tag“: Jeder Tag vom rechnerischen Ende bis vor das Ergebnis ist ein
    freier Tag; `verschiebe` überspringt also keinen Tag, der nicht frei ist. Ausgewiesen: Das ist die
    Umkehrung von `BAO.Fristen.verschiebe_le_werktag`, hier in der Form, die die folgenden Sätze
    brauchen. -/
theorem verschiebe_uebersprungene_frei (k : Kalender) (n t e : Nat) (h1 : t ≤ e)
    (h2 : e < verschiebe k n t) : frei k e = true := by
  cases hf : frei k e with
  | true => rfl
  | false => exact absurd h2 (Nat.not_lt.mpr (BAO.Fristen.verschiebe_le_werktag k e hf n t h1))

/-- Befund (§ 33 Abs 2 AVG, „der nicht einer der vorgenannten Tage ist“): Liegt unter den Tagen `t` bis
    `t + n` ein Tag, der nicht frei ist, so ist das Ergebnis von `verschiebe` nicht frei. -/
theorem verschiebe_nicht_frei (k : Kalender) :
    ∀ (n t i : Nat), i ≤ n → frei k (t + i) = false → frei k (verschiebe k n t) = false := by
  intro n
  induction n with
  | zero =>
    intro t i hi h
    have : i = 0 := by omega
    subst this
    simpa [verschiebe] using h
  | succ n ih =>
    intro t i hi h
    by_cases hf : frei k t = true
    · simp only [verschiebe, hf, ite_true]
      cases i with
      | zero => simp [hf] at h
      | succ i =>
        refine ih (t + 1) i (by omega) ?_
        have e : t + 1 + i = t + (i + 1) := by omega
        rw [e]; exact h
    · simp only [verschiebe, hf]
      simpa using hf

/-- Befund: Das Ergebnis von `verschiebe` ist eindeutig bestimmt: Ist `e` ein Tag ab `t`, der nicht frei
    ist, sind alle Tage von `t` bis vor `e` frei und liegt `e` innerhalb der Grenze, so ist `e` das
    Ergebnis. -/
theorem verschiebe_eindeutig (k : Kalender) (n t e : Nat) (h1 : t ≤ e) (h2 : e ≤ t + n)
    (hE : frei k e = false) (hV : ∀ x, t ≤ x → x < e → frei k x = true) :
    verschiebe k n t = e := by
  have hN : frei k (verschiebe k n t) = false := by
    refine verschiebe_nicht_frei k n t (e - t) (by omega) ?_
    have : t + (e - t) = e := by omega
    rw [this]; exact hE
  have hU := verschiebe_uebersprungene_frei k n t e h1
  have hF := verschiebe_nie_frueher k n t
  cases Nat.lt_or_ge e (verschiebe k n t) with
  | inl hlt => have := hU hlt; simp [hE] at this
  | inr hge =>
    cases Nat.lt_or_ge (verschiebe k n t) e with
    | inl hlt => have := hV _ hF hlt; simp [hN] at this
    | inr hge2 => exact Nat.le_antisymm hge hge2

/-- Befund: Die Grenze `n` in `verschiebe` dient nur der Termination: Findet die Suche mit der Grenze `n`
    einen Tag, der nicht frei ist, so liefert jede größere Grenze denselben Tag. -/
theorem verschiebe_grenze_egal (k : Kalender) (n m t : Nat) (h : n ≤ m)
    (hN : frei k (verschiebe k n t) = false) : verschiebe k m t = verschiebe k n t := by
  refine verschiebe_eindeutig k m t (verschiebe k n t) (verschiebe_nie_frueher k n t) ?_ hN ?_
  · exact Nat.le_trans (verschiebe_hoechstens k n t) (by omega)
  · intro x hx1 hx2
    exact verschiebe_uebersprungene_frei k n t x hx1 hx2

/-- Befund (§ 32 Abs 1, § 33 Abs 2 AVG): Bei einer nach Tagen bestimmten Frist führt ein späteres
    Ereignis nie zu einem früheren Fristende. Folgt aus `BAO.Fristen.verschiebe_mono`. -/
theorem fristEndeTage_monoton (k : Kalender) (e e' n : Nat) (h : e ≤ e') :
    fristEndeTage k e n ≤ fristEndeTage k e' n :=
  BAO.Fristen.verschiebe_mono k maxVerschiebung (e + n) (e' + n) (by omega)

/-- Befund (§ 32 Abs 2, § 33 Abs 2 AVG): Bei einer nach Wochen bestimmten Frist führt ein späterer Beginn
    nie zu einem früheren Fristende. Folgt aus `BAO.Fristen.verschiebe_mono`. -/
theorem fristEndeWochen_monoton (k : Kalender) (b b' n : Nat) (h : b ≤ b') :
    fristEndeWochen k b n ≤ fristEndeWochen k b' n :=
  BAO.Fristen.verschiebe_mono k maxVerschiebung (b + 7 * n) (b' + 7 * n) (by omega)

/-! ### Reicht die Grenze von 14 Tagen? -/

/-- Prüfung eines Kalenders: Auf jeden gelisteten freien Tag `f` folgt unter den sieben Tagen `f + 1` bis
    `f + 7` ein Tag, der nicht frei ist. Keine Rechtsregel, sondern die Voraussetzung, unter der die Grenze
    `maxVerschiebung` der Suche in `verschiebe` reicht (`grenze_reicht`). -/
def lueckeNachJedemFreienTag (k : Kalender) : Bool :=
  k.freieTage.all fun f => (List.range 7).any fun i => !frei k (f + 1 + i)

/-- Befund: Besteht ein Kalender die Prüfung `lueckeNachJedemFreienTag`, so ist das Ergebnis von
    `verschiebe` mit der Grenze `maxVerschiebung` nie ein Tag, den dieser Kalender als frei führt. Ob der
    Kalender alle freien Tage enthält, sagt der Satz nicht (siehe `kalender_ohne_folgejahr`). Beweis: Unter
    sieben aufeinanderfolgenden Tagen ist ein Montag; ist er frei, steht er in der Liste, und unter den
    sieben Tagen danach ist ein Tag, der nicht frei ist. -/
theorem grenze_reicht (k : Kalender) (h : lueckeNachJedemFreienTag k = true) (t : Nat) :
    frei k (verschiebe k maxVerschiebung t) = false := by
  -- Der nächste Montag ab `t`.
  have hMo : ∃ i : Nat, i < 7 ∧ wtNr (t + i) = 0 := by
    refine ⟨(7 - (t + 5) % 7) % 7, by omega, ?_⟩
    unfold wtNr
    omega
  cases hMo with
  | intro i hi =>
    have hi7 : i < 7 := hi.1
    by_cases hf : frei k (t + i) = true
    · have hL : (t + i) ∈ k.freieTage := by
        simpa [frei, hi.2] using hf
      have hA := List.all_eq_true.mp h (t + i) hL
      have hB := List.any_eq_true.mp hA
      cases hB with
      | intro i' hi' =>
        have hi'7 : i' < 7 := List.mem_range.mp hi'.1
        refine verschiebe_nicht_frei k maxVerschiebung t (i + 1 + i') ?_ ?_
        · unfold maxVerschiebung; omega
        · have e : t + (i + 1 + i') = t + i + 1 + i' := by omega
          rw [e]; simpa using hi'.2
    · refine verschiebe_nicht_frei k maxVerschiebung t i ?_ (by simpa using hf)
      unfold maxVerschiebung; omega

/-- Befund: Der Fünfjahreskalender für 2026 bis 2030 (75 gelistete Tage) und der Beispielkalender
    `AVG.Fristen.kalender2026` bestehen die Prüfung (im Kernel gerechnet). Zusammen mit `grenze_reicht`
    ist das Ergebnis von `verschiebe` in diesen beiden Kalendern nie ein Tag, den sie als frei führen. -/
theorem grenze_reicht_2026_2030 :
    lueckeNachJedemFreienTag (kalenderJahre 2026 5) = true ∧
    lueckeNachJedemFreienTag kalender2026 = true := by
  decide

/-- Die Kalender, die die Beispiele und Fragen verwenden (je ein Jahr: 2022, 2025, 2026, 2028, 2029, und
    der Zweijahreskalender 2026 und 2027), bestehen die Prüfung ebenfalls. -/
theorem grenze_reicht_beispielkalender :
    lueckeNachJedemFreienTag (kalenderJahre 2022 1) = true ∧
    lueckeNachJedemFreienTag (kalenderJahre 2025 1) = true ∧
    lueckeNachJedemFreienTag (kalenderJahre 2026 1) = true ∧
    lueckeNachJedemFreienTag (kalenderJahre 2028 1) = true ∧
    lueckeNachJedemFreienTag (kalenderJahre 2029 1) = true ∧
    lueckeNachJedemFreienTag (kalenderJahre 2026 2) = true := by
  decide

/-- Grenze der Prüfung beidseitig: Sieben hintereinander gelistete Tage bestehen sie noch (der achte Tag
    ist ein Montag und nicht gelistet), acht nicht mehr. -/
example :
    lueckeNachJedemFreienTag { freieTage := [100, 101, 102, 103, 104, 105, 106] } = true ∧
    lueckeNachJedemFreienTag { freieTage := [100, 101, 102, 103, 104, 105, 106, 107] } = false := by
  decide

/-- Befund: Die Voraussetzung von `grenze_reicht` ist nötig. In einem Kalender mit sechzehn hintereinander
    gelisteten Tagen (er besteht die Prüfung nicht) endet die Suche mit `maxVerschiebung` auf einem Tag, den
    der Kalender als frei führt. -/
theorem grenze_reicht_braucht_pruefung :
    let k : Kalender :=
      { freieTage := [100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115] }
    lueckeNachJedemFreienTag k = false ∧
    verschiebe k maxVerschiebung 100 = 114 ∧ frei k 114 = true := by
  decide

/-! ### Beispiele -/

/-- Beispiele: Karfreitag 2026 am 3. April, 2027 am 26. März, 2028 am 14. April; alle drei sind
    Freitage. -/
example :
    karfreitag 2026 = tagNr 2026 4 3 ∧ karfreitag 2027 = tagNr 2027 3 26 ∧
    karfreitag 2028 = tagNr 2028 4 14 ∧
    wtNr (karfreitag 2026) = 4 ∧ wtNr (karfreitag 2027) = 4 ∧ wtNr (karfreitag 2028) = 4 := by
  decide

/-- Befund (Anwendung von VwGH 95/18/1043 auf das Jahr 2022, in dem der 1. und der 15. August wie 1994
    Montage sind): Beginn der zweiwöchigen Frist am Montag, 1. August 2022; rechnerisches Ende am Montag,
    15. August 2022 (Mariä Himmelfahrt); letzter Tag der Frist ist Dienstag, der 16. August 2022. Grenze
    beidseitig: Beginnt die Frist am Freitag, 29. Juli 2022, endet sie am Freitag, 12. August 2022, und wird
    nicht verschoben. -/
theorem mariae_himmelfahrt_montag :
    wtNr (tagNr 2022 8 1) = 0 ∧
    fristEndeWochen (kalenderJahre 2022 1) (tagNr 2022 8 1) 2 = tagNr 2022 8 16 ∧
    fristEndeWochen (kalenderJahre 2022 1) (tagNr 2022 7 29) 2 = tagNr 2022 8 12 := by
  decide

/-- Befund (Anwendung von VwGH 95/18/0497 auf das Jahr 2026): Beginn der zweiwöchigen Frist am Donnerstag,
    30. April 2026; rechnerisches Ende am Donnerstag, 14. Mai 2026 (Christi Himmelfahrt); letzter Tag der
    Frist ist Freitag, der 15. Mai 2026. Grenze beidseitig: Beginnt die Frist einen Tag früher, endet sie
    am Mittwoch, 13. Mai 2026, und wird nicht verschoben. -/
theorem christi_himmelfahrt_verschiebt :
    fristEndeWochen (kalenderJahre 2026 1) (tagNr 2026 4 30) 2 = tagNr 2026 5 15 ∧
    fristEndeWochen (kalenderJahre 2026 1) (tagNr 2026 4 29) 2 = tagNr 2026 5 13 := by
  decide

/-- Befund: Der 24. Dezember 2025 ist ein Mittwoch. In diesem Jahr sind fünf Tage hintereinander frei
    (24., 25. und 26. Dezember, Samstag, Sonntag): Ein Fristende am 24. Dezember 2025 rückt auf Montag, den
    29. Dezember 2025. Grenze beidseitig: Ein Fristende am Dienstag, 23. Dezember 2025, bleibt. -/
theorem weihnachten_2025_fuenf_tage :
    wtNr (tagNr 2025 12 24) = 2 ∧
    verschiebe (kalenderJahre 2025 1) maxVerschiebung (tagNr 2025 12 24) = tagNr 2025 12 29 ∧
    verschiebe (kalenderJahre 2025 1) maxVerschiebung (tagNr 2025 12 23) = tagNr 2025 12 23 := by
  decide

/-- Beispiel: Auch 2029 sind fünf Tage hintereinander frei. Der 24. Dezember 2029 ist ein Montag; ein
    Fristende am Samstag, 22. Dezember 2029, rückt auf Donnerstag, den 27. Dezember 2029. -/
example :
    wtNr (tagNr 2029 12 24) = 0 ∧
    verschiebe (kalenderJahre 2029 1) maxVerschiebung (tagNr 2029 12 22) = tagNr 2029 12 27 := by
  decide

/-- Befund: Der Karfreitag verschiebt das Fristende, obwohl er kein gesetzlicher Feiertag ist: Ein
    Fristende am Karfreitag, 14. April 2028, rückt über Samstag, Ostersonntag und Ostermontag auf Dienstag,
    den 18. April 2028. Im Kalender steht der Karfreitag unter `keineFeiertage`, er ist deshalb ein
    Werktag im Sinn von `AVG.Fristen.werktagMoSa`. Grenze beidseitig: Ein Fristende am Gründonnerstag,
    13. April 2028, bleibt. -/
theorem karfreitag_2028_verschiebt :
    verschiebe (kalenderJahre 2028 1) maxVerschiebung (tagNr 2028 4 14) = tagNr 2028 4 18 ∧
    frei (kalenderJahre 2028 1) (tagNr 2028 4 14) = true ∧
    werktagMoSa (kalenderJahre 2028 1) (tagNr 2028 4 14) = true ∧
    verschiebe (kalenderJahre 2028 1) maxVerschiebung (tagNr 2028 4 13) = tagNr 2028 4 13 := by
  decide

/-- Befund: Ein Kalender, der das Folgejahr nicht enthält, rechnet über den Jahreswechsel falsch. Vier
    Wochen ab Freitag, 4. Dezember 2026, enden rechnerisch am Freitag, 1. Jänner 2027 (Neujahr). Der
    Kalender für 2026 und 2027 verschiebt richtig auf Montag, den 4. Jänner 2027; der Kalender nur für 2026
    kennt Neujahr 2027 nicht und lässt den 1. Jänner 2027 stehen. -/
theorem kalender_ohne_folgejahr :
    fristEndeWochen (kalenderJahre 2026 2) (tagNr 2026 12 4) 4 = tagNr 2027 1 4 ∧
    fristEndeWochen (kalenderJahre 2026 1) (tagNr 2026 12 4) 4 = tagNr 2027 1 1 := by
  decide

/-- Nicht-Leerheit zu `verschiebe_uebersprungene_frei`, `verschiebe_nicht_frei`, `verschiebe_eindeutig` und
    `verschiebe_grenze_egal`: Im Kalender 2026 und 2027 sind der 1., 2. und 3. Jänner 2027 frei (Neujahr,
    Samstag, Sonntag), der 4. Jänner 2027 ist es nicht, und die Grenzen 3 und 14 liefern für den 1. Jänner
    2027 denselben Tag. -/
example :
    frei (kalenderJahre 2026 2) (tagNr 2027 1 1) = true ∧
    frei (kalenderJahre 2026 2) (tagNr 2027 1 2) = true ∧
    frei (kalenderJahre 2026 2) (tagNr 2027 1 3) = true ∧
    frei (kalenderJahre 2026 2) (tagNr 2027 1 4) = false ∧
    verschiebe (kalenderJahre 2026 2) 3 (tagNr 2027 1 1) = tagNr 2027 1 4 ∧
    verschiebe (kalenderJahre 2026 2) maxVerschiebung (tagNr 2027 1 1) = tagNr 2027 1 4 := by
  decide

/-- Befund: Die Grenze 3 ist hier die kleinste, die reicht. Mit der Grenze 2 endet die Suche ab dem
    1. Jänner 2027 auf Sonntag, dem 3. Jänner 2027, einem freien Tag; die Voraussetzung von
    `verschiebe_nicht_frei` (ein nicht freier Tag innerhalb der Grenze) ist dann nicht erfüllt. -/
theorem grenze_zu_klein :
    verschiebe (kalenderJahre 2026 2) 2 (tagNr 2027 1 1) = tagNr 2027 1 3 ∧
    frei (kalenderJahre 2026 2) (tagNr 2027 1 3) = true := by
  decide

end AustrianLawLean.AVG.Feiertagskalender
