import AustrianLawLean.EMRK.Garantien

/-!
# Recht auf ein faires Verfahren: Art 6 EMRK

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. EMRK (BGBl. Nr. 210/1958, Gesetzesnummer 10000308): Art 6 (`NOR12016937`), § 0 (`NOR40233921`). Keine kundgemachte künftige Fassung. **Rang:** Die EMRK ist nach ihrem § 0 mit Verfassungsrang ausgestattet. Im § 0 steht kein Vorbehalt Österreichs zu Art 6 (geprüft am RIS-Text des § 0: nur Erklärungen zu Art 25 und 46).

Zitate:
* **Art 6 Abs 1 Satz 1 EMRK:** „Jedermann hat Anspruch darauf, daß seine Sache in billiger Weise öffentlich und innerhalb einer angemessenen Frist gehört wird, und zwar von einem unabhängigen und unparteiischen, auf Gesetz beruhenden Gericht, das über zivilrechtliche Ansprüche und Verpflichtungen oder über die Stichhaltigkeit der gegen ihn erhobenen strafrechtlichen Anklage zu entscheiden hat.“
* **Art 6 Abs 1 Satz 2 EMRK:** „Das Urteil muß öffentlich verkündet werden, jedoch kann die Presse und die Öffentlichkeit während der gesamten Verhandlung oder eines Teiles derselben im Interesse der Sittlichkeit, der öffentlichen Ordnung oder der nationalen Sicherheit in einem demokratischen Staat ausgeschlossen werden, oder wenn die Interessen von Jugendlichen oder der Schutz des Privatlebens der Prozeßparteien es verlangen, oder, und zwar unter besonderen Umständen, wenn die öffentliche Verhandlung die Interessen der Rechtspflege beeinträchtigen würde, in diesem Fall jedoch nur in dem nach Auffassung des Gerichts erforderlichen Umfang.“
* **Art 6 Abs 2 EMRK:** „Bis zum gesetzlichen Nachweis seiner Schuld wird vermutet, daß der wegen einer strafbaren Handlung Angeklagte unschuldig ist.“
* **Art 6 Abs 3 EMRK:** „Jeder Angeklagte hat mindestens (englischer Text) insbesondere (französischer Text) die folgenden Rechte: a) in möglichst kurzer Frist in einer für ihn verständlichen Sprache in allen Einzelheiten über die Art und den Grund der gegen ihn erhobenen Beschuldigung in Kenntnis gesetzt zu werden; b) über ausreichende Zeit und Gelegenheit zur Vorbereitung seiner Verteidigung zu verfügen; c) sich selbst zu verteidigen oder den Beistand eines Verteidigers seiner Wahl zu erhalten und, falls er nicht über die Mittel zur Bezahlung eines Verteidigers verfügt, unentgeltlich den Beistand eines Pflichtverteidigers zu erhalten, wenn dies im Interesse der Rechtspflege erforderlich ist; d) Fragen an die Belastungszeugen zu stellen oder stellen zu lassen und die Ladung und Vernehmung der Entlastungszeugen unter denselben Bedingungen wie die der Belastungszeugen zu erwirken; e) die unentgeltliche Beiziehung eines Dolmetschers zu verlangen, wenn der Angeklagte die Verhandlungssprache des Gerichts nicht versteht oder sich nicht darin ausdrücken kann.“

## Rechtsprechung

