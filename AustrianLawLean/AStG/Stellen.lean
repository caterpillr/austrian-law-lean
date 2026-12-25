import AustrianLawLean.AStG.Ablehnung

/-!
# Alternative-Streitbeilegung-Gesetz (AStG): Pflichten der AS-Stellen, Schlichter und unberechtigtes Zeichen

Quelle: RIS, Alternative-Streitbeilegung-Gesetz (AStG), Gesetzesnummer 20009242, Fassung vom 25. Dezember 2026, CC BY 4.0. Fassung:
§ 7 (`NOR40173788`), § 8 (`NOR40202322`), § 9 (`NOR40173790`), § 10 (`NOR40173791`), § 11 (`NOR40173792`), § 30 (`NOR40173811`).

**§ 7 AStG** (`NOR40173788`): Abs 2: „AS-Stellen müssen auf ihrer Website, auf Antrag auch auf einem dauerhaften Datenträger sowie
auf jede andere Weise, die sie für geeignet halten, eindeutig und leicht verständlich jedenfalls folgende Informationen
veröffentlichen: 1. Kontaktangaben, einschließlich Postanschrift und E-Mail-Adresse, 2. den Umstand, ob es sich um eine notifizierte
AS-Stelle handelt, […] 4. gegebenenfalls die Zugehörigkeit zu Netzwerken von AS-Stellen zur Erleichterung grenzübergreifender
Streitbeilegung, […] 12. gegebenenfalls Kosten, die von den Parteien zu tragen sind, 13. die Rechtswirkungen des Ergebnisses des
Verfahrens, 14. gegebenenfalls wie ein Ergebnis vollstreckbar gemacht werden kann und 15. die durchschnittliche Verfahrensdauer.“
Abs 3: „AS-Stellen haben ihren Tätigkeitsbericht gemäß § 9 auf ihrer Website zu veröffentlichen.“

**§ 8 Abs 1 AStG** (`NOR40202322`): „AS-Stellen haben 1. sicherzustellen, dass Beschwerden samt Unterlagen on- und offline
eingereicht werden können, 2. den Austausch von Informationen zwischen den Parteien auf elektronischem Wege oder gegebenenfalls auf
dem Postweg zu ermöglichen, 3. sowohl inländische als auch grenzübergreifende Streitigkeiten zu akzeptieren und 4. bei Bedarf
Schulungen für die Schlichter anzubieten.“

**§ 9 AStG** (`NOR40173790`): „AS-Stellen haben jährlich einen Tätigkeitsbericht zu erstellen. Dieser hat zumindest Informationen zu
beinhalten über 1. die Anzahl und Art der eingelangten Beschwerden, […]“ (neun Ziffern).

**§ 10 AStG** (`NOR40173791`): Abs 2: „Der Schlichter ist auf mindestens drei Jahre zu bestellen. Er darf nur abberufen werden, wenn
1. Tatsachen vorliegen, die eine unabhängige und unparteiische Ausübung der Tätigkeit als Schlichter nicht mehr erwarten lassen,
2. er nicht nur vorübergehend an der Ausübung der Tätigkeit als Schlichter gehindert ist oder 3. ein anderer wichtiger Grund
vorliegt.“ Abs 3: „Der Schlichter hat alle Umstände, die geeignet sind, seine Unabhängigkeit oder Unparteilichkeit zu
beeinträchtigen, oder die Interessenkonflikte mit einer der Parteien entstehen lassen oder auch nur diesen Eindruck erwecken können,
unverzüglich gegenüber der Leitung der AS-Stelle offenzulegen. Handelt es sich beim Schlichter um den Leiter der AS-Stelle, so hat
die Offenlegung gegenüber der Stellvertretung zu erfolgen.“ Abs 5: „Sofern der Schlichter ausschließlich von einem Berufs- oder
Wirtschaftsverband, dessen Mitglied der Unternehmer ist, beschäftigt oder vergütet wird, hat er über einen gesonderten Rechnungskreis
und ausreichende Mittel zu verfügen.“

