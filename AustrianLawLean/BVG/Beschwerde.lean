import AustrianLawLean.EMRK.Garantien
import AustrianLawLean.EMRK.Rechtsbehelfe
import AustrianLawLean.VfGG.WahlanfechtungVerfahrenVfGH

/-!
# Gesetzlicher Richter und Beschwerde an den Verfassungsgerichtshof: Art 83 Abs 2 und Art 144 B-VG

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Bundes-Verfassungsgesetz (Gesetzesnummer 10000138): Art 83 (`NOR40211947`), Art 144 (`NOR40139706`). Verfassungsgerichtshofgesetz 1953 (Gesetzesnummer 10000245): § 82 (`NOR40189032`). Keine kundgemachte künftige Fassung.

Zitate:
* **Art 83 Abs 2 B-VG:** „Niemand darf seinem gesetzlichen Richter entzogen werden.“
* **Art 144 Abs 1 B-VG:** „Der Verfassungsgerichtshof erkennt über Beschwerden gegen das Erkenntnis eines Verwaltungsgerichtes, soweit der Beschwerdeführer durch das Erkenntnis in einem verfassungsgesetzlich gewährleisteten Recht oder wegen Anwendung einer gesetzwidrigen Verordnung, einer gesetzwidrigen Kundmachung über die Wiederverlautbarung eines Gesetzes (Staatsvertrages), eines verfassungswidrigen Gesetzes oder eines rechtswidrigen Staatsvertrages in seinen Rechten verletzt zu sein behauptet.“
* **Art 144 Abs 2 B-VG:** „Der Verfassungsgerichtshof kann die Behandlung einer Beschwerde bis zur Verhandlung durch Beschluss ablehnen, wenn sie keine hinreichende Aussicht auf Erfolg hat oder von der Entscheidung die Klärung einer verfassungsrechtlichen Frage nicht zu erwarten ist.“
* **Art 144 Abs 3 B-VG:** „Findet der Verfassungsgerichtshof, dass durch das angefochtene Erkenntnis des Verwaltungsgerichtes ein Recht im Sinne des Abs. 1 nicht verletzt wurde, hat er auf Antrag des Beschwerdeführers die Beschwerde zur Entscheidung darüber, ob der Beschwerdeführer durch das Erkenntnis in einem sonstigen Recht verletzt wurde, dem Verwaltungsgerichtshof abzutreten. Auf Beschlüsse gemäß Abs. 2 ist der erste Satz sinngemäß anzuwenden.“
* **Art 144 Abs 4 B-VG:** „Auf die Beschlüsse der Verwaltungsgerichte sind die für ihre Erkenntnisse geltenden Bestimmungen dieses Artikels sinngemäß anzuwenden. Inwieweit gegen Beschlüsse der Verwaltungsgerichte Beschwerde erhoben werden kann, bestimmt das das die Organisation und das Verfahren des Verfassungsgerichtshofes regelnde besondere Bundesgesetz.“
* **Art 144 Abs 5 B-VG:** „Soweit das Erkenntnis oder der Beschluss des Verwaltungsgerichtes die Zulässigkeit der Revision zum Inhalt hat, ist eine Beschwerde gemäß Abs. 1 unzulässig.“
* **§ 82 Abs 1 VfGG:** „Die Frist zur Erhebung einer Beschwerde gegen ein Erkenntnis eines Verwaltungsgerichtes gemäß Art. 144 B-VG (Beschwerdefrist) beträgt sechs Wochen. Sie beginnt mit dem Tag der Zustellung des Erkenntnisses.“

## Rechtsprechung

