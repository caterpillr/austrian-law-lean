import AustrianLawLean.VersVG.Beendigung

/-!
# Allaussagen zu Rücktritt und Kündigung im Versicherungsvertrag (Ergänzung zu `VersVG/Beendigung.lean`)

Fassung: wie `VersVG/Beendigung.lean` (RIS, geltende Fassung am 4. Dezember 2026; § 5c VersVG `NOR40279617`, § 8 `NOR40138452`,
§ 96 `NOR12037690`; Zitate und Wortlaut im Kopf von `Beendigung`). Dieses Modul fügt **nur Sätze** hinzu und ändert keine
Definition und keine Datei außer den eigenen. `Beendigung` prüft Einzelwerte mit `decide` (ein Vertrag, vier Termine, ein Verfahren
des § 96); hier stehen Aussagen **für alle Eingaben**.

## Was bewiesen ist (Aussagen mit `∀`)

* **Der Status des Rücktritts ist für jede Eingabe genau beschrieben** (`status_ausgeschlossen_gdw`, `status_fristLaeuftNicht_gdw`,
  `status_rechtzeitig_gdw`, `status_verfristet_gdw`): ausgeschlossen heißt ausgenommen nach Abs 7; die Frist läuft nicht, wenn die
  Informationen fehlen und das Recht nicht nach Abs 5 erloschen ist; rechtzeitig heißt Absendung spätestens am 14. bzw. 30. Tag nach
  dem späteren der beiden Tage (Vertrag, Informationen); sonst verfristet.
* **Der letzte Tag der Frist, scharf für jeden Beginn** (`rechtzeitig_am_letzten_tag`, `verfristet_am_tag_danach`): für jeden Beginntag
  `b` und jede Fristlänge (14 oder 30 Tage) ist die Absendung am Tag `b + 14` (bzw. `b + 30`) rechtzeitig und am Tag danach verfristet,
  wenn die Informationen vollständig sind, kein Erlöschen nach Abs 5 für diese Erklärung vorliegt (`erloschen … = false`) und kein Ausschluss nach Abs 7.
* **Spätere Information, spätere Absendung, längere Frist** (`spaetere_information_bleibt_rechtzeitig`, `frueher_absenden_bleibt_moeglich`,
  `lebensversicherung_bleibt_rechtzeitig`): Wer die Informationen später erhält, hat nicht weniger Zeit (rechtzeitig bleibt rechtzeitig);
  wer früher absendet, behält die Möglichkeit zum Rücktritt; bei der Lebensversicherung (30 Tage) bleibt rechtzeitig, was mit 14 Tagen rechtzeitig war.
* **Abs 5 begrenzt alles, auch das offene Recht** (`erloschen_gdw`, `erloschen_schlaegt_fehlende_information`, `moeglich_bis_erloschen`):
  Ist der Versicherungsschein samt Belehrung zugegangen, ist der Rücktritt höchstens einen Monat danach möglich, auch wenn weitere
  Informationen noch fehlen (Annahme des Modells: `informationenVollstaendig = none` und `scheinMitBelehrung = some …` können zugleich vorliegen).
* **§ 8 im Allgemeinen** (`verlaengerung_gdw`, `kuendigungsfrist_gdw`, `verzicht_gdw`: ausgewiesen, sie entfalten nur die Definition;
  `verbraucherKuendigung_gdw`, `verbraucher_termin_nicht_vor_drei_jahren`, `verbraucher_frueher_erklaert_bleibt_zulaessig`):
  Eine Kündigung des Verbrauchers zu einem Termin vor dem dritten Jahrestag ist für jeden Beginn unzulässig (ersetzt die vier Beispiele
  in `verbraucher_nicht_vor_drei_jahren`).
* **§ 96** (`kuendigungNachFall_gdw`, `kuendigungNachFall_letzter_tag`, `kuendigungNachFall_tag_danach`, `wirkung_versicherer_28_bis_31`):
  die Frist von einem Monat endet für jeden Abschluss am Tag `plusMonate verh 1` (einschließlich), ein Tag später ist die Kündigung unzulässig; die Kündigung des
  Versicherers kann frühestens 28 bis 31 Tage nach der Erklärung wirken: der früheste Wirkungstag liegt so (`Datum.monatsfrist_laenge`).

