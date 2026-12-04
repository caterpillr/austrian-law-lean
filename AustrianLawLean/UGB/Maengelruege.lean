/-!
# Mängelrüge beim Unternehmerkauf (§ 377 UGB)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. UGB § 377 (`NOR40069982`).

Zitate:
* **§ 377 Abs 1 UGB:** „Ist der Kauf für beide Teile ein unternehmensbezogenes Geschäft, so hat der
  Käufer dem Verkäufer Mängel der Ware, die er bei ordnungsgemäßem Geschäftsgang nach Ablieferung
  durch Untersuchung festgestellt hat oder feststellen hätte müssen, binnen angemessener Frist
  anzuzeigen.“
* **§ 377 Abs 2 UGB:** „Unterlässt der Käufer die Anzeige, so kann er Ansprüche auf Gewährleistung
  (§§ 922 ff. ABGB), auf Schadenersatz wegen des Mangels selbst (§ 933a Abs. 2 ABGB) sowie aus einem
  Irrtum über die Mangelfreiheit der Sache (§§ 871 f. ABGB) nicht mehr geltend machen.“
* **§ 377 Abs 3 UGB:** „Zeigt sich später ein solcher Mangel, so muss er ebenfalls in angemessener
  Frist angezeigt werden; andernfalls kann der Käufer auch in Ansehung dieses Mangels die in Abs. 2
  bezeichneten Ansprüche nicht mehr geltend machen.“
* **§ 377 Abs 4 UGB:** „Zur Erhaltung der Rechte des Käufers genügt die rechtzeitige Absendung der
  Anzeige; dies gilt auch dann, wenn die Anzeige dem Verkäufer nicht zugeht.“
* **§ 377 Abs 5 UGB:** „Der Verkäufer kann sich auf diese Vorschrift nicht berufen, wenn der Käufer
  beweist, dass der Verkäufer den Mangel vorsätzlich oder grob fahrlässig verursacht oder
  verschwiegen hat, oder wenn es sich um einen Viehmangel handelt, für den eine Vermutungsfrist
  (§ 925 ABGB) besteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UGB §377" --gericht Justiz` (16 Treffer, 10 gelesen).
* **RS0122080** (OGH, Abs 3): „Vorbild der Neuregelung des § 377 Abs 3 UGB war Art 39
  UN-Kaufrechtsübk, der zugunsten des Käufers großzügiger auszulegen ist als § 377 HGB und in dessen
  Anwendungsbereich Rechtsprechung und Lehre im Zweifel eine Frist von 14 Tagen für angemessen
  erachten.“ Das Modell lässt die angemessene Frist als Parameter und verwendet 14 Tage nur im
  Beispiel (**Anwendung**; der Rechtssatz sagt „im Zweifel“ und spricht von Abs 3).
* **RS0127766** (OGH, Abs 5): „Die Wortfolge ‚vorsätzlich oder grob fahrlässig‘ in § 377 Abs 5 UGB
  bezieht sich sowohl auf ‚verschweigen‘ als auch auf ‚verursachen‘.“ Das Modell fasst beides in
  einem Parameter `verkaeuferVorsatzOderGrobFahrlaessig` zusammen.
* **RS0014264** (OGH): Verbesserungszusage oder Verbesserungsversuch des Verkäufers sind „in der
  Regel“ ein schlüssiger Verzicht auf die Verspätungseinrede; nicht modelliert.

## Befunde

* **Verbraucher müssen nicht rügen (`verbraucherkauf_keine_ruegepflicht`):** Die Obliegenheit
  besteht nur, wenn der Kauf für beide Teile unternehmensbezogen ist.
* **Rechtzeitige Absendung genügt (`absendung_genuegt`):** Die Anzeige muss nicht ankommen (Abs 4).
* **Unterlassene Rüge verliert alle drei Ansprüche (`unterlassene_ruege_verliert`):** Gewährleistung,
  Schadenersatz wegen des Mangels selbst und Irrtumsanfechtung (Abs 2); nicht aber andere Ansprüche
  (zum Beispiel Mangelfolgeschäden), die hier nicht berührt werden.
* **Vorsatz und grobe Fahrlässigkeit des Verkäufers heben die Obliegenheit auf
  (`arglist_keine_ruegeobliegenheit`):** Er kann sich auf § 377 nicht berufen, wenn der Käufer beweist,
  dass der Verkäufer den Mangel vorsätzlich oder grob fahrlässig verursacht oder verschwiegen hat (Abs 5).

## Nicht modelliert

* Ob ein Geschäft „unternehmensbezogen“ ist (§ 343 UGB), die Art der Untersuchung (Abs 1 „bei
  ordnungsgemäßem Geschäftsgang“) und die Länge der angemessenen Frist: sie sind Parameter. Die
  Zeit zwischen Entdeckung und Absendung geht als ganze Tage ein.
* Die Beweislast (Abs 5: der Käufer muss die Arglist beweisen), Verbesserungszusagen des Verkäufers
  (RS0014264), Viehmängel mit Vermutungsfrist (als Parameter), Aliud- und Mengenfehler.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UGB.Maengelruege