**§ 11 AStG** (`NOR40173792`): „Werden kollegiale Gremien als Schlichtungsorgan eingesetzt, so sind sie mit der jeweils gleichen Anzahl
von Vertretern der Verbraucherinteressen und von Vertretern der Unternehmerinteressen zu besetzen.“

**§ 30 AStG** (`NOR40173811`): „Wer ein AS-Stellen-Zeichen führt, ohne dazu berechtigt zu sein, begeht eine Verwaltungsübertretung
und ist mit Geldstrafe bis zu 3 000 Euro zu bestrafen.“

## Geltungsbeginn

§ 31 Abs 1 AStG: Die §§ 7 bis 11 und 30 sind erst ab dem 9. Jänner 2016 anzuwenden (`Ablehnung.anwendbarAm`); jede Funktion nimmt
den `stichtag` und liefert davor `none`. Die §§ 7, 9, 10, 11 und 30 führt das RIS in einer Fassung. § 8 steht in der Fassung
BGBl. I Nr. 32/2018; die Änderung betrifft Abs 2 (§ 31 Abs 2), die frühere Fassung des Abs 1 wurde nicht gelesen, das Modell gibt
Abs 1 für alle Tage ab 2016 in der geltenden Fassung aus (**Annahme**).

## Annahmen und Lesarten

* **Stichtag:** `stichtag` ist der Tag des beurteilten Vorgangs (Ablehnung, Bestellung, Vorschlag). Wie Verfahren zu behandeln sind,
  die vor dem 9. Jänner 2016 begonnen haben und danach fortlaufen, sagt § 31 Abs 1 nicht näher; das Modell beurteilt das nicht.
* **„gegebenenfalls“ (§ 7 Abs 2 Z 4, 10, 12, 14):** Diese Angaben sind nur Pflicht, soweit es etwas anzugeben gibt; ob, ist Eingabe.
* **Drei Jahre (§ 10 Abs 2; Lesart):** Beginn und Ende der Bestellung sind erste und letzte Tage. Eine Bestellung ab 1. Jänner 2027
  bis einschließlich 31. Dezember 2029 dauert drei Jahre. Eine unbefristete Bestellung (`bis = none`) erfüllt die Mindestdauer.
  Eine Bestellung vor dem 9. Jänner 2016 beurteilt das Modell nicht.
* **Abberufung (§ 10 Abs 2 Satz 2):** „darf nur abberufen werden, wenn“ nennt eine notwendige Bedingung. `ja` heißt: Einer der drei
  Gründe liegt vor; ob andere Vorschriften die Abberufung zusätzlich binden, sagt das Modell nicht.
* **Kollegialorgan (§ 11):** Geprüft wird nur die Parität der beiden Interessengruppen. Ein weiteres Mitglied ohne Zuordnung (etwa
  eine Vorsitzende) verbietet der Wortlaut nicht; das Modell zählt es nicht.
* **§ 30 (Grenze):** „bis zu 3 000 Euro“ ist die Obergrenze; die Höhe im Einzelfall ist Ermessen.

## Rechtsprechung

Keine. Abfragen am 25. Dezember 2026: `ris.py judikatur "AStG §7"` und `"AStG §10"` (Justiz): kein Treffer; die Abfragen zum
Kurztitel stehen in `AStG.Ablehnung`. Materialien nicht gelesen.

## Befunde

* **Eine Bestellung unter drei Jahren genügt nicht (`bestellung_grenze`):** Ab 1. Jänner 2027 reicht das Ende am 31. Dezember 2029, ein
  Ende am 30. Dezember 2029 nicht.
* **Ohne Grund keine Abberufung (`abberufung_ohne_grund`).**
* **Ein Gremium aus zwei Lagern hat eine gerade Zahl von Interessenvertretern (`paritaet_gerade`).**

## Nicht modelliert

* § 7 Abs 1 (laufend aktualisierte Website) und die Form der Veröffentlichung nach Abs 2 (dauerhafter Datenträger auf Antrag);
  die Kurzbeschreibung der Z 3 bis 15 jenseits ihrer Aufzählung.
* § 10 Abs 1 (Unabhängigkeit, Kenntnisse, Erfahrung): Wertungen ohne Rechenregel. § 10 Abs 4 (Ersetzung bei Befangenheit) außer dem
  Empfänger der Offenlegung.
