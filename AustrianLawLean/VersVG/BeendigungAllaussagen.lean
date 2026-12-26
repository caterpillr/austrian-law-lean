import AustrianLawLean.VersVG.Beendigung

/-!
# Allaussagen zu Rücktritt und Kündigung im Versicherungsvertrag (Ergänzung zu `VersVG/Beendigung.lean`)

Fassung: wie `VersVG/Beendigung.lean` (RIS, geltende Fassung am 4. Dezember 2026; § 5c VersVG `NOR40279617`, § 8 `NOR40138452`,
§ 96 `NOR12037690`; Zitate und Wortlaut im Kopf von `Beendigung`). Dieses Modul fügt **nur Sätze** hinzu und ändert keine
Definition und keine Datei außer den eigenen. `Beendigung` prüft Einzelwerte mit `decide` (ein Vertrag, vier Termine, ein Verfahren
des § 96); hier stehen Aussagen **für alle Eingaben**.

## Was bewiesen ist (Aussagen mit `∀`)

* **Der Status des Rücktritts ist für jede Eingabe genau beschrieben** (`status_ausgeschlossen_gdw`, `status_nachFagg_gdw`, `status_fristLaeuftNicht_gdw`,
  `status_rechtzeitig_gdw`, `status_verfristet_gdw`; ausgewiesen: sie entfalten die Definition `status`): ausgeschlossen heißt Großrisiko (Abs 7 Z 1); nach
  dem FAGG heißt Fernabsatz eines Verbrauchers außerhalb der Lebensversicherung (Abs 7 Z 2); die Frist läuft nicht, wenn die
  Informationen fehlen und das Recht nicht nach Abs 5 erloschen ist; rechtzeitig heißt Absendung nicht nach dem Ende der Frist von
  14 bzw. 30 Tagen ab dem späteren der beiden Tage (Vertrag, Informationen), das über freie Tage auf den nächsten Werktag rückt; verfristet nach
  diesem Ende; liegt das Ende am Karfreitag und kommt es darauf an, ist der Status `offen`.
* **Der rechnerisch letzte Tag der Frist im Modell, für jeden Beginn** (`rechtzeitig_am_letzten_tag`, `verfristet_am_tag_danach`; der zweite Satz nur, wenn das rechnerische Ende auf keinen freien Tag fällt, auch nicht auf den Karfreitag): für jeden Beginntag
  `b` und jede Fristlänge (14 oder 30 Tage) ist die Absendung bis zum Tag `b + 14` (bzw. `b + 30`) rechtzeitig, und, wenn das rechnerische Ende auf keinen freien Tag fällt, am Tag danach verfristet,
  wenn die Informationen vollständig sind, kein Erlöschen nach Abs 5 für diese Erklärung vorliegt (`erloschen … = .nein`) und keine Ausnahme nach Abs 7.
  Das gilt **nur in der Zählweise des Modells** (siehe ‚Zählweise der Rücktrittsfrist‘ unten: Beginntag nicht mitgezählt); zählt der Beginntag mit, ist der letzte Tag `b + 13` (`b + 29`).
* **Spätere Information, spätere Absendung, längere Frist** (`spaetere_information_bleibt_rechtzeitig`, `frueher_absenden_bleibt_moeglich`,
  `lebensversicherung_bleibt_rechtzeitig`): Wer die Informationen später erhält, hat nicht weniger Zeit (rechtzeitig bleibt rechtzeitig);
  wer früher absendet, behält die Möglichkeit zum Rücktritt; bei der Lebensversicherung (30 Tage) bleibt rechtzeitig, was mit 14 Tagen rechtzeitig war.
* **Abs 5 begrenzt alles, auch das offene Recht** (`moeglich_bis_erloschen`; ausgewiesen: `erloschen_gdw` und `erloschen_schlaegt_fehlende_information`, sie entfalten `erloschen` und
  die Prüfreihenfolge in `status`):
  Ist der Versicherungsschein samt Belehrung zugegangen, ist der Rücktritt höchstens bis zum Ende der Monatsfrist danach (bei Samstag, Sonntag oder Feiertag: dem nächsten Werktag; liegt es am Karfreitag, ist nur der Tag selbst sicher) sicher möglich, auch wenn weitere
  Informationen noch fehlen (Annahme des Modells: `informationenVollstaendig = none` und `scheinMitBelehrung = some …` können zugleich vorliegen). Für den
  offenen Ausgang gilt die weitere Schranke (`moeglich_nicht_nach_spaet`): Ist der Rücktritt nicht ausgeschlossen (außer beim Fernabsatz), liegt die Absendung
  nicht nach dem spätesten möglichen Ende der Monatsfrist.
* **§ 8 im Allgemeinen** (`verlaengerung_gdw`, `kuendigungsfrist_gdw`, `verzicht_gdw`: ausgewiesen, sie entfalten nur die Definition;
  `verbraucherKuendigung_gdw`, `verbraucher_termin_nicht_vor_drei_jahren`, `verbraucher_frueher_erklaert_bleibt_zulaessig`):
  Die Prüfung nach § 8 Abs 3 Satz 1 lässt zu einem Termin vor dem dritten Jahrestag für jeden Beginn weder ein ‚ja‘ noch ein ‚offen‘ zu (ersetzt die vier Beispiele
  in `verbraucher_nicht_vor_drei_jahren`; andere Kündigungsrechte sind nicht geprüft).