* **VfGH G1743/2023 ua** (28. 2. 2024, ECLI:AT:VFGH:2024:G1743.2023): „…zumal der Rsp des EGMR keine fixe Obergrenze für die Angemessenheit der Verfahrensdauer, ab deren Überschreitung jedenfalls eine Verletzung des Art6 Abs1 EMRK anzunehmen wäre, zu entnehmen ist.“ Der Rechtssatz sagt auch: „Dem Recht auf eine (faktisch und rechtlich) wirksame Beschwerde gem Art6 iVm Art13 EMRK kann entweder durch verfahrensbeschleunigende oder durch nachfolgende Rechtsbehelfe Rechnung getragen werden“. Das Modell: Die angemessene Frist ist eine **Wertung ohne Zahl** (`Verfahren.angemesseneFrist`).
* **VfGH B4/01** (5. 12. 2001, ECLI:AT:VFGH:2001:B4.2001, VfSlg 16385): „Nicht die Verfahrensdauer schlechthin führt zu einer Verletzung, sondern nur eine Verzögerung, die auf Versäumnisse staatlicher Organe zurückzuführen ist.“
* **VfGH B304/04** (15. 10. 2004, ECLI:AT:VFGH:2004:B304.2004, VfSlg 17339; Disziplinarverfahren): „Der Beginn der zu beurteilenden Verfahrensdauer berechnet sich mit jenem Zeitpunkt, in dem der Beschwerdeführer (hier: im Wege der Aufforderung des Untersuchungskommissärs zur Äußerung) Kenntnis von der gegen ihn eingeleiteten Untersuchung erlangt hat.“
* **VfGH G299/2022 ua** (28. 6. 2023, ECLI:AT:VFGH:2023:G299.2022, VfSlg 20620): Die Garantie der angemessenen Verfahrensdauer „steht andererseits aber in einem Spannungsverhältnis zu den einzelnen (ebenfalls in Art6 Abs1 und 3 EMRK normierten) Gewährleistungen des fairen Verfahrens, weil ein Mehr an Verfahrensrechten regelmäßig das Verfahren verlängert.“
* **VfGH G407/2016 ua** (7. 3. 2017, ECLI:AT:VFGH:2017:G407.2016, VfSlg 20142): Ein Beitragszuschlag nach § 113 ASVG ist keine Strafe im Sinne der „strafrechtlichen Anklage“ (Anwendbarkeit von Abs 2 und 3, Modell: `strafAnklage` `nein`).
* Die Rechtsprechung des EGMR zu Art 6 (die „Engel-Kriterien“ für die strafrechtliche Anklage, die Kriterien der Angemessenheit der Dauer, Waffengleichheit, das Recht, sich nicht selbst zu belasten, Tribunalbegriff der Verwaltungsbehörden) ist hier **nicht geprüft**; die Entscheidungen des VfGH werden nur mit den zitierten Rechtssätzen verwendet.

## Modell

