import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EO.Exekutionstitel1
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Der vollstreckbare Notariatsakt (§§ 3, 3a, 3b NO)

Wann kann aus einem Notariatsakt ohne Klage Exekution geführt werden? Anschluss an § 1 Z 17 EO (`EO.Exekutionstitel1`).

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 3 (`NOR40072098`), § 3a (`NOR40015652`), § 3b (`NOR40066098`).

Zitate:
* **§ 3 NO** (`NOR40072098`):
  * § 3 Satz 1: „Ein Notariatsakt ist wie ein vor Gericht abgeschlossener Vergleich exekutionsfähig, wenn“
  * § 3 lit a: „darin eine Verpflichtung zu einer Leistung oder Unterlassung festgestellt wird; ausgenommen ist die Verpflichtung zur Räumung einer Wohnung oder einzelner Wohnungsbestandteile, sofern es sich nicht um die Räumung durch den Eigentümer oder Miteigentümer der Liegenschaft handelt;“
  * § 3 lit b: „die Person des Berechtigten und des Verpflichteten, der Rechtstitel, der Gegenstand, die Art, der Umfang und die Zeit der Leistung oder Unterlassung zu entnehmen sind;“
  * § 3 lit c: „über die Verpflichtung nach lit. a ein Vergleich zulässig ist;“
  * § 3 lit d Satz 1: „der Verpflichtete in diesem oder in einem gesonderten Notariatsakt erklärt hat, dass der Notariatsakt sofort vollstreckbar sein soll (Vollstreckungsunterwerfung).“
  * § 3 lit d Satz 2: „Diese Erklärung bedarf zu ihrer Rechtswirksamkeit nicht der Annahme durch den Berechtigten.“
  * § 3 lit d Satz 3: „Wird eine Privaturkunde nur vom Verpflichteten notariell bekräftigt (§ 54 Abs. 1), so ist dessen Vollstreckungsunterwerfung im hierüber errichteten Notariatsakt für die Vollstreckbarkeit seiner notariell bekräftigten Verpflichtung ausreichend.“
* **§ 3a NO** (`NOR40015652`):
  * § 3a Satz 1: „Wenn auf Grund eines nach § 3 vollstreckbaren Notariatsaktes ein Pfandrecht oder eine Reallast bücherlich einverleibt und hiebei oder später angemerkt wird, daß der Notariatsakt im Sinne des § 3 NotO. vollstreckbar ist, kann wegen der fälligen Forderung auf die Liegenschaft oder das verpfändete bücherliche Recht unmittelbar gegen jeden späteren Erwerber Exekution geführt werden.“
  * § 3a Satz 2: „Wurde eine bücherlich sichergestellte Forderung in dieser Weise verpfändet, so kann unmittelbar um die Überweisung zur Einziehung oder an Zahlungs Statt bei dem zur Bewilligung der Überweisung zuständigen Gericht angesucht werden.“
* **§ 3b NO** (`NOR40066098`):
  * § 3b Satz 1: „Auf Antrag der Partei hat der Notar die für die Vollstreckung im Ausland erforderlichen Bestätigungen über die Vollstreckbarkeit oder den Inhalt eines exekutionsfähigen Notariatsakts zu erteilen.“
  * § 3b Satz 2: „Diese Bestätigungen sind öffentliche Urkunden.“
  * § 3b Satz 3: „Weichen die vom Notar erteilten Bestätigungen vom Notariatsakt aufgrund eines Fehlers ab, so sind diese vom Notar zu berichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026. Justiz: § 3 (32 Treffer, alle geholt), § 3a (9, alle), § 3b (0); Entscheidungstexte mit ‚Vollstreckungsunterwerfung UND Notariatsakt‘ (1 Treffer). VwGH, VfGH, BVwG: § 3 und § 3a je 0 Treffer.

