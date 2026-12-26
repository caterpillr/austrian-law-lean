import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wasserrechtsgesetz 1959: Tanks und Leitungen mit wassergefährdenden Stoffen, Altanlagen (§§ 31a, 31d)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Wasserrechtsgesetz 1959 (WRG, BGBl. Nr. 215/1959, Gesetzesnummer `10010290`): § 31a (`NOR40127544`),
§ 31d (`NOR40023241`). § 31a gilt in dieser Fassung seit 31. März 2011, § 31d seit 11. August 2001.

Dazu die Verordnung zu § 31a Abs 3, BGBl. II Nr. 4/1998 (seit 13. Jänner 1998, § 1 `NOR12141831`, ersetzt BGBl. II Nr. 323/1997). Für frühere Tage liefert das Modell keine Antwort.

Zitate:
* **§ 31a WRG:**
  * § 31a Abs 1 Satz 1: „Anlagen zur Lagerung oder Leitung wassergefährdender Stoffe müssen so beschaffen sein und so errichtet, betrieben und aufgelassen werden, daß eine Verunreinigung der Gewässer oder eine sonstige nachteilige Veränderung ihrer Eigenschaften nicht zu erwarten ist.“
  * § 31a Abs 1 Satz 2: „Wassergefährdend sind Stoffe, die zufolge ihrer schädlichen Eigenschaften für den Menschen oder für Wassertiere oder -pflanzen, insbesondere wegen Giftigkeit, geringer biologischer Abbaubarkeit, Anreicherungsfähigkeit, sensorischer Auswirkungen und Mobilität, bei Einwirkung auf Gewässer deren ökologischen Zustand oder Nutzbarkeit, vor allem zur Wasserversorgung, nachhaltig zu beeinträchtigen vermögen.“
  * § 31a Abs 2 Satz 1: „Für Anlagen nach Abs. 1 ist, sofern dieses Bundesgesetz nicht anderes bestimmt, keine wasserrechtliche Bewilligung erforderlich.“
  * § 31a Abs 2 Satz 2: „Die §§ 34, 35, 37 und 54 werden davon nicht berührt.“
  * § 31a Abs 3: „Anlagen nach Abs. 1, die auf Grund ihres Gefährdungspotentials, ihrer Bauweise, ihrer Häufigkeit oder auf Grund gemeinschaftsrechtlicher Bestimmungen einer Kontrolle bedürfen, sind durch Verordnung des Bundesministers für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft zu bezeichnen und sind gegebenenfalls Mengenschwellen festzulegen.“
  * § 31a Abs 4 Satz 1: „Anlagen zur Lagerung oder Leitung wassergefährdender Stoffe nach Abs. 3 sind vor deren Errichtung oder wesentlicher Änderung der zuständigen Behörde zu melden.“
  * § 31a Abs 4 Satz 2: „Zuständige Behörde für die Meldung von Anlagen zur Beheizung von Gebäuden sowie für Anlagen, die ausschließlich zur Betankung von Kraftfahrzeugen mit Dieselkraftstoffen bis zu einer Lagerkapazität von 5 000 kg dienen, ist der Bürgermeister.“
  * § 31a Abs 5: „Der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft kann durch Verordnung eine Bewilligungspflicht für die Errichtung oder wesentliche Änderung von Anlagen zur Lagerung oder Leitung wassergefährdender Stoffe festlegen, soweit dies gemeinschaftsrechtlich geboten ist und eine Bewilligungspflicht nicht bereits in anderen bundesrechtlichen Vorschriften, die gewässerschutzrelevante Kriterien berücksichtigen, vorgesehen ist.“
  * § 31a Abs 6 Satz 1: „Bei Anlagen, die nach anderen bundesrechtlichen Vorschriften einer Anzeige oder Bewilligung bedürfen, nach denen die gewässerschutzrelevanten Kriterien berücksichtigt werden, entfällt die wasserrechtliche Meldepflicht.“
  * § 31a Abs 6 Satz 2: „Die §§ 21a, 27 Abs. 4, 29, 55 Abs. 5, 133 Abs. 2 und 138 sind sinngemäß auf diese Anlagen anwendbar.“
  * § 31a Abs 7 Satz 1: „Die für die Aufsicht zuständige Behörde ist“
  * § 31a Abs 7 Z 1: „für Anlagen, die dem Gewerberecht, dem Eisenbahnrecht, dem Luftreinhalterecht, dem Rohrleitungsrecht, dem Bergrecht, dem Schiffahrtsrecht, dem Luftfahrtsrecht unterliegen, die nach diesen Vorschriften zuständige Behörde,“
  * § 31a Abs 7 Z 2: „für Anlagen zur Beheizung von Gebäuden sowie zur Betankung von Kraftfahrzeugen mit Dieselkraftstoff gemäß Abs. 4, soweit sie nicht unter Z 1 fallen, der Bürgermeister,“
  * § 31a Abs 7 Z 3: „sonst die Wasserrechtsbehörde.“
  * § 31a Abs 7 Schluss: „(Anm.: Abs. 8 aufgehoben durch BGBl. I Nr. 155/1999)“