* **VfGH B2300/95** (11. 12. 1995, ECLI:AT:VFGH:1995:B2300.1995): „…so verletzte dieses staatliche Organ die gesetzliche Zuständigkeitsordnung, zu der eben auch Art177 EG-Vertrag zählt und entzöge den Parteien des bei ihm anhängigen Verfahrens insofern den gesetzlichen Richter“ (zur Vorlagepflicht an den EuGH). **Einordnung:** Der Satz steht im Konjunktiv („Würde ein innerstaatliches Organ …, so verletzte …“), er ist eine allgemeine Aussage (obiter); im Anlassfall hat der VfGH eine Verletzung verneint: Das Bundesvergabeamt gilt zwar als vorlagepflichtiges Gericht, die Nichtvorlage ist aber nur bei begründeten Zweifeln an der Richtlinienkonformität vorwerfbar (acte clair), und solche Zweifel bestanden nicht; das Modell bildet diese Einschränkung nicht ab, `vorlagepflicht` ist eine Wertung des Aufrufers. Art 177 EG-Vertrag entspricht heute Art 267 AEUV (die Gleichsetzung ist eine Lesart des Modells, nicht geprüft).
* **VfGH B711/94** (14. 12. 1994, ECLI:AT:VFGH:1994:B711.1994, VfSlg 13981): »…durch den Bescheid einer Verwaltungsbehörde verletzt, wenn der Bescheid in Anwendung eines den genannten Verfassungsvorschriften widersprechenden Gesetzes ergangen ist« (zur früheren Fassung des Art 144, Spannung unten).
* Weitere Entscheidungen des VfGH zum gesetzlichen Richter (E1025/2018, B1011/08, B1290/04, B234/00, B3103/97) wurden nur als Leitsatz gelesen und sind hier nicht verwendet; die Rechtsprechung des VfGH zum Ablehnungsgrund der „hinreichenden Aussicht auf Erfolg“ und zur Berechnung der Beschwerdefrist ist hier **nicht geprüft**.

## Modell

* **Art 83 Abs 2** (`GesetzlicherRichter`): zwei Wertungen, die Zuständigkeit nach der gesetzlichen Zuständigkeitsordnung und die Beachtung der Vorlagepflicht (B2300/95); `pruefeRichter` mit dem Kataloghelfer `EMRK.Garantien`.
* **Art 144 als Verfahrensschablone** (`Beschwerde144`): Zulässigkeit (Gegenstand: Erkenntnis eines Verwaltungsgerichtes; behauptete Rechtsverletzung; nicht nur die Zulässigkeit der Revision, Abs 5; Beschwerdefrist des § 82 Abs 1 VfGG als Wertung), dann der Ausgang: `stattgegeben` (Recht verletzt), `ablehnungMoeglich` (Abs 2), `nichtStattgegeben`, mit der Abtretung an den VwGH (Abs 3, `abtretungZumVwGH`). Das ist ein **Verfahrensmodell**, kein Urteil über die Begründetheit: Ob ein Grundrecht verletzt ist, wertet das Feld `rechtVerletzt`.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* **Die Voreinstellung jeder Wertung ist `offen`.** Was „gesetzlicher Richter“, „hinreichende Aussicht auf Erfolg“ und „Klärung einer verfassungsrechtlichen Frage“ heißen, wertet der VfGH im Einzelfall.
* **Art 83 Abs 2: `gewahrt` heißt nur: Zuständigkeit und Vorlagepflicht sind `ja`** (`richter_gewahrt_iff`); ein feststehender Mangel (`nein`) schlägt jedes `offen` (`richter_mangel_schlaegt_offen`); `offen` ist nie „gewahrt“.
* **Art 144: Ein feststehender Mangel der Zulässigkeit ergibt `unzulaessig` und schlägt jedes `offen`** (`unzulaessig_schlaegt_offen`); **`stattgegeben` nur bei zulässiger Beschwerde und feststehender Rechtsverletzung** (`stattgegeben_iff`); `offen` bleibt `offen` und wird nie `stattgegeben` oder `nichtStattgegeben`.
* **`ablehnungMoeglich` ist keine Sachentscheidung:** Nach Abs 2 „kann“ der VfGH die Behandlung ablehnen; das Modell sagt damit nur, dass dieser Weg offensteht (`ablehnung_keine_sachentscheidung`), **nicht, dass kein Grundrecht verletzt wurde.**
* **`nichtStattgegeben` heißt nur:** Der VfGH findet das Recht nicht verletzt (Abs 3); ob ein sonstiges Recht verletzt wurde, entscheidet bei Abtretung der VwGH (`abtretungZumVwGH`).

## Befunde