* § 3, OGH **RS0000262** (`ECLI:AT:OGH0002:1974:RS0000262`, zuletzt 3Ob159/02g): »Die Erklärung der Partei, daß ein Notariatsakt sofort vollstreckbar sein soll (§§ 3, 3a NO), ersetzt nicht die für einen Exekutionstitel erforderliche Leistungsverpflichtung.« Einordnung: `no_unterwerfung_ersetzt_keine_verpflichtung`.
* § 3, OGH **RS0070879** (`ECLI:AT:OGH0002:1988:RS0070879`): »Die bloße Feststellung einer Verbindlichkeit genügt ebensowenig wie die Festsetzung einer Rechtslage oder die Regelung eines Rechtsverhältnisses, woraus sich erst die Verpflichtung zu einer Handlung oder Unterlassung ergibt.« Einordnung: zur alten Gliederung (§ 3 Abs 1 lit a); in die Eingabe `verpflichtungZurLeistung` zu übernehmen (Wertung).
* § 3, OGH **RS0000487** (`ECLI:AT:OGH0002:1988:RS0000487`, zuletzt 3Ob178/24h, 2024): Bestimmtheit nach Art, Umfang und Zeit kann sich aus dem Zusammenhang ergeben; Einordnung: Eingaben zu lit b.
* § 3, OGH **RS0000565** (`ECLI:AT:OGH0002:1979:RS0000565`, zuletzt 9Ob43/25a, 2025): »Bei Geldforderungen muss im Exekutionstitel eine bestimmte Geldsumme angegeben sein. Auch Nebengebühren sind im Exekutionstitel mit einem ziffernmäßig bestimmten Betrag anzugeben.« Einordnung: Eingabe `umfang` (Wertung).
* § 3, OGH **RS0000567** (`ECLI:AT:OGH0002:1975:RS0000567`, 3Ob132/75): »Sind die Nebengebühren der Höhe nach im Notariatsakt nicht ziffernmäßig angegeben, so ist er als Exekutionstitel zugunsten dieser Ansprüche nicht materiell vollstreckbar.« Einordnung: ebenfalls Eingabe `umfang` (lit b).
* § 3, OGH **RS0065266** (`ECLI:AT:OGH0002:1995:RS0065266`): Der Rechtstitel muss die Mindesterfordernisse der Entstehung des Anspruchs zeigen; Einordnung: Eingabe `rechtstitel`.
* § 3, OGH **RS0129959** (`ECLI:AT:OGH0002:2015:RS0129959`, 3Ob197/14p): Ohne Angabe der Kreditzuzählung ist der Rechtsgrund nicht schlüssig dargestellt; Einordnung: Eingabe `rechtstitel`.
* § 3, OGH **RS0001291** (`ECLI:AT:OGH0002:1974:RS0001291`): »Die Vorschriften des § 3 NO und des § 7 Abs 2 EO sind zwingendes Recht.« Einordnung: keine abweichende Vereinbarung im Modell.
* § 3, OGH **RS0001344** (`ECLI:AT:OGH0002:1952:RS0001344`) und **RS0000504**: Die Vereinbarung, der Gläubiger müsse Fälligkeit und Höhe nicht durch Urkunden nachweisen, hilft nicht; Einordnung: betrifft § 7 Abs 2 EO (Nachweis bei Exekutionsbewilligung), nicht modelliert.
* § 3, OGH **RS0001104** (`ECLI:AT:OGH0002:1987:RS0001104`), **RS0001111**, **RS0001422**, **RS0001332**: Fälligkeit, aufschiebende Bedingung, Terminsverlust und Vertragsstrafe sind durch Urkunden nachzuweisen; Einordnung: EO-Recht, nicht modelliert (`EO.Bewilligung7` rechnet § 7 EO).
* § 3, OGH **RS0001541** (`ECLI:AT:OGH0002:1991:RS0001541`) und **RS0000893**: Klagen gegen die Exekution aus dem Notariatsakt (Art XVII EGEO, § 39 Abs 1 Z 1 EO, Oppositionsklage); Einordnung: nicht modelliert.
* § 3, OGH **RS0000428** (`ECLI:AT:OGH0002:1987:RS0000428`): Exekution gegen den dritten Pfandbesteller ohne besondere Verpflichtungserklärung; Einordnung: nicht modelliert.
* § 3, OGH **RS0000247** und **RS0029455**: Kredithypothek und Höchstbetragshypothek sind nicht vollstreckbar; Einordnung: zur alten Gliederung (§ 3 Abs 1); Eingaben zu lit a und b.
* § 3, OGH **RS0019372** (Vollmacht), **RS0000340** (Rechtsnachfolge), **RS0039988** (keine Rechtskraft), **RS0041932** (Rechtsschutzinteresse), **RS0000250**, **RS0002750** (§ 138 EO unanwendbar), **RS0070877** (keine Analogie), **RS0070874** (keine Veröffentlichung), **RS0111507** (Unterlassungsverpflichtung ohne Rechtsgrund), **RS0000246**, **RS0000252**, **RS0112059**, **RS0112060**: nicht modelliert.
* § 3a, OGH **RS0000253** (`ECLI:AT:OGH0002:1924:RS0000253`): »Ist die Vollstreckbarkeit des Notariatsaktes im Grundbuche nicht angemerkt, so kann auf Grund des vollstreckbaren Notariatsaktes gegen den neuen Erwerber der Liegenschaft nicht Exekution geführt werden.« Einordnung: Entscheidung von 1924, deckt sich mit dem Erfordernis der Anmerkung (`anspruch3a`).
* § 3, OGH 3Ob44/26f (`ECLI:AT:OGH0002:2026:0030OB00044.26F.0429.000`, 29. April 2026): Ein als Europäischer Vollstreckungstitel bestätigter slowenischer Notariatsakt muss § 3 NO nicht genügen; Einordnung: ausländische Titel, nicht modelliert.