* **§ 31d WRG:**
  * § 31d Satz 1: „Anlagen und Maßnahmen, für die mit § 31c eine wasserrechtliche Bewilligungspflicht ab dem 1. Juli 1990 eingeführt wurde und die am 1. Juli 1990 bereits bestanden haben, gelten als bewilligt, wenn sie binnen Jahresfrist unter Angabe der Lage und der wesentlichen Merkmale der Anlage sowie des Berechtigten der Behörde angezeigt werden, oder wenn nach Ablauf dieser Frist der Berechtigte den gesetzmäßigen Bestand der Anlage zum Stichtag nachweist.“
  * § 31d Satz 2: „Diese Anzeigen sind nicht gebührenpflichtig.“
* **BGBl. II Nr. 4/1998:**
  * § 1 Abs 1: „Kontrollbedürftig sind Anlagen zur Lagerung und Leitung von Brenn- und Kraftstoffen auf Mineralölbasis einschließlich von Rohölen mit einem Stockpunkt von plus 25 ºCelsius und darunter, wenn die in Betracht kommende Menge 1 000 l übersteigt.“
  * § 1 Abs 2: „Unter der in Betracht kommenden Menge ist im Falle einer Lagerung der Nutzinhalt der Anlage, im Falle der Leitung ihr Fassungsvermögen zu verstehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Verordnung nennt als Grundlage § 31a Abs 3 (PDF des BGBl. II Nr. 4/1998 gelesen).

## Rechtsprechung

Abgefragt am 26. 12. 2026: Justiz `WRG §31a` (1 Treffer: RS0082473, ein Satz zu den §§ 31 bis 34, siehe `WRG.Gewaesserziele30`), `WRG §31d` (0); VwGH `WRG 1959 §31a` (35 Treffer; die Kopfzeilen der ersten zehn angesehen, Texte nicht gelesen: sie betreffen ältere Fassungen
oder andere Fragen). VfGH nicht abgefragt.

## Annahmen

* „Bis zu einer Lagerkapazität von 5 000 kg“ gehört zur Betankung mit Diesel, nicht zur Beheizung von Gebäuden (der Relativsatz bezieht sich auf die zweite Art von Anlagen); 5 000 kg selbst sind erfasst.
* Die Menge der Verordnung ist in Litern (Nutzinhalt oder Fassungsvermögen), die Grenze des Abs 4 in Kilogramm: beides sind getrennte Eingaben.
* Die Verordnung bezeichnet nur Mineralöl-Brenn- und Kraftstoffe und Rohöl. Ob eine andere Verordnung nach Abs 3 gilt, wurde nicht gefunden (RIS, Bundesrecht, Titel ‚wassergefährdend*‘, 17 Treffer) und bleibt für andere Stoffe offen.
* „vor deren Errichtung“: Eine Meldung am selben Tag wie der Baubeginn ist offen.