* § 30: das Recht zum Führen des Zeichens selbst (§ 5), Versuch, Verfahren.

@nicht-modelliert 20009242/p7/abs1: Pflicht zur laufend aktualisierten Website, eine Tatsache ohne Rechenregel.
@nicht-modelliert 20009242/p8/abs2: Datenverarbeitung und Löschzeitraum stehen in `AStG.Verfahren.loeschlage`.
@nicht-modelliert 20009242/p10/abs1: Unabhängigkeit, Kenntnisse und Fähigkeiten sind Wertungen ohne Rechenregel.
@nicht-modelliert 20009242/p10/abs4: Ersetzung bei Befangenheit durch Leitung oder Stellvertretung; der Befund der Befangenheit ist Wertung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8 Abs 1, 9, 10, 11, 30 AStG (Veröffentlichungs- und Berichtspflichten, Schlichter, Zeichen; keine Rechtsprechung im RIS) | `bestellung_grenze`, `abberufung_ohne_grund`, `paritaet_gerade`, `website_vollstaendig_gdw`

namespace AustrianLawLean.AStG.Stellen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AStG.Ablehnung

/-! ## § 7: Informationen auf der Website -/

/-- Die fünfzehn Angaben des § 7 Abs 2, in der Reihenfolge der Ziffern. -/
inductive Angabe where
  | kontakt | notifiziert | schlichter | netzwerke | streitarten | verfahrensregeln | ablehnungsgruende | sprachen
  | entscheidungsregeln | vorbedingungen | abbruch | kosten | rechtswirkungen | vollstreckbarkeit | verfahrensdauer
  deriving DecidableEq, Repr

/-- Alle Angaben, Z 1 bis 15. -/
def alleAngaben : List Angabe :=
  [.kontakt, .notifiziert, .schlichter, .netzwerke, .streitarten, .verfahrensregeln, .ablehnungsgruende, .sprachen,
    .entscheidungsregeln, .vorbedingungen, .abbruch, .kosten, .rechtswirkungen, .vollstreckbarkeit, .verfahrensdauer]

/-- Ob es zu den „gegebenenfalls“-Ziffern etwas anzugeben gibt. -/
structure Zutreffend where
  /-- Z 4: Die Stelle gehört einem Netzwerk an. -/
  netzwerk : Bool
  /-- Z 10: Die Parteien müssen Vorbedingungen erfüllen. -/
  vorbedingungen : Bool
  /-- Z 12: Die Parteien tragen Kosten. -/
  kosten : Bool
  /-- Z 14: Ein Ergebnis kann vollstreckbar gemacht werden. -/
  vollstreckbar : Bool

/-- **§ 7 Abs 2 AStG:** Ist die Angabe Pflicht? Alle außer Z 4, 10, 12 und 14 jedenfalls.

    @key 20009242/p7/abs2 -/
def pflicht (z : Zutreffend) : Angabe → Bool
  | .netzwerke => z.netzwerk
  | .vorbedingungen => z.vorbedingungen
  | .kosten => z.kosten
  | .vollstreckbarkeit => z.vollstreckbar
  | _ => true

/-- **§ 7 Abs 2 AStG:** Die Pflichtangaben, die auf der Website fehlen. -/
def fehlende (z : Zutreffend) (veroeffentlicht : List Angabe) : List Angabe :=
  alleAngaben.filter (fun a => pflicht z a && !veroeffentlicht.contains a)

/-- **§ 7 Abs 2 und 3 AStG:** Sind die Pflichtangaben vollständig und der Tätigkeitsbericht (§ 9) veröffentlicht? `none` vor dem
    9. Jänner 2016.

    @key 20009242/p7/abs3 -/
def websiteVollstaendig (stichtag : Datum) (z : Zutreffend) (veroeffentlicht : List Angabe) (berichtVeroeffentlicht : Bool) :
    Option Bool :=
  if anwendbarAm stichtag then some ((fehlende z veroeffentlicht).isEmpty && berichtVeroeffentlicht) else none