## Grenzen des Modells (Gegenbeispiele, keine Aussagen über das Gesetz)

* **Obergrenze von 102 Jahren** (`verbraucher_modellgrenze_103_jahre`): `verbraucherKuendigungZulaessig` sucht den Jahrestag nur unter den
  ersten 100 Jahrestagen ab dem dritten (`List.range 100`), also bis zum 102. Jahrestag. Der Wortlaut („jedes darauffolgenden Jahres“) kennt keine
  Obergrenze; für einen Termin ab dem 103. Jahrestag liefert das Modell „unzulässig“, bei jeder Laufzeit. Für die Praxis belanglos, für die Aussage „genau dann“ aber nur bis 102 Jahre.
* **Vertragsende nicht geprüft** (`verbraucher_termin_nach_vertragsende_nicht_geprueft`): Das Modell vergleicht den Termin nicht mit
  dem Ende der vereinbarten Laufzeit; ein Jahrestag nach dem Vertragsende gilt als zulässiger Termin. Das Gesetz sagt „zum Ende des dritten
  Jahres oder jedes darauffolgenden Jahres“ eines Vertrags, den der Verbraucher „für eine Dauer von mehr als drei Jahren eingegangen ist“;
  ob ein Termin nach Vertragsende noch eine Kündigung braucht, entscheidet das Gesetz nicht (Lesart: nicht modelliert).

## Rechtsprechung

Keine eigene. Die Rechtsprechung zu § 5c und § 8 VersVG steht im Kopf von `Beendigung` (keine Treffer zu § 5c, RS0130859 zu § 8 betrifft den
Widerruf einer Kündigung und ist nicht modelliert). Die Sätze dieses Moduls sind Aussagen über das Modell, keine Rechtsprechungssätze.

## Befunde

* **Das Erlöschen nach Abs 5 schlägt die fehlenden Informationen** (`erloschen_schlaegt_fehlende_information`): Wer den Versicherungsschein samt
  Belehrung erhalten hat, aber noch nicht alle Informationen nach Abs 2, kann einen Monat nach dem Zugang nicht mehr zurücktreten;
  `ohne_belehrung_nie_verfristet` in `Beendigung` setzt deshalb ausdrücklich `erloschen r = false` voraus. Annahme des Modells: Schein samt Belehrung und
  „Informationen vollständig“ sind getrennte Eingaben, die einzeln fehlen können (`informationenVollstaendig = none` bei gesetztem `scheinMitBelehrung`);
  ob das im Gesetz so vorkommt (Abs 2 Z 1 und 4 sind Teil von Schein und Belehrung, Z 2 und 3 nicht), sagt das Modell nicht.
* **Der Verbraucher kann nie zu einem Termin vor dem dritten Jahrestag kündigen** (`verbraucher_termin_nicht_vor_drei_jahren`): gilt für jeden gültigen Beginn ab 2000. Dass der dritte Jahrestag selbst möglich ist, zeigt nur das Beispiel (Beginn 1. 3. 2026), kein ∀-Satz.

**Annahmen:** Wie `Beendigung`, insbesondere die Lesart zu § 8 Abs 3: „Ende des dritten Jahres“ ist der dritte Jahrestag des Beginns, und die Monatsfristen (Erklärung einen Monat vor dem Termin, § 96) werden rechnerisch mit `plusMonate` ohne Verschiebung gerechnet; Daten gültig und ab dem Jahr 2000, soweit eine Voraussetzung `gueltig` und `2000 ≤ jahr` im Satz steht.

## Nicht modelliert

Wie in `Beendigung`: Inhalt der Belehrung, Prämie für vorläufige Deckung, die Anwendungsfälle des Abs 7 im Einzelnen, Sonderkündigungsrechte,
Verschiebung von Fristenden nach § 903 ABGB, Widerruf einer Kündigung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VersVG.BeendigungAllaussagen

open AVG.Fristen
open AustrianLawLean.VersVG.Beendigung