## Befunde

* **Meldepflicht für Öltanks über 1 000 Liter (`wrg_oeltank_meldepflicht`):** Ein Lager für Mineralöl-Brennstoffe mit mehr als 1 000 l Nutzinhalt ist vor der Errichtung zu melden, außer nach anderem Bundesrecht ist eine Anzeige oder Bewilligung nötig, die den Gewässerschutz berücksichtigt.
* **Bürgermeister bei Heizung und Diesel bis 5 000 kg (`wrg_buergermeister_zustaendig`):** Für Heizungsanlagen unabhängig von der Menge, für Diesel-Betankungsanlagen nur bis 5 000 kg.
* **Keine Wasserrechtsbewilligung (`wrg_keine_bewilligung`):** Solche Anlagen brauchen nach Abs 2 keine wasserrechtliche Bewilligung, sofern das Gesetz nichts anderes bestimmt.

## Nicht modelliert

* Die Verordnung nach Abs 5 (Bewilligungspflicht), die Auflagen für bestehende Anlagen und Verfahren der Aufsicht.
* @nicht-modelliert p31a/abs2/satz2: die §§ 34, 35, 37 und 54 bleiben unberührt, Verweis
* @nicht-modelliert p31a/abs3: Verordnungsauftrag; die Verordnung steht in `kontrollbeduerftig`
* @nicht-modelliert p31a/abs5: Verordnungsermächtigung für eine Bewilligungspflicht
* @nicht-modelliert p31a/abs6/satz2: sinngemäße Anwendung anderer Paragraphen
* @nicht-modelliert p31d/t1/satz2: Gebührenbefreiung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31a, 31d WRG: Meldepflicht für Öltanks nach BGBl. II Nr. 4/1998, Bürgermeister, Aufsicht, Altanlagen vom 1. Juli 1990 | `wrg_oeltank_meldepflicht`, `wrg_buergermeister_zustaendig`, `wrg_altanlage_bewilligt`

namespace AustrianLawLean.WRG.Lageranlagen31a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ab diesem Tag gilt die gelesene Fassung des § 31a. -/
def stand : Datum := ⟨2011, 3, 31⟩
/-- Ab diesem Tag gilt die gelesene Fassung des § 31d. -/
def stand31d : Datum := ⟨2001, 8, 11⟩

/-- § 31a Abs 1 Satz 1 WRG: die Anlage genügt, wenn weder eine Verunreinigung noch eine sonstige nachteilige Veränderung zu erwarten ist.
    @key p31a/abs1/satz1 -/
def anforderungErfuellt (verunreinigungZuErwarten nachteiligeVeraenderungZuErwarten : Wertung) : Wertung :=
  verunreinigungZuErwarten.nicht.und nachteiligeVeraenderungZuErwarten.nicht

/-- § 31a Abs 1 Satz 2 WRG: wassergefährdend ist ein Stoff mit schädlichen Eigenschaften, der Zustand oder Nutzbarkeit des Gewässers nachhaltig beeinträchtigen kann (beides).
    @key p31a/abs1/satz2 -/
def wassergefaehrdend (schaedlicheEigenschaften kannNachhaltigBeeintraechtigen : Wertung) : Wertung :=
  schaedlicheEigenschaften.und kannNachhaltigBeeintraechtigen

/-- § 31a Abs 2 Satz 1 WRG: keine wasserrechtliche Bewilligung, außer das Gesetz bestimmt anderes.
    @key p31a/abs2/satz1 -/
def bewilligungNoetigNach31a (tag : Datum) (gesetzBestimmtAnderes : Wertung) : Option Wertung :=
  if Datum.lt tag stand then none
  else some (match gesetzBestimmtAnderes with | .nein => .nein | .ja => .offen | .offen => .offen)