## Spannungen

**Wortlautfragen:**
* lit a: Die Ausnahme erfasst die Räumung einer Wohnung oder von Wohnungsbestandteilen, außer die Räumung durch den Eigentümer oder Miteigentümer. Was für Geschäftsräume gilt, sagt die Ausnahme nicht; sie erfasst sie nicht.

## Befunde

* **Alle Voraussetzungen kumulativ.** Die vier Buchstaben gehören zu einem Satz mit ‚wenn‘; eine feststehend fehlende Voraussetzung ergibt nein, sonst bleibt bei einer offenen das Ergebnis offen (`no_vollstreckbar_beispiele`).
* **Die Annahme durch den Berechtigten ist unerheblich** (lit d Satz 2); sie ist darum keine Eingabe.
* **Die Unterwerfung ersetzt keine Leistungsverpflichtung** (`no_unterwerfung_ersetzt_keine_verpflichtung`, RS0000262).
* **Anschluss an § 1 Z 17 EO:** Das Ergebnis des § 3 ist die Eingabe ‚in § 3 NO bezeichnet‘ der Exekutionstitel (`no_exekutionstitel_z17`).

## Annahmen

* Die Merkmale der lit a bis c sind Wertungen; ob die Urkunde sie ‚entnehmen‘ lässt, entscheidet der Anwender.
* lit d gilt in der geltenden Fassung für Erklärungen, die der Verpflichtete nach dem 31. Dezember 2005 abgibt (Art. XIII § 4 BGBl. I Nr. 164/2005). Für ältere Erklärungen ist kein Ergebnis gerechnet (`none`).
* § 3b gilt, wenn der Notariatsakt nach dem 20. Jänner 2005 aufgenommen wurde (Art. VII § 1 Abs 2 BGBl. I Nr. 68/2005).
* Die Fälligkeit und die Bedingung sind Sache der Exekutionsbewilligung (§ 7 EO, `EO.Bewilligung7`) und werden hier nicht geprüft.

