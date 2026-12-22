import AustrianLawLean.BPGG.Uebergang1993BPGG

/-!
# Allaussagen zur Überleitung 1993 (Ergänzung zu `BPGG/Uebergang1993BPGG.lean`)

Fassung: wie `BPGG/Uebergang1993BPGG.lean` (RIS, geltende Fassung vom 16. Dezember 2026, BPGG Gesetzesnummer `10008859`; §§ 38 bis 43 mit
`NOR12107033`, `NOR12107034`, `NOR12107035`, `NOR12107036`, `NOR12107037`, `NOR12110290`; die Wortlaute stehen im Kopf von `BPGG/Uebergang1993BPGG.lean`). Dieses Modul fügt
**nur Sätze** hinzu und ändert keine Definition. `BPGG/Uebergang1993BPGG.lean` prüft die Stichtagsgrenzen an einzelnen Tagen rund um den 1. Juli 1993 und beweist `anrechnung_summe`
allgemein; hier stehen Aussagen **für alle Tage, Verfahrensstände und Beträge**.

## Was bewiesen ist (Aussagen mit `∀`; Beispiele stehen bei den Sätzen und am Ende des Moduls)

* **Verfahrensstand am Stichtag für jeden Abschlusstag** (§ 43 Abs 1 Satz 1, Abs 2 Satz 1): `verfahrensstand_abgeschlossen_gdw`, `verfahrensstand_am_stichtag_gdw` und
  `verfahrensstand_nichtabgeschlossen_gdw` ordnen jeden Abschlusstag genau einem der drei Stände zu; ohne Abschluss ist das Verfahren nie abgeschlossen. Alle drei sind
  **ausgewiesen** (sie schreiben die Fallunterscheidung von `verfahrensstand` um).
* **Bisheriges Recht gilt für jeden Zeitpunkt nur vor dem Stichtag** (§ 43 Abs 2 Satz 1): `bisherige_bestimmungen_gdw` (angeordnet genau dann, wenn der Zeitpunkt vor dem
  Stichtag liegt und das Verfahren am Stichtag nicht abgeschlossen war), `bisherige_bestimmungen_ab_stichtag` (ab dem Stichtag nie angeordnet, gleich welcher Stand),
  `bisherige_bestimmungen_offen_gdw` (offen nur bei Rechtskraft am Stichtag selbst und Zeitpunkt davor).
* **§ 43 Abs 1 und Abs 2 zusammen:** Ist ein Verfahren vom Übergang nicht erfasst, ordnet auch Abs 2 für keinen Zeitpunkt etwas an
  (`nichtErfasst_ohne_materielles_recht`); ist es erfasst, gilt das bisherige materielle Recht genau für die Zeit vor dem Stichtag (`erfasst_materielles_recht_gdw`), und die
  Rechtskraft am Stichtag selbst macht beide Absätze offen (`stichtag_offen_beide`). Wo die Verfahrensvorschriften des BPGG gelten, kann die erste Entscheidung nie vor dem
  Stichtag liegen (`bpgg_verfahren_nicht_vor_stichtag`).
* **Überleitung in die Stufe 2 nur unter allen Voraussetzungen** (§ 38 Abs 1 Satz 1, § 43 Abs 2 Satz 1, Lesart ‚sinngemäß‘): `ueberleitung_stufe2_gdw` (Rechtsgrundlage nach § 3, Personenkreis
  bejaht und Rechtskraft vor dem 1. Juli 1993 oder später in einem an diesem Tag anhängigen Verfahren, dann immer mit Wirkung vom 1. Juli 1993); `ueberleitung_landesrecht_nie` (Feststehendes
  schlägt Offenes: auch bei offenem Personenkreis nicht erfasst); `ueberleitung_spaet_nicht_anhaengig` (ein erst danach eingeleitetes Verfahren ist nicht erfasst); `ueberleitung_offen_gdw`
  (Annahme: Die Leistung ist am 30. Juni 1993 noch zuerkannt); `giltAlsZuerkannt_gdw` (Stufe 2 gilt als zuerkannt genau bei erfolgter Überleitung).
* **Anrechnung nach § 39 Abs 2 für jeden Betrag:** Für Zeiträume bis einschließlich 30. Juni 1993 rechnet das Modell nichts an (`anrechnung_vor_stichtag`; § 39 Abs 2 schweigt dazu, die Null ist die Lesart des Modells); eine höhere
  Auszahlung lässt es nie steigen (`nach_anrechnung_antitone`); ohne Auszahlung bleibt es unverändert (`anrechnung_ohne_auszahlung`); für Zeiträume nach dem 30. Juni 1993 wird es genau dann null, wenn die bisherige
  Leistung das Pflegegeld erreicht (`nach_anrechnung_null_gdw_bpgg`). Die Deckelung mit dem Pflegegeld ist eine Lesart der Modelldefinition (Kopf von `BPGG/Uebergang1993BPGG.lean`, Überschuss
  der Anrechnung), keine Aussage des Satzes.
* **Beginn des höheren Pflegegeldes nach § 40 Abs 1:** Der frühestmögliche Beginn liegt nie vor dem 1. Juli 1993 und nie vor dem Tag, an dem die Voraussetzungen vorliegen
  (`erhoehung_beginn_nie_frueher`); er ist genau einer der beiden Tage (`spaeter_eq_einer`), `spaeter` ist symmetrisch (`spaeter_symmetrisch_bpgg`). Bei Antrag nach dem 31. Dezember 1993 oder ohne
  Bezug bestimmt die Norm keinen Beginn (`erhoehung_antrag_zu_spaet`, `erhoehung_ohne_bezug`).