* **Art 6 als Katalog von Garantien (`Garantie6`), alle Wertungen.** `Verfahren` führt die Anwendbarkeit (zivilrechtlicher Anspruch oder strafrechtliche Anklage) und je Garantie eine Wertung: unabhängig, unparteiisch, auf Gesetz beruhend, öffentliche Verhandlung (mit Ausschluss nach Abs 1 Satz 2), öffentliche Urteilsverkündung, angemessene Frist, billige Weise (Gesamtwürdigung), Unschuldsvermutung, die fünf Rechte des Abs 3. Die Prüfung `pruefeVerfahren` verwendet den Kataloghelfer `EMRK.Garantien` (erste verletzte, sonst erste offene Garantie).
* **Abs 2 und 3 gelten nur bei strafrechtlicher Anklage** („der … Angeklagte“, „Jeder Angeklagte“), die Dolmetscherhilfe nur, wenn der Angeklagte die Verhandlungssprache nicht versteht (lit e), die Öffentlichkeit der Verhandlung ist durch die Ausschlussgründe des Abs 1 Satz 2 begrenzt (nicht die öffentliche Verkündung des Urteils). Das Modell liest das mit Kleene-„oder“ (`nurWennStraf`, `nurWennSprachhilfe`, `oeffentlichkeit`).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* **Jede Wertung hat die Voreinstellung `offen`, nie `ja` und nie `nein`.** „Angemessene Frist“, „billige Weise“, die Unabhängigkeit und die Unparteilichkeit des Gerichts sind Wertungen des Gerichts oder des VfGH im Einzelfall; das Modell legt **keine Zahl und keine Schwelle** fest (VfGH G1743/2023: der Rsp des EGMR ist keine fixe Obergrenze zu entnehmen).
* **`gewahrt` heißt nur: Die Anwendbarkeit ist `ja` und jede der 13 Garantien der Liste ist `ja` (`gewahrt_iff`).** Eine Garantie, die der Aufrufer nicht geprüft hat, ist `offen`, **nie** „fair“ (`ungeprueft_nie_fair`): Aus einer nicht geprüften Garantie folgt nie `gewahrt`. `gewahrt` ist nicht das Urteil, das Verfahren sei insgesamt fair: Das Urteil über die Gesamtwürdigung („billige Weise“) ist eine der Garantien und ebenfalls eine Wertung; ob ein Rechtsmittel (Art 13 EMRK) bleibt, steht in `EMRK.Rechtsbehelfe`.
* **Ein feststehender Mangel schlägt Offen:** Ist eine Garantie `nein` und die Anwendbarkeit `ja`, ist das Ergebnis `verletzt`, gleich wie die offenen ausfallen (`mangel_schlaegt_offen`).
* **Ein `offen` bei der angemessenen Frist ergibt `offen`, nie `gewahrt` (`frist_offen_nie_gewahrt`):** Ein Verfahren ohne feststehende Beurteilung der Dauer ist nicht „fair“ und nicht „verletzt“.
* **Nicht anwendbar** (`nichtAnwendbar`): Steht fest, dass weder ein zivilrechtlicher Anspruch noch eine strafrechtliche Anklage vorliegt (beide `nein`), ist Art 6 nicht berührt; das heißt nicht, dass das Verfahren fair ist, sondern nur, dass Art 6 nicht gilt (Art 13 EMRK und das Gleichheitsrecht bleiben).

## Befunde

* **Das Modell setzt keine Obergrenze der Verfahrensdauer (`frist_offen_nie_gewahrt`, `ungeprueft_nie_fair`):** Nach VfGH G1743/2023 ist der Rechtsprechung des EGMR keine fixe Obergrenze zu entnehmen; die Frist ist eine Wertung (offen bis zur Beurteilung), die Dauer in Tagen ist keine Eingabe der Prüfung.
* **Bei Verfahren ohne Strafanklage entfallen Abs 2 und 3 (`zivil_ohne_abs23`),** bei strafrechtlicher Anklage nicht (`straf_ohne_verteidiger`): Die Grenze liegt im Wortlaut („Angeklagte“). Beide Seiten sind als Beispiele getestet.
* **Die Ausschlussgründe des Abs 1 Satz 2 betreffen nur die Verhandlung, nicht die Urteilsverkündung (`ausschluss_nur_verhandlung`):** Eine nicht öffentliche Urteilsverkündung bleibt ein Mangel, auch wenn die Verhandlung zulässig ausgeschlossen war.

## Nicht modelliert

* Die Auslegung der Begriffe im Einzelnen (autonomer Begriff der „strafrechtlichen Anklage“, des „Gerichts“, der zivilrechtlichen Ansprüche und Verpflichtungen), Verfahren vor Verwaltungsbehörden und Verwaltungsgerichten im Einzelnen (B-VG Art 83 Abs 2 und 144 siehe `BVG.Beschwerde`).
* Die Folgen einer überlangen Dauer (Milderungsgrund bei der Strafbemessung, Entschädigung; Spannung unten) und die Berechnung der Dauer (Beginn nach VfGH B304/04: Kenntnis von der Untersuchung, bei Strafsachen im Einzelnen der EGMR).
* Das Recht, sich nicht selbst zu belasten, Waffengleichheit, rechtliches Gehör, Begründungspflicht (Art 6 Abs 1 im Einzelnen nach der Rechtsprechung des EGMR): nicht in der Liste, daher bei `gewahrt` nicht mitgeprüft.
* Die Gebühr für den Dolmetscher, die Kosten der Verteidigung und die Prozesskostenhilfe (Art 6 Abs 3 lit c, e: „unentgeltlich“): Das Modell fragt nur, ob das Recht gewährt wurde, nicht wie.