* **§ 96** (`kuendigungNachFall_gdw`, `kuendigungNachFall_letzter_tag`, `wirkung_versicherer_28_bis_31`; ausgewiesen: `kuendigungNachFall_gdw`, `kuendigungNachFall_tag_danach` und `terminVNZulaessig_grenze` (§ 96 Abs 2 Satz 3), sie entfalten die Definitionen):
  die Frist von einem Monat läuft für jeden Abschluss mindestens bis `plusMonate verh 1` (einschließlich); rückt dieses Ende nicht (kein Samstag, Sonntag, Feiertag oder Karfreitag), ist die Kündigung einen Tag später unzulässig; das
  rechnerische Ende der Kündigungsfrist des Versicherers (der Tag, den `fruehesteWirkungVersicherer` liefert) liegt 28 bis 31 Tage nach der Erklärung
  (`Datum.monatsfrist_laenge`). Ob die Kündigung an diesem Tag oder erst mit seinem Ablauf, also am Folgetag, wirkt, sagt § 96 Abs 2 Satz 2 nicht.

## Grenzen des Modells (Gegenbeispiele, keine Aussagen über das Gesetz)

* **Obergrenze von 102 Jahren** (`verbraucher_modellgrenze_103_jahre`): `verbraucherKuendigungZulaessig` sucht den Jahrestag nur unter den
  ersten 100 Jahrestagen ab dem dritten (`List.range 100`), also bis zum 102. Jahrestag. Der Wortlaut („jedes darauffolgenden Jahres“) kennt keine
  Obergrenze; für einen Termin ab dem 103. Jahrestag liefert das Modell ‚nein‘, bei jeder Laufzeit. Für die Praxis belanglos, für die Aussage ‚genau dann‘ aber nur bis 102 Jahre. Der Satz ist ein Gegenbeispiel zum Modell
  (ausgewiesen, kein Befund über das Gesetz).
* **Vertragsende nicht geprüft** (`verbraucher_termin_nach_vertragsende_nicht_geprueft`): Das Modell vergleicht den Termin nicht mit
  dem Ende der vereinbarten Laufzeit; ein Jahrestag nach dem Vertragsende gilt als zulässiger Termin. Das Gesetz sagt „zum Ende des dritten
  Jahres oder jedes darauffolgenden Jahres“ eines Vertrags, den der Verbraucher „für eine Dauer von mehr als drei Jahren eingegangen ist“;
  ob ein Termin nach Vertragsende noch eine Kündigung braucht, entscheidet das Gesetz nicht (Lesart: nicht modelliert).

## Rechtsprechung

Keine eigene. Die Rechtsprechung zu § 5c und § 8 VersVG steht im Kopf von `Beendigung` (OGH 7 Ob 83/26w zu § 5c Abs 5: der Monat endet nie vor den 30 Tagen der Lebensversicherung, `erloschenTag`; RS0130859 zu § 8 betrifft den
Widerruf einer Kündigung und ist nicht modelliert). Zu § 96 VersVG nennt die Abfrage vom 24. Dezember 2026 zwei Rechtssätze, keinen zum Fristende; die Sätze zu § 96 rechnen die Monatsfristen
des Wortlauts mit der allgemeinen Verschiebung nach. Die Sätze dieses Moduls sind Aussagen über das Modell, keine Rechtsprechungssätze.

## Befunde

* **Das Erlöschen nach Abs 5 schlägt im Modell die fehlenden Informationen** (Prüfreihenfolge von `status`, ausgewiesen in `erloschen_schlaegt_fehlende_information`; ein Satz über das Gesetz ist das nicht): Wer den Versicherungsschein samt
  Belehrung erhalten hat, aber noch nicht alle Informationen nach Abs 2, kann nach dem Ende der Monatsfrist ab dem Zugang nicht mehr zurücktreten;
  `ohne_belehrung_nie_verfristet` in `Beendigung` setzt deshalb ausdrücklich `erloschen r = .nein` voraus. Annahme des Modells: Schein samt Belehrung und
  die Informationen nach Abs 2 sind getrennte Eingaben, die einzeln fehlen können (`informationenVollstaendig = none` bei gesetztem `scheinMitBelehrung`);
  ob das im Gesetz so vorkommt (Abs 2 Z 1 und 4 sind Teil von Schein und Belehrung, Z 2 und 3 nicht), sagt das Modell nicht.
* **Nach § 8 Abs 3 Satz 1 (im Modell) trägt der Abs 3 nie eine Kündigung des Verbrauchers zu einem Termin vor dem dritten Jahrestag** (`verbraucher_termin_nicht_vor_drei_jahren`): gilt für jeden gültigen Beginn ab 2000. Andere Kündigungsrechte (§ 96, Sonderkündigungsrechte, Vereinbarung) sind nicht geprüft. Dass der dritte Jahrestag selbst möglich ist, zeigt nur das Beispiel (Beginn 1. 3. 2026), kein ∀-Satz.

**Zählweise der Rücktrittsfrist (Annahme):** § 5c Abs 2 sagt: „Die Frist für die Ausübung des Rücktrittsrechts beginnt mit dem Tag, an dem der Versicherungsvertrag zustande gekommen ist“. Nach § 902 Abs 1 ABGB (`NOR12018626`) ist eine Frist
„vorbehaltlich anderer Festsetzung“ so zu berechnen, dass bei einer nach Tagen bestimmten Frist der Tag nicht mitgezählt wird, in den das Ereignis fällt; ‚beginnt mit dem Tag‘ kann den Beginntag mitzählen (dann wäre der letzte Tag der 14. Tag einschließlich des
Beginntags, also `b + 13`, bei der Lebensversicherung `b + 29`). Das Modell folgt `Beendigung` (Annahme 1: Beginntag nicht mitgezählt, als Rechenregel, nicht geprüft; keine Entscheidung dazu). `rechtzeitig_am_letzten_tag` und
`verfristet_am_tag_danach` sagen also, wo der letzte Tag **im Modell** liegt, nicht, wo das Gesetz ihn setzt. Ein Ende auf einem freien Tag rückt nach `Beendigung` (Annahme 1) auf den nächsten Werktag.