* **Hinweis zur Art der Sätze:** Sofern nicht anders vermerkt, entfalten die Sätze zu den §§ 38 bis 43 (`bisherige_bestimmungen_*`, `erfasst_materielles_recht_gdw`, `nichtErfasst_ohne_materielles_recht`, `stichtag_offen_beide`, `ueberleitung_*`, `giltAlsZuerkannt_gdw`, `abs25_gdw`, `einstellung_gdw`, `anrechnung_*`, `erhoehung_antrag_zu_spaet`, `erhoehung_ohne_bezug`) die Fallunterscheidung der Definition für beliebige Tage und Beträge (**ausgewiesen**); sie sind keine Schlüsselsätze. Tage werden ohne Fristverschiebung verglichen (Stichtage, keine Fristen im Sinn des AVG).
* **Weitere Stichtagsnormen für jeden Tag:** `rueckersatz_altes_recht_gdw` (§ 41: bisheriges Recht genau für Bezugstage vor dem 1. Juli 1993), `einstellung_gdw` (§ 39 Abs 1),
  `anspruchsuebergang_gdw` (§ 42) und `abs25_gdw` (§ 38 Abs 1 Satz 3: Anträge bis einschließlich 30. Juni 1994).
* **Antragsfrist:** Wer bis zum Stichtag der Norm antragt, ist in jedem Verfahrensrecht rechtzeitig (`antrag_bis_ende_rechtzeitig`); im ASVG-Zweig ist danach für jeden Kalender
  offen (`asvg_antrag_nach_ende_offen`).

## Rechtsprechung

Keine eigene. Die Sätze sind Aussagen über das Modell (Tage und Beträge), keine Rechtsprechungssätze; zu den Rechtssätzen siehe den Kopf von
`BPGG/Uebergang1993BPGG.lean`.

## Befunde

Alle Befunde gelten für das Modell und seine Annahmen aus `BPGG/Uebergang1993BPGG.lean` (Tage sind Eingaben, Rechtskraft am Stichtag selbst ist eine offene Lesart); sie sagen nichts
über Fälle außerhalb der Bausteine.

* **Die Rechtskraft am 1. Juli 1993 selbst lässt für jeden Zeitpunkt davor das materielle Recht offen** (`stichtag_offen_beide`, `bisherige_bestimmungen_offen_gdw`): Das Modell entscheidet die Lesart
  ‚am 1. Juli 1993 noch nicht abgeschlossen‘ nicht; bei `bisherigeBestimmungen` tritt `offen` in keinem anderen Fall auf (das Verfahrensrecht ist hier für beliebige erste Entscheidung offen, auch für Eingaben, die § 43 Abs 1 Satz 2 anders regeln könnte). Der Unterschied zwischen den Lesarten ist ein
  Satz des Moduls (`rechtskraft_am_stichtag_offen` in `BPGG/Uebergang1993BPGG.lean`: ein Tag später angeordnet, ein Tag früher nicht angeordnet).
* **Feststehendes schlägt Offenes beim Landesrecht** (`ueberleitung_landesrecht_nie`): Ist die Leistung ausschließlich landesrechtlich, ist sie nicht übergeleitet, auch wenn die
  Zugehörigkeit zum Personenkreis offen ist (‚nicht erfasst‘, nicht ‚verneint‘). Für eine spätere Rechtskraft gilt das nicht: Dort entscheidet über die Lesart ‚sinngemäß‘ (§ 43 Abs 2
  Satz 1) die Anhängigkeit am 1. Juli 1993.
* **Mehr bisherige Leistung bringt nie mehr Pflegegeld** (`nach_anrechnung_antitone`); für Zeiträume bis 30. Juni 1993 rechnet das Modell nichts an (`anrechnung_vor_stichtag`, Lesart). Annahme: Das
  Modell deckelt die Anrechnung mit dem Pflegegeld; der Satz selbst nennt keine Obergrenze; ein Satz über eine andere Lesart fehlt.
* **Das höhere Pflegegeld nach § 40 Abs 1 kann frühestens ab dem 1. Juli 1993 beginnen** (`erhoehung_beginn_nie_frueher`), gleich wann die Voraussetzungen vorlagen. Das Ergebnis ist der frühestmögliche Beginn, kein Anspruch.

## Nicht modelliert