## Spannungen

### Art 6 Abs 1 EMRK nennt keine Folge der überlangen Dauer, der VfGH gleicht sie bei der Strafbemessung aus
**Art:** Ergänzung

**Wortlaut:** Art 6 Abs 1 EMRK: „Jedermann hat Anspruch darauf, daß seine Sache in billiger Weise öffentlich und innerhalb einer angemessenen Frist gehört wird“ (`NOR12016937`); der Wortlaut nennt keine Rechtsfolge einer überlangen Dauer.

**Rechtsprechung:** VfGH G1743/2023, 28. 2. 2024: „Dem Recht auf eine (faktisch und rechtlich) wirksame Beschwerde gem Art6 iVm Art13 EMRK kann entweder durch verfahrensbeschleunigende oder durch nachfolgende Rechtsbehelfe Rechnung getragen werden“; VfGH B4/01, 5. 12. 2001: verfassungswidrige Gesetzesanwendung „durch Nichtberücksichtigung der überlangen Verfahrensdauer als Milderungsgrund bei der Strafbemessung“ (Leitsatz).

**Modell:** Das Modell prüft nur, ob die Frist gewahrt wurde (`Verfahren.angemesseneFrist`), nicht die Folge einer Überschreitung; sie steht bei „Nicht modelliert“. Ob die Wertung `nein` bei der Frist im Einzelfall zu einem Ausgleich bei der Strafe führt, wertet das Gericht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EMRK.FairesVerfahren

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EMRK.Garantien (Pruefung)

/-- Die Garantien des Art 6 EMRK, einzeln benannt. -/
inductive Garantie6 where
  /-- Anwendbarkeit: zivilrechtlicher Anspruch oder strafrechtliche Anklage. -/
  | anwendbarkeit
  /-- Abs 1: unabhängiges Gericht. -/
  | unabhaengig
  /-- Abs 1: unparteiisches Gericht. -/
  | unparteiisch
  /-- Abs 1: auf Gesetz beruhendes Gericht. -/
  | aufGesetz
  /-- Abs 1: öffentliche Verhandlung (ohne zulässigen Ausschluss). -/
  | oeffentlicheVerhandlung
  /-- Abs 1 Satz 2: öffentliche Verkündung des Urteils. -/
  | urteilOeffentlich
  /-- Abs 1: innerhalb einer angemessenen Frist. -/
  | angemesseneFrist
  /-- Abs 1: „in billiger Weise“ (Gesamtwürdigung). -/
  | billigeWeise
  /-- Abs 2: Unschuldsvermutung. -/
  | unschuldsvermutung
  /-- Abs 3 lit a: Unterrichtung über die Beschuldigung. -/
  | unterrichtung
  /-- Abs 3 lit b: Zeit und Gelegenheit zur Vorbereitung. -/
  | vorbereitung
  /-- Abs 3 lit c: Verteidigung, Verteidiger, Pflichtverteidiger. -/
  | verteidigung
  /-- Abs 3 lit d: Fragen an Zeugen, Ladung von Entlastungszeugen. -/
  | zeugen
  /-- Abs 3 lit e: Dolmetscher. -/
  | dolmetscher
  deriving DecidableEq, Repr