## Nicht modelliert

* Die Klagen gegen die Exekution aus einem Notariatsakt, die Nachweise nach § 7 EO und die Vollstreckbarkeit ausländischer Urkunden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 3a, 3b NO, § 1 Z 17 EO, OGH RS0000262 | `no_unterwerfung_ersetzt_keine_verpflichtung`, `no_exekutionstitel_z17`, `no_alle_merkmale`

namespace AustrianLawLean.NO.VollstreckbarerNotariatsakt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## § 3: Voraussetzungen -/

/-- Wo die Vollstreckungsunterwerfung erklärt wurde. -/
inductive Unterwerfungsort where
  /-- In diesem Notariatsakt. -/
  | diesemAkt
  /-- In einem gesonderten Notariatsakt. -/
  | gesondertemNotariatsakt
  /-- Im Notariatsakt über eine nur vom Verpflichteten notariell bekräftigte Privaturkunde (§ 54 Abs 1), für die bekräftigte Verpflichtung. -/
  | aktUeberBekraeftigtePrivaturkunde
  /-- Anders, etwa in einer Privaturkunde oder gar nicht. -/
  | andereForm
  deriving DecidableEq, Repr

/-- Die Merkmale des § 3 an einem Notariatsakt. -/
structure Akt where
  /-- lit a: Eine Verpflichtung zu einer Leistung oder Unterlassung ist festgestellt. -/
  verpflichtungZurLeistung : Wertung
  /-- lit a: Die Verpflichtung ist eine Räumung einer Wohnung oder von Wohnungsbestandteilen. -/
  raeumungWohnung : Bool
  /-- lit a: Die Räumung erfolgt durch den Eigentümer oder Miteigentümer der Liegenschaft. -/
  raeumungDurchEigentuemer : Bool
  /-- lit b: die Person des Berechtigten. -/
  berechtigter : Wertung
  /-- lit b: die Person des Verpflichteten. -/
  verpflichteter : Wertung
  /-- lit b: der Rechtstitel. -/
  rechtstitel : Wertung
  /-- lit b: der Gegenstand. -/
  gegenstand : Wertung
  /-- lit b: die Art. -/
  art : Wertung
  /-- lit b: der Umfang. -/
  umfang : Wertung
  /-- lit b: die Zeit. -/
  zeit : Wertung
  /-- lit c: Über die Verpflichtung ist ein Vergleich zulässig. -/
  vergleichZulaessig : Wertung
  /-- lit d Satz 1: Der Verpflichtete hat erklärt, dass der Notariatsakt sofort vollstreckbar sein soll. -/
  unterwerfungErklaert : Wertung
  /-- lit d: wo. -/
  unterwerfungOrt : Unterwerfungsort
  deriving DecidableEq, Repr

/-- Die einzelnen Merkmale, damit fehlende und offene getrennt genannt werden können. -/
inductive Merkmal where
  | verpflichtung
  | keineAusgenommeneRaeumung
  | berechtigter
  | verpflichteter
  | rechtstitel
  | gegenstand
  | art
  | umfang
  | zeit
  | vergleichZulaessig
  | unterwerfung
  deriving DecidableEq, Repr

/-- Alle Merkmale in der Reihenfolge des Gesetzes. -/
def alleMerkmale : List Merkmal :=
  [.verpflichtung, .keineAusgenommeneRaeumung, .berechtigter, .verpflichteter, .rechtstitel, .gegenstand, .art, .umfang, .zeit, .vergleichZulaessig, .unterwerfung]

/-- **§ 3 lit a bis d:** Wie steht es um ein Merkmal? Die Räumungsausnahme schließt aus, wenn eine Wohnung zu räumen ist und nicht durch den Eigentümer oder Miteigentümer.
    Die Unterwerfung braucht die Erklärung in einem der genannten Notariatsakte.
    * @key p3/lita
    * @key p3/litb
    * @key p3/litc
    * @key p3/litd/satz1
    * @key p3/litd/satz3 -/
