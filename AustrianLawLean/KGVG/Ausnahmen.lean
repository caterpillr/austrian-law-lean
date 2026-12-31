import AustrianLawLean.KGVG.Genehmigung
import AustrianLawLean.Grundlagen.Datum

/-!
# K-GVG 2002: Ausnahmen von der Genehmigungspflicht in der Familie und bei Miteigentum (§ 8 Abs 2)

Fassung: RIS, Kärntner Grundverkehrsgesetz 2002 (K-GVG), Gesetzesnummer `20000167`, § 8 (`LKT40015102`, in Kraft seit
12. Dezember 2020), CC BY 4.0.

`KGVG.Genehmigung` führt von § 8 Abs 2 nur lit a (Agrarverfahren), b, c und j. Dieses Modul führt die übrigen
Ausnahmen: die reinen Dienstbarkeiten (lit a zweiter Fall), Ehegatten, eingetragene Partner und Verwandte (lit d bis f),
Miteigentümer (lit g), Ausgedinge (lit h) und Enteignung (lit i). `ergebnis` legt sie vor die Prüfung des § 10.

Zitate (wörtlich, RIS):
* **§ 8 Abs 2 lit a:** „ausschließlich Geh-, Fahr-, Bringungs- und Leitungsrechte, Feld-, Wald- oder Weidedienstbarkeiten,
  Forstnutzungsrechte (§ 477 ABGB) oder Gebäudedienstbarkeiten (§§ 475 f. ABGB) betrifft“
* **§ 8 Abs 2 lit d:** „die Begründung oder Auflösung einer ehelichen Gütergemeinschaft oder des Miteigentums zwischen
  Ehegatten“ (Z 1), „die Übergabe oder die Verpachtung eines land- und forstwirtschaftlichen Betriebes als Ganzes“
  (Z 2), „die Einräumung eines Fruchtnießungsrechtes an einem land- und forstwirtschaftlichen Betrieb als Ganzem“ (Z 3).
  Lit e sagt dasselbe für eingetragene Partner.
* **§ 8 Abs 2 lit f:** „zwischen Verwandten in gerader Linie sowie mit Wahlkindern, Geschwistern, Nichten und Neffen
  abgeschlossen wurde, und zwar auch dann, wenn der Ehegatte oder eingetragene Partner einer solchen Person gemeinsam mit
  dieser erwirbt, und die Übergabe oder die Verpachtung eines land- und forstwirtschaftlichen Betriebes als Ganzes zum
  Gegenstand hat“
* **§ 8 Abs 2 lit g:** „durch Miteigentümer im Zuge der Aufhebung der Gemeinschaft nach § 830 ABGB oder zur Veränderung der
  Miteigentumsquoten bei aufrecht bleibender Miteigentümerschaft abgeschlossen wurde“
* **§ 8 Abs 2 lit h:** „im Zusammenhang mit einem bäuerlichen Übergabsvertrag zur Begründung von Ausgedingsleistungen
  abgeschlossen wurde und es sich um die Einräumung des Fruchtgenussrechtes (Abs. 1 lit. b) oder die sonstige Überlassung
  der Nutzung (Abs. 1 lit. c) handelt“
* **§ 8 Abs 2 lit i:** „im Zuge eines Enteignungsverfahrens abgeschlossen wurde“

## Geltungsbeginn

Alle Funktionen mit `stichtag` (Tag des Vertragsabschlusses) sagen vor dem 12. Dezember 2020 `none`: Ab diesem Tag führt
das RIS die geltende Fassung des § 8. Frühere Fassungen sind nicht modelliert.

## Rechtsprechung

* LVwG Kärnten 24. 2. 2025, KLVwG-S3-1707/8/2024 (ECLI:AT:LVWGKA:2025:KLVwG.S3.1707.8.2024), zur Übergabe eines ganzen
  Betriebs an den Stiefsohn: § 8 Abs 2 lit f ist auf Stiefkinder weder durch Auslegung noch analog anzuwenden; die
  ordentliche Revision wurde nicht zugelassen (`stiefsohn_nicht_frei`).