/-- Ein Verfahren, gemessen an Art 6 EMRK. Jede Wertung hat die Voreinstellung `offen`. -/
structure Verfahren where
  /-- Es geht um zivilrechtliche Ansprüche oder Verpflichtungen. -/
  zivilrechtlich : Wertung := .offen
  /-- Es geht um die Stichhaltigkeit einer strafrechtlichen Anklage (autonomer Begriff; ein Beitragszuschlag etwa ist keine, VfGH G407/2016). -/
  strafAnklage : Wertung := .offen
  /-- Das Gericht ist unabhängig. -/
  unabhaengig : Wertung := .offen
  /-- Das Gericht ist unparteiisch. -/
  unparteiisch : Wertung := .offen
  /-- Das Gericht beruht auf Gesetz. -/
  aufGesetz : Wertung := .offen
  /-- Die Verhandlung war öffentlich. -/
  verhandlungOeffentlich : Wertung := .offen
  /-- Ein Ausschluss der Öffentlichkeit ist nach Abs 1 Satz 2 gerechtfertigt (Gründe, erforderlicher Umfang). -/
  ausschlussGerechtfertigt : Wertung := .offen
  /-- Das Urteil wurde öffentlich verkündet. -/
  urteilVerkuendet : Wertung := .offen
  /-- Die Sache wurde innerhalb einer angemessenen Frist gehört (Wertung, keine Zahl). -/
  angemesseneFrist : Wertung := .offen
  /-- Gesamtwürdigung: „in billiger Weise“. -/
  billigeWeise : Wertung := .offen
  /-- Abs 2: Die Unschuldsvermutung wurde beachtet. -/
  unschuldsvermutung : Wertung := .offen
  /-- Abs 3 lit a: Der Angeklagte wurde unterrichtet. -/
  unterrichtet : Wertung := .offen
  /-- Abs 3 lit b: Zeit und Gelegenheit zur Vorbereitung. -/
  vorbereitung : Wertung := .offen
  /-- Abs 3 lit c: Verteidigung gewährleistet (selbst, Verteidiger der Wahl, Pflichtverteidiger, wenn erforderlich). -/
  verteidigung : Wertung := .offen
  /-- Abs 3 lit d: Zeugenrechte. -/
  zeugenrechte : Wertung := .offen
  /-- Der Angeklagte versteht die Verhandlungssprache nicht oder kann sich nicht darin ausdrücken (Voraussetzung der lit e). -/
  sprachhilfeNoetig : Wertung := .offen
  /-- Abs 3 lit e: Dolmetscher beigezogen. -/
  dolmetscher : Wertung := .offen
  deriving DecidableEq, Repr

/-- Anwendbarkeit: Kleene-„oder“ von zivilrechtlichem Anspruch und strafrechtlicher Anklage. -/
def anwendbar (v : Verfahren) : Wertung := Wertung.oder v.zivilrechtlich v.strafAnklage

/-- Eine Garantie, die nur bei strafrechtlicher Anklage gilt: `ja`, wenn keine Anklage (`nein`), sonst die Wertung der Garantie. -/
def nurWennStraf (v : Verfahren) (w : Wertung) : Wertung := Wertung.oder (Wertung.nicht v.strafAnklage) w

/-- Die Dolmetscherhilfe gilt nur, wenn die Sprachhilfe nötig ist, und nur bei strafrechtlicher Anklage. -/
def nurWennSprachhilfe (v : Verfahren) (w : Wertung) : Wertung :=
  nurWennStraf v (Wertung.oder (Wertung.nicht v.sprachhilfeNoetig) w)

/-- Die Verhandlung ist öffentlich oder der Ausschluss ist nach Abs 1 Satz 2 gerechtfertigt. -/
def oeffentlichkeit (v : Verfahren) : Wertung := Wertung.oder v.verhandlungOeffentlich v.ausschlussGerechtfertigt

/-- Die Garantien als Liste: feste 13 Einträge, nie leer. -/
def garantien6 (v : Verfahren) : List (Garantie6 × Wertung) :=
  [(.unabhaengig, v.unabhaengig),
   (.unparteiisch, v.unparteiisch),
   (.aufGesetz, v.aufGesetz),
   (.oeffentlicheVerhandlung, oeffentlichkeit v),
   (.urteilOeffentlich, v.urteilVerkuendet),
   (.angemesseneFrist, v.angemesseneFrist),
   (.billigeWeise, v.billigeWeise),
   (.unschuldsvermutung, nurWennStraf v v.unschuldsvermutung),
   (.unterrichtung, nurWennStraf v v.unterrichtet),
   (.vorbereitung, nurWennStraf v v.vorbereitung),
   (.verteidigung, nurWennStraf v v.verteidigung),
   (.zeugen, nurWennStraf v v.zeugenrechte),
   (.dolmetscher, nurWennSprachhilfe v v.dolmetscher)]