def merkmal (x : Akt) : Merkmal → Wertung
  | .verpflichtung => x.verpflichtungZurLeistung
  | .keineAusgenommeneRaeumung => Wertung.ofBool (!(x.raeumungWohnung && !x.raeumungDurchEigentuemer))
  | .berechtigter => x.berechtigter
  | .verpflichteter => x.verpflichteter
  | .rechtstitel => x.rechtstitel
  | .gegenstand => x.gegenstand
  | .art => x.art
  | .umfang => x.umfang
  | .zeit => x.zeit
  | .vergleichZulaessig => x.vergleichZulaessig
  | .unterwerfung => if x.unterwerfungOrt = .andereForm then .nein else x.unterwerfungErklaert

/-- Die feststehend fehlenden Merkmale. -/
def fehlendeMerkmale (x : Akt) : List Merkmal := alleMerkmale.filter (fun m => merkmal x m = .nein)

/-- Die noch nicht beurteilten Merkmale. -/
def offeneMerkmale (x : Akt) : List Merkmal := alleMerkmale.filter (fun m => merkmal x m = .offen)

/-- **§ 3 Satz 1:** Ist der Notariatsakt wie ein gerichtlicher Vergleich exekutionsfähig? Nein, wenn ein Merkmal feststehend fehlt; sonst offen, wenn eines offen ist; sonst ja.
    Vor dem 1. Jänner 2006 abgegebene Unterwerfungserklärungen sind nicht gerechnet (Art XIII § 4 BGBl I Nr 164/2005).
    * @key p3/t1/satz1
    Die Annahme der Unterwerfung durch den Berechtigten ist keine Eingabe: Sie ist für die Wirksamkeit nicht nötig (lit d Satz 2).
    * @key p3/litd/satz2 -/
def exekutionsfaehig3 (erklaertAm : Datum) (x : Akt) : Option Wertung :=
  if Datum.lt erklaertAm ⟨2006, 1, 1⟩ then none
  else some (if fehlendeMerkmale x != [] then .nein else if offeneMerkmale x != [] then .offen else .ja)

/-- Ein vollständiger Notariatsakt über eine Geldforderung. -/
def vollstaendigerAkt : Akt :=
  { verpflichtungZurLeistung := .ja, raeumungWohnung := false, raeumungDurchEigentuemer := false, berechtigter := .ja, verpflichteter := .ja,
    rechtstitel := .ja, gegenstand := .ja, art := .ja, umfang := .ja, zeit := .ja, vergleichZulaessig := .ja, unterwerfungErklaert := .ja, unterwerfungOrt := .diesemAkt }

theorem no_vollstreckbar_beispiele :
    exekutionsfaehig3 ⟨2026, 3, 1⟩ vollstaendigerAkt = some .ja ∧
    exekutionsfaehig3 ⟨2026, 3, 1⟩ { vollstaendigerAkt with unterwerfungOrt := .gesondertemNotariatsakt } = some .ja ∧
    exekutionsfaehig3 ⟨2026, 3, 1⟩ { vollstaendigerAkt with unterwerfungOrt := .aktUeberBekraeftigtePrivaturkunde } = some .ja ∧
    exekutionsfaehig3 ⟨2026, 3, 1⟩ { vollstaendigerAkt with unterwerfungOrt := .andereForm } = some .nein ∧
    exekutionsfaehig3 ⟨2026, 3, 1⟩ { vollstaendigerAkt with zeit := .offen } = some .offen ∧
    exekutionsfaehig3 ⟨2026, 3, 1⟩ { vollstaendigerAkt with zeit := .offen, rechtstitel := .nein } = some .nein ∧
    exekutionsfaehig3 ⟨2026, 3, 1⟩ { vollstaendigerAkt with raeumungWohnung := true } = some .nein ∧
    exekutionsfaehig3 ⟨2026, 3, 1⟩ { vollstaendigerAkt with raeumungWohnung := true, raeumungDurchEigentuemer := true } = some .ja ∧
    exekutionsfaehig3 ⟨2005, 12, 31⟩ vollstaendigerAkt = none ∧
    exekutionsfaehig3 ⟨2006, 1, 1⟩ vollstaendigerAkt = some .ja ∧
    fehlendeMerkmale { vollstaendigerAkt with rechtstitel := .nein, zeit := .nein } = [.rechtstitel, .zeit] ∧
    offeneMerkmale { vollstaendigerAkt with umfang := .offen } = [.umfang] := by decide