Abgefragt am 28. 12. 2026: ‚GVG Krnt 2002 §8‘: OGH kein Treffer; VwGH drei Rechtssätze (Ro 2016/11/0006 und
Ra 2019/11/0062, keiner zu den Ausnahmen); LVwG 32 Treffer, davon nur die sechs neuesten angesehen.

Bis 11. Dezember 2020 war der Kreis der lit f enger (‚Verwandte in gerader Linie bis zum zweiten Grad der Seitenlinie
sowie Wahlkinder‘); diese Fassung ist nicht modelliert.

## Lesarten

* Die Ausnahmen betreffen nur die Genehmigung nach dem 2. Abschnitt. Nach § 8 Abs 1 gelten die Bestimmungen des
  3. Abschnitts (Ausländer, `KGVG.Auslaender`) unberührt weiter.
* Lit f zählt von der Person, die abgibt: Wahlkinder, Nichten und Neffen sind die Empfänger. Für den umgekehrten Weg
  (an Wahleltern, an Onkel oder Tante) lässt der Wortlaut beide Lesarten zu; das Modell sagt `offen`.
* Lit f „auch dann, wenn“ erfasst den Miterwerb durch den Ehegatten oder eingetragenen Partner der Person. Erwerben
  zwei Personen des Kreises gemeinsam (etwa zwei Kinder), sagt das Modell `offen`: Lit f nennt den Kreis in der
  Mehrzahl, den gemeinsamen Erwerb aber nicht ausdrücklich. Ein Miterwerb durch andere ist nicht erfasst.
* ‚Übergabe‘ kann jede Übertragung des Eigentums meinen oder nur die bäuerliche Übergabe (vgl. lit h
  ‚Übergabsvertrag‘). Das ist eine Eingabe (`Zusatz.uebergabe`); auch ein Verkauf zum vollen Preis ist nur frei, wenn
  er als Übergabe gilt.
* Stiefkinder, Schwiegerkinder (ohne die verwandte Person) und Lebensgefährten nennt § 8 Abs 2 nicht.
* Die Gütergemeinschaft der lit e Z 1 heißt „nach § 1217 ABGB“; Lit d Z 1 nennt die eheliche Gütergemeinschaft. Beide
  sind eine Eingabe (`Gegenstand.gemeinschaft`).

* Lit g: Der Text verlangt ein Geschäft „durch Miteigentümer“; die Eingabe `miteigentum` meint ein Geschäft unter Miteigentümern,
  nicht den gemeinsamen Verkauf an Dritte.
* Lit h: ‚Überlassung‘ wird weit gelesen und erfasst auch die Pacht.

## Nicht modelliert