/-- Ergebnis der Prüfung von Art 6 EMRK. -/
inductive Ergebnis where
  /-- Weder zivilrechtlicher Anspruch noch strafrechtliche Anklage (beide feststehend `nein`): Art 6 ist nicht berührt (nicht: das Verfahren ist fair). -/
  | nichtAnwendbar
  /-- Ein feststehender Mangel bei der genannten Garantie. -/
  | verletzt (g : Garantie6)
  /-- Nicht entschieden, bei der genannten Garantie. Weder `gewahrt` noch `verletzt`. -/
  | offen (g : Garantie6)
  /-- Anwendbarkeit `ja` und alle Garantien der Liste `ja`. -/
  | gewahrt
  deriving DecidableEq, Repr

/-- Prüfung von Art 6 EMRK. -/
def pruefeVerfahren (v : Verfahren) : Ergebnis :=
  match anwendbar v with
  | .nein => .nichtAnwendbar
  | .offen => .offen .anwendbarkeit
  | .ja =>
    match Garantien.pruefe (garantien6 v) with
    | .gewahrt => .gewahrt
    | .verletzt g => .verletzt g
    | .offen g => .offen g

/-- **Satz (gewahrt genau dann, wenn Art 6 anwendbar ist und alle Garantien `ja` sind):** Ein `offen` genügt nie. -/
theorem gewahrt_iff (v : Verfahren) :
    pruefeVerfahren v = .gewahrt ↔ (anwendbar v = .ja ∧ ∀ p ∈ garantien6 v, p.2 = Wertung.ja) := by
  have key := Garantien.gewahrt_iff (garantien6 v)
  unfold pruefeVerfahren
  cases ha : anwendbar v with
  | nein => simp
  | offen => simp
  | ja =>
    cases hp : Garantien.pruefe (garantien6 v) with
    | gewahrt => exact ⟨fun _ => ⟨rfl, key.1 hp⟩, fun _ => rfl⟩
    | verletzt g => exact ⟨fun h => (by cases h), fun hq => (by have := key.2 hq.2; rw [hp] at this; cases this)⟩
    | offen g => exact ⟨fun h => (by cases h), fun hq => (by have := key.2 hq.2; rw [hp] at this; cases this)⟩

/-- **Satz (ein feststehender Mangel schlägt Offen):** Ist die Frist feststehend überschritten (`nein`) und Art 6 anwendbar, ist das Ergebnis `verletzt`, gleich wie die übrigen Garantien ausfallen. -/
theorem mangel_schlaegt_offen (v : Verfahren) (ha : anwendbar v = .ja) (h : v.angemesseneFrist = .nein) :
    ∃ g, pruefeVerfahren v = .verletzt g := by
  obtain ⟨g, hg⟩ := Garantien.mangel_geht_vor_offen (garantien6 v) (.angemesseneFrist, v.angemesseneFrist)
    (by simp [garantien6]) h
  exact ⟨g, by simp [pruefeVerfahren, ha, hg]⟩

/-- **Satz (offen bei der Frist ist nie gewahrt):** Ist die angemessene Frist `offen`, ist das Ergebnis nie `gewahrt`: auch nicht, wenn alle anderen Garantien `ja` sind. -/
theorem frist_offen_nie_gewahrt (v : Verfahren) (h : v.angemesseneFrist = .offen) :
    pruefeVerfahren v ≠ .gewahrt := by
  intro hg
  have := ((gewahrt_iff v).1 hg).2 (.angemesseneFrist, v.angemesseneFrist) (by simp [garantien6])
  simp_all