**Annahmen:** Wie `Beendigung` (einschließlich: keine abweichende Vereinbarung), insbesondere die Lesart zu § 8 Abs 3: „Ende des dritten Jahres“ ist der dritte Jahrestag des Beginns. Die Erklärung einen Monat vor dem Termin ist eine zurückberechnete Frist (offen zwischen dem rechnerisch letzten Tag und dem vorangehenden Werktag); das vorwärts laufende Ende (§ 96 Abs 2 Satz 1) wird verschoben; Daten gültig und ab dem Jahr 2000, soweit eine Voraussetzung `gueltig` und `2000 ≤ jahr` im Satz steht.

## Nicht modelliert

Wie in `Beendigung`: Inhalt der Belehrung, Prämie für vorläufige Deckung, die Anwendungsfälle des Abs 7 im Einzelnen, der Rücktritt nach dem FAGG,
Sonderkündigungsrechte, Widerruf einer Kündigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5c, 8, 96 VersVG (Ergänzung zu `VersVG/Beendigung.lean`; Rechtsprechung dort) | `rechtzeitig_am_letzten_tag`, `verbraucher_termin_nicht_vor_drei_jahren`, `wirkung_versicherer_28_bis_31`

namespace AustrianLawLean.VersVG.BeendigungAllaussagen

open AVG.Fristen
open AustrianLawLean.VersVG.Beendigung
open Grundlagen.Wertung (Wertung)
open Grundlagen.Fristende (Fristkalender argKalender)