/-- **Satz (Vollständigkeit):** Die Website genügt genau dann, wenn jede Pflichtangabe veröffentlicht ist und der Bericht dort steht. -/
theorem website_vollstaendig_gdw (d : Datum) (z : Zutreffend) (v : List Angabe) (b : Bool) (hd : anwendbarAm d = true) :
    websiteVollstaendig d z v b = some true ↔ (∀ a ∈ alleAngaben, pflicht z a = true → a ∈ v) ∧ b = true := by
  simp [websiteVollstaendig, hd, fehlende, List.filter_eq_nil_iff]

/-- Ohne Netzwerk, Vorbedingungen, Kosten und Vollstreckbarkeit genügen elf Angaben und der Bericht; fehlt der Bericht oder eine Angabe, nicht. -/
theorem website_beispiele :
    let z : Zutreffend := ⟨false, false, false, false⟩
    let elf := alleAngaben.filter (pflicht z)
    elf.length = 11 ∧ websiteVollstaendig ⟨2027, 1, 1⟩ z elf true = some true ∧
    websiteVollstaendig ⟨2027, 1, 1⟩ z elf false = some false ∧
    websiteVollstaendig ⟨2027, 1, 1⟩ ⟨false, false, true, false⟩ elf true = some false ∧
    fehlende ⟨false, false, true, false⟩ elf = [.kosten] ∧
    websiteVollstaendig ⟨2016, 1, 8⟩ z elf true = none := by decide

/-! ## § 8 Abs 1 und § 9 -/

/-- **§ 8 Abs 1 Z 1 bis 4 AStG.** `schulungenBeiBedarf` ist `true`, wenn entweder kein Bedarf besteht oder Schulungen angeboten
    werden.

    @key 20009242/p8/abs1 -/
def weiterePflichtenErfuellt (stichtag : Datum) (onUndOffline austauschMoeglich inlandUndGrenzueberschreitend
    schulungenBeiBedarf : Bool) : Option Bool :=
  if anwendbarAm stichtag then
    some (onUndOffline && austauschMoeglich && inlandUndGrenzueberschreitend && schulungenBeiBedarf)
  else none

example : weiterePflichtenErfuellt ⟨2027, 1, 1⟩ true true true true = some true ∧
    weiterePflichtenErfuellt ⟨2027, 1, 1⟩ false true true true = some false ∧
    weiterePflichtenErfuellt ⟨2027, 1, 1⟩ true true false true = some false ∧
    weiterePflichtenErfuellt ⟨2015, 1, 1⟩ true true true true = none := by decide

/-- Die neun Inhalte des Tätigkeitsberichts (§ 9 Z 1 bis 9). -/
inductive Berichtsinhalt where
  | beschwerden | problemstellungen | ablehnungen | abbrueche | zeitaufwand | befolgung | zusammenarbeit | schulungen
  | effektivitaet
  deriving DecidableEq, Repr

/-- Alle Inhalte, Z 1 bis 9. -/
def alleInhalte : List Berichtsinhalt :=
  [.beschwerden, .problemstellungen, .ablehnungen, .abbrueche, .zeitaufwand, .befolgung, .zusammenarbeit, .schulungen,
    .effektivitaet]

/-- Was die Stelle weiß und hat: die Einschränkungen „sofern bekannt“ und „gegebenenfalls“. -/
structure Kenntnis where
  /-- Z 6: Die Stelle weiß, ob sich die Parteien an die Ergebnisse gehalten haben. -/
  befolgungBekannt : Bool
  /-- Z 7: Die Stelle arbeitet in einem Netzwerk. -/
  zusammenarbeit : Bool
  /-- Z 8: Es gibt Schulungen der Schlichter. -/
  schulungen : Bool

/-- **§ 9 AStG:** Ist der Inhalt Pflicht? Z 2 verlangt „gegebenenfalls samt Empfehlungen“, die Problemstellungen selbst jedenfalls;
    Z 4 verlangt die Begründung für den Abbruch nur, soweit bekannt, den Prozentsatz jedenfalls.

    @key 20009242/p9 -/