* **Gegen Bescheide richtet sich die Beschwerde nach Art 144 nicht unmittelbar (`bescheid_kein_gegenstand`):** Gegenstand ist das Erkenntnis (oder der Beschluss, Abs 4) eines Verwaltungsgerichtes. Das Beispiel zeigt: Ist der Gegenstand kein Erkenntnis eines Verwaltungsgerichtes (`nein`), ist die Beschwerde unzulässig.
* **Die Revision zum VwGH und die Beschwerde nach Art 144 sind nicht ordentliche Rechtsmittel im Sinne des Art 4 des 7. ZP** (`EMRK.Doppelbestrafung`, VfGH E2917/2020): Das Erkenntnis des Verwaltungsgerichtes ist endgültig.
* **Die Abtretung (Abs 3) setzt einen Antrag voraus und gibt es nur, wenn das Recht nicht verletzt wurde (`abtretung_nie_bei_stattgabe`):** Wird der Beschwerde stattgegeben, gibt es keine Abtretung.
* **Abs 5 nimmt die Zulässigkeit der Revision aus (`abs5_unzulaessig`):** Eine Beschwerde gegen ein Erkenntnis, das nur die Zulässigkeit der Revision zum Inhalt hat, ist unzulässig.

## Nicht modelliert

* § 82 Abs 2 VfGG (früheste Erhebung ab Kenntnis), Abs 3a, Abs 3b Satz 2 bis 4 (Verzicht und Widerruf) und die übrigen Formvorschriften (Anwaltspflicht, Eingabengebühr: `VfGG.Eingabengebuehr`); das Feld `fristGewahrt` von `Beschwerde144` nimmt der Aufrufer aus dem Fall, die Frist selbst rechnet `beschwerdefristGewahrt`.
* Wann ein Verwaltungsgericht „entscheidet“ (Erkenntnis gegen Beschluss), Beschwerden gegen Beschlüsse nach Abs 4 (das Bundesgesetz bestimmt es), Beschwerden nach Art 144 Abs 1 wegen Anwendung gesetzwidriger Verordnungen im Einzelnen.
* Die Bedeutung der Entscheidung für Art 13 EMRK (ob die Beschwerde an den VfGH eine wirksame Beschwerde im Sinne des Art 13 ist, `EMRK.Rechtsbehelfe`).
* Der gesetzliche Richter im Einzelnen (Geschäftsverteilung, Besetzung, Wechsel von Senatsmitgliedern), die Entscheidung des VwGH über die Revision.

## Spannungen

### Die Beschwerde nach Art 144 B-VG richtete sich früher gegen Bescheide, heute gegen Erkenntnisse der Verwaltungsgerichte
**Art:** Novelle

**Wortlaut:** Art 144 Abs 1 B-VG: „Der Verfassungsgerichtshof erkennt über Beschwerden gegen das Erkenntnis eines Verwaltungsgerichtes“ (`NOR40139706`)

**Rechtsprechung:** VfGH B711/94, 14. 12. 1994: das Recht, nicht zur Todesstrafe verurteilt oder hingerichtet zu werden, „wird … durch den Bescheid einer Verwaltungsbehörde verletzt, wenn der Bescheid in Anwendung eines den genannten Verfassungsvorschriften widersprechenden Gesetzes ergangen ist“.

**Modell:** Das Modell folgt der geltenden Fassung: Gegenstand ist das Erkenntnis (Abs 4: der Beschluss) eines Verwaltungsgerichtes (`Beschwerde144.gegenstandErkenntnis`). Die Entscheidung B711/94 betrifft die frühere Fassung (Bescheid einer Verwaltungsbehörde, Beschwerde nach Erschöpfung des Instanzenzuges); ihre Aussagen zum Grundrecht (`EMRK.Leben`) bleiben davon unberührt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 83 Abs 2 B-VG (gesetzlicher Richter, Vorlagepflicht) und Art 144 B-VG (Beschwerde gegen Erkenntnisse der Verwaltungsgerichte: Zulässigkeit, Stattgabe, Ablehnung, Abtretung), § 82 VfGG (Beschwerdefrist), VfGH B2300/95, B711/94, E2917/2020 | `richter_gewahrt_iff`, `richter_mangel_schlaegt_offen`, `stattgegeben_iff`, `unzulaessig_schlaegt_offen`, `abs5_unzulaessig`, `abtretung_nie_bei_stattgabe`

namespace AustrianLawLean.BVG.Beschwerde

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EMRK