* Alles, was in `BPGG/Uebergang1993BPGG.lean` unter »Nicht modelliert« steht (§ 38 Abs 2, die Normen des § 3 in der bis 30. Juni 1993 geltenden Fassung, die übrigen Übergangsbestimmungen §§ 44 bis 48g).
* § 38 Abs 2 in der sinngemäßen Geltung nach § 43 Abs 2 Satz 1 (NOR12110290); `ueberleitung` bildet nur die sinngemäße Geltung von § 38 Abs 1 erster Satz ab (Lesart im Kopf von `BPGG/Uebergang1993BPGG.lean`).
* Ob die Überleitung auch ohne Bescheid wirkt, ob ‚kann‘ in § 40 Abs 1 ein Ermessen meint, und der Überschuss der Anrechnung; das Modell lässt es offen (siehe oben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38 bis 43 BPGG (Allaussagen zu `BPGG/Uebergang1993BPGG.lean`) | `bpgg_verfahren_nicht_vor_stichtag`, `erhoehung_beginn_nie_frueher`, `antrag_bis_ende_rechtzeitig`

namespace AustrianLawLean.BPGG.Uebergang1993BPGGAllaussagen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BPGG.Uebergang1993BPGG

/-! ## Hilfssätze über die Ordnung der Tage (ohne Voraussetzung an die Gültigkeit) -/

/-- Hilfssatz: Die strenge Ordnung ist irreflexiv. -/
private theorem lt_irrefl' (a : Datum) : Datum.lt a a = false := by
  simp [Datum.lt]

/-- Hilfssatz: Aus ‚vor‘ folgt ‚nicht nach‘. -/
private theorem le_of_lt' (a b : Datum) (h : Datum.lt a b = true) : Datum.le a b = true := by
  simp only [Datum.lt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h ⊢
  omega

/-- Hilfssatz: `le` ist reflexiv. -/
private theorem le_refl' (a : Datum) : Datum.le a a = true := by
  simp [Datum.le]

/-! ## § 43: Verfahrensstand und bisheriges Recht -/

/-- **Verfahrensstand für jeden Abschlusstag (ausgewiesen):** Vor dem Stichtag abgeschlossen ist genau ein Verfahren mit einem Abschluss vor dem Stichtag. -/
theorem verfahrensstand_abgeschlossen_gdw (st : Datum) (ab : Option Datum) :
    verfahrensstand st ab = .abgeschlossenVorStichtag ↔ ∃ a, ab = some a ∧ Datum.lt a st = true := by
  cases ab with
  | none => simp [verfahrensstand]
  | some a =>
    by_cases h2 : a = st
    · subst h2; simp [verfahrensstand, lt_irrefl']
    · by_cases h1 : Datum.lt a st = true <;> simp [verfahrensstand, h1, h2]

/-- **Verfahrensstand am Stichtag selbst (ausgewiesen):** Die Lesart bleibt offen genau dann, wenn die Rechtskraft auf den Stichtag fällt. -/
theorem verfahrensstand_am_stichtag_gdw (st : Datum) (ab : Option Datum) :
    verfahrensstand st ab = .amStichtagOffen ↔ ab = some st := by
  cases ab with
  | none => simp [verfahrensstand]
  | some a =>
    by_cases h2 : a = st
    · subst h2; simp [verfahrensstand, lt_irrefl']
    · by_cases h1 : Datum.lt a st = true <;> simp [verfahrensstand, h1, h2]

/-- **Nicht abgeschlossen (ausgewiesen):** Ohne Abschluss oder mit einem Abschluss, der weder vor noch auf dem Stichtag liegt. -/
theorem verfahrensstand_nichtabgeschlossen_gdw (st : Datum) (ab : Option Datum) :
    verfahrensstand st ab = .nichtAbgeschlossen ↔ ab = none ∨ ∃ a, ab = some a ∧ Datum.lt a st = false ∧ a ≠ st := by
  cases ab with
  | none => simp [verfahrensstand]
  | some a =>
    by_cases h2 : a = st
    · subst h2; simp [verfahrensstand, lt_irrefl']
    · by_cases h1 : Datum.lt a st = true <;> simp [verfahrensstand, h1, h2]

/-- **Bisheriges Recht (§ 43 Abs 2 Satz 1) für jeden Zeitpunkt und jeden Abschlusstag:** Angeordnet genau dann, wenn der Zeitpunkt vor dem Stichtag liegt und
das Verfahren am Stichtag nicht abgeschlossen war (kein Abschluss, oder ein Abschluss nach dem Stichtag). -/
theorem bisherige_bestimmungen_gdw (st : Datum) (ab : Option Datum) (z : Datum) :
    bisherigeBestimmungen st ab z = .angeordnet ↔
      Datum.lt z st = true ∧ (ab = none ∨ ∃ a, ab = some a ∧ Datum.lt a st = false ∧ a ≠ st) := by
  have h := verfahrensstand_nichtabgeschlossen_gdw st ab
  unfold bisherigeBestimmungen
  by_cases hz : Datum.lt z st = true
  · simp only [hz, ite_true, true_and]
    rw [← h]
    cases hv : verfahrensstand st ab <;> simp
  · have hz' : Datum.lt z st = false := by simpa using hz
    simp [hz']

/-- **Ab dem Stichtag ordnet § 43 Abs 2 nie das bisherige Recht an**, gleich welcher Verfahrensstand: Für jeden Zeitpunkt, der nicht vor dem Stichtag liegt, ist
`nichtAngeordnet` das Ergebnis (nicht ‚verneint‘: dort gilt das neue Recht nach den allgemeinen Regeln). -/
theorem bisherige_bestimmungen_ab_stichtag (st : Datum) (ab : Option Datum) (z : Datum) (h : Datum.lt z st = false) :
    bisherigeBestimmungen st ab z = .nichtAngeordnet := by
  simp [bisherigeBestimmungen, h]

/-- **Offen nur bei Rechtskraft am Stichtag selbst:** Das Ergebnis `offen` tritt genau dann auf, wenn der Zeitpunkt vor dem Stichtag liegt und der Abschluss auf den Stichtag fällt. -/
theorem bisherige_bestimmungen_offen_gdw (st : Datum) (ab : Option Datum) (z : Datum) :
    bisherigeBestimmungen st ab z = .offen ↔ Datum.lt z st = true ∧ ab = some st := by
  have h := verfahrensstand_am_stichtag_gdw st ab
  unfold bisherigeBestimmungen
  by_cases hz : Datum.lt z st = true
  · simp only [hz, ite_true, true_and]
    rw [← h]
    cases hv : verfahrensstand st ab <;> simp
  · have hz' : Datum.lt z st = false := by simpa using hz
    simp [hz']

/-- **Beispiel zu `bisherige_bestimmungen_gdw` und `bisherige_bestimmungen_offen_gdw`:** Für den 30. Juni 1993 gilt bei laufendem Verfahren das bisherige Recht, bei Rechtskraft am
1. Juli 1993 offen, bei Rechtskraft am 30. Juni 1993 nichts angeordnet. -/
example :
    bisherigeBestimmungen beginnNeuesRecht none letzterTagAltesRecht = .angeordnet ∧
    bisherigeBestimmungen beginnNeuesRecht (some beginnNeuesRecht) letzterTagAltesRecht = .offen ∧
    bisherigeBestimmungen beginnNeuesRecht (some letzterTagAltesRecht) letzterTagAltesRecht = .nichtAngeordnet := by
  decide

/-- **§ 43 Abs 1 und Abs 2 zusammen, nicht erfasst:** Ist das Verfahren nach Abs 1 vom Übergang nicht erfasst (vor dem 1. Juli 1993 abgeschlossen), ordnet Abs 2 für keinen
Zeitpunkt das bisherige Recht an. -/
theorem nichtErfasst_ohne_materielles_recht (ab ee : Option Datum) (h : verfahrensrecht ab ee = .nichtErfasst) (z : Datum) :
    materiellesRecht1993 ab z = .nichtAngeordnet := by
  have hv : verfahrensstand beginnNeuesRecht ab = .abgeschlossenVorStichtag := by
    unfold verfahrensrecht at h
    cases hs : verfahrensstand beginnNeuesRecht ab <;> simp [hs] at h ⊢
    cases ee <;> simp at h
    split at h <;> simp at h
  unfold materiellesRecht1993 bisherigeBestimmungen
  simp [hv]

/-- **§ 43 Abs 1 und Abs 2 zusammen, erfasst:** Gelten die bisherigen Verfahrensvorschriften oder die des BPGG (Abs 1), dann ordnet Abs 2 das bisherige materielle Recht genau
für die Zeit vor dem 1. Juli 1993 an. -/
theorem erfasst_materielles_recht_gdw (ab ee : Option Datum) (h : verfahrensrecht ab ee = .bisherige ∨ verfahrensrecht ab ee = .bpgg) (z : Datum) :
    materiellesRecht1993 ab z = .angeordnet ↔ Datum.lt z beginnNeuesRecht = true := by
  have hv : verfahrensstand beginnNeuesRecht ab = .nichtAbgeschlossen := by
    unfold verfahrensrecht at h
    cases hs : verfahrensstand beginnNeuesRecht ab with
    | nichtAbgeschlossen => rfl
    | abgeschlossenVorStichtag => simp [hs] at h
    | amStichtagOffen => simp [hs] at h
  unfold materiellesRecht1993 bisherigeBestimmungen
  by_cases hz : Datum.lt z beginnNeuesRecht = true <;> simp [hz, hv]

/-- **Rechtskraft am 1. Juli 1993 macht beide Absätze offen (für beliebige erste Entscheidung, auch eine, die Abs 1 Satz 2 anders ordnen könnte):** Fällt die Rechtskraft auf den 1. Juli 1993, ist das anzuwendende Verfahrensrecht (Abs 1) offen und für jeden Zeitpunkt vor dem
Stichtag auch das materielle Recht (Abs 2). -/
theorem stichtag_offen_beide (ee : Option Datum) (z : Datum) (hz : Datum.lt z beginnNeuesRecht = true) :
    verfahrensrecht (some beginnNeuesRecht) ee = .offen ∧ materiellesRecht1993 (some beginnNeuesRecht) z = .offen := by
  have hv : verfahrensstand beginnNeuesRecht (some beginnNeuesRecht) = .amStichtagOffen :=
    (verfahrensstand_am_stichtag_gdw _ _).2 rfl
  refine ⟨?_, ?_⟩
  · unfold verfahrensrecht; simp [hv]
  · unfold materiellesRecht1993 bisherigeBestimmungen; simp [hv, hz]

/-- **Die Verfahrensvorschriften des BPGG gelten nie für eine Erstentscheidung vor dem Stichtag:** Wer nach dem Abs 1 Satz 2 das BPGG-Verfahren erhält und eine erste
Entscheidung hat, dessen Entscheidung liegt nicht vor dem 1. Juli 1993. -/
theorem bpgg_verfahren_nicht_vor_stichtag (ab : Option Datum) (e : Datum) (h : verfahrensrecht ab (some e) = .bpgg) :
    Datum.lt e beginnNeuesRecht = false := by
  unfold verfahrensrecht at h
  cases hs : verfahrensstand beginnNeuesRecht ab <;> simp [hs] at h
  by_cases he : Datum.lt e beginnNeuesRecht = true
  · simp [he] at h
  · simpa using he

/-- **Beispiel zu `bpgg_verfahren_nicht_vor_stichtag`:** Eine Erstentscheidung am 1. Juli 1993 in einem laufenden Verfahren führt zum BPGG-Verfahren, am 30. Juni 1993 zu den bisherigen
Vorschriften. -/
example :
    verfahrensrecht none (some ⟨1993, 7, 1⟩) = .bpgg ∧ verfahrensrecht none (some ⟨1993, 6, 30⟩) = .bisherige := by
  decide

/-! ## § 38: Überleitung in die Stufe 2 -/

/-- **Überleitung genau unter allen Voraussetzungen (§ 38 Abs 1 Satz 1, § 43 Abs 2 Satz 1, Lesart ‚sinngemäß‘):** Die Stufe 2 mit Wirkung von einem Tag `t` gibt es genau dann, wenn
die Leistung auf den Normen des § 3 beruht, der Personenkreis bejaht ist, die Zuerkennung vor dem 1. Juli 1993 rechtskräftig wurde oder danach in einem an diesem Tag anhängigen
Verfahren, und dann ist `t` der 1. Juli 1993. -/
theorem ueberleitung_stufe2_gdw (l : Altleistung) (t : Datum) :
    ueberleitung l = .stufe2Ab t ↔
      t = beginnNeuesRecht ∧ l.grundlage = .normenDesParagraph3 ∧ l.zaehltZumPersonenkreis = .ja ∧
        (Datum.lt l.rechtskraeftigAm beginnNeuesRecht = true ∨
          (Datum.lt l.rechtskraeftigAm beginnNeuesRecht = false ∧ l.rechtskraeftigAm ≠ beginnNeuesRecht ∧ l.anhaengigAm1Juli = some true)) := by
  obtain ⟨g, r, z, h⟩ := l
  by_cases h2 : r = beginnNeuesRecht
  · subst h2
    cases g <;> cases z <;> simp [ueberleitung, verfahrensstand, lt_irrefl', offenWenn]
  by_cases h1 : Datum.lt r beginnNeuesRecht = true
  · cases g <;> cases z <;> simp [ueberleitung, verfahrensstand, h1, stufe2Nach, eq_comm (a := t)]
  · rw [Bool.not_eq_true] at h1
    cases g <;> cases z <;> rcases h with _ | _ | _ <;> simp [ueberleitung, verfahrensstand, h1, h2, stufe2Nach, offenWenn, eq_comm (a := t)]

/-- **Landesrecht ist nie übergeleitet, auch bei offenem Personenkreis (Feststehendes schlägt Offenes):** Ist die Leistung ausschließlich landesrechtlich, ist
‚nicht erfasst‘ das Ergebnis, ohne Rücksicht auf Rechtskraft, Personenkreis und Anhängigkeit (RS0106706, RS0106367 stehen im Kopf von `BPGG/Uebergang1993BPGG.lean`). -/
theorem ueberleitung_landesrecht_nie (r : Datum) (z : Wertung) (h : Option Bool) :
    ueberleitung ⟨.ausschliesslichLandesrecht, r, z, h⟩ = .nichtErfasst := by
  simp [ueberleitung]

/-- **Rechtskraft nach dem 1. Juli 1993 in einem an diesem Tag nicht anhängigen Verfahren:** nicht erfasst, gleich welcher Personenkreis. -/
theorem ueberleitung_spaet_nicht_anhaengig (g : Rechtsgrundlage) (r : Datum) (z : Wertung) (h1 : Datum.lt r beginnNeuesRecht = false)
    (h2 : r ≠ beginnNeuesRecht) : ueberleitung ⟨g, r, z, some false⟩ = .nichtErfasst := by
  cases g <;> simp [ueberleitung, verfahrensstand, h1, h2]

/-- **Offen genau dann, wenn etwas Ungeklärtes entscheidet:** Die Rechtsgrundlage nach § 3 liegt vor, der Personenkreis ist nicht verneint, und entweder ist er bei Rechtskraft vor dem
1. Juli 1993 offen, oder die Rechtskraft fällt auf den 1. Juli 1993, oder bei späterer Rechtskraft ist die Anhängigkeit unbekannt oder das Verfahren anhängig und der Personenkreis offen. -/
theorem ueberleitung_offen_gdw (l : Altleistung) :
    ueberleitung l = .offen ↔
      l.grundlage = .normenDesParagraph3 ∧ l.zaehltZumPersonenkreis ≠ .nein ∧
        (l.rechtskraeftigAm = beginnNeuesRecht ∨
          (Datum.lt l.rechtskraeftigAm beginnNeuesRecht = true ∧ l.zaehltZumPersonenkreis = .offen) ∨
          (Datum.lt l.rechtskraeftigAm beginnNeuesRecht = false ∧
            (l.anhaengigAm1Juli = none ∨ (l.anhaengigAm1Juli = some true ∧ l.zaehltZumPersonenkreis = .offen)))) := by
  obtain ⟨g, r, z, h⟩ := l
  by_cases h2 : r = beginnNeuesRecht
  · subst h2
    cases g <;> cases z <;> simp [ueberleitung, verfahrensstand, lt_irrefl', offenWenn]
  by_cases h1 : Datum.lt r beginnNeuesRecht = true
  · cases g <;> cases z <;> simp [ueberleitung, verfahrensstand, h1, h2, stufe2Nach]
  · rw [Bool.not_eq_true] at h1
    cases g <;> cases z <;> rcases h with _ | _ | _ <;> simp [ueberleitung, verfahrensstand, h1, h2, stufe2Nach, offenWenn]

/-- **Stufe 2 gilt als zuerkannt genau bei erfolgter Überleitung (§ 38 Abs 1 Satz 2):** Für jede Leistung gilt die Fiktion genau dann, wenn die Überleitung eintritt; bei
`nichtErfasst` und `offen` gilt nichts als zuerkannt (`none`, nicht ‚keine Stufe‘). -/
theorem giltAlsZuerkannt_gdw (l : Altleistung) :
    giltAlsZuerkannt (ueberleitung l) = some .s2 ↔ ueberleitung l = .stufe2Ab beginnNeuesRecht := by
  cases h : ueberleitung l with
  | stufe2Ab t =>
    have := (ueberleitung_stufe2_gdw l t).1 h
    simp [giltAlsZuerkannt, this.1]
  | nichtErfasst => simp [giltAlsZuerkannt]
  | offen => simp [giltAlsZuerkannt]

/-- **Beispiel zu `ueberleitung_stufe2_gdw`:** Rechtskraft am 30. Juni 1993 mit Personenkreis bejaht: Stufe 2 ab 1. Juli 1993; am 1. Juli 1993 offen; später in einem anhängigen Verfahren Stufe 2,
sonst nicht; Landesrecht mit offenem Personenkreis nicht. -/
example :
    ueberleitung ⟨.normenDesParagraph3, ⟨1993, 6, 30⟩, .ja, none⟩ = .stufe2Ab ⟨1993, 7, 1⟩ ∧
    ueberleitung ⟨.normenDesParagraph3, ⟨1993, 7, 1⟩, .offen, some true⟩ = .offen ∧
    ueberleitung ⟨.normenDesParagraph3, ⟨1994, 1, 1⟩, .ja, some true⟩ = .stufe2Ab ⟨1993, 7, 1⟩ ∧
    ueberleitung ⟨.normenDesParagraph3, ⟨1994, 1, 1⟩, .ja, some false⟩ = .nichtErfasst ∧
    ueberleitung ⟨.ausschliesslichLandesrecht, ⟨1993, 6, 30⟩, .offen, none⟩ = .nichtErfasst := by
  decide

/-- **§ 38 Abs 1 Satz 3 für jeden Antragstag:** Die Ausnahme von § 25 Abs 2 ist angeordnet genau bei einem Erhöhungsantrag zum übergeleiteten Pflegegeld, eingebracht bis einschließlich
30. Juni 1994; sonst nicht angeordnet. -/
theorem abs25_gdw (e : Bool) (antrag : Datum) :
    abs25Abs2Ausgeschlossen e antrag = .angeordnet ↔ e = true ∧ Datum.le antrag ⟨1994, 6, 30⟩ = true := by
  cases e <;> simp [abs25Abs2Ausgeschlossen]

/-! ## § 39 bis § 42 -/

/-- **§ 39 Abs 1 für jeden Tag (Lesart des Moduls: die Leistung besteht am 30. Juni noch):** Als eingestellt gilt die bisherige Leistung genau an den Tagen nach dem 30. Juni 1993. -/
theorem einstellung_gdw (t : Datum) :
    bisherigeLeistungEingestellt t = .angeordnet ↔ Datum.lt letzterTagAltesRecht t = true := by
  unfold bisherigeLeistungEingestellt
  by_cases h : Datum.lt letzterTagAltesRecht t = true <;> simp [h]

/-- **§ 39 Abs 2, Zeiträume bis 30. Juni 1993:** Das Modell rechnet nichts an (der Satz schweigt dazu; Lesart), das Pflegegeld bleibt in der Rechnung also unverändert, gleich wie viel ausbezahlt wurde. -/
theorem anrechnung_vor_stichtag (t : Datum) (a p : Nat) (h : Datum.lt letzterTagAltesRecht t = false) :
    pflegegeldNachAnrechnung t a p = p := by
  simp [pflegegeldNachAnrechnung, angerechneterBetrag, h]

/-- **§ 39 Abs 2, ohne Auszahlung:** Wurde nichts ausbezahlt, bleibt das Pflegegeld unverändert, für jeden Zeitraum. -/
theorem anrechnung_ohne_auszahlung (t : Datum) (p : Nat) : pflegegeldNachAnrechnung t 0 p = p := by
  unfold pflegegeldNachAnrechnung angerechneterBetrag
  split <;> simp

/-- **§ 39 Abs 2, mehr Auszahlung bringt nie mehr Pflegegeld:** Für jeden Zeitraum und jedes Pflegegeld gilt: Wer mehr bisherige Leistung erhalten hat, dessen Pflegegeld nach der
Anrechnung ist nicht höher. -/
theorem nach_anrechnung_antitone (t : Datum) (a a' p : Nat) (h : a ≤ a') :
    pflegegeldNachAnrechnung t a' p ≤ pflegegeldNachAnrechnung t a p := by
  unfold pflegegeldNachAnrechnung angerechneterBetrag
  split <;> simp <;> omega

/-- **§ 39 Abs 2, wann nichts mehr bleibt:** Für einen Zeitraum nach dem 30. Juni 1993 ist das Pflegegeld nach der Anrechnung genau dann null, wenn die bisherige Leistung das
Pflegegeld erreicht oder übersteigt (oder das Pflegegeld selbst null ist; Lesart der Deckelung wie im Modul). -/
theorem nach_anrechnung_null_gdw_bpgg (t : Datum) (a p : Nat) (h : Datum.lt letzterTagAltesRecht t = true) :
    pflegegeldNachAnrechnung t a p = 0 ↔ p ≤ a := by
  simp [pflegegeldNachAnrechnung, angerechneterBetrag, h]
  omega

/-- **Beispiel zu `nach_anrechnung_null_gdw_bpgg` und `nach_anrechnung_antitone`:** 20 000 Cent Pflegegeld bei 19 999 Cent bisheriger Leistung: 1 Cent bleibt; bei 20 000 Cent: nichts. -/
example :
    pflegegeldNachAnrechnung ⟨1993, 7, 1⟩ 19999 20000 = 1 ∧ pflegegeldNachAnrechnung ⟨1993, 7, 1⟩ 20000 20000 = 0 := by
  decide

/-- **§ 41 für jeden Bezugstag (ausgewiesen; für spätere Bezugstage ordnet die Norm nichts an, das ist nicht ‚gilt nicht‘):** Das bisherige Recht gilt für den Rückersatz genau für Bezugstage vor dem 1. Juli 1993. -/
theorem rueckersatz_altes_recht_gdw (t : Datum) :
    bisherigesRueckersatzrecht t = .angeordnet ↔ Datum.lt t beginnNeuesRecht = true := by
  unfold bisherigesRueckersatzrecht
  by_cases h : Datum.lt t beginnNeuesRecht = true <;> simp [h]

/-- **§ 42 zweiter Halbsatz für jeden Tag (ausgewiesen; sonst keine Aussage der Norm, `none`):** Der Anspruchsübergang bezieht sich auf das Pflegegeld genau dann, wenn der Anspruch zum 30. Juni 1993 übergegangen ist und der Tag nicht vor dem 1. Juli 1993 liegt. -/
theorem anspruchsuebergang_gdw (u : Bool) (t : Datum) :
    anspruchsuebergangBezieht u t = some .pflegegeld ↔ u = true ∧ Datum.lt t beginnNeuesRecht = false := by
  cases u <;> by_cases h : Datum.lt t beginnNeuesRecht = true <;> simp [anspruchsuebergangBezieht, h]

/-! ## § 40: Beginn des höheren Pflegegeldes -/

/-- Hilfssatz: Der spätere von zwei Tagen ist einer der beiden. -/
theorem spaeter_eq_einer (a b : Datum) : spaeter a b = a ∨ spaeter a b = b := by
  unfold spaeter
  split <;> simp

/-- Hilfssatz: Der spätere Tag liegt nicht vor dem ersten Tag. -/
private theorem le_spaeter_links (a b : Datum) : Datum.le a (spaeter a b) = true := by
  unfold spaeter
  split
  · rename_i h; exact le_of_lt' _ _ h
  · exact le_refl' a

/-- Hilfssatz: Der spätere Tag liegt nicht vor dem zweiten Tag. -/
private theorem le_spaeter_rechts (a b : Datum) : Datum.le b (spaeter a b) = true := by
  unfold spaeter
  split
  · exact le_refl' b
  · rename_i h
    have h' : Datum.lt a b = false := by simpa using h
    simp only [Datum.lt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, Bool.or_eq_false_iff, Bool.and_eq_false_iff,
      decide_eq_true_eq, decide_eq_false_iff_not, beq_iff_eq, beq_eq_false_iff_ne] at h' ⊢
    omega

/-- **`spaeter` ist symmetrisch** (für beliebige Tage). -/
theorem spaeter_symmetrisch_bpgg (a b : Datum) : spaeter a b = spaeter b a := by
  obtain ⟨ja, ma, ta⟩ := a
  obtain ⟨jb, mb, tb⟩ := b
  unfold spaeter
  by_cases h1 : Datum.lt ⟨ja, ma, ta⟩ ⟨jb, mb, tb⟩ = true <;> by_cases h2 : Datum.lt ⟨jb, mb, tb⟩ ⟨ja, ma, ta⟩ = true
  · simp only [Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h1 h2
    omega
  · simp [h1, h2]
  · simp [h1, h2]
  · simp only [Bool.not_eq_true] at h1 h2
    simp only [h1, h2, Bool.false_eq_true, ite_false, Datum.mk.injEq]
    simp only [Datum.lt, Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_eq_false_iff_ne] at h1 h2
    omega

/-- **§ 40 Abs 1: Der frühestmögliche Beginn (‚kann frühestens‘) liegt nie vor dem 1. Juli 1993 und nie vor dem Tag, an dem die Voraussetzungen vorliegen** (für jeden Antrags- und Voraussetzungstag). -/
theorem erhoehung_beginn_nie_frueher (b : Bool) (antrag v t : Datum) (h : hoeheresPflegegeldAb b antrag v = .ab t) :
    Datum.le beginnNeuesRecht t = true ∧ Datum.le v t = true := by
  unfold hoeheresPflegegeldAb at h
  split at h
  · injection h with h
    subst h
    exact ⟨le_spaeter_rechts _ _, le_spaeter_links _ _⟩
  · simp at h

/-- **§ 40 Abs 1, Antrag nach dem 31. Dezember 1993:** Die Norm bestimmt keinen Beginn, gleich ob der Antragsteller Bezieher ist und wann die Voraussetzungen vorlagen. -/
theorem erhoehung_antrag_zu_spaet (b : Bool) (antrag v : Datum) (h : Datum.le antrag ⟨1993, 12, 31⟩ = false) :
    hoeheresPflegegeldAb b antrag v = .nichtAngeordnet := by
  cases b <;> simp [hoeheresPflegegeldAb, h]

/-- **§ 40 Abs 1, ohne Bezug einer bisherigen Leistung:** Die Norm bestimmt keinen Beginn, gleich wann der Antrag gestellt wurde. -/
theorem erhoehung_ohne_bezug (antrag v : Datum) : hoeheresPflegegeldAb false antrag v = .nichtAngeordnet := by
  simp [hoeheresPflegegeldAb]

/-- **Beispiel zu `erhoehung_beginn_nie_frueher`:** Voraussetzungen seit 1. Mai 1993, Antrag am 31. Dezember 1993: Beginn 1. Juli 1993 (nicht 1. Mai); Voraussetzungen seit 15. August 1993: 15. August 1993. -/
example :
    hoeheresPflegegeldAb true ⟨1993, 12, 31⟩ ⟨1993, 5, 1⟩ = .ab ⟨1993, 7, 1⟩ ∧
    hoeheresPflegegeldAb true ⟨1993, 12, 31⟩ ⟨1993, 8, 15⟩ = .ab ⟨1993, 8, 15⟩ := by
  decide

/-! ## Antragsfrist -/

/-- **Antrag bis zum Stichtag der Norm ist in jedem Verfahrensrecht und für jeden Kalender rechtzeitig.** -/
theorem antrag_bis_ende_rechtzeitig (v : AustrianLawLean.BPGG.Entscheidungstraeger.Verfahren) (k : AustrianLawLean.AVG.Fristen.Kalender)
    (ende antrag : Datum) (h : Datum.le antrag ende = true) : antragRechtzeitig v k ende antrag = some true := by
  simp [antragRechtzeitig, h]

/-- **ASVG-Zweig: Ein Antrag nach dem Stichtag der Norm ist offen, für jeden Kalender** (die Fristregeln des ASVG sind nicht gelesen; `none` heißt nicht ‚verspätet‘). -/
theorem asvg_antrag_nach_ende_offen (k : AustrianLawLean.AVG.Fristen.Kalender) (ende antrag : Datum) (h : Datum.le antrag ende = false) :
    antragRechtzeitig .asvg k ende antrag = none := by
  simp [antragRechtzeitig, h, antragsfristEnde, AustrianLawLean.BPGG.Entscheidungstraeger.nachVerfahren]

/-! ## Anwendungen der allgemeinen Sätze auf Daten -/

example := (verfahrensstand_abgeschlossen_gdw beginnNeuesRecht (some letzterTagAltesRecht)).2 ⟨_, rfl, by decide⟩
example := (verfahrensstand_am_stichtag_gdw beginnNeuesRecht (some beginnNeuesRecht)).2 rfl
example := (verfahrensstand_nichtabgeschlossen_gdw beginnNeuesRecht none).2 (Or.inl rfl)
example := (bisherige_bestimmungen_gdw beginnNeuesRecht none letzterTagAltesRecht).2 ⟨by decide, Or.inl rfl⟩
example := bisherige_bestimmungen_ab_stichtag beginnNeuesRecht none beginnNeuesRecht (by decide)
example := (bisherige_bestimmungen_offen_gdw beginnNeuesRecht (some beginnNeuesRecht) letzterTagAltesRecht).2 ⟨by decide, rfl⟩
example := nichtErfasst_ohne_materielles_recht (some letzterTagAltesRecht) none (by decide) letzterTagAltesRecht
example := erfasst_materielles_recht_gdw none (some ⟨1993, 6, 30⟩) (Or.inl (by decide)) letzterTagAltesRecht
example := stichtag_offen_beide none letzterTagAltesRecht (by decide)
example := bpgg_verfahren_nicht_vor_stichtag none ⟨1993, 7, 1⟩ (by decide)
example := (ueberleitung_stufe2_gdw ⟨.normenDesParagraph3, ⟨1993, 6, 30⟩, .ja, none⟩ beginnNeuesRecht).2 ⟨rfl, rfl, rfl, Or.inl (by decide)⟩
example := ueberleitung_landesrecht_nie ⟨1993, 6, 30⟩ .offen none
example := ueberleitung_spaet_nicht_anhaengig .normenDesParagraph3 ⟨1993, 7, 2⟩ .offen (by decide) (by decide)
example := (ueberleitung_offen_gdw ⟨.normenDesParagraph3, ⟨1993, 6, 30⟩, .offen, none⟩).2 ⟨rfl, by decide, Or.inr (Or.inl ⟨by decide, rfl⟩)⟩
example := (giltAlsZuerkannt_gdw ⟨.normenDesParagraph3, ⟨1993, 6, 30⟩, .ja, none⟩).2 (by decide)
example := (abs25_gdw true ⟨1994, 6, 30⟩).2 ⟨rfl, by decide⟩
example := (einstellung_gdw beginnNeuesRecht).2 (by decide)
example := anrechnung_vor_stichtag letzterTagAltesRecht 5000 20000 (by decide)
example := anrechnung_ohne_auszahlung beginnNeuesRecht 20000
example := nach_anrechnung_antitone beginnNeuesRecht 5000 19999 20000 (by decide)
example := (nach_anrechnung_null_gdw_bpgg beginnNeuesRecht 20000 20000 (by decide)).2 (by decide)
example := (rueckersatz_altes_recht_gdw letzterTagAltesRecht).2 (by decide)
example := (anspruchsuebergang_gdw true beginnNeuesRecht).2 ⟨rfl, by decide⟩
example := spaeter_eq_einer ⟨1993, 7, 1⟩ ⟨1993, 8, 15⟩
example := spaeter_symmetrisch_bpgg ⟨1993, 7, 1⟩ ⟨1993, 8, 15⟩
example := erhoehung_beginn_nie_frueher true ⟨1993, 12, 31⟩ ⟨1993, 5, 1⟩ ⟨1993, 7, 1⟩ (by decide)
example := erhoehung_antrag_zu_spaet true ⟨1994, 1, 1⟩ ⟨1993, 5, 1⟩ (by decide)
example := erhoehung_ohne_bezug ⟨1993, 12, 31⟩ ⟨1993, 5, 1⟩
example := antrag_bis_ende_rechtzeitig .asvg AustrianLawLean.AVG.Fristen.kalender2026 ⟨1994, 6, 30⟩ ⟨1994, 6, 30⟩ (by decide)
example := asvg_antrag_nach_ende_offen AustrianLawLean.AVG.Fristen.kalender2026 ⟨1994, 6, 30⟩ ⟨1994, 7, 1⟩ (by decide)

end AustrianLawLean.BPGG.Uebergang1993BPGGAllaussagen