/-- Hilfstaktik: `omega` über Tageszahlen (`Tag` ist eine Abkürzung für `Nat`, die `omega` erst nach dem Auflösen sieht). -/
local macro "tag_omega" : tactic =>
  `(tactic| ((try dsimp only); (try simp only [Tag, plusMonate, Datum.toTag] at *); omega))

/-! ## Rücktritt (§ 5c) -/

/-- Ein Großrisiko ist immer ausgenommen (Abs 7 Z 1). -/
theorem grossrisiko_ausgenommen (r : Ruecktritt) (h : r.grossrisiko = true) : r.ausgenommen = true := by
  simp [Ruecktritt.ausgenommen, h]

/-- Der Status ist genau dann `ausgeschlossen`, wenn es ein Großrisiko ist (ausgewiesen: folgt aus der Reihenfolge der Prüfung in `status`). -/
theorem status_ausgeschlossen_gdw (r : Ruecktritt) (k : Fristkalender) :
    status r k = .ausgeschlossen ↔ r.grossrisiko = true := by
  unfold status statusNachFrist
  cases h1 : r.grossrisiko
  · cases h2 : r.ausgenommen <;> cases erloschen r k <;> cases beginn r <;> simp <;> split <;> simp_all <;> split at * <;> simp_all
  · simp

/-- Der Status ist genau dann `nachFagg`, wenn § 5c wegen Fernabsatzes nicht gilt und kein Großrisiko vorliegt. -/
theorem status_nachFagg_gdw (r : Ruecktritt) (k : Fristkalender) :
    status r k = .nachFagg ↔ r.grossrisiko = false ∧ r.ausgenommen = true := by
  unfold status statusNachFrist
  cases h1 : r.grossrisiko
  · cases h2 : r.ausgenommen
    · cases erloschen r k <;> cases beginn r <;> simp <;> split <;> simp_all <;> split at * <;> simp_all
    · simp
  · simp

/-- Die Frist läuft genau dann (noch) nicht, wenn keine Ausnahme nach Abs 7 vorliegt, das Erlöschen nach Abs 5 feststeht als
    nicht eingetreten und noch nicht alle Informationen erhalten sind (ausgewiesen: entfaltet die Definition `status`). -/
theorem status_fristLaeuftNicht_gdw (r : Ruecktritt) (k : Fristkalender) :
    status r k = .fristLaeuftNicht ↔
      r.ausgenommen = false ∧ erloschen r k = .nein ∧ r.informationenVollstaendig = none := by
  unfold status statusNachFrist beginn
  have hg := grossrisiko_ausgenommen r
  cases h0 : r.grossrisiko <;> cases h1 : r.ausgenommen <;> cases h2 : erloschen r k <;> cases h3 : r.informationenVollstaendig <;>
    simp_all <;> split <;> simp

/-- Rechtzeitig heißt: keine Ausnahme, nicht erloschen, Informationen erhalten und Absendung nicht nach dem Ende der Frist von 14
    (Lebensversicherung: 30) Tagen ab dem späteren der Tage Vertragsabschluss und Informationen (§ 5c Abs 1, 2, 4; ausgewiesen:
    entfaltet die Definition `status`). -/
theorem status_rechtzeitig_gdw (r : Ruecktritt) (k : Fristkalender) :
    status r k = .rechtzeitig ↔
      r.ausgenommen = false ∧ erloschen r k = .nein ∧
      ∃ d, r.informationenVollstaendig = some d ∧
        (fristEnde k (max r.zustandegekommen.toTag d.toTag + fristTage r.lebensversicherung)).rechtzeitig r.abgesendet.toTag = .ja := by
  unfold status statusNachFrist beginn
  have hg := grossrisiko_ausgenommen r
  cases h0 : r.grossrisiko <;> cases h1 : r.ausgenommen <;> cases h2 : erloschen r k <;> cases h3 : r.informationenVollstaendig <;>
    simp_all <;> split <;> simp_all

/-- Verfristet heißt: keine Ausnahme und entweder nach Abs 5 erloschen oder Informationen erhalten und die Absendung nach dem
    Ende der Frist (ausgewiesen: entfaltet die Definition `status`). -/
theorem status_verfristet_gdw (r : Ruecktritt) (k : Fristkalender) :
    status r k = .verfristet ↔
      r.ausgenommen = false ∧
      (erloschen r k = .ja ∨
        ∃ d, r.informationenVollstaendig = some d ∧
          (fristEnde k (max r.zustandegekommen.toTag d.toTag + fristTage r.lebensversicherung)).rechtzeitig r.abgesendet.toTag = .nein) := by
  unfold status statusNachFrist beginn
  have hg := grossrisiko_ausgenommen r
  cases h0 : r.grossrisiko <;> cases h1 : r.ausgenommen <;> cases h2 : erloschen r k <;> cases h3 : r.informationenVollstaendig <;>
    simp_all <;> split <;> simp_all

/-- Absendung bis zum rechnerischen letzten Tag, für jeden Beginn und jeden Kalender: Mit vollständigen Informationen, ohne Ausnahme und
    ohne Erlöschen nach Abs 5 (für die Erklärung am Tag `a`) ist die Absendung spätestens am Tag `b + n` rechtzeitig, wobei `b` der spätere
    der Tage Vertrag und Information ist und `n` 14 (30 bei Lebensversicherung). -/
theorem rechtzeitig_am_letzten_tag (r : Ruecktritt) (k : Fristkalender) (d a : Datum)
    (hd : r.informationenVollstaendig = some d) (h7 : r.ausgenommen = false)
    (he : erloschen { r with abgesendet := a } k = .nein)
    (ha : a.toTag ≤ max r.zustandegekommen.toTag d.toTag + fristTage r.lebensversicherung) :
    status { r with abgesendet := a } k = .rechtzeitig := by
  rw [status_rechtzeitig_gdw]
  exact ⟨h7, he, d, hd, Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh _ _
    (Nat.le_trans ha (Grundlagen.Fristende.ende_frueh_nie_frueher _ _ _))⟩

/-- Rückt das Ende am Tag `b + n` nicht (kein Samstag, Sonntag, Feiertag oder Karfreitag), ist die Absendung am Tag danach verfristet (gleiche Voraussetzungen, nur das
    Erlöschen nach Abs 5 muss hier nicht ausgeschlossen sein). -/
theorem verfristet_am_tag_danach (r : Ruecktritt) (k : Fristkalender) (d a : Datum)
    (hd : r.informationenVollstaendig = some d) (h7 : r.ausgenommen = false)
    (hw : fristEnde k (max r.zustandegekommen.toTag d.toTag + fristTage r.lebensversicherung)
      = .am (max r.zustandegekommen.toTag d.toTag + fristTage r.lebensversicherung))
    (ha : a.toTag = max r.zustandegekommen.toTag d.toTag + fristTage r.lebensversicherung + 1) :
    status { r with abgesendet := a } k = .verfristet := by
  rw [status_verfristet_gdw]
  refine ⟨h7, Or.inr ⟨d, hd, ?_⟩⟩
  show (fristEnde k (max r.zustandegekommen.toTag d.toTag + fristTage r.lebensversicherung)).rechtzeitig a.toTag = .nein
  rw [hw, ha]
  exact Grundlagen.Fristende.rechtzeitig_nein_wenn_spaet_lt _ _ (Nat.le_refl _) (Nat.lt_succ_self _)

/-- Beispiel zu den beiden Sätzen (Vertrag nach dem 30. September 2026, also in der Fassung ab 1. Oktober 2026): Vertrag am Montag, 5. Oktober 2026, alle Informationen am Dienstag, 13. Oktober 2026 (Beginn: der 13. Oktober): der letzte Tag der
    Frist ist im Modell Dienstag, der 27. Oktober, der Tag danach der 28. Oktober (beide Werktage, ohne freien Tag dazwischen). -/
example :
    let r : Ruecktritt :=
      { grossrisiko := false, fernabsatzVerbraucher := false, zustandegekommen := ⟨2026, 10, 5⟩, informationenVollstaendig := some ⟨2026, 10, 13⟩, abgesendet := ⟨2026, 10, 1⟩ }
    status { r with abgesendet := ⟨2026, 10, 27⟩ } = .rechtzeitig ∧ status { r with abgesendet := ⟨2026, 10, 28⟩ } = .verfristet ∧
    (⟨2026, 10, 27⟩ : Datum).toTag = max r.zustandegekommen.toTag (⟨2026, 10, 13⟩ : Datum).toTag + fristTage r.lebensversicherung :=
  ⟨by decide +kernel,
   verfristet_am_tag_danach _ argKalender ⟨2026, 10, 13⟩ ⟨2026, 10, 28⟩ rfl rfl (by decide +kernel) (by decide +kernel),
   by decide +kernel⟩

/-- Wer die Informationen später erhält, hat nicht weniger Zeit: Was mit dem früheren Informationstag rechtzeitig war, ist es auch mit dem
    späteren (sonst gleiche Eingabe). -/
theorem spaetere_information_bleibt_rechtzeitig (r : Ruecktritt) (k : Fristkalender) (d d' : Datum)
    (hd : r.informationenVollstaendig = some d) (h : d.toTag ≤ d'.toTag) (hr : status r k = .rechtzeitig) :
    status { r with informationenVollstaendig := some d' } k = .rechtzeitig := by
  rw [status_rechtzeitig_gdw] at hr ⊢
  obtain ⟨h7, he, d0, hd0, hle⟩ := hr
  rw [hd] at hd0
  cases hd0
  refine ⟨h7, he, d', rfl, ?_⟩
  have hm : max r.zustandegekommen.toTag d.toTag + fristTage r.lebensversicherung
      ≤ max r.zustandegekommen.toTag d'.toTag + fristTage r.lebensversicherung := by tag_omega
  exact Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh _ _
    (Nat.le_trans (Grundlagen.Fristende.le_frueh_of_rechtzeitig_ja _ _ hle)
      (Grundlagen.Fristende.ende_mono _ _ _ _ hm).1)

/-- Das Erlöschen nach Abs 5 steht genau dann als nicht eingetreten fest, wenn jeder zugegangene Schein samt Belehrung eine
    Monatsfrist eröffnet, die am Tag der Absendung sicher noch läuft. -/
theorem erloschen_nein_gdw (r : Ruecktritt) (k : Fristkalender) :
    erloschen r k = .nein ↔
      ∀ z, r.scheinMitBelehrung = some z →
        (fristEnde k (erloschenTag r z)).rechtzeitig r.abgesendet.toTag = .ja := by
  unfold erloschen
  cases r.scheinMitBelehrung with
  | none => simp
  | some z =>
    cases h : (fristEnde k (erloschenTag r z)).rechtzeitig r.abgesendet.toTag <;>
      simp [h, Grundlagen.Wertung.Wertung.nicht]

/-- Wer früher absendet, behält die Möglichkeit zum Rücktritt: ein möglicher Rücktritt (`rechtzeitig` oder Frist läuft nicht) bleibt möglich,
    wenn die Erklärung an einem früheren Tag abgesendet wird. -/
theorem frueher_absenden_bleibt_moeglich (r : Ruecktritt) (k : Fristkalender) (a : Datum) (h : a.toTag ≤ r.abgesendet.toTag)
    (hm : moeglich (status r k) = .ja) : moeglich (status { r with abgesendet := a } k) = .ja := by
  have frueher : ∀ e : Grundlagen.Fristende.Ende, e.rechtzeitig r.abgesendet.toTag = .ja → e.rechtzeitig a.toTag = .ja :=
    fun e he => Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh _ _
      (Nat.le_trans h (Grundlagen.Fristende.le_frueh_of_rechtzeitig_ja _ _ he))
  have key : erloschen r k = .nein → erloschen { r with abgesendet := a } k = .nein := by
    rw [erloschen_nein_gdw, erloschen_nein_gdw]
    intro hk z hz
    exact frueher _ (hk z hz)
  cases hs : status r k <;> rw [hs] at hm <;> simp [moeglich] at hm
  · rw [status_fristLaeuftNicht_gdw] at hs
    obtain ⟨h7, he, hi⟩ := hs
    have : status { r with abgesendet := a } k = .fristLaeuftNicht :=
      (status_fristLaeuftNicht_gdw _ _).2 ⟨h7, key he, hi⟩
    rw [this]; rfl
  · rw [status_rechtzeitig_gdw] at hs
    obtain ⟨h7, he, d, hd, hle⟩ := hs
    have : status { r with abgesendet := a } k = .rechtzeitig :=
      (status_rechtzeitig_gdw _ _).2 ⟨h7, key he, d, hd, frueher _ hle⟩
    rw [this]; rfl

/-- Bei der Lebensversicherung (30 statt 14 Tage) bleibt rechtzeitig, was mit 14 Tagen rechtzeitig war. -/
theorem lebensversicherung_bleibt_rechtzeitig (r : Ruecktritt) (k : Fristkalender) (hl : r.lebensversicherung = false)
    (hr : status r k = .rechtzeitig) : status { r with lebensversicherung := true } k = .rechtzeitig := by
  rw [status_rechtzeitig_gdw] at hr ⊢
  obtain ⟨h7, he, d, hd, hle⟩ := hr
  have h7' : ({ r with lebensversicherung := true } : Ruecktritt).ausgenommen = false := by
    have := grossrisiko_ausgenommen r
    cases hg : r.grossrisiko <;> simp_all [Ruecktritt.ausgenommen]
  have he' : erloschen { r with lebensversicherung := true } k = .nein := by
    rw [erloschen_nein_gdw] at he ⊢
    intro z hz
    have hz30 : erloschenTag r z ≤ erloschenTag { r with lebensversicherung := true } z := by
      show max (plusMonate z 1).toTag (z.toTag + fristTage r.lebensversicherung) ≤ max (plusMonate z 1).toTag (z.toTag + fristTage true)
      rw [hl]
      have h1 : fristTage false = 14 := rfl
      have h2 : fristTage true = 30 := rfl
      rw [h1, h2]
      exact Nat.max_le.2 ⟨Nat.le_max_left _ _, Nat.le_trans (Nat.add_le_add_left (by decide) _) (Nat.le_max_right _ _)⟩
    exact Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh _ _
      (Nat.le_trans (Grundlagen.Fristende.le_frueh_of_rechtzeitig_ja _ _ (he z hz)) (Grundlagen.Fristende.ende_mono _ _ _ _ hz30).1)
  refine ⟨h7', he', d, hd, ?_⟩
  have h14 : fristTage false = 14 := rfl
  have h30 : fristTage true = 30 := rfl
  rw [hl, h14] at hle
  have hm : max r.zustandegekommen.toTag d.toTag + 14 ≤ max r.zustandegekommen.toTag d.toTag + 30 := by tag_omega
  show (fristEnde k (max r.zustandegekommen.toTag d.toTag + fristTage true)).rechtzeitig r.abgesendet.toTag = .ja
  rw [h30]
  exact Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh _ _
    (Nat.le_trans (Grundlagen.Fristende.le_frueh_of_rechtzeitig_ja _ _ hle)
      (Grundlagen.Fristende.ende_mono _ _ _ _ hm).1)

/-- Das Erlöschen nach Abs 5: steht genau dann fest, wenn Schein samt Belehrung zugegangen ist und die Erklärung nach dem spätesten
    möglichen Ende der Monatsfrist abgesendet wurde (ausgewiesen: entfaltet die Definition `erloschen`; dass auch hier die Absendung
    zählt, ist die Lesart von `Beendigung`). -/
theorem erloschen_gdw (r : Ruecktritt) (k : Fristkalender) :
    erloschen r k = .ja ↔
      ∃ z, r.scheinMitBelehrung = some z ∧ (fristEnde k (erloschenTag r z)).spaet < r.abgesendet.toTag := by
  unfold erloschen
  cases r.scheinMitBelehrung with
  | none => simp
  | some z =>
    have hfs : (fristEnde k (erloschenTag r z)).frueh ≤ (fristEnde k (erloschenTag r z)).spaet :=
      Grundlagen.Fristende.ende_frueh_le_spaet _ _ _
    cases h : (fristEnde k (erloschenTag r z)).rechtzeitig r.abgesendet.toTag with
    | ja =>
      have := Grundlagen.Fristende.le_frueh_of_rechtzeitig_ja _ _ h
      simp [h, Grundlagen.Wertung.Wertung.nicht]
      exact Nat.le_trans this hfs
    | nein =>
      simp [h, Grundlagen.Wertung.Wertung.nicht]
      exact Grundlagen.Fristende.spaet_lt_of_rechtzeitig_nein _ _ h
    | offen =>
      simp [h, Grundlagen.Wertung.Wertung.nicht]
      refine Nat.le_of_not_lt fun hlt => ?_
      rw [Grundlagen.Fristende.rechtzeitig_nein_wenn_spaet_lt _ _ hfs hlt] at h
      cases h

/-- Steht das Erlöschen nach Abs 5 fest, ist der Rücktritt im Modell verfristet, auch wenn die Informationen nach Abs 2 noch fehlen (außer bei
    Ausschluss nach Abs 7): Das Erlöschen schlägt das offene Recht. Ausgewiesen: Der Satz folgt aus `status_verfristet_gdw`, also aus der Prüfreihenfolge in `status` (erst Abs 7, dann Abs 5, dann Abs 2);
    er sagt, wie das Modell prüft. Ergänzt `ohne_belehrung_nie_verfristet`, das `erloschen r = .nein` voraussetzt. -/
theorem erloschen_schlaegt_fehlende_information (r : Ruecktritt) (k : Fristkalender) (h7 : r.ausgenommen = false)
    (he : erloschen r k = .ja) : status r k = .verfristet := by
  rw [status_verfristet_gdw]
  exact ⟨h7, Or.inl he⟩

/-- Jeder sicher mögliche Rücktritt liegt, wenn Schein samt Belehrung zugegangen ist, nicht nach dem frühesten Ende der Monatsfrist (Abs 5). -/
theorem moeglich_bis_erloschen (r : Ruecktritt) (k : Fristkalender) (z : Datum) (hz : r.scheinMitBelehrung = some z)
    (hm : moeglich (status r k) = .ja) :
    r.abgesendet.toTag ≤ (fristEnde k (erloschenTag r z)).frueh := by
  have he : erloschen r k = .nein := by
    cases hs : status r k <;> rw [hs] at hm <;> simp [moeglich] at hm
    · exact ((status_fristLaeuftNicht_gdw _ _).1 hs).2.1
    · exact ((status_rechtzeitig_gdw _ _).1 hs).2.1
  exact Grundlagen.Fristende.le_frueh_of_rechtzeitig_ja _ _ ((erloschen_nein_gdw r k).1 he z hz)

/-- **Schranke auch für den offenen Ausgang:** Ist der Rücktritt nicht sicher ausgeschlossen (`moeglich ≠ .nein`) und gilt § 5c (nicht `nachFagg`),
    liegt die Absendung, wenn Schein samt Belehrung zugegangen ist, nicht nach dem spätesten möglichen Ende der Monatsfrist (Abs 5). -/
theorem moeglich_nicht_nach_spaet (r : Ruecktritt) (k : Fristkalender) (z : Datum) (hz : r.scheinMitBelehrung = some z)
    (hm : moeglich (status r k) ≠ .nein) (hf : status r k ≠ .nachFagg) :
    r.abgesendet.toTag ≤ (fristEnde k (erloschenTag r z)).spaet := by
  refine Nat.le_of_not_lt fun hlt => ?_
  have he : erloschen r k = .ja := (erloschen_gdw r k).2 ⟨z, hz, hlt⟩
  cases h7 : r.ausgenommen
  · exact hm (by rw [erloschen_schlaegt_fehlende_information r k h7 he]; rfl)
  · cases hg : r.grossrisiko
    · exact hf ((status_nachFagg_gdw r k).2 ⟨hg, h7⟩)
    · exact hm (by rw [(status_ausgeschlossen_gdw r k).2 hg]; rfl)

/-- Beispiel (Vertrag nach dem 30. September 2026): Schein mit Belehrung am Dienstag, 20. Oktober 2026, die Informationen fehlen noch: Am Freitag, 20. November 2026 noch möglich, am 21. November 2026 erloschen
    (Abs 5), obwohl die Frist nach Abs 2 nie zu laufen begann. Das Ende am 20. November ist ein Werktag, es rückt nicht. -/
example :
    let r : Ruecktritt :=
      { grossrisiko := false, fernabsatzVerbraucher := false, zustandegekommen := ⟨2026, 10, 5⟩, scheinMitBelehrung := some ⟨2026, 10, 20⟩, abgesendet := ⟨2026, 11, 20⟩ }
    status r = .fristLaeuftNicht ∧ status { r with abgesendet := ⟨2026, 11, 21⟩ } = .verfristet := by
  decide +kernel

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

/-- § 8 Abs 3 Satz 1: Die Kündigung des Verbrauchers ist genau dann sicher zulässig, wenn er Verbraucher ist, die Laufzeit über 36 Monate beträgt, der Termin
    einer der Jahrestage ist (der dritte bis einschließlich 102., Modellgrenze, siehe `verbraucher_modellgrenze_103_jahre`) und die Erklärung
    spätestens am vorangehenden Werktag des rechnerisch letzten Tages zugeht (ausgewiesen: entfaltet die Definition). -/
theorem verbraucherKuendigung_gdw (v : Bool) (l : Nat) (beginn termin erkl : Datum) (k : Fristkalender) :
    verbraucherKuendigungZulaessig v l beginn termin erkl k = .ja ↔
      v = true ∧ 36 < l ∧ (∃ n, n < 100 ∧ (plusMonate beginn (12 * (n + 3))).toTag = termin.toTag) ∧
        erkl.toTag ≤ Grundlagen.Fristende.vorangehenderWerktag k (letzterKuendigungstag termin).toTag := by
  have hr : (Grundlagen.Fristende.Fristfunktion.rueckwaerts.ende k (letzterKuendigungstag termin).toTag).rechtzeitig erkl.toTag = .ja ↔
      erkl.toTag ≤ Grundlagen.Fristende.vorangehenderWerktag k (letzterKuendigungstag termin).toTag := by
    constructor
    · intro h
      have := Grundlagen.Fristende.le_frueh_of_rechtzeitig_ja _ _ h
      rwa [Grundlagen.Fristende.rueckwaerts_frueh] at this
    · exact Grundlagen.Fristende.rueckwaerts_bis_vorangehendem_werktag _ _ _
  have hu : ∀ a b : Wertung, Wertung.und a b = .ja ↔ a = .ja ∧ b = .ja := by
    intro a b; cases a <;> cases b <;> simp [Wertung.und]
  have hb : ∀ b : Bool, Wertung.ofBool b = .ja ↔ b = true := by
    intro b; cases b <;> simp [Wertung.ofBool]
  unfold verbraucherKuendigungZulaessig
  rw [hu, hb, hr]
  simp only [Bool.and_eq_true, decide_eq_true_eq, List.any_eq_true, List.mem_range]
  constructor
  · rintro ⟨⟨⟨hv, hl⟩, n, hn, _, h2⟩, he⟩
    exact ⟨hv, hl, ⟨n, hn, h2⟩, he⟩
  · rintro ⟨hv, hl, ⟨n, hn, h2⟩, he⟩
    exact ⟨⟨⟨hv, hl⟩, n, hn, by omega, h2⟩, he⟩

/-- Für jeden Beginn (gültiges Datum ab 2000) ist eine nach der Prüfung des § 8 Abs 3 Satz 1 (`verbraucherKuendigungZulaessig`) nicht verneinte Kündigung des Verbrauchers nie zu einem Termin vor dem dritten Jahrestag möglich
    (andere Kündigungsrechte sind nicht geprüft): der Termin liegt nicht vor dem Ende der ersten 36 Monate. Ersetzt die vier Termine eines Vertrags in `verbraucher_nicht_vor_drei_jahren`. -/
theorem verbraucher_termin_nicht_vor_drei_jahren (v : Bool) (l : Nat) (beginn termin erkl : Datum) (k : Fristkalender)
    (hb : beginn.gueltig = true) (h2000 : 2000 ≤ beginn.jahr)
    (h : verbraucherKuendigungZulaessig v l beginn termin erkl k ≠ .nein) :
    (plusMonate beginn 36).toTag ≤ termin.toTag := by
  have hj : (v && decide (36 < l) && (List.range 100).any (fun n =>
      decide (3 ≤ n + 3) && decide ((plusMonate beginn (12 * (n + 3))).toTag = termin.toTag))) = true := by
    refine Classical.byContradiction fun hc => h ?_
    rw [Bool.not_eq_true] at hc
    unfold verbraucherKuendigungZulaessig
    rw [hc]
    cases (Grundlagen.Fristende.Fristfunktion.rueckwaerts.ende k (letzterKuendigungstag termin).toTag).rechtzeitig erkl.toTag <;> rfl
  simp only [Bool.and_eq_true, decide_eq_true_eq, List.any_eq_true, List.mem_range] at hj
  obtain ⟨_, n, _, _, hn⟩ := hj
  rw [← hn]
  exact Grundlagen.Datum.plusMonate_mono_monate beginn 36 (12 * (n + 3)) hb h2000 (by tag_omega)

/-- Wer früher erklärt, bleibt zulässig: Ist die Kündigung mit der Erklärung `e` sicher zulässig und liegt `e'` nicht nach `e`, ist sie
    es auch mit `e'`. -/