/-! @nicht-modelliert 10000138/art83/abs1/satz1: Organisation und Zuständigkeit der ordentlichen Gerichte.
    @nicht-modelliert 10000138/art83/abs1/satz2: Sprengel der Bezirksgerichte.
    @nicht-modelliert 10000138/art83/abs2/satz2: Anmerkung zum aufgehobenen Absatz.
    @nicht-modelliert 10000138/art144/abs3/satz2: Sinngemäße Geltung für Ablehnungsbeschlüsse.
    @nicht-modelliert 10000138/art144/abs4/satz1: Sinngemäße Geltung für Beschlüsse.
    @nicht-modelliert 10000138/art144/abs4/satz2: Beschwerden gegen Beschlüsse regelt ein Bundesgesetz.
    @nicht-modelliert 10000245/p82/abs2: Erhebung schon ab Kenntnis vor der Zustellung.
    @nicht-modelliert 10000245/p82/abs3/satz2: Zustellung des Bescheides durch den Verfassungsgerichtshof.
    @nicht-modelliert 10000245/p82/abs3a/satz1: Beschwerde nach mündlicher Verkündung.
    @nicht-modelliert 10000245/p82/abs3a/satz2: Nachweis des Antrags auf Ausfertigung.
    @nicht-modelliert 10000245/p82/abs3b/satz1: Verzicht auf die Beschwerde.
    @nicht-modelliert 10000245/p82/abs3b/satz2: Stelle für die Verzichtserklärung.
    @nicht-modelliert 10000245/p82/abs3b/satz3: Widerruf des Verzichts.
    @nicht-modelliert 10000245/p82/abs3b/satz4: Belehrung vor dem Verzicht.
    @nicht-modelliert 10000245/p82/abs4/satz1: Inhalt der Beschwerde.
    @nicht-modelliert 10000245/p82/abs4/z1: Bezeichnung von Erkenntnis und Gericht.
    @nicht-modelliert 10000245/p82/abs4/z2: Sachverhalt.
    @nicht-modelliert 10000245/p82/abs4/z3: Angabe des verletzten Rechts.
    @nicht-modelliert 10000245/p82/abs4/z4: Begehren.
    @nicht-modelliert 10000245/p82/abs4/z5: Angaben zur Rechtzeitigkeit.
    @nicht-modelliert 10000245/p82/abs5/satz1: Anschluss des Erkenntnisses.
    @nicht-modelliert 10000245/p82/abs5/satz2: Nachweis, wenn nicht zugestellt. -/

/-! ### Art 83 Abs 2 B-VG: gesetzlicher Richter -/

/-- Die Voraussetzungen des gesetzlichen Richters, einzeln benannt. -/
inductive Garantie83 where
  /-- Die entscheidende Stelle war nach der gesetzlichen Zuständigkeitsordnung zuständig. -/
  | zustaendig
  /-- Die Vorlagepflicht an den EuGH wurde beachtet (VfGH B2300/95: die Zuständigkeitsordnung umfasst sie). -/
  | vorlagepflicht
  deriving DecidableEq, Repr

/-- Der gesetzliche Richter. Jede Wertung hat die Voreinstellung `offen`. -/
structure GesetzlicherRichter where
  /-- Die entscheidende Stelle war zuständig. -/
  zustaendig : Wertung := .offen
  /-- Die Vorlagepflicht wurde beachtet. -/
  vorlagepflichtBeachtet : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung von Art 83 Abs 2. -/
inductive ErgebnisRichter where
  /-- Ein feststehender Mangel: Der gesetzliche Richter wurde entzogen. -/
  | entzogen (g : Garantie83)
  /-- Nicht entschieden. Weder `gewahrt` noch `entzogen`. -/
  | offen (g : Garantie83)
  /-- Zuständigkeit und Vorlagepflicht sind `ja`. -/
  | gewahrt
  deriving DecidableEq, Repr

/-- Die Voraussetzungen als Liste: feste zwei Einträge. -/
def garantien83 (r : GesetzlicherRichter) : List (Garantie83 × Wertung) :=
  [(.zustaendig, r.zustaendig), (.vorlagepflicht, r.vorlagepflichtBeachtet)]

/-- Prüfung von Art 83 Abs 2 B-VG.
    @key 10000138/art83/abs2/satz1 -/
def pruefeRichter (r : GesetzlicherRichter) : ErgebnisRichter :=
  match Garantien.pruefe (garantien83 r) with
  | .gewahrt => .gewahrt
  | .verletzt g => .entzogen g
  | .offen g => .offen g