/-- **OGH RS0000262:** Die Unterwerfung ersetzt die Leistungsverpflichtung nicht: Ohne festgestellte Verpflichtung ist der Akt nicht exekutionsfähig, auch wenn alles andere vorliegt. -/
theorem no_unterwerfung_ersetzt_keine_verpflichtung :
    exekutionsfaehig3 ⟨2026, 3, 1⟩ { vollstaendigerAkt with verpflichtungZurLeistung := .nein } = some .nein ∧
    exekutionsfaehig3 ⟨2026, 3, 1⟩ { vollstaendigerAkt with verpflichtungZurLeistung := .offen } = some .offen := by decide

/-- **§ 1 Z 17 EO mit § 3 NO:** Der Exekutionstitel nach Z 17 ist der in § 3 NO bezeichnete Notariatsakt: Das Ergebnis des § 3 ist die Eingabe des § 1 Z 17 EO. -/
theorem no_exekutionstitel_z17 :
    (exekutionsfaehig3 ⟨2026, 3, 1⟩ vollstaendigerAkt).map (fun w => EO.Exekutionstitel1.voraussetzung1 (.notariatsakt w)) = some .ja ∧
    (exekutionsfaehig3 ⟨2026, 3, 1⟩ { vollstaendigerAkt with vergleichZulaessig := .offen }).map (fun w => EO.Exekutionstitel1.voraussetzung1 (.notariatsakt w)) = some .offen ∧
    (exekutionsfaehig3 ⟨2026, 3, 1⟩ { vollstaendigerAkt with gegenstand := .nein }).map (fun w => EO.Exekutionstitel1.voraussetzung1 (.notariatsakt w)) = some .nein := by
  decide

/-! ## § 3a: Pfandrecht und Reallast -/

/-- Ob das besondere Exekutionsrecht des § 3a besteht. -/
inductive Anspruch3a where
  | besteht
  /-- Eine Voraussetzung des § 3a fehlt. -/
  | voraussetzungFehlt
  | offen
  deriving DecidableEq, Repr

/-- **§ 3a Satz 1:** Unmittelbar gegen jeden späteren Erwerber auf die Liegenschaft oder das verpfändete bücherliche Recht: Pfandrecht oder Reallast auf Grund eines nach
    § 3 vollstreckbaren Notariatsakts bücherlich einverleibt, die Vollstreckbarkeit hiebei oder später angemerkt, und die Forderung fällig.
    * @key p3a/t1/satz1 -/
def anspruch3a (vollstreckbarNach3 : Wertung) (einverleibt angemerkt forderungFaellig : Bool) : Anspruch3a :=
  if !einverleibt || !angemerkt || !forderungFaellig then .voraussetzungFehlt
  else match vollstreckbarNach3 with
    | .ja => .besteht
    | .nein => .voraussetzungFehlt
    | .offen => .offen

/-- **§ 3a Satz 2:** Ist eine so sichergestellte Forderung verpfändet, kann unmittelbar um die Überweisung zur Einziehung oder an Zahlungs Statt beim zuständigen Gericht angesucht werden.
    * @key p3a/t1/satz2 -/