* Ob ein Betrieb „als Ganzes“ übergeben wird und ob ein Vertrag ein bäuerlicher Übergabsvertrag ist: Eingaben.
* @nicht-modelliert 20000167/p8/abs1: die genehmigungspflichtigen Geschäfte stehen in `KGVG.Genehmigung`.
* @nicht-modelliert 20000167/p8/abs3: die Arrondierung steht in `KGVG.Genehmigung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 Abs 2 K-GVG 2002 (Familie, Miteigentum, Ausgedinge) | `verwandte_nur_ganzer_betrieb`, `frei_bleibt_frei`

namespace AustrianLawLean.KGVG.Ausnahmen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.KGVG.Genehmigung

/-- Beginn der modellierten Fassung des § 8. -/
def abFassung : Datum := ⟨2020, 12, 12⟩

/-- Die Person, die erwirbt, von der abgebenden Person aus gesehen (§ 8 Abs 2 lit d bis f). -/
inductive Erwerberin where
  | ehegatte
  | eingetragenerPartner
  /-- Verwandt in gerader Linie (Kinder, Enkel, Eltern). -/
  | geradeLinie
  | wahlkind
  | geschwister
  | nichteOderNeffe
  /-- Umkehrung von `wahlkind`. -/
  | wahlelternteil
  /-- Umkehrung von `nichteOderNeffe`. -/
  | onkelOderTante
  /-- Alle anderen, auch Stiefkinder und Lebensgefährten. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Gegenstand des Vertrags nach lit d bis f. -/
inductive Gegenstand where
  /-- Begründung oder Auflösung einer Gütergemeinschaft oder des Miteigentums. -/
  | gemeinschaft
  /-- Der land- und forstwirtschaftliche Betrieb als Ganzes. -/
  | betriebGanz
  /-- Etwas anderes, etwa ein einzelnes Feld zur Gänze. Wird ein ideeller Anteil an den Ehegatten oder Partner
      geschenkt und entsteht so Miteigentum, ist es `gemeinschaft`. -/
  | einzelnes
  deriving DecidableEq, Repr

/-- Wer außer der genannten Person noch erwirbt (§ 8 Abs 2 lit f). -/
inductive Miterwerb where
  | niemand
  /-- Ehegatte oder eingetragener Partner der genannten Person. -/
  | partnerDerPerson
  /-- Eine weitere Person aus dem Kreis der lit f, etwa ein zweites Kind. -/
  | weitereKreisperson
  | andere
  deriving DecidableEq, Repr

/-- § 8 Abs 2 lit g: was die Miteigentümer tun. -/
inductive Miteigentum where
  | keines
  /-- Aufhebung der Gemeinschaft (§ 830 ABGB). -/
  | aufhebung
  /-- Änderung der Quoten, die Miteigentümerschaft bleibt. -/
  | quotenaenderung
  deriving DecidableEq, Repr

/-- Die Tatsachen der Ausnahmen lit a zweiter Fall und lit d bis i. Alle Felder sind Pflichtfelder. -/
structure Zusatz where
  /-- lit a: ausschließlich Wege- und Leitungsrechte, Feld-, Wald- oder Weidedienstbarkeiten u. ä. -/
  nurDienstbarkeiten : Bool
  erwerberin : Erwerberin
  gegenstand : Gegenstand
  miterwerb : Miterwerb
  /-- Ist eine Übertragung des Eigentums eine ‚Übergabe‘ im Sinn der lit d bis f? Der Text sagt nicht, ob jede
      Übertragung genügt oder nur die bäuerliche Übergabe. -/
  uebergabe : Wertung
  /-- Ist eine Überlassung der Nutzung eine Verpachtung? Sonstige Überlassungen nennen lit d bis f nicht. -/
  verpachtung : Bool
  /-- lit g: der Vertrag wird durch Miteigentümer abgeschlossen. -/
  miteigentum : Miteigentum
  /-- lit h: Zusammenhang mit einem bäuerlichen Übergabsvertrag zur Begründung von Ausgedingsleistungen. -/
  ausgedinge : Bool
  /-- lit i: im Zuge eines Enteignungsverfahrens. -/
  enteignung : Bool
  deriving Repr

/-- Fruchtgenuss oder Überlassung der Nutzung (lit h). -/
def nutzungsrecht : Art → Bool
  | .fruchtgenuss | .ueberlassung => true
  | .eigentum | .baurecht => false

/-- ‚Übergabe oder Verpachtung‘ (lit d Z 2, lit e Z 2, lit f): beim Eigentum die Wertung `uebergabe`, bei der
    Überlassung nur die Verpachtung. -/
def uebergabeOderPacht (art : Art) (z : Zusatz) : Wertung :=
  match art with
  | .eigentum => z.uebergabe
  | .ueberlassung => Wertung.ofBool z.verpachtung
  | .fruchtgenuss | .baurecht => .nein

/-- § 8 Abs 2 lit d und e: Ehegatten und eingetragene Partner.

    @key p8/abs2/z1
    @key p8/abs2/z2
    @key p8/abs2/z3
    Eine Gemeinschaft wird durch Übertragung des Eigentums begründet oder aufgelöst; mit einer anderen Vertragsart
    widerspricht sich die Eingabe, dann ist das Ergebnis `offen`.

    @key p8/abs2/lite -/
def paarAusnahme (art : Art) (z : Zusatz) : Wertung :=
  match z.gegenstand with
  | .gemeinschaft => if art == .eigentum then .ja else .offen
  | .betriebGanz => if art == .fruchtgenuss then .ja else uebergabeOderPacht art z
  | .einzelnes => .nein

/-- Gehört die erwerbende Person zum Kreis der lit f? Der umgekehrte Weg bei Wahlkindern, Nichten und Neffen ist
    `offen`. Ob auch der gemeinsame Erwerb durch zwei Personen des Kreises erfasst ist, sagt der Text nicht
    ausdrücklich: höchstens `offen`. -/
def kreis (e : Erwerberin) (m : Miterwerb) : Wertung :=
  let grund : Wertung := match e with
    | .geradeLinie | .wahlkind | .geschwister | .nichteOderNeffe => .ja
    | .wahlelternteil | .onkelOderTante => .offen
    | .ehegatte | .eingetragenerPartner | .sonstige => .nein
  match m with
  | .niemand | .partnerDerPerson => grund
  | .weitereKreisperson => Wertung.und grund .offen
  | .andere => .nein

/-- § 8 Abs 2 lit f: Verwandte, nur beim Betrieb als Ganzem.

    @key p8/abs2/litf -/
def verwandtenAusnahme (art : Art) (z : Zusatz) : Wertung :=
  if z.gegenstand != .betriebGanz then .nein
  else Wertung.und (uebergabeOderPacht art z) (kreis z.erwerberin z.miterwerb)

/-- § 8 Abs 2 lit d bis f: Ausnahme nach der erwerbenden Person. -/
def familienAusnahme (art : Art) (z : Zusatz) : Wertung :=
  match z.erwerberin with
  | .ehegatte | .eingetragenerPartner =>
    Wertung.und (paarAusnahme art z) (Wertung.ofBool (z.miterwerb == .niemand))
  | _ => verwandtenAusnahme art z

/-- § 8 Abs 2 lit a zweiter Fall, g, h und i: Ausnahmen, die nicht an der Verwandtschaft hängen.

    Lit a zweiter Fall: Eigentum ist keine der genannten Dienstbarkeiten, und auch Fruchtgenuss, Baurecht und
    Überlassung der Nutzung nennt der Text nicht. Die Angabe hilft daher bei Eigentum nicht und sonst höchstens zu
    `offen`. Eine Änderung der Miteigentumsquoten ohne Übertragung des Eigentums widerspricht sich (`offen`).

    @key p8/abs2/litg
    @key p8/abs2/lith
    @key p8/abs2/liti -/
def sachAusnahme (art : Art) (z : Zusatz) : Wertung :=
  let miteigentum : Wertung := match z.miteigentum with
    | .keines => .nein
    | .aufhebung => .ja
    | .quotenaenderung => if art == .eigentum then .ja else .offen
  let dienstbarkeit : Wertung := if z.nurDienstbarkeiten && art != .eigentum then .offen else .nein
  Wertung.oder (Wertung.oder miteigentum dienstbarkeit)
    (Wertung.ofBool ((z.ausgedinge && nutzungsrecht art) || z.enteignung))

/-- Alle Ausnahmen des § 8 Abs 2 und 3, die von `KGVG.Genehmigung.ausnahmeFestgestellt` und die hier geführten. `none`
    vor dem 12. Dezember 2020.

    @key p8/abs2 -/
def genehmigungsfrei (stichtag : Datum) (r : Rechtsgeschaeft) (z : Zusatz) : Option Wertung :=
  if Datum.lt stichtag abFassung then none
  else some (Wertung.oder (Wertung.oder (Wertung.ofBool (ausnahmeFestgestellt r)) (sachAusnahme r.art z))
    (familienAusnahme r.art z))

/-- `KGVG.Genehmigung.ergebnis` mit allen Ausnahmen davor. Ist eine Ausnahme offen, bleibt das Ergebnis `offen`, außer
    das Grundgeschäft ist ohnehin frei.

    `frei` meint nur die Genehmigung nach dem 2. Abschnitt. Der 3. Abschnitt (Ausländer, `KGVG.Auslaender`) gilt
    daneben. Etwa ausländische Nichten und Neffen befreit § 8 Abs 2 lit f, § 13 Abs 2 lit c aber nicht: Er reicht in
    der Seitenlinie nur bis zum zweiten Grad. -/
def ergebnis (stichtag : Datum) (r : Rechtsgeschaeft) (z : Zusatz) (w : Wertungen) : Option Genehmigung.Ergebnis :=
  (genehmigungsfrei stichtag r z).map fun
    | .ja => .frei
    | .nein => Genehmigung.ergebnis r w
    | .offen => if Genehmigung.ergebnis r w = .frei then .frei else .offen

/-- Ausgewiesen (folgt unmittelbar aus den Definitionen): Steht eine Ausnahme fest, ist der Vertrag frei, gleich wie die Wertungen des § 10 ausfallen. -/
theorem ausnahme_macht_frei_ktn (stichtag : Datum) (r : Rechtsgeschaeft) (z : Zusatz) (w : Wertungen)
    (h : genehmigungsfrei stichtag r z = some .ja) : ergebnis stichtag r z w = some .frei := by
  simp [ergebnis, h]

/-- Die hier geführten Ausnahmen nehmen nur Genehmigungen weg: Wer nach § 8 Abs 2 b, c, j oder Abs 3 oder ohne
    landwirtschaftliches Grundstück schon frei war, bleibt es. -/
theorem frei_bleibt_frei (stichtag : Datum) (r : Rechtsgeschaeft) (z : Zusatz) (w : Wertungen)
    (h : Genehmigung.ergebnis r w = .frei) (hs : Datum.lt stichtag abFassung = false) :
    ergebnis stichtag r z w = some .frei := by
  unfold ergebnis genehmigungsfrei
  simp only [hs, Bool.false_eq_true, ite_false, Option.map_some, h]
  cases Wertung.oder (Wertung.oder (Wertung.ofBool (ausnahmeFestgestellt r)) (sachAusnahme r.art z))
    (familienAusnahme r.art z) <;> rfl

/-- Ausgewiesen (folgt unmittelbar aus den Definitionen): Ein einzelnes Feld zwischen Ehegatten oder eingetragenen Partnern ist bei keiner Vertragsart nach lit d oder e frei. -/
theorem feld_zwischen_ehegatten (art : Art) (z : Zusatz) (hg : z.gegenstand = .einzelnes)
    (he : z.erwerberin = .ehegatte ∨ z.erwerberin = .eingetragenerPartner) : familienAusnahme art z = .nein := by
  unfold familienAusnahme paarAusnahme
  rcases he with he | he <;> simp only [he, hg] <;> cases Wertung.ofBool _ <;> rfl

/-- Stiefkinder, Lebensgefährten und andere nicht Genannte sind nach lit d bis f nie frei. -/
theorem sonstige_nicht_frei (art : Art) (z : Zusatz) (he : z.erwerberin = .sonstige) :
    familienAusnahme art z = .nein := by
  have hk : kreis .sonstige z.miterwerb = .nein := by cases z.miterwerb <;> decide
  unfold familienAusnahme
  simp only [he]
  unfold verwandtenAusnahme
  rw [he, hk]
  split
  · rfl
  · cases uebergabeOderPacht art z <;> rfl

/-- Bei Verwandten hängt alles am Betrieb als Ganzem: Für ein einzelnes Feld oder eine bloße Gemeinschaft gilt lit f
    nicht, auch nicht für Kinder. -/
theorem verwandte_nur_ganzer_betrieb (art : Art) (z : Zusatz) (hg : z.gegenstand ≠ .betriebGanz) :
    verwandtenAusnahme art z = .nein := by
  unfold verwandtenAusnahme
  simp [hg]

/-- Erwirbt jemand mit, der weder Partner der Person ist noch selbst zum Kreis gehört, greift lit d bis f nicht. -/
theorem fremder_miterwerb (art : Art) (z : Zusatz) (h : z.miterwerb = .andere) :     familienAusnahme art z = .nein := by
  have hk : ∀ e, kreis e .andere = .nein := fun e => by cases e <;> decide
  have hu : ∀ w : Wertung, Wertung.und w .nein = .nein := fun w => by cases w <;> rfl
  have hb : (Miterwerb.andere == Miterwerb.niemand) = false := by decide
  unfold familienAusnahme verwandtenAusnahme
  rw [h, hk, hb]
  split <;> first
    | exact hu _
    | (split <;> first | rfl | exact hu _)

/-- Ein Muster für die Beispiele: ein Vertrag über ein einzelnes Feld, ohne jede Ausnahme. -/
def musterZusatz : Zusatz :=
  { nurDienstbarkeiten := false, erwerberin := .sonstige, gegenstand := .einzelnes, miterwerb := .niemand,
    uebergabe := .ja, verpachtung := false, miteigentum := .keines, ausgedinge := false, enteignung := false }

/-- Ein Muster für die Beispiele: Verkauf eines Ackers ohne Ausnahme nach lit a, b, c, j und Abs 3. -/
def musterAcker : Rechtsgeschaeft :=
  { art := .eigentum, landwirtschaftlich := true, agrarverfahren := false, liegenschaftsteilung := false,
    oeffentlicherZweck := false, ohneWirtschaftsgebaeude := false, ueberlassungM2 := 0, arrondierungZweck := false,
    arrondierungM2 := 0 }

/-- Zwei Kinder gemeinsam: offen. Verkauf, bei dem nicht feststeht, ob er eine Übergabe ist: offen. Eine Überlassung ist
    nur als Verpachtung erfasst. -/
example : familienAusnahme .eigentum
      { musterZusatz with erwerberin := .geradeLinie, gegenstand := .betriebGanz, miterwerb := .weitereKreisperson } = .offen
    ∧ familienAusnahme .eigentum
      { musterZusatz with erwerberin := .nichteOderNeffe, gegenstand := .betriebGanz, uebergabe := .offen } = .offen
    ∧ familienAusnahme .ueberlassung
      { musterZusatz with erwerberin := .geradeLinie, gegenstand := .betriebGanz } = .nein
    ∧ familienAusnahme .ueberlassung
      { musterZusatz with erwerberin := .geradeLinie, gegenstand := .betriebGanz, verpachtung := true } = .ja := by
  decide

/-- LVwG Kärnten 24. 2. 2025 (ECLI:AT:LVWGKA:2025:KLVwG.S3.1707.8.2024): Die Übergabe des ganzen Hofs an den Stiefsohn ist
    nicht nach lit f befreit; keine Analogie zum leiblichen Kind. -/
theorem stiefsohn_nicht_frei (art : Art) :
    familienAusnahme art { musterZusatz with erwerberin := .sonstige, gegenstand := .betriebGanz } = .nein :=
  sonstige_nicht_frei _ _ rfl

/-- Hofübergabe an die Tochter. -/
example : ergebnis ⟨2026, 1, 1⟩ musterAcker { musterZusatz with erwerberin := .geradeLinie, gegenstand := .betriebGanz }
    { spekulativ := .ja } = some .frei :=
  ausnahme_macht_frei_ktn _ _ _ _ (by decide)

/-- Ein Feld an die Tochter: § 10 entscheidet, hier versagt. -/
example : ergebnis ⟨2026, 1, 1⟩ musterAcker { musterZusatz with erwerberin := .geradeLinie } { spekulativ := .ja } =
    some .versagen := by decide

/-- Ein Feld an die Ehefrau: nicht frei. -/
example : familienAusnahme .eigentum { musterZusatz with erwerberin := .ehegatte } = .nein :=
  feld_zwischen_ehegatten _ _ rfl (Or.inl rfl)

/-- Miteigentum am Feld zwischen Ehegatten: frei. -/
example : familienAusnahme .eigentum { musterZusatz with erwerberin := .ehegatte, gegenstand := .gemeinschaft } = .ja := by
  decide

/-- Hof an die Ehefrau samt Fruchtgenuss: frei, auch als Fruchtnießung; ein Baurecht daran nicht. -/
example : familienAusnahme .fruchtgenuss { musterZusatz with erwerberin := .ehegatte, gegenstand := .betriebGanz } = .ja
    ∧ familienAusnahme .baurecht { musterZusatz with erwerberin := .ehegatte, gegenstand := .betriebGanz } = .nein := by
  decide

/-- Hof an den Neffen samt dessen Ehefrau: frei. Hof an den Onkel: offen. Hof an das Stiefkind: nicht frei. -/
example : familienAusnahme .eigentum
      { musterZusatz with erwerberin := .nichteOderNeffe, gegenstand := .betriebGanz, miterwerb := .partnerDerPerson } = .ja
    ∧ familienAusnahme .eigentum { musterZusatz with erwerberin := .onkelOderTante, gegenstand := .betriebGanz } = .offen
    ∧ familienAusnahme .eigentum { musterZusatz with gegenstand := .betriebGanz } = .nein
    ∧ familienAusnahme .fruchtgenuss { musterZusatz with erwerberin := .geschwister, gegenstand := .betriebGanz } = .nein := by
  decide

/-- Beim offenen Weg bleibt auch das Ergebnis offen. -/
example : ergebnis ⟨2026, 1, 1⟩ musterAcker
    { musterZusatz with erwerberin := .onkelOderTante, gegenstand := .betriebGanz } { spekulativ := .ja } = some .offen := by
  decide

/-- Aufhebung des Miteigentums, Ausgedinge (nur als Nutzungsrecht), Enteignung. -/
example : sachAusnahme .eigentum { musterZusatz with miteigentum := .aufhebung } = .ja
    ∧ sachAusnahme .eigentum { musterZusatz with miteigentum := .quotenaenderung } = .ja
    ∧ sachAusnahme .fruchtgenuss { musterZusatz with ausgedinge := true } = .ja
    ∧ sachAusnahme .ueberlassung { musterZusatz with ausgedinge := true } = .ja
    ∧ sachAusnahme .eigentum { musterZusatz with ausgedinge := true } = .nein
    ∧ sachAusnahme .baurecht { musterZusatz with ausgedinge := true } = .nein
    ∧ sachAusnahme .eigentum { musterZusatz with enteignung := true } = .ja
    ∧ sachAusnahme .eigentum musterZusatz = .nein := by decide

/-- Widersprüchliche Eingaben sind nie frei: Die bloßen Dienstbarkeiten helfen bei Eigentum nicht und bei den übrigen
    Arten höchstens zu `offen`; eine Gemeinschaft oder neue Quoten ohne Übertragung des Eigentums sind `offen`. -/
example : genehmigungsfrei ⟨2026, 1, 1⟩ musterAcker { musterZusatz with nurDienstbarkeiten := true } = some .nein
    ∧ sachAusnahme .fruchtgenuss { musterZusatz with nurDienstbarkeiten := true } = .offen
    ∧ sachAusnahme .baurecht { musterZusatz with miteigentum := .quotenaenderung } = .offen
    ∧ familienAusnahme .baurecht { musterZusatz with erwerberin := .ehegatte, gegenstand := .gemeinschaft } = .offen
    ∧ familienAusnahme .ueberlassung { musterZusatz with erwerberin := .ehegatte, gegenstand := .gemeinschaft } = .offen := by
  decide

/-- Der Tag vor der Fassung. -/
example : genehmigungsfrei ⟨2020, 12, 11⟩ musterAcker musterZusatz = none := by decide
example : genehmigungsfrei ⟨2020, 12, 12⟩ musterAcker musterZusatz = some .nein := by decide

end AustrianLawLean.KGVG.Ausnahmen