/-- **Satz (gewahrt genau dann, wenn beide Voraussetzungen `ja` sind):** Ein `offen` genügt nie. -/
theorem richter_gewahrt_iff (r : GesetzlicherRichter) :
    pruefeRichter r = .gewahrt ↔ (r.zustaendig = .ja ∧ r.vorlagepflichtBeachtet = .ja) := by
  have key : Garantien.pruefe (garantien83 r) = .gewahrt ↔ (r.zustaendig = .ja ∧ r.vorlagepflichtBeachtet = .ja) := by
    rw [Garantien.gewahrt_iff]; simp [garantien83]
  unfold pruefeRichter
  cases hp : Garantien.pruefe (garantien83 r) with
  | gewahrt => exact ⟨fun _ => key.1 hp, fun _ => rfl⟩
  | verletzt g => exact ⟨fun h => (by cases h), fun hq => (by have := key.2 hq; rw [hp] at this; cases this)⟩
  | offen g => exact ⟨fun h => (by cases h), fun hq => (by have := key.2 hq; rw [hp] at this; cases this)⟩

/-- **Satz (ein feststehender Mangel schlägt Offen):** Ist die Zuständigkeit `nein`, ist das Ergebnis `entzogen`, gleich wie die Vorlagepflicht ausfällt. -/
theorem richter_mangel_schlaegt_offen (r : GesetzlicherRichter) (h : r.zustaendig = .nein) :
    ∃ g, pruefeRichter r = .entzogen g := by
  obtain ⟨g, hg⟩ := Garantien.mangel_geht_vor_offen (garantien83 r) (.zustaendig, r.zustaendig) (by simp [garantien83]) h
  exact ⟨g, by simp [pruefeRichter, hg]⟩

/-- **Satz (die Voreinstellung ist offen):** Ein Verfahren, über das nichts feststeht, hat den gesetzlichen Richter weder gewahrt noch entzogen. -/
theorem richter_voreinstellung_offen : pruefeRichter ({} : GesetzlicherRichter) = .offen .zustaendig := by decide

/-- **Grenzfall (Vorlagepflicht, B2300/95):** Zuständig, aber die Vorlagepflicht verletzt (`nein`): entzogen bei der Vorlagepflicht. -/
theorem beispiel_vorlagepflicht :
    pruefeRichter { zustaendig := .ja, vorlagepflichtBeachtet := .nein } = .entzogen .vorlagepflicht := by decide

/-! ### Art 144 B-VG: Beschwerde an den Verfassungsgerichtshof -/

/-- Die Zulässigkeitsvoraussetzungen, einzeln benannt. -/
inductive Zulaessigkeit where
  /-- Gegenstand ist das Erkenntnis (oder der Beschluss, Abs 4) eines Verwaltungsgerichtes. -/
  | gegenstand
  /-- Der Beschwerdeführer behauptet die Verletzung (Abs 1). -/
  | behauptung
  /-- Das Erkenntnis hat nicht nur die Zulässigkeit der Revision zum Inhalt (Abs 5). -/
  | keineRevisionszulaessigkeit
  /-- Die Beschwerdefrist des § 82 Abs 1 VfGG ist gewahrt. -/
  | frist
  deriving DecidableEq, Repr

/-- Eine Beschwerde nach Art 144 B-VG. Jede Wertung hat die Voreinstellung `offen`. -/
structure Beschwerde144 where
  /-- Gegenstand ist das Erkenntnis (Abs 4: der Beschluss) eines Verwaltungsgerichtes. -/
  gegenstandErkenntnis : Wertung := .offen
  /-- Der Beschwerdeführer behauptet die Verletzung in einem verfassungsgesetzlich gewährleisteten Recht oder wegen Anwendung einer gesetzwidrigen Verordnung, eines verfassungswidrigen Gesetzes usw. -/
  behauptung : Wertung := .offen
  /-- Das Erkenntnis hat nur die Zulässigkeit der Revision zum Inhalt (Abs 5): dann ist die Beschwerde unzulässig. -/
  revisionszulaessigkeit : Wertung := .offen
  /-- Die Beschwerdefrist (sechs Wochen ab Zustellung, § 82 Abs 1 VfGG) ist gewahrt. -/
  fristGewahrt : Wertung := .offen
  /-- Die Beschwerde hat hinreichende Aussicht auf Erfolg (Abs 2). -/
  aussicht : Wertung := .offen
  /-- Von der Entscheidung ist die Klärung einer verfassungsrechtlichen Frage zu erwarten (Abs 2). -/
  klaerung : Wertung := .offen
  /-- Der Beschwerdeführer ist durch das Erkenntnis in einem Recht im Sinne des Abs 1 verletzt (Wertung des VfGH). -/
  rechtVerletzt : Wertung := .offen
  /-- Der Beschwerdeführer hat die Abtretung an den VwGH beantragt (Abs 3). -/
  abtretungAntrag : Wertung := .offen
  deriving DecidableEq, Repr