def inhaltPflicht (k : Kenntnis) : Berichtsinhalt → Bool
  | .befolgung => k.befolgungBekannt
  | .zusammenarbeit => k.zusammenarbeit
  | .schulungen => k.schulungen
  | _ => true

/-- **§ 9 AStG:** Die Pflichtinhalte, die im Bericht fehlen. `none` vor dem 9. Jänner 2016. -/
def fehlendeInhalte (stichtag : Datum) (k : Kenntnis) (enthalten : List Berichtsinhalt) : Option (List Berichtsinhalt) :=
  if anwendbarAm stichtag then some (alleInhalte.filter (fun i => inhaltPflicht k i && !enthalten.contains i)) else none

example : fehlendeInhalte ⟨2027, 1, 1⟩ ⟨false, false, false⟩ [] =
      some [.beschwerden, .problemstellungen, .ablehnungen, .abbrueche, .zeitaufwand, .effektivitaet] ∧
    fehlendeInhalte ⟨2027, 1, 1⟩ ⟨true, true, true⟩ alleInhalte = some [] ∧
    fehlendeInhalte ⟨2016, 1, 8⟩ ⟨true, true, true⟩ [] = none := by decide

/-! ## § 10: Schlichter -/

/-- **§ 10 Abs 2 Satz 1 AStG** (Lesart, siehe Kopf): Die Bestellung vom ersten bis zum letzten Tag dauert mindestens drei Jahre.

    @key 20009242/p10/abs2/satz1 -/
def bestellungsdauerGenuegt (von : Datum) (bis : Option Datum) : Option Bool :=
  if anwendbarAm von then
    some (match bis with
      | none => true
      | some b => Datum.le von b && decide ((Datum.plusJahre von 3).toTag ≤ b.toTag + 1))
  else none

/-- **Satz (Grenze):** Ab 1. Jänner 2027 genügt ein Ende am 31. Dezember 2029, ein Ende am 30. Dezember 2029 nicht; ab 29. Februar
    2028 genügt ein Ende am 27. Februar 2031 (das Jahr 2031 hat keinen 29. Februar), am 26. Februar nicht. -/
theorem bestellung_grenze :
    bestellungsdauerGenuegt ⟨2027, 1, 1⟩ (some ⟨2029, 12, 31⟩) = some true ∧
    bestellungsdauerGenuegt ⟨2027, 1, 1⟩ (some ⟨2029, 12, 30⟩) = some false ∧
    bestellungsdauerGenuegt ⟨2028, 2, 29⟩ (some ⟨2031, 2, 27⟩) = some true ∧
    bestellungsdauerGenuegt ⟨2028, 2, 29⟩ (some ⟨2031, 2, 26⟩) = some false ∧
    bestellungsdauerGenuegt ⟨2027, 1, 1⟩ none = some true ∧
    bestellungsdauerGenuegt ⟨2016, 1, 8⟩ none = none := by decide +kernel

/-- **§ 10 Abs 2 Satz 2 Z 1 bis 3 AStG:** Liegt ein Abberufungsgrund vor? Jede Ziffer ist eine Wertung. `none` vor dem 9. Jänner 2016.

    @key 20009242/p10/abs2/satz2 -/
def abberufungsgrund (stichtag : Datum) (unabhaengigkeitNichtZuErwarten nichtNurVoruebergehendVerhindert
    andererWichtigerGrund : Wertung) : Option Wertung :=
  if anwendbarAm stichtag then
    some (Wertung.oder unabhaengigkeitNichtZuErwarten (Wertung.oder nichtNurVoruebergehendVerhindert andererWichtigerGrund))
  else none

/-- **Satz (ohne Grund keine Abberufung):** Das Ergebnis ist genau dann `nein`, wenn alle drei Gründe verneint sind. -/
theorem abberufung_ohne_grund (d : Datum) (a b c : Wertung) (hd : anwendbarAm d = true) :
    abberufungsgrund d a b c = some .nein ↔ a = .nein ∧ b = .nein ∧ c = .nein := by
  cases a <;> cases b <;> cases c <;> simp [abberufungsgrund, hd, Wertung.oder]