/-- Die Stoffe, soweit die Verordnung sie unterscheidet. -/
inductive Stoff where
  /-- Brenn- oder Kraftstoff auf Mineralölbasis (Heizöl, Diesel, Benzin). -/
  | mineraloelbrennstoff
  /-- Rohöl mit dem Stockpunkt in ganzen Grad Celsius. -/
  | rohoel (stockpunktGrad : Int)
  /-- Ein anderer Stoff. -/
  | anderer
  deriving DecidableEq, Repr

/-- BGBl. II Nr. 4/1998 § 1: kontrollbedürftig nach § 31a Abs 3? Mineralöl-Brennstoffe und Rohöl mit Stockpunkt bis +25 °C, wenn die Menge in Litern (Nutzinhalt oder Fassungsvermögen) 1 000 übersteigt.
    Andere Stoffe: die Verordnung nennt sie nicht, ob eine andere Verordnung gilt, ist offen. -/
def kontrollbeduerftig (tag : Datum) (s : Stoff) (liter : Nat) : Option Wertung :=
  if Datum.lt tag stand then none
  else some (match s with
    | .mineraloelbrennstoff => Wertung.ofBool (decide (1000 < liter))
    | .rohoel p => Wertung.ofBool (decide (p ≤ 25) && decide (1000 < liter))
    | .anderer => .offen)

/-- § 31a Abs 4 Satz 1 und Abs 6 Satz 1 WRG: meldepflichtig vor Errichtung oder wesentlicher Änderung, außer die Anlage braucht nach anderem Bundesrecht eine Anzeige oder Bewilligung, die den
    Gewässerschutz berücksichtigt.
    @key p31a/abs4/satz1
    @key p31a/abs6/satz1 -/
def meldepflicht (tag : Datum) (s : Stoff) (liter : Nat) (errichtungOderWesentlicheAenderung : Bool) (andereBundesrechtlichePruefung : Wertung) : Option Wertung :=
  if !errichtungOderWesentlicheAenderung then (kontrollbeduerftig tag s liter).map (fun _ => .nein)
  else (kontrollbeduerftig tag s liter).map (fun k => k.und andereBundesrechtlichePruefung.nicht)

/-- Ob die Meldung vor der Errichtung erfolgte. -/
def meldungRechtzeitig (tag meldetag baubeginn : Datum) : Option Wertung :=
  if Datum.lt tag stand then none
  else some (if Datum.lt meldetag baubeginn then .ja else if meldetag = baubeginn then .offen else .nein)

/-- Die Verwendung der Anlage für die Zuständigkeit. -/
inductive Zweck where
  /-- Beheizung von Gebäuden. -/
  | heizung
  /-- Ausschließlich Betankung von Kraftfahrzeugen mit Diesel, mit der Lagerkapazität in Kilogramm. -/
  | dieselTankstelle (kapazitaetKg : Nat)
  | sonstiges

/-- § 31a Abs 4 Satz 2: fällt die Anlage in die Bürgermeister-Zuständigkeit? -/
def buergermeisterZweck : Zweck → Bool
  | .heizung => true
  | .dieselTankstelle kg => decide (kg ≤ 5000)
  | .sonstiges => false

/-- Die Behörde. -/
inductive Behoerde where
  | buergermeister
  /-- Die nach dem Gewerbe-, Eisenbahn-, Luftreinhalte-, Rohrleitungs-, Berg-, Schifffahrts- oder Luftfahrtrecht zuständige Behörde. -/
  | nachAnderemRecht
  | wasserrechtsbehoerde
  /-- Abs 4 nennt sie nicht. -/
  | hierNichtBestimmt
  deriving DecidableEq, Repr

/-- § 31a Abs 4 Satz 2 WRG: zuständig für die Meldung.
    @key p31a/abs4/satz2 -/