/-- **Satz (Garantie nicht geprüft ist nie „fair“):** Ist eine einzelne Garantie `offen` (nicht geprüft), ist das Ergebnis nie `gewahrt`. Das gilt für die unmittelbar entscheidenden Garantien: Unabhängigkeit, Unparteilichkeit, Gesetz, Urteilsverkündung, billige Weise. -/
theorem ungeprueft_nie_fair (v : Verfahren)
    (h : v.unabhaengig = .offen ∨ v.unparteiisch = .offen ∨ v.aufGesetz = .offen ∨ v.urteilVerkuendet = .offen ∨
      v.billigeWeise = .offen) : pruefeVerfahren v ≠ .gewahrt := by
  intro hg
  have key := ((gewahrt_iff v).1 hg).2
  rcases h with h | h | h | h | h
  · have := key (.unabhaengig, v.unabhaengig) (by simp [garantien6]); simp_all
  · have := key (.unparteiisch, v.unparteiisch) (by simp [garantien6]); simp_all
  · have := key (.aufGesetz, v.aufGesetz) (by simp [garantien6]); simp_all
  · have := key (.urteilOeffentlich, v.urteilVerkuendet) (by simp [garantien6]); simp_all
  · have := key (.billigeWeise, v.billigeWeise) (by simp [garantien6]); simp_all

/-- **Satz (die Voreinstellung ist offen):** Ein Verfahren, über das nichts feststeht, ist weder gewahrt noch verletzt. -/
theorem voreinstellung_offen : pruefeVerfahren ({} : Verfahren) = .offen .anwendbarkeit := by decide

/-- **Satz (offene Anwendbarkeit, feststehender Mangel):** Ist offen, ob Art 6 anwendbar ist, bleibt das Ergebnis `offen`, auch wenn eine Garantie feststehend `nein` ist: `verletzt` verlangt, dass Art 6 anwendbar ist (`mangel_schlaegt_offen` setzt `anwendbar = ja` voraus). -/
theorem offene_anwendbarkeit_bleibt_offen (v : Verfahren) (ha : anwendbar v = .offen) :
    pruefeVerfahren v = .offen .anwendbarkeit := by
  simp [pruefeVerfahren, ha]

/-- **Grenzfall (beide Seiten):** Dieselbe Frist `nein`: Bei offener Anwendbarkeit `offen`, bei feststehender Anwendbarkeit `verletzt`. -/
theorem frist_nein_je_nach_anwendbarkeit :
    pruefeVerfahren { angemesseneFrist := .nein } = .offen .anwendbarkeit ∧
    pruefeVerfahren { zivilrechtlich := .ja, angemesseneFrist := .nein } = .verletzt .angemesseneFrist := by decide

/-- Ein Verfahren, in dem alle Garantien des Abs 1 `ja` sind (Beispiel für die folgenden Grenzfälle). -/
def beispielAbs1 : Verfahren :=
  { zivilrechtlich := .ja, strafAnklage := .nein, unabhaengig := .ja, unparteiisch := .ja, aufGesetz := .ja,
    verhandlungOeffentlich := .ja, urteilVerkuendet := .ja, angemesseneFrist := .ja, billigeWeise := .ja }

/-- **Grenzfall (zivilrechtliches Verfahren, Abs 2 und 3 entfallen):** Alle Garantien des Abs 1 `ja`, keine Strafanklage: Die Rechte des Abs 3 sind nicht Voraussetzung (sie stehen auf `offen`). -/
theorem zivil_ohne_abs23 : pruefeVerfahren beispielAbs1 = .gewahrt := by decide