/-- Hilfstaktik: `omega` über Tageszahlen (`Tag` ist eine Abkürzung für `Nat`, die `omega` erst nach dem Auflösen sieht). -/
local macro "tag_omega" : tactic =>
  `(tactic| ((try dsimp only); (try simp only [Tag, plusMonate, Datum.toTag] at *); omega))

/-! ## Rücktritt (§ 5c) -/

/-- Der Status ist genau dann `ausgeschlossen`, wenn Abs 7 greift (ausgewiesen: folgt aus der Reihenfolge der Prüfung in `status`). -/
theorem status_ausgeschlossen_gdw (r : Ruecktritt) : status r = .ausgeschlossen ↔ r.ausgenommen = true := by
  unfold status
  split
  · simp_all
  · split
    · simp_all
    · split <;> (try split) <;> simp_all

/-- Die Frist läuft genau dann (noch) nicht, wenn kein Ausschluss nach Abs 7, kein Erlöschen nach Abs 5 und noch nicht alle
    Informationen erhalten sind. -/
theorem status_fristLaeuftNicht_gdw (r : Ruecktritt) :
    status r = .fristLaeuftNicht ↔
      r.ausgenommen = false ∧ erloschen r = false ∧ r.informationenVollstaendig = none := by
  unfold status beginn
  cases h1 : r.ausgenommen <;> cases h2 : erloschen r <;> cases h3 : r.informationenVollstaendig <;>
    simp <;> split <;> simp_all

/-- Rechtzeitig heißt: nicht ausgenommen, nicht erloschen, Informationen erhalten und Absendung spätestens am 14. (Lebensversicherung:
    30.) Tag nach dem späteren der Tage Vertragsabschluss und Informationen (§ 5c Abs 1, 2, 4). -/
theorem status_rechtzeitig_gdw (r : Ruecktritt) :
    status r = .rechtzeitig ↔
      r.ausgenommen = false ∧ erloschen r = false ∧
      ∃ d, r.informationenVollstaendig = some d ∧
        r.abgesendet.toTag ≤ max r.zustandegekommen.toTag d.toTag + fristTage r.lebensversicherung := by
  unfold status beginn
  cases h1 : r.ausgenommen <;> cases h2 : erloschen r <;> cases h3 : r.informationenVollstaendig <;>
    simp

/-- Verfristet heißt: nicht ausgenommen und entweder nach Abs 5 erloschen oder Informationen erhalten und die Absendung nach dem
    letzten Tag der Frist. -/
theorem status_verfristet_gdw (r : Ruecktritt) :
    status r = .verfristet ↔
      r.ausgenommen = false ∧
      (erloschen r = true ∨
        ∃ d, r.informationenVollstaendig = some d ∧
          max r.zustandegekommen.toTag d.toTag + fristTage r.lebensversicherung < r.abgesendet.toTag) := by
  unfold status beginn
  cases h1 : r.ausgenommen <;> cases h2 : erloschen r <;> cases h3 : r.informationenVollstaendig <;>
    simp

/-- Letzter Tag der Frist, für jeden Beginn: Mit vollständigen Informationen, ohne Ausschluss und ohne Erlöschen nach Abs 5 (für die Erklärung am Tag `a`) ist die Absendung am
    Tag `b + n` rechtzeitig, wobei `b` der spätere der Tage Vertrag und Information ist und `n` 14 (30 bei Lebensversicherung). -/
theorem rechtzeitig_am_letzten_tag (r : Ruecktritt) (d a : Datum) (hd : r.informationenVollstaendig = some d)
    (h7 : r.ausgenommen = false) (he : erloschen { r with abgesendet := a } = false)
    (ha : a.toTag = max r.zustandegekommen.toTag d.toTag + fristTage r.lebensversicherung) :
    status { r with abgesendet := a } = .rechtzeitig := by
  rw [status_rechtzeitig_gdw]
  refine ⟨h7, he, d, hd, ?_⟩
  tag_omega

/-- Ein Tag nach dem letzten Tag der Frist ist die Absendung verfristet (gleiche Voraussetzungen, nur das Erlöschen nach Abs 5 muss hier nicht ausgeschlossen sein: es verfristet ebenso). -/
theorem verfristet_am_tag_danach (r : Ruecktritt) (d a : Datum) (hd : r.informationenVollstaendig = some d)
    (h7 : r.ausgenommen = false)
    (ha : a.toTag = max r.zustandegekommen.toTag d.toTag + fristTage r.lebensversicherung + 1) :
    status { r with abgesendet := a } = .verfristet := by
  rw [status_verfristet_gdw]
  refine ⟨h7, Or.inr ⟨d, hd, ?_⟩⟩
  tag_omega

/-- Beispiel zu den beiden Sätzen: Vertrag am 5. Jänner 2026, alle Informationen am 10. Jänner 2026 (Beginn: der 10. Jänner): der letzte Tag der
    Frist ist der 24. Jänner, der Tag danach der 25. Jänner (wie im Beispiel in `Beendigung`). -/
example :
    let r : Ruecktritt :=
      { zustandegekommen := ⟨2026, 1, 5⟩, informationenVollstaendig := some ⟨2026, 1, 10⟩, abgesendet := ⟨2026, 1, 1⟩ }
    status { r with abgesendet := ⟨2026, 1, 24⟩ } = .rechtzeitig ∧ status { r with abgesendet := ⟨2026, 1, 25⟩ } = .verfristet ∧
    (⟨2026, 1, 24⟩ : Datum).toTag = max r.zustandegekommen.toTag (⟨2026, 1, 10⟩ : Datum).toTag + fristTage r.lebensversicherung := by
  decide +kernel

/-- Wer die Informationen später erhält, hat nicht weniger Zeit: Was mit dem früheren Informationstag rechtzeitig war, ist es auch mit dem
    späteren (sonst gleiche Eingabe). -/
theorem spaetere_information_bleibt_rechtzeitig (r : Ruecktritt) (d d' : Datum) (hd : r.informationenVollstaendig = some d)
    (h : d.toTag ≤ d'.toTag) (hr : status r = .rechtzeitig) :
    status { r with informationenVollstaendig := some d' } = .rechtzeitig := by
  rw [status_rechtzeitig_gdw] at hr ⊢
  obtain ⟨h7, he, d0, hd0, hle⟩ := hr
  rw [hd] at hd0
  cases hd0
  refine ⟨h7, he, d', rfl, ?_⟩
  tag_omega

/-- Wer früher absendet, behält die Möglichkeit zum Rücktritt: ein möglicher Rücktritt (`rechtzeitig` oder Frist läuft nicht) bleibt möglich,
    wenn die Erklärung an einem früheren Tag abgesendet wird. -/
theorem frueher_absenden_bleibt_moeglich (r : Ruecktritt) (a : Datum) (h : a.toTag ≤ r.abgesendet.toTag)
    (hm : moeglich (status r) = true) : moeglich (status { r with abgesendet := a }) = true := by
  have key : erloschen { r with abgesendet := a } = true → erloschen r = true := by
    unfold erloschen
    cases r.scheinMitBelehrung with
    | none => simp
    | some z => simp; tag_omega
  unfold moeglich at hm ⊢
  simp only [Bool.or_eq_true, decide_eq_true_eq] at hm ⊢
  rcases hm with hm | hm
  · rw [status_rechtzeitig_gdw] at hm
    obtain ⟨h7, he, d, hd, hle⟩ := hm
    have he' : erloschen { r with abgesendet := a } = false := by
      cases h' : erloschen { r with abgesendet := a }
      · rfl
      · have := key h'; simp_all
    left
    rw [status_rechtzeitig_gdw]
    exact ⟨h7, he', d, hd, by tag_omega⟩
  · rw [status_fristLaeuftNicht_gdw] at hm
    obtain ⟨h7, he, hi⟩ := hm
    have he' : erloschen { r with abgesendet := a } = false := by
      cases h' : erloschen { r with abgesendet := a }
      · rfl
      · have := key h'; simp_all
    right
    rw [status_fristLaeuftNicht_gdw]
    exact ⟨h7, he', hi⟩

/-- Bei der Lebensversicherung (30 statt 14 Tage) bleibt rechtzeitig, was mit 14 Tagen rechtzeitig war. -/
theorem lebensversicherung_bleibt_rechtzeitig (r : Ruecktritt) (hl : r.lebensversicherung = false)
    (hr : status r = .rechtzeitig) : status { r with lebensversicherung := true } = .rechtzeitig := by
  rw [status_rechtzeitig_gdw] at hr ⊢
  obtain ⟨h7, he, d, hd, hle⟩ := hr
  refine ⟨h7, he, d, hd, ?_⟩
  have h14 : fristTage false = 14 := rfl
  have h30 : fristTage true = 30 := rfl
  rw [hl, h14] at hle
  dsimp only
  rw [h30]
  tag_omega

/-- Das Erlöschen nach Abs 5: genau dann, wenn Schein samt Belehrung zugegangen ist und die Erklärung nach Ablauf eines Monats danach
    abgesendet wurde. -/
theorem erloschen_gdw (r : Ruecktritt) :
    erloschen r = true ↔
      ∃ z, r.scheinMitBelehrung = some z ∧ (plusMonate z 1).toTag < r.abgesendet.toTag := by
  unfold erloschen
  cases r.scheinMitBelehrung <;> simp

/-- Ist das Recht nach Abs 5 erloschen, ist der Rücktritt verfristet, auch wenn die Informationen nach Abs 2 noch fehlen (außer bei
    Ausschluss nach Abs 7): Das Erlöschen schlägt das offene Recht. Ergänzt `ohne_belehrung_nie_verfristet`, das `erloschen r = false` voraussetzt. -/
theorem erloschen_schlaegt_fehlende_information (r : Ruecktritt) (h7 : r.ausgenommen = false)
    (he : erloschen r = true) : status r = .verfristet := by
  rw [status_verfristet_gdw]
  exact ⟨h7, Or.inl he⟩

/-- Jeder mögliche Rücktritt liegt, wenn Schein samt Belehrung zugegangen ist, spätestens einen Monat danach (Abs 5, für jeden Fall; die Voraussetzung `h7` ist ohnehin erfüllt, da ein Ausschluss nie „möglich“ ist, sie dient der Klarheit). -/
theorem moeglich_bis_erloschen (r : Ruecktritt) (z : Datum) (hz : r.scheinMitBelehrung = some z)
    (h7 : r.ausgenommen = false) (hm : moeglich (status r) = true) :
    r.abgesendet.toTag ≤ (plusMonate z 1).toTag := by
  by_cases he : erloschen r = true
  · have := erloschen_schlaegt_fehlende_information r h7 he
    simp [moeglich, this] at hm
  · have he' : erloschen r = false := by simpa using he
    unfold erloschen at he'
    simp only [hz, decide_eq_false_iff_not] at he'
    tag_omega

/-- Beispiel: Schein mit Belehrung am 20. Jänner 2026, die Informationen fehlen noch: Am 20. Februar 2026 noch möglich, am 21. Februar 2026 erloschen
    (Abs 5), obwohl die Frist nach Abs 2 nie zu laufen begann. -/
example :
    let r : Ruecktritt :=
      { zustandegekommen := ⟨2026, 1, 5⟩, scheinMitBelehrung := some ⟨2026, 1, 20⟩, abgesendet := ⟨2026, 2, 20⟩ }
    status r = .fristLaeuftNicht ∧ status { r with abgesendet := ⟨2026, 2, 21⟩ } = .verfristet := by
  decide

/-! ## Kündigung (§ 8) -/

/-- Die Zulässigkeitsprüfungen des § 8 Abs 1 und Abs 2 sind genau die Zahlenschranken, die die Definitionen setzen (ausgewiesen: entfalten die Definitionen; dass Abs 2 nur für dauernde Versicherung gilt, ist nicht modelliert): eine Verlängerung
    um höchstens 12 Monate, gleiche Kündigungsfristen von einem bis drei Monaten, Verzicht höchstens 24 Monate. -/
theorem verlaengerung_gdw (m : Nat) : verlaengerungZulaessig m = true ↔ m ≤ 12 := by
  simp [verlaengerungZulaessig]

/-- Siehe `verlaengerung_gdw`. -/
theorem kuendigungsfrist_gdw (a b : Nat) :
    kuendigungsfristZulaessig a b = true ↔ a = b ∧ 1 ≤ a ∧ a ≤ 3 := by
  simp only [kuendigungsfristZulaessig, Bool.and_eq_true, decide_eq_true_eq]
  tag_omega

/-- Siehe `verlaengerung_gdw`. -/
theorem verzicht_gdw (m : Nat) : verzichtZulaessig m = true ↔ m ≤ 24 := by
  simp [verzichtZulaessig]

/-- § 8 Abs 3 Satz 1: Die Kündigung des Verbrauchers ist genau dann zulässig, wenn er Verbraucher ist, die Laufzeit über 36 Monate beträgt, der Termin
    einer der Jahrestage ist (der dritte bis einschließlich 102., Modellgrenze, siehe `verbraucher_modellgrenze_103_jahre`) und die Erklärung
    mindestens einen Monat davor liegt. -/
theorem verbraucherKuendigung_gdw (v : Bool) (l : Nat) (beginn termin erkl : Datum) :
    verbraucherKuendigungZulaessig v l beginn termin erkl = true ↔
      v = true ∧ 36 < l ∧ (∃ n, n < 100 ∧ (plusMonate beginn (12 * (n + 3))).toTag = termin.toTag) ∧
        (plusMonate erkl 1).toTag ≤ termin.toTag := by
  simp only [verbraucherKuendigungZulaessig, Bool.and_eq_true, decide_eq_true_eq, List.any_eq_true, List.mem_range]
  constructor
  · rintro ⟨⟨⟨hv, hl⟩, n, hn, h1, h2⟩, he⟩
    exact ⟨hv, hl, ⟨n, hn, h2⟩, he⟩
  · rintro ⟨hv, hl, ⟨n, hn, h2⟩, he⟩
    exact ⟨⟨⟨hv, hl⟩, n, hn, by omega, h2⟩, he⟩

/-- Für jeden Beginn (gültiges Datum ab 2000) ist eine zulässige Kündigung des Verbrauchers nie zu einem Termin vor dem dritten Jahrestag möglich:
    der Termin liegt nicht vor dem Ende der ersten 36 Monate. Ersetzt die vier Termine eines Vertrags in `verbraucher_nicht_vor_drei_jahren`. -/
theorem verbraucher_termin_nicht_vor_drei_jahren (v : Bool) (l : Nat) (beginn termin erkl : Datum)
    (hb : beginn.gueltig = true) (h2000 : 2000 ≤ beginn.jahr)
    (h : verbraucherKuendigungZulaessig v l beginn termin erkl = true) :
    (plusMonate beginn 36).toTag ≤ termin.toTag := by
  obtain ⟨_, _, ⟨n, _, hn⟩, _⟩ := (verbraucherKuendigung_gdw v l beginn termin erkl).1 h
  rw [← hn]
  exact Grundlagen.Datum.plusMonate_mono_monate beginn 36 (12 * (n + 3)) hb h2000 (by tag_omega)

/-- Wer früher erklärt, bleibt zulässig: Ist die Kündigung mit der Erklärung `e` zulässig und liegt `e'` nicht nach `e` (beide gültig, ab 2000), ist sie
    auch mit `e'` zulässig. -/