def ueberweisungDirekt3a (sicherstellung : Anspruch3a) (inDieserWeiseVerpfaendet : Bool) : Anspruch3a :=
  if !inDieserWeiseVerpfaendet then .voraussetzungFehlt else sicherstellung

theorem no_drittwirkung_beispiele :
    anspruch3a .ja true true true = .besteht ∧ anspruch3a .ja true false true = .voraussetzungFehlt ∧
    anspruch3a .ja false true true = .voraussetzungFehlt ∧ anspruch3a .ja true true false = .voraussetzungFehlt ∧
    anspruch3a .offen true true true = .offen ∧ anspruch3a .nein true true true = .voraussetzungFehlt ∧
    ueberweisungDirekt3a (anspruch3a .ja true true true) true = .besteht ∧
    ueberweisungDirekt3a (anspruch3a .ja true true true) false = .voraussetzungFehlt := by decide

/-! ## § 3b: Bestätigungen für die Vollstreckung im Ausland -/

/-- **§ 3b Satz 1 und 2:** Muss der Notar die Bestätigung erteilen (eine öffentliche Urkunde)? Auf Antrag der Partei, bei einem exekutionsfähigen Notariatsakt, soweit die
    Bestätigung für die Vollstreckung im Ausland erforderlich ist. Ohne Antrag oder ohne Auslandsbedarf sagt Satz 1 nichts (`nichtGeregelt`). Für Notariatsakte bis 20. Jänner 2005
    nicht anzuwenden (Art VII § 1 Abs 2 BGBl I Nr 68/2005).
    * @key p3b/t1/satz1
    * @key p3b/t1/satz2 -/
def bestaetigungSchuldet3b (aufgenommenAm : Datum) (antragDerPartei fuerAuslandErforderlich : Bool) (exekutionsfaehig : Wertung) : Option Ausgang :=
  if Datum.le aufgenommenAm ⟨2005, 1, 20⟩ then none
  else some (if antragDerPartei && fuerAuslandErforderlich then
      match exekutionsfaehig with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen
    else .nichtGeregelt)

/-- **§ 3b Satz 3:** Muss der Notar eine Bestätigung berichtigen? Wenn sie auf Grund eines Fehlers vom Notariatsakt abweicht.
    * @key p3b/t1/satz3 -/
def berichtigungSchuldet3b (abweichungVomAkt aufgrundEinesFehlers : Bool) : Bool := abweichungVomAkt && aufgrundEinesFehlers

theorem no_bestaetigung_beispiele :
    bestaetigungSchuldet3b ⟨2020, 5, 5⟩ true true .ja = some .besteht ∧ bestaetigungSchuldet3b ⟨2020, 5, 5⟩ false true .ja = some .nichtGeregelt ∧
    bestaetigungSchuldet3b ⟨2020, 5, 5⟩ true false .ja = some .nichtGeregelt ∧ bestaetigungSchuldet3b ⟨2020, 5, 5⟩ true true .nein = some .ausgeschlossen ∧
    bestaetigungSchuldet3b ⟨2020, 5, 5⟩ true true .offen = some .offen ∧
    bestaetigungSchuldet3b ⟨2005, 1, 20⟩ true true .ja = none ∧ bestaetigungSchuldet3b ⟨2005, 1, 21⟩ true true .ja = some .besteht ∧
    berichtigungSchuldet3b true true = true ∧ berichtigungSchuldet3b true false = false ∧ berichtigungSchuldet3b false true = false := by decide

/-- Die Merkmale des § 3 lit a bis d, jedes einmal. -/
theorem no_alle_merkmale :
    alleMerkmale = [.verpflichtung, .keineAusgenommeneRaeumung, .berechtigter, .verpflichteter, .rechtstitel, .gegenstand, .art, .umfang, .zeit, .vergleichZulaessig, .unterwerfung] := by decide

end AustrianLawLean.NO.VollstreckbarerNotariatsakt