/-- Der Kauf und der Mangel. -/
structure Kauf where
  /-- § 377 Abs 1: Der Kauf ist für beide Teile ein unternehmensbezogenes Geschäft. -/
  beideUnternehmer : Bool
  /-- § 377 Abs 5: Der Verkäufer hat den Mangel vorsätzlich oder grob fahrlässig verursacht oder
      verschwiegen (Käufer beweist). -/
  verkaeuferVorsatzOderGrobFahrlaessig : Bool := false
  /-- § 377 Abs 5: Viehmangel mit Vermutungsfrist (§ 925 ABGB). -/
  viehmangelMitVermutungsfrist : Bool := false
  deriving DecidableEq, Repr

/-- Was aus der Rüge folgt. -/
inductive Folge where
  /-- § 377 gilt nicht für diesen Kauf oder der Verkäufer kann sich darauf nicht berufen. -/
  | keineRuegeobliegenheit
  /-- Rechtzeitig angezeigt: Die Ansprüche bleiben erhalten (Abs 4). -/
  | ansprueche_erhalten
  /-- Nicht rechtzeitig angezeigt: Gewährleistung, Schadenersatz wegen des Mangels selbst und
      Irrtumsanfechtung sind verloren (Abs 2, 3). -/
  | ansprueche_verloren
  deriving DecidableEq, Repr

/-- § 377 Abs 1 und 5: Es besteht die Obliegenheit zur Mängelrüge. -/
def ruegeobliegenheit (k : Kauf) : Bool :=
  k.beideUnternehmer && !k.verkaeuferVorsatzOderGrobFahrlaessig && !k.viehmangelMitVermutungsfrist

/-- § 377 Abs 1 und 3: Die Anzeige geht „binnen angemessener Frist“ ab. `tage` sind die Tage von der
    Ablieferung (offener Mangel, Abs 1) oder von der Entdeckung (später gezeigter Mangel, Abs 3)
    bis zur Absendung; `frist` ist die angemessene Frist in Tagen. -/
def rechtzeitig (tage frist : Nat) : Bool := decide (tage ≤ frist)

/-- § 377 Abs 2 und 4: Folge für die Ansprüche des Käufers. -/
def folge (k : Kauf) (tageBisAbsendung frist : Nat) : Folge :=
  if !ruegeobliegenheit k then .keineRuegeobliegenheit
  else if rechtzeitig tageBisAbsendung frist then .ansprueche_erhalten
  else .ansprueche_verloren

/-- Wer als Verbraucher kauft (Kauf nicht für beide Teile unternehmensbezogen), muss nicht rügen. -/
theorem verbraucherkauf_keine_ruegepflicht (k : Kauf) (h : k.beideUnternehmer = false) (t f : Nat) :
    folge k t f = .keineRuegeobliegenheit := by
  simp [folge, ruegeobliegenheit, h]

/-- Arglist oder grobe Fahrlässigkeit des Verkäufers: keine Obliegenheit (Abs 5). -/
theorem arglist_keine_ruegeobliegenheit (k : Kauf) (h : k.verkaeuferVorsatzOderGrobFahrlaessig = true)
    (t f : Nat) : folge k t f = .keineRuegeobliegenheit := by
  simp [folge, ruegeobliegenheit, h]

/-- Beim Unternehmerkauf ohne Ausnahme: rechtzeitige Absendung erhält die Ansprüche, verspätete
    verliert sie (Abs 2 und 4). Je länger der Käufer wartet, desto schlechter: Absendung nach
    `t` Tagen verliert die Ansprüche nur, wenn auch jede spätere sie verliert. -/
theorem spaeter_nie_besser (k : Kauf) {t1 t2 : Nat} (f : Nat) (h : t1 ≤ t2)
    (hv : folge k t1 f = .ansprueche_verloren) : folge k t2 f = .ansprueche_verloren := by
  unfold folge rechtzeitig at *
  split at hv <;> simp_all
  omega

/-- Unternehmerkauf, kein Ausnahmegrund: Rüge nach 10 Tagen bei angemessener Frist von 14 Tagen
    erhält die Ansprüche, nach 20 Tagen sind sie verloren (Abs 2). -/
theorem unterlassene_ruege_verliert :
    folge { beideUnternehmer := true } 10 14 = .ansprueche_erhalten ∧
    folge { beideUnternehmer := true } 20 14 = .ansprueche_verloren := by decide

/-- Die Absendung genügt (Abs 4): Das Modell fragt nur, wann abgesendet wurde, nicht, ob die Anzeige
    ankam. Gleicher Tag der Absendung wie die Frist: noch rechtzeitig. -/
theorem absendung_genuegt :
    folge { beideUnternehmer := true } 14 14 = .ansprueche_erhalten := by decide

/-- Alle drei Ausgänge: Verbraucher, Viehmangel und Arglist ohne Obliegenheit, sonst erhalten oder
    verloren. -/
theorem alle_ausgaenge :
    folge { beideUnternehmer := false } 100 14 = .keineRuegeobliegenheit ∧
    folge { beideUnternehmer := true, viehmangelMitVermutungsfrist := true } 100 14 = .keineRuegeobliegenheit ∧
    folge { beideUnternehmer := true, verkaeuferVorsatzOderGrobFahrlaessig := true } 100 14
      = .keineRuegeobliegenheit ∧
    folge { beideUnternehmer := true } 1 14 = .ansprueche_erhalten ∧
    folge { beideUnternehmer := true } 15 14 = .ansprueche_verloren := by decide

end AustrianLawLean.UGB.Maengelruege