/-! ## Die Beschwerdefrist (§ 82 VfGG) -/

open AustrianLawLean.Grundlagen.Fristende (Fristkalender) in
/-- **§ 82 Abs 3 VfGG:** Beginn der Beschwerdefrist. Ohne rechtzeitigen Antrag auf Verfahrenshilfe die Zustellung; mit rechtzeitigem Antrag die Zustellung des Bestellungsbescheides an den Rechtsanwalt (Satz 1) oder des
abweisenden Beschlusses an die Partei (Satz 3); solange darüber nicht entschieden ist, steht der Beginn nicht fest (`none`).
@key 10000245/p82/abs1/satz2
@key 10000245/p82/abs3/satz1
@key 10000245/p82/abs3/satz3 -/
def beschwerdefristBeginn (zustellung : Nat) (verfahrenshilfeRechtzeitig : Bool) (entscheidungZugestellt : Option Nat) : Option Nat :=
  if verfahrenshilfeRechtzeitig then entscheidungZugestellt else some zustellung

/-- **§ 82 Abs 1 Satz 1 VfGG:** Ist die Beschwerde binnen sechs Wochen ab `beginn` erhoben (beim Postweg zählt die Aufgabe)? Die Rechtzeitigkeit folgt beiden Lesarten der Verschiebung eines freien Fristendes
(`WahlanfechtungVerfahrenVfGH.fristgerechtLesarten`): dazwischen `offen`.
@key 10000245/p82/abs1/satz1 -/
def beschwerdefristGewahrt (k : Grundlagen.Fristende.Fristkalender) (beginn : Nat) (e : VfGG.WahlanfechtungVerfahrenVfGH.Einbringung) : Wertung :=
  VfGG.WahlanfechtungVerfahrenVfGH.fristgerechtLesarten k beginn 6 e

/-- **§ 82 Abs 3b Satz 5 VfGG:** Wurde das Erkenntnis mündlich verkündet, ist die Beschwerde nur nach einem Antrag eines Berechtigten auf Ausfertigung (§ 29 Abs 4 VwGVG) zulässig. `false` heißt: aus diesem Grund unzulässig.
@key 10000245/p82/abs3b/satz5 -/
def beschwerdeNachVerkuendungZulaessig (muendlichVerkuendet antragVonBerechtigtem : Bool) : Bool := !muendlichVerkuendet || antragVonBerechtigtem

/-- **Beispiele:** Zustellung am Montag 2. Februar 2026 (Tag 6 der Woche ist kein freier Tag): sechs Wochen enden am Montag 16. März; an diesem Tag rechtzeitig, am 17. März nicht. Ohne Entscheidung über den rechtzeitigen Antrag auf Verfahrenshilfe steht
kein Beginn fest; nach mündlicher Verkündung ohne Antrag unzulässig. -/
theorem beschwerdefrist82_beispiele :
    beschwerdefristBeginn 100 false none = some 100 ∧ beschwerdefristBeginn 100 true none = none ∧ beschwerdefristBeginn 100 true (some 120) = some 120 ∧
    beschwerdefristGewahrt {} (AustrianLawLean.AVG.Fristen.tagNr 2026 2 2) ⟨false, 0, AustrianLawLean.AVG.Fristen.tagNr 2026 3 16⟩ = .ja ∧
    beschwerdefristGewahrt {} (AustrianLawLean.AVG.Fristen.tagNr 2026 2 2) ⟨false, 0, AustrianLawLean.AVG.Fristen.tagNr 2026 3 17⟩ = .nein ∧
    beschwerdeNachVerkuendungZulaessig true false = false ∧ beschwerdeNachVerkuendungZulaessig true true = true ∧
    beschwerdeNachVerkuendungZulaessig false false = true := by
  decide +kernel