example : abberufungsgrund ⟨2027, 1, 1⟩ .nein .ja .offen = some .ja ∧
    abberufungsgrund ⟨2027, 1, 1⟩ .nein .offen .nein = some .offen ∧
    abberufungsgrund ⟨2016, 1, 8⟩ .ja .ja .ja = none := by decide

/-- Empfänger der Offenlegung. -/
inductive Empfaenger where
  | leitung
  | stellvertretung
  deriving DecidableEq, Repr

/-- **§ 10 Abs 3 AStG:** An wen der Schlichter offenlegt.

    @key 20009242/p10/abs3 -/
def offenlegungAn (stichtag : Datum) (schlichterIstLeiter : Bool) : Option Empfaenger :=
  if anwendbarAm stichtag then some (if schlichterIstLeiter then .stellvertretung else .leitung) else none

example : offenlegungAn ⟨2027, 1, 1⟩ true = some .stellvertretung ∧
    offenlegungAn ⟨2027, 1, 1⟩ false = some .leitung ∧ offenlegungAn ⟨2015, 1, 1⟩ false = none := by decide

/-- **§ 10 Abs 5 AStG:** Braucht der Schlichter einen gesonderten Rechnungskreis und ausreichende Mittel? Nur, wenn er
    ausschließlich von einem Verband beschäftigt oder vergütet wird, dessen Mitglied der Unternehmer ist.

    @key 20009242/p10/abs5 -/
def rechnungskreisNoetig (stichtag : Datum) (ausschliesslichVomVerband unternehmerIstMitglied : Bool) : Option Bool :=
  if anwendbarAm stichtag then some (ausschliesslichVomVerband && unternehmerIstMitglied) else none

example : rechnungskreisNoetig ⟨2027, 1, 1⟩ true true = some true ∧
    rechnungskreisNoetig ⟨2027, 1, 1⟩ false true = some false ∧
    rechnungskreisNoetig ⟨2027, 1, 1⟩ true false = some false ∧
    rechnungskreisNoetig ⟨2015, 1, 1⟩ true true = none := by decide

/-! ## § 11: Kollegialorgane -/

/-- **§ 11 AStG:** Gleich viele Vertreter der Verbraucher- und der Unternehmerinteressen. `none` auch ohne jeden Interessenvertreter
    (kein solches Gremium).

    @key 20009242/p11 -/
def paritaetisch (stichtag : Datum) (verbraucherVertreter unternehmerVertreter : Nat) : Option Bool :=
  if anwendbarAm stichtag && 0 < verbraucherVertreter + unternehmerVertreter then
    some (verbraucherVertreter == unternehmerVertreter)
  else none

/-- **Satz (gerade Zahl):** In einem paritätischen Gremium ist die Zahl der Interessenvertreter gerade. -/
theorem paritaet_gerade (d : Datum) (v u : Nat) (h : paritaetisch d v u = some true) : (v + u) % 2 = 0 := by
  unfold paritaetisch at h
  split at h
  · simp at h; omega
  · simp at h

example : paritaetisch ⟨2027, 1, 1⟩ 2 2 = some true ∧ paritaetisch ⟨2027, 1, 1⟩ 2 1 = some false ∧
    paritaetisch ⟨2027, 1, 1⟩ 0 0 = none ∧ paritaetisch ⟨2015, 1, 1⟩ 1 1 = none := by decide

/-! ## § 30: AS-Stellen-Zeichen -/

/-- **§ 30 AStG:** Obergrenze der Geldstrafe in Cent für das Führen des Zeichens ohne Berechtigung; `some 0`, wenn berechtigt.
    `none` vor dem 9. Jänner 2016.

    @key 20009242/p30 -/
def zeichenHoechststrafeCent (stichtag : Datum) (berechtigt : Bool) : Option Nat :=
  if anwendbarAm stichtag then some (if berechtigt then 0 else 300000) else none

example : zeichenHoechststrafeCent ⟨2027, 1, 1⟩ false = some 300000 ∧ zeichenHoechststrafeCent ⟨2027, 1, 1⟩ true = some 0 ∧
    zeichenHoechststrafeCent ⟨2016, 1, 8⟩ false = none := by decide

end AustrianLawLean.AStG.Stellen