/-- **Grenzfall (zweite Seite, strafrechtliche Anklage):** Dasselbe Verfahren mit strafrechtlicher Anklage und feststehend fehlender Verteidigung: verletzt bei der Verteidigung. -/
theorem straf_ohne_verteidiger :
    pruefeVerfahren
      { beispielAbs1 with
        strafAnklage := .ja,
        zivilrechtlich := .nein,
        unschuldsvermutung := .ja,
        unterrichtet := .ja,
        vorbereitung := .ja,
        verteidigung := .nein,
        zeugenrechte := .ja,
        sprachhilfeNoetig := .nein } = .verletzt .verteidigung := by decide

/-- **Grenzfall (strafrechtliche Anklage, offene Rechte):** Mit Strafanklage sind die Rechte des Abs 3 Voraussetzung: Stehen sie auf `offen`, ist das Ergebnis `offen`, nicht `gewahrt`. -/
theorem straf_abs3_offen :
    pruefeVerfahren { beispielAbs1 with strafAnklage := .ja, zivilrechtlich := .nein } =
      .offen .unschuldsvermutung := by decide

/-- **Grenzfall (Ausschluss der Öffentlichkeit, zulässig):** Die Verhandlung war nicht öffentlich (`nein`), der Ausschluss ist nach Abs 1 Satz 2 gerechtfertigt: Die Garantie ist erfüllt. -/
theorem ausschluss_zulaessig :
    pruefeVerfahren { beispielAbs1 with verhandlungOeffentlich := .nein, ausschlussGerechtfertigt := .ja } = .gewahrt := by
  decide

/-- **Grenzfall (Ausschluss der Öffentlichkeit, nicht gerechtfertigt):** Ein nicht gerechtfertigter Ausschluss ist ein feststehender Mangel. -/
theorem ausschluss_unzulaessig :
    pruefeVerfahren { beispielAbs1 with verhandlungOeffentlich := .nein, ausschlussGerechtfertigt := .nein } =
      .verletzt .oeffentlicheVerhandlung := by decide

/-- **Satz (der Ausschluss betrifft nur die Verhandlung, nicht die Urteilsverkündung):** Auch bei gerechtfertigtem Ausschluss ist ein nicht öffentlich verkündetes Urteil (`nein`) ein Mangel. -/
theorem ausschluss_nur_verhandlung :
    pruefeVerfahren
      { beispielAbs1 with
        verhandlungOeffentlich := .nein,
        ausschlussGerechtfertigt := .ja,
        urteilVerkuendet := .nein } = .verletzt .urteilOeffentlich := by decide

/-- **Grenzfall (Dolmetscher):** Versteht der Angeklagte die Sprache nicht (`ja`), ist der Dolmetscher Voraussetzung; Versteht er sie (`nein`), entfällt das Recht. -/
theorem dolmetscher_grenze :
    pruefeVerfahren
      { beispielAbs1 with
        strafAnklage := .ja,
        zivilrechtlich := .nein,
        unschuldsvermutung := .ja,
        unterrichtet := .ja,
        vorbereitung := .ja,
        verteidigung := .ja,
        zeugenrechte := .ja,
        sprachhilfeNoetig := .ja,
        dolmetscher := .nein } = .verletzt .dolmetscher ∧
    pruefeVerfahren
      { beispielAbs1 with
        strafAnklage := .ja,
        zivilrechtlich := .nein,
        unschuldsvermutung := .ja,
        unterrichtet := .ja,
        vorbereitung := .ja,
        verteidigung := .ja,
        zeugenrechte := .ja,
        sprachhilfeNoetig := .nein,
        dolmetscher := .nein } = .gewahrt := by decide

/-- **Grenzfall (nicht anwendbar):** Weder zivilrechtlicher Anspruch noch strafrechtliche Anklage, beide feststehend `nein` (etwa ein Beitragszuschlag, VfGH G407/2016): Art 6 ist nicht berührt. -/
theorem nicht_anwendbar :
    pruefeVerfahren { zivilrechtlich := .nein, strafAnklage := .nein } = .nichtAnwendbar := by decide

end AustrianLawLean.EMRK.FairesVerfahren