/-- Die Zulässigkeitsvoraussetzungen als Liste: feste vier Einträge. -/
def zulaessigkeit (b : Beschwerde144) : List (Zulaessigkeit × Wertung) :=
  [(.gegenstand, b.gegenstandErkenntnis), (.behauptung, b.behauptung),
   (.keineRevisionszulaessigkeit, Wertung.nicht b.revisionszulaessigkeit), (.frist, b.fristGewahrt)]

/-- Der Ausgang des Beschwerdeverfahrens (Verfahrensmodell). -/
inductive Ausgang where
  /-- Ein feststehender Mangel der Zulässigkeit. -/
  | unzulaessig (g : Zulaessigkeit)
  /-- Die Zulässigkeit ist nicht entschieden (bei der genannten Voraussetzung). -/
  | zulaessigkeitOffen (g : Zulaessigkeit)
  /-- Zulässig, das Recht ist verletzt: Der Beschwerde wird stattgegeben (Abs 1). -/
  | stattgegeben
  /-- Zulässig; keine hinreichende Aussicht oder keine Klärung zu erwarten: Der VfGH kann die Behandlung ablehnen (Abs 2). Keine Sachentscheidung. -/
  | ablehnungMoeglich
  /-- Zulässig; der VfGH findet das Recht nicht verletzt (Abs 3: auf Antrag Abtretung an den VwGH). -/
  | nichtStattgegeben
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Prüfung der Beschwerde nach Art 144 B-VG.
    @key 10000138/art144/abs1
    @key 10000138/art144/abs2
    @key 10000138/art144/abs5 -/
def pruefeBeschwerde144 (b : Beschwerde144) : Ausgang :=
  match Garantien.pruefe (zulaessigkeit b) with
  | .verletzt g => .unzulaessig g
  | .offen g => .zulaessigkeitOffen g
  | .gewahrt =>
    if b.rechtVerletzt = .ja then .stattgegeben
    else if b.aussicht = .nein ∨ b.klaerung = .nein then .ablehnungMoeglich
    else if b.rechtVerletzt = .nein then .nichtStattgegeben
    else .offen