def meldebehoerde (tag : Datum) (z : Zweck) : Option Behoerde :=
  if Datum.lt tag stand then none else some (if buergermeisterZweck z then .buergermeister else .hierNichtBestimmt)

/-- § 31a Abs 7 WRG: zuständig für die Aufsicht. Z 1 geht vor, dann der Bürgermeister, sonst die Wasserrechtsbehörde.
    @key p31a/abs7/satz1
    @key p31a/abs7/z1
    @key p31a/abs7/z2
    @key p31a/abs7/z3 -/
def aufsichtsbehoerde (tag : Datum) (unterliegtAnderemRecht : Bool) (z : Zweck) : Option Behoerde :=
  if Datum.lt tag stand then none
  else some (if unterliegtAnderemRecht then .nachAnderemRecht else if buergermeisterZweck z then .buergermeister else .wasserrechtsbehoerde)

/-- § 31d Satz 1 WRG: Gilt eine Altanlage als bewilligt? Die Anlage oder Maßnahme braucht seit 1. Juli 1990 eine Bewilligung nach § 31c und bestand an diesem Tag; dann Anzeige mit allen Angaben
    binnen Jahresfrist (bis 1. Juli 1991) oder nach deren Ablauf Nachweis des gesetzmäßigen Bestands zum Stichtag.
    @key p31d/t1/satz1 -/
def altanlageBewilligt (tag : Datum) (erfasstVon31cNeuPflicht bestandAm1Juli1990 : Wertung) (anzeigetag : Option Datum) (angabenVollstaendig : Bool) (bestandNachgewiesen : Wertung) : Option Wertung :=
  if Datum.lt tag stand31d then none
  else
    let angezeigt : Bool := match anzeigetag with
      | some d => !Datum.lt ⟨1991, 7, 1⟩ d && angabenVollstaendig
      | none => false
    some ((erfasstVon31cNeuPflicht.und bestandAm1Juli1990).und ((Wertung.ofBool angezeigt).oder bestandNachgewiesen))

/-- Ein Heizöltank mit mehr als 1 000 Litern ist zu melden, mit genau 1 000 nicht; nach anderem Bundesrecht anzeigepflichtige Anlagen sind befreit. -/
theorem wrg_oeltank_meldepflicht :
    meldepflicht stand .mineraloelbrennstoff 1001 true .nein = some .ja ∧ meldepflicht stand .mineraloelbrennstoff 1000 true .nein = some .nein ∧
    meldepflicht stand .mineraloelbrennstoff 1001 true .ja = some .nein ∧ meldepflicht stand .mineraloelbrennstoff 1001 true .offen = some .offen ∧
    meldepflicht stand .mineraloelbrennstoff 1001 false .nein = some .nein ∧ meldepflicht stand (.rohoel 25) 2000 true .nein = some .ja ∧
    meldepflicht stand (.rohoel 26) 2000 true .nein = some .nein ∧ meldepflicht stand .anderer 9999 true .nein = some .offen ∧
    meldepflicht ⟨2011, 3, 30⟩ .mineraloelbrennstoff 1001 true .nein = none := by decide

/-- Heizung beim Bürgermeister unabhängig von der Menge, Diesel nur bis 5 000 kg; für die Aufsicht geht anderes Recht vor. -/
theorem wrg_buergermeister_zustaendig :
    meldebehoerde stand .heizung = some .buergermeister ∧ meldebehoerde stand (.dieselTankstelle 5000) = some .buergermeister ∧
    meldebehoerde stand (.dieselTankstelle 5001) = some .hierNichtBestimmt ∧ meldebehoerde stand .sonstiges = some .hierNichtBestimmt ∧
    aufsichtsbehoerde stand false .heizung = some .buergermeister ∧ aufsichtsbehoerde stand false (.dieselTankstelle 5001) = some .wasserrechtsbehoerde ∧
    aufsichtsbehoerde stand false .sonstiges = some .wasserrechtsbehoerde ∧ aufsichtsbehoerde stand true .heizung = some .nachAnderemRecht ∧
    meldebehoerde ⟨2011, 3, 30⟩ .heizung = none ∧ aufsichtsbehoerde ⟨2011, 3, 30⟩ false .heizung = none := by decide