theorem verbraucher_frueher_erklaert_bleibt_zulaessig (v : Bool) (l : Nat) (beginn termin e e' : Datum)
    (he : e.gueltig = true) (he' : e'.gueltig = true) (h2000 : 2000 ≤ e'.jahr) (hle : Grundlagen.Datum.le e' e = true)
    (h : verbraucherKuendigungZulaessig v l beginn termin e = true) :
    verbraucherKuendigungZulaessig v l beginn termin e' = true := by
  obtain ⟨hv, hl, hn, hk⟩ := (verbraucherKuendigung_gdw v l beginn termin e).1 h
  refine (verbraucherKuendigung_gdw v l beginn termin e').2 ⟨hv, hl, hn, ?_⟩
  have := Grundlagen.Datum.plusMonate_mono e' e 1 he' he h2000 hle
  tag_omega

/-- Beispiel zu `verbraucher_termin_nicht_vor_drei_jahren`: Vertrag auf 5 Jahre ab 1. März 2026: Der früheste Termin ist der 1. März 2029 (36 Monate), ein Termin am 1. März 2028 wird
    abgelehnt (Beispiel in `Beendigung`), 2029 angenommen. -/
example :
    (plusMonate (⟨2026, 3, 1⟩ : Datum) 36) = ⟨2029, 3, 1⟩ ∧
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ ⟨2029, 2, 1⟩ = true ∧
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ ⟨2028, 2, 1⟩ = false := by
  decide +kernel

/-- **Modellgrenze:** Der 103. Jahrestag des Vertrags (1. März 2129 bei Beginn am 1. März 2026) gilt für einen Vertrag auf 1 300 Monate nicht als zulässiger
    Termin, der 102. (1. März 2128) schon, obwohl das Gesetz „jedes darauffolgenden Jahres“ sagt und keine Obergrenze nennt (`List.range 100` in der Definition). -/
theorem verbraucher_modellgrenze_103_jahre :
    verbraucherKuendigungZulaessig true 1300 ⟨2026, 3, 1⟩ ⟨2128, 3, 1⟩ ⟨2128, 2, 1⟩ = true ∧
    verbraucherKuendigungZulaessig true 1300 ⟨2026, 3, 1⟩ ⟨2129, 3, 1⟩ ⟨2129, 2, 1⟩ = false := by
  decide +kernel

/-- **Modellgrenze:** Das Modell vergleicht den Termin nicht mit dem Ende der Laufzeit: Bei einem Vertrag auf 60 Monate ab 1. März 2026 gilt der 1. März 2035 (nach dem
    Vertragsende 2031) als zulässiger Termin. -/
theorem verbraucher_termin_nach_vertragsende_nicht_geprueft :
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2035, 3, 1⟩ ⟨2035, 2, 1⟩ = true := by
  decide +kernel

/-! ## Kündigung nach dem Versicherungsfall (§ 96) -/

/-- Die Kündigung ist genau dann zulässig, wenn die Erklärung nicht nach dem Ende der Monatsfrist liegt (ausgewiesen: entfaltet die Definition). -/
theorem kuendigungNachFall_gdw (verh erkl : Datum) :
    kuendigungNachFallZulaessig verh erkl = true ↔ erkl.toTag ≤ (plusMonate verh 1).toTag := by
  simp [kuendigungNachFallZulaessig]

/-- Für jeden Abschluss der Verhandlungen ist die Kündigung am letzten Tag der Monatsfrist (`plusMonate verh 1`) noch zulässig. -/
theorem kuendigungNachFall_letzter_tag (verh : Datum) :
    kuendigungNachFallZulaessig verh (plusMonate verh 1) = true := by
  rw [kuendigungNachFall_gdw]
  exact Nat.le_refl _

/-- Für jeden Abschluss der Verhandlungen ist die Kündigung am Tag nach dem Ende der Monatsfrist nicht mehr zulässig. -/
theorem kuendigungNachFall_tag_danach (verh a : Datum) (ha : a.toTag = (plusMonate verh 1).toTag + 1) :
    kuendigungNachFallZulaessig verh a = false := by
  cases h : kuendigungNachFallZulaessig verh a
  · rfl
  · rw [kuendigungNachFall_gdw] at h
    tag_omega

/-- Die Kündigung des Versicherers wirkt für jede Erklärung (gültiges Datum ab 2000) der früheste Wirkungstag liegt 28 bis 31 Tage danach (§ 96 Abs 2 Satz 2:
    „Kündigungsfrist von einem Monat“; rechnerisches Ende, ohne Verschiebung). -/
theorem wirkung_versicherer_28_bis_31 (erkl : Datum) (hd : erkl.gueltig = true) (h2000 : 2000 ≤ erkl.jahr) :
    erkl.toTag + 28 ≤ fruehesteWirkungVersicherer erkl ∧ fruehesteWirkungVersicherer erkl ≤ erkl.toTag + 31 :=
  Grundlagen.Datum.monatsfrist_laenge erkl hd h2000

/-- Beispiel: Erklärung am 20. März 2026: Wirkung am 20. April 2026, 31 Tage danach; Erklärung am 31. Jänner 2027: 28. Februar 2027, 28 Tage danach (beide Grenzen). -/
example :
    fruehesteWirkungVersicherer ⟨2026, 3, 20⟩ = (⟨2026, 3, 20⟩ : Datum).toTag + 31 ∧
    fruehesteWirkungVersicherer ⟨2027, 1, 31⟩ = (⟨2027, 1, 31⟩ : Datum).toTag + 28 := by
  decide +kernel

end AustrianLawLean.VersVG.BeendigungAllaussagen