/-- **Satz (stattgegeben genau dann, wenn zulässig und Recht verletzt):** Zulässig: Gegenstand `ja`, Behauptung `ja`, nicht nur Revisionszulässigkeit (`nein`), Frist `ja`; und das Recht ist verletzt (`ja`). -/
theorem stattgegeben_iff (b : Beschwerde144) :
    pruefeBeschwerde144 b = .stattgegeben ↔
      (b.gegenstandErkenntnis = .ja ∧ b.behauptung = .ja ∧ b.revisionszulaessigkeit = .nein ∧ b.fristGewahrt = .ja ∧
        b.rechtVerletzt = .ja) := by
  have key : Garantien.pruefe (zulaessigkeit b) = .gewahrt ↔
      (b.gegenstandErkenntnis = .ja ∧ b.behauptung = .ja ∧ b.revisionszulaessigkeit = .nein ∧ b.fristGewahrt = .ja) := by
    rw [Garantien.gewahrt_iff]
    simp only [zulaessigkeit, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    cases b.revisionszulaessigkeit <;> simp [Wertung.nicht]
  unfold pruefeBeschwerde144
  cases hp : Garantien.pruefe (zulaessigkeit b) with
  | gewahrt =>
    obtain ⟨a1, a2, a3, a4⟩ := key.1 hp
    cases hrv : b.rechtVerletzt <;> cases ha : b.aussicht <;> cases hk : b.klaerung <;>
      simp_all
  | verletzt g =>
    refine ⟨fun h => (by cases h), fun hq => ?_⟩
    have := key.2 ⟨hq.1, hq.2.1, hq.2.2.1, hq.2.2.2.1⟩
    rw [hp] at this; cases this
  | offen g =>
    refine ⟨fun h => (by cases h), fun hq => ?_⟩
    have := key.2 ⟨hq.1, hq.2.1, hq.2.2.1, hq.2.2.2.1⟩
    rw [hp] at this; cases this

/-- **Satz (ein Mangel der Zulässigkeit schlägt Offen):** Ist der Gegenstand kein Erkenntnis eines Verwaltungsgerichtes (`nein`), ist die Beschwerde unzulässig, gleich wie die übrigen Wertungen ausfallen. -/
theorem unzulaessig_schlaegt_offen (b : Beschwerde144) (h : b.gegenstandErkenntnis = .nein) :
    ∃ g, pruefeBeschwerde144 b = .unzulaessig g := by
  obtain ⟨g, hg⟩ := Garantien.mangel_geht_vor_offen (zulaessigkeit b) (.gegenstand, b.gegenstandErkenntnis)
    (by simp [zulaessigkeit]) h
  exact ⟨g, by simp [pruefeBeschwerde144, hg]⟩

/-- **Satz (Abs 5):** Hat das Erkenntnis nur die Zulässigkeit der Revision zum Inhalt (`ja`), ist die Beschwerde unzulässig. -/
theorem abs5_unzulaessig (b : Beschwerde144) (h : b.revisionszulaessigkeit = .ja) :
    ∃ g, pruefeBeschwerde144 b = .unzulaessig g := by
  obtain ⟨g, hg⟩ := Garantien.mangel_geht_vor_offen (zulaessigkeit b)
    (.keineRevisionszulaessigkeit, Wertung.nicht b.revisionszulaessigkeit) (by simp [zulaessigkeit]) (by simp [h, Wertung.nicht])
  exact ⟨g, by simp [pruefeBeschwerde144, hg]⟩

/-- **Satz (die Voreinstellung ist offen):** Ohne Feststellung ist die Zulässigkeit offen. -/
theorem voreinstellung_offen : pruefeBeschwerde144 ({} : Beschwerde144) = .zulaessigkeitOffen .gegenstand := by decide

/-- Die Abtretung an den VwGH (Abs 3): Antrag und Recht nicht verletzt.
    @key 10000138/art144/abs3/satz1 -/
def abtretungZumVwGH (b : Beschwerde144) : Wertung := Wertung.und b.abtretungAntrag (Wertung.nicht b.rechtVerletzt)

/-- **Satz (keine Abtretung bei Stattgabe):** Ist das Recht verletzt (`ja`), gibt es keine Abtretung. -/
theorem abtretung_nie_bei_stattgabe (b : Beschwerde144) (h : b.rechtVerletzt = .ja) : abtretungZumVwGH b = .nein := by
  unfold abtretungZumVwGH
  cases b.abtretungAntrag <;> simp [h, Wertung.und, Wertung.nicht]

/-- **Grenzfall (Ablehnung ist keine Sachentscheidung):** Zulässig, keine hinreichende Aussicht, Verletzung offen: `ablehnungMoeglich`, nicht `nichtStattgegeben`. -/
theorem ablehnung_keine_sachentscheidung :
    pruefeBeschwerde144
      { gegenstandErkenntnis := .ja, behauptung := .ja, revisionszulaessigkeit := .nein, fristGewahrt := .ja,
        aussicht := .nein } = .ablehnungMoeglich := by decide

/-- **Grenzfall (zweite Seite):** Ohne Ablehnungsgrund (Aussicht und Klärung `ja`) und mit feststehend nicht verletztem Recht: `nichtStattgegeben`. -/
theorem beispiel_nicht_stattgegeben :
    pruefeBeschwerde144
      { gegenstandErkenntnis := .ja, behauptung := .ja, revisionszulaessigkeit := .nein, fristGewahrt := .ja,
        aussicht := .ja, klaerung := .ja, rechtVerletzt := .nein } = .nichtStattgegeben := by decide

/-- **Grenzfall (Bescheid als Gegenstand):** Gegenstand ist ein Bescheid einer Verwaltungsbehörde, kein Erkenntnis eines Verwaltungsgerichtes (`nein`): unzulässig. -/
theorem bescheid_kein_gegenstand :
    pruefeBeschwerde144
      { gegenstandErkenntnis := .nein, behauptung := .ja, revisionszulaessigkeit := .nein,
        fristGewahrt := .ja } = .unzulaessig .gegenstand := by decide

/-- **Grenzfall (stattgegeben):** Zulässig und das Recht verletzt: stattgegeben. -/
theorem beispiel_stattgegeben :
    pruefeBeschwerde144
      { gegenstandErkenntnis := .ja, behauptung := .ja, revisionszulaessigkeit := .nein, fristGewahrt := .ja,
        rechtVerletzt := .ja } = .stattgegeben := by decide

end AustrianLawLean.BVG.Beschwerde