/-- Vor dem Baubeginn gemeldet ist rechtzeitig, am selben Tag offen, danach nicht. -/
theorem wrg_meldung_grenzen :
    meldungRechtzeitig stand ⟨2026, 4, 30⟩ ⟨2026, 5, 1⟩ = some .ja ∧ meldungRechtzeitig stand ⟨2026, 5, 1⟩ ⟨2026, 5, 1⟩ = some .offen ∧
    meldungRechtzeitig stand ⟨2026, 5, 2⟩ ⟨2026, 5, 1⟩ = some .nein ∧ meldungRechtzeitig ⟨2011, 3, 30⟩ ⟨2011, 1, 1⟩ ⟨2011, 5, 1⟩ = none := by decide

/-- § 31d: Anzeige bis 1. Juli 1991 oder Nachweis; die Anzeige nach dem Tag zählt nicht, eine unvollständige auch nicht; ohne Bestand am 1. Juli 1990 nie. -/
theorem wrg_altanlage_bewilligt :
    altanlageBewilligt stand31d .ja .ja (some ⟨1991, 7, 1⟩) true .nein = some .ja ∧ altanlageBewilligt stand31d .ja .ja (some ⟨1991, 7, 2⟩) true .nein = some .nein ∧
    altanlageBewilligt stand31d .ja .ja (some ⟨1991, 1, 1⟩) false .nein = some .nein ∧ altanlageBewilligt stand31d .ja .ja none true .ja = some .ja ∧
    altanlageBewilligt stand31d .ja .nein (some ⟨1991, 1, 1⟩) true .ja = some .nein ∧ altanlageBewilligt stand31d .nein .ja none true .ja = some .nein ∧
    altanlageBewilligt ⟨2001, 8, 10⟩ .ja .ja none true .ja = none := by decide

/-- § 31a Abs 1 und 2: die Anforderung, der Stoffbegriff und die fehlende Bewilligungspflicht. -/
theorem wrg_keine_bewilligung :
    bewilligungNoetigNach31a stand .nein = some .nein ∧ bewilligungNoetigNach31a stand .ja = some .offen ∧ bewilligungNoetigNach31a ⟨2011, 3, 30⟩ .nein = none ∧
    anforderungErfuellt .nein .nein = .ja ∧ anforderungErfuellt .ja .nein = .nein ∧ anforderungErfuellt .nein .ja = .nein ∧
    wassergefaehrdend .ja .ja = .ja ∧ wassergefaehrdend .ja .nein = .nein ∧ wassergefaehrdend .nein .ja = .nein := by decide

/-- Fassungstage, die Mengenschwelle für Rohöl, eine offene Bestimmung nach Abs 2 und eine Altanlage ohne Anzeige und ohne Nachweis. -/
theorem wrg_lager_randfaelle :
    bewilligungNoetigNach31a ⟨2011, 3, 31⟩ .nein = some .nein ∧ bewilligungNoetigNach31a ⟨2011, 3, 30⟩ .nein = none ∧ bewilligungNoetigNach31a stand .offen = some .offen ∧
    altanlageBewilligt ⟨2001, 8, 11⟩ .ja .ja none true .ja = some .ja ∧ altanlageBewilligt ⟨2001, 8, 10⟩ .ja .ja none true .ja = none ∧
    altanlageBewilligt stand31d .ja .ja none true .nein = some .nein ∧
    kontrollbeduerftig stand (.rohoel 25) 1000 = some .nein ∧ kontrollbeduerftig stand (.rohoel 25) 1001 = some .ja := by decide

end AustrianLawLean.WRG.Lageranlagen31a