theorem verbraucher_frueher_erklaert_bleibt_zulaessig (v : Bool) (l : Nat) (beginn termin e e' : Datum) (k : Fristkalender)
    (hle : e'.toTag ≤ e.toTag) (h : verbraucherKuendigungZulaessig v l beginn termin e k = .ja) :
    verbraucherKuendigungZulaessig v l beginn termin e' k = .ja := by
  obtain ⟨hv, hl, hn, hk⟩ := (verbraucherKuendigung_gdw v l beginn termin e k).1 h
  exact (verbraucherKuendigung_gdw v l beginn termin e' k).2 ⟨hv, hl, hn, Nat.le_trans hle hk⟩

/-- Beispiel zu `verbraucher_termin_nicht_vor_drei_jahren`: Vertrag auf 5 Jahre ab 1. März 2026: Der früheste Termin ist der 1. März 2029 (36 Monate), ein Termin am 1. März 2028 wird
    abgelehnt (Beispiel in `Beendigung`), 2029 angenommen. -/
example :
    (plusMonate (⟨2026, 3, 1⟩ : Datum) 36) = ⟨2029, 3, 1⟩ ∧
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ ⟨2029, 2, 1⟩ = .ja ∧
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ ⟨2028, 2, 1⟩ = .nein := by
  decide +kernel

/-- **Modellgrenze (ausgewiesen: Gegenbeispiel zur Definition, kein Befund über das Gesetz):** Der 103. Jahrestag des Vertrags (1. März 2129 bei Beginn am 1. März 2026) gilt für einen Vertrag auf 1 300 Monate nicht als zulässiger
    Termin, der 102. (1. März 2128) schon, obwohl das Gesetz „jedes darauffolgenden Jahres“ sagt und keine Obergrenze nennt (`List.range 100` in der Definition). -/
theorem verbraucher_modellgrenze_103_jahre :
    verbraucherKuendigungZulaessig true 1300 ⟨2026, 3, 1⟩ ⟨2128, 3, 1⟩ ⟨2128, 1, 27⟩ = .ja ∧
    verbraucherKuendigungZulaessig true 1300 ⟨2026, 3, 1⟩ ⟨2129, 3, 1⟩ ⟨2129, 1, 27⟩ = .nein := by
  decide +kernel

/-- **Modellgrenze:** Das Modell vergleicht den Termin nicht mit dem Ende der Laufzeit: Bei einem Vertrag auf 60 Monate ab 1. März 2026 gilt der 1. März 2035 (nach dem
    Vertragsende 2031) als zulässiger Termin. -/
theorem verbraucher_termin_nach_vertragsende_nicht_geprueft :
    verbraucherKuendigungZulaessig true 60 ⟨2026, 3, 1⟩ ⟨2035, 3, 1⟩ ⟨2035, 1, 31⟩ = .ja := by
  decide +kernel

/-! ## Kündigung nach dem Versicherungsfall (§ 96) -/

/-- Die Kündigung ist genau dann sicher zulässig, wenn die Erklärung nicht nach dem frühesten Ende der Monatsfrist zugeht. -/
theorem kuendigungNachFall_gdw (verh erkl : Datum) (k : Fristkalender) :
    kuendigungNachFallZulaessig verh erkl k = .ja ↔ erkl.toTag ≤ (fristEnde k (plusMonate verh 1).toTag).frueh :=
  ⟨Grundlagen.Fristende.le_frueh_of_rechtzeitig_ja _ _, Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh _ _⟩

/-- Für jeden Abschluss der Verhandlungen ist die Kündigung am rechnerischen letzten Tag der Monatsfrist (`plusMonate verh 1`) noch
    zulässig, in jedem Kalender. -/
theorem kuendigungNachFall_letzter_tag (verh : Datum) (k : Fristkalender) :
    kuendigungNachFallZulaessig verh (plusMonate verh 1) k = .ja := by
  rw [kuendigungNachFall_gdw]
  exact Grundlagen.Fristende.ende_frueh_nie_frueher _ _ _

/-- Ist der rechnerische letzte Tag kein freier Tag (das Ende rückt nicht), ist die Kündigung am Tag danach nicht mehr zulässig. -/
theorem kuendigungNachFall_tag_danach (verh a : Datum) (k : Fristkalender)
    (hw : fristEnde k (plusMonate verh 1).toTag = .am (plusMonate verh 1).toTag)
    (ha : a.toTag = (plusMonate verh 1).toTag + 1) : kuendigungNachFallZulaessig verh a k = .nein := by
  unfold kuendigungNachFallZulaessig
  rw [hw, ha]
  exact Grundlagen.Fristende.rechtzeitig_nein_wenn_spaet_lt _ _ (Nat.le_refl _) (Nat.lt_succ_self _)

/-- Anwendung der beiden Sätze: Verhandlungen am 10. März 2026 abgeschlossen, der Monat endet am Freitag, 10. April 2026. -/
example :
    kuendigungNachFallZulaessig ⟨2026, 3, 10⟩ (plusMonate ⟨2026, 3, 10⟩ 1) = .ja ∧
    kuendigungNachFallZulaessig ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ = .nein :=
  ⟨kuendigungNachFall_letzter_tag _ _,
   kuendigungNachFall_tag_danach _ _ _ (by decide +kernel) (by decide +kernel)⟩

/-- § 96 Abs 2 Satz 3: Der Versicherungsnehmer kann nicht für einen späteren Zeitpunkt als den Schluss der laufenden Versicherungsperiode kündigen: Der Schluss
    selbst ist als Termin zulässig, der Tag danach nicht (ausgewiesen: entfaltet die Definition `terminVNZulaessig`; bindet die Grenze, die sonst nur ein Beispiel in `Beendigung` ohne den Grenzfall zeigt). -/
theorem terminVNZulaessig_grenze (periodenende : Tag) :
    terminVNZulaessig periodenende periodenende = true ∧ terminVNZulaessig (periodenende + 1) periodenende = false := by
  simp [terminVNZulaessig]

/-- Für jede Erklärung der Kündigung durch den Versicherer (gültiges Datum ab 2000) liegt der Tag, den `fruehesteWirkungVersicherer` liefert, 28 bis 31 Tage
    nach der Erklärung (§ 96 Abs 2 Satz 2: „Kündigungsfrist von einem Monat“; rechnerisches Ende der Frist, ohne Verschiebung). Ob die Kündigung an diesem
    Tag oder erst am Folgetag wirkt, lässt der Wortlaut offen; der Satz sagt nur, wo das rechnerische Fristende liegt. -/
theorem wirkung_versicherer_28_bis_31 (erkl : Datum) (hd : erkl.gueltig = true) (h2000 : 2000 ≤ erkl.jahr) :
    erkl.toTag + 28 ≤ fruehesteWirkungVersicherer erkl ∧ fruehesteWirkungVersicherer erkl ≤ erkl.toTag + 31 :=
  Grundlagen.Datum.monatsfrist_laenge erkl hd h2000

/-- Beispiel: Erklärung am 20. März 2026: Wirkung am 20. April 2026, 31 Tage danach; Erklärung am 31. Jänner 2027: 28. Februar 2027, 28 Tage danach (beide Grenzen). -/
example :
    fruehesteWirkungVersicherer ⟨2026, 3, 20⟩ = (⟨2026, 3, 20⟩ : Datum).toTag + 31 ∧
    fruehesteWirkungVersicherer ⟨2027, 1, 31⟩ = (⟨2027, 1, 31⟩ : Datum).toTag + 28 := by
  decide +kernel

end AustrianLawLean.VersVG.BeendigungAllaussagen
