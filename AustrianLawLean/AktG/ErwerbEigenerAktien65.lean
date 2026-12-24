import AustrianLawLean.AktG.EigeneAktien65a
import AustrianLawLean.AktG.Kapitalbindung52
import AustrianLawLean.GmbHG.Teilung79

/-!
# Aktiengesellschaft: Erwerb und Veräußerung eigener Aktien (§ 65 AktG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, Aktiengesetz (Gesetzesnummer `10002070`): § 65 (`NOR40167747`) (Geltungsbeginn 20. Juli 2015). Gelesene Vorfassungen: `NOR40109196`; sie unterscheidet sich in Abs 2 Satz 2 (Rücklage nach § 225 Abs 5 UGB) und in Abs 5 (§ 228 Abs 3 UGB).

**Übergang (§ 262 Abs 34):** Abs 2 und 5 in der Fassung BGBl I Nr. 22/2015 gelten erstmals für Geschäftsjahre, die nach dem 31. Dezember 2015 beginnen. Jede Funktion dieses Moduls antwortet daher erst ab dem 1. Jänner 2017.

Die Folgen rechnen die Module zu den §§ 52, 65a, 65b und 66: `zuVeraeussernNach65`, `pfandnahmeNach65`, `verstossNach65` und `leistungErwerbspreis52` übergeben ihnen das Ergebnis dieses Moduls.

Zitate:
* **§ 65 AktG:**
  * § 65 Abs 1: „Die Gesellschaft darf eigene Aktien nur erwerben,“
  * § 65 Abs 1 Z 1: „wenn es zur Abwendung eines schweren, unmittelbar bevorstehenden Schadens notwendig ist;“
  * § 65 Abs 1 Z 2: „wenn der Erwerb unentgeltlich oder in Ausführung einer Einkaufskommission durch ein Kreditinstitut erfolgt;“
  * § 65 Abs 1 Z 3: „durch Gesamtrechtsnachfolge;“
  * § 65 Abs 1 Z 4: „auf Grund einer höchstens 30 Monate geltenden Ermächtigung der Hauptversammlung, wenn die Aktien Arbeitnehmern, leitenden Angestellten und Mitgliedern des Vorstands oder Aufsichtsrats der Gesellschaft oder eines mit ihr verbundenen Unternehmens zum Erwerb angeboten werden sollen;“
  * § 65 Abs 1 Z 5: „zur Entschädigung von Minderheitsaktionären, soweit dies gesetzlich vorgesehen ist;“
  * § 65 Abs 1 Z 6: „auf Grund eines Beschlusses der Hauptversammlung zur Einziehung nach den Vorschriften über die Herabsetzung des Grundkapitals;“
  * § 65 Abs 1 Z 7: „wenn sie ein Kreditinstitut ist, auf Grund einer Genehmigung der Hauptversammlung zum Zweck des Wertpapierhandels; der Beschluß über die Genehmigung muß bestimmen, daß der Handelsbestand der zu diesem Zweck zu erwerbenden Aktien fünf von Hundert des Grundkapitals am Ende jeden Tages nicht übersteigen darf und muß den niedrigsten und den höchsten Gegenwert festlegen; die Ermächtigung darf höchstens 30 Monate gelten;“
  * § 65 Abs 1 Z 8: „auf Grund einer höchstens 30 Monate geltenden Ermächtigung der Hauptversammlung, wenn die betreffenden Aktien börsenotiert im Sinn des § 3 sind.“
  * § 65 Abs 1 Satz 2: „Der Handel in eigenen Aktien ist als Zweck des Erwerbs ausgeschlossen.“
  * § 65 Abs 1 Satz 3: „Die Hauptversammlung kann den Vorstand auch ermächtigen, die eigenen Aktien ohne weiteren Hauptversammlungsbeschluss einzuziehen.“
  * § 65 Abs 1a Satz 1: „Der Beschluss der Hauptversammlung nach Abs. 1 Z 4 und Z 8 hat den Anteil der zu erwerbenden Aktien am Grundkapital, die Geltungsdauer der Ermächtigung sowie den niedrigsten und den höchsten Gegenwert festzulegen.“
  * § 65 Abs 1a Satz 2: „Börsenotierte Gesellschaften haben einen Beschluss gemäß Abs. 1 Z 4, 6 und 8 sowie unmittelbar vor der Durchführung das darauf beruhende Rückkaufprogramm, insbesondere dessen Dauer, gemäß § 18 zu veröffentlichen; dasselbe gilt sinngemäß für die Veräußerung eigener Aktien mit Ausnahme von Veräußerungen nach Abs. 1 Z 7.“
  * § 65 Abs 1b Satz 1: „Auf Erwerb und Veräußerung eigener Aktien ist § 47a anzuwenden; Erwerb und Veräußerung über die Börse oder durch ein öffentliches Angebot genügen diesem Erfordernis.“
  * § 65 Abs 1b Satz 2: „Die Hauptversammlung kann eine andere Art der Veräußerung beschließen; § 153 Abs. 3 und 4 ist in diesem Fall sinngemäß anzuwenden.“
  * § 65 Abs 1b Satz 3: „Die Hauptversammlung kann den Vorstand zu einer anderen Art der Veräußerung auch ermächtigen; diesfalls sind die §§ 169 bis 171 sinngemäß anzuwenden.“
  * § 65 Abs 1b Satz 4: „Keiner Beschlussfassung der Hauptversammlung bedarf die Veräußerung eigener Aktien zur Bedienung von Aktienoptionen des in Abs. 1 Z 4 genannten Personenkreises.“
  * § 65 Abs 2 Satz 1: „Der mit den von der Gesellschaft gemäß Abs. 1 Z 1, 4, 7 und 8 erworbenen Aktien verbundene Anteil am Grundkapital darf zusammen mit den anderen eigenen Aktien, welche die Gesellschaft bereits erworben hat und noch besitzt, zehn von Hundert des Grundkapitals nicht übersteigen.“
  * § 65 Abs 2 Satz 2: „In den Fällen des Abs. 1 Z 1, 4, 5, 7 und 8 ist der Erwerb ferner nur zulässig, wenn die Gesellschaft den Abzug vom Nennkapital und die Bildung der Rücklage gemäß § 229 Abs. 1a UGB vornehmen kann, ohne daß das Nettoaktivvermögen das Grundkapital und eine nach Gesetz oder Satzung gebundene Rücklage unterschreitet.“
  * § 65 Abs 2 Satz 3: „In den Fällen des Abs. 1 Z 1, 2, 4, 5, 7 und 8 ist der Erwerb überdies nur zulässig, wenn auf die Aktien der Ausgabebetrag voll geleistet ist.“
  * § 65 Abs 3: „Der Vorstand hat die Hauptversammlung über den Bestand an eigenen Aktien, über die Gründe, den Zweck und die Art des Erwerbs und der Veräußerung eigener Aktien, über deren Zahl, bei Nennbetragsaktien über deren Nennbetrag, bei Stückaktien über deren anteiligen Betrag des Grundkapitals sowie jeweils über den auf die Aktien entfallenden Anteil am Grundkapital und über den Gegenwert der Aktien oder des Veräußerungspreises sowie über die Verwendung des Erlöses zu unterrichten.“
  * § 65 Abs 4 Satz 1: „Die Wirksamkeit des Erwerbs eigener Aktien wird durch einen Verstoß gegen Abs. 1, 1a, 1b oder 2 nicht berührt.“
  * § 65 Abs 4 Satz 2: „Ein schuldrechtliches Geschäft über den Erwerb eigener Aktien ist rechtsunwirksam, soweit der Erwerb gegen Abs. 1, 1a, 1b oder 2 verstößt.“
  * § 65 Abs 5 Satz 1: „Aus eigenen Aktien stehen der Gesellschaft keine Rechte zu.“
  * § 65 Abs 5 Satz 2: „Ein Tochterunternehmen ( § 189a Z 7 UGB ) oder ein anderer, dem Aktien für Rechnung der Gesellschaft oder eines Tochterunternehmens ( § 189a Z 7 UGB ) gehören, kann aus diesen Aktien das Stimmrecht und das Bezugsrecht nicht ausüben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, nur Rechtssätze: ‚AktG §65‘ (12 Treffer), Suchworte ‚Rückkauf UND eigene Aktien‘ (0); dazu in den Entscheidungstexten ‚Rumpfgeschäftsjahr UND Dividende‘ (1, für § 53). Von den 12 Treffern sind nur die in anderen Modulen zitierten gelesen, die übrigen nicht. VwGH und VfGH: nicht abgefragt.

* § 65, OGH **RS0133131** (`ECLI:AT:OGH0002:2020:RS0133131`, 6Ob56/20h): »Die Aktiengesellschaft darf zulässigerweise erworbene eigene Aktien, die nicht die 10%-Grenze überschreiten, auch auf Dauer behalten.« Einordnung: `zuVeraeussernNach65` verlangt dann nichts.
* § 65, OGH **RS0126930** (`ECLI:AT:OGH0002:2011:RS0126930`, 7Ob77/10i): »Die aktienrechtlichen Verbote der Einlagenrückgewähr (§ 52 AktG) und des Erwerbs eigener Aktien (§ 65 AktG) und das Gebot der Gleichbehandlung aller Aktionäre (§ 47a AktG) stehen Prospekthaftungsansprüchen nach § 11 KMG nicht entgegen; ebenso wenig die Lehre vom fehlerhaften Verband.« Einordnung: nicht gerechnet.

## Spannungen

**Wortlautfragen (§ 65):**

* **Handel als Zweck und Z 7:** Satz 2 schließt den Handel als Zweck des Erwerbs aus, Z 7 erlaubt dem Kreditinstitut den Erwerb ‚zum Zweck des Wertpapierhandels‘. Damit Z 7 nicht leer läuft, wendet `zulaessig65` den Satz 2 auf Z 7 nicht an.
* **‚Soweit‘ (Abs 4 Satz 2):** Bei den Grenzen (zehn Prozent, fünf Prozent Handelsbestand, Anteil des Beschlusses) ist nur der Teil darüber betroffen; bei den übrigen Verstößen das ganze Geschäft. Welcher von mehreren Erwerben eines Tages der überzählige ist, sagt der Text nicht.

## Befunde

* **Jede Ziffer eigene Bedingungen (`erwerb_je_grund_ag65`):** Ohne einen der acht Gründe mit seinen eigenen Voraussetzungen ist der Erwerb nicht zulässig.
* **Zehn Prozent (`grenze_zehn_prozent_ag65`):** Genau zehn Prozent sind erlaubt, gezählt nur bei Z 1, 4, 7 und 8; unwirksam ist nur der Teil darüber.
* **Erwerb bleibt wirksam (`wirksam_aber_unwirksames_geschaeft_ag65`):** Trotz Verstoß gehört die Aktie der Gesellschaft, der Kaufvertrag ist insoweit unwirksam.
* **Keine Rechte (`keine_rechte_aus_eigenen_ag65`):** Aus eigenen Aktien hat die Gesellschaft keine Rechte; Tochter und Treuhänder stimmen nicht und haben kein Bezugsrecht.

**Annahmen:** (1) Beträge und Kapitalanteile in Cent Nennbetrag, der Gegenwert je Aktie in Cent. (2) Eine Ermächtigung gilt bis einschließlich ihres letzten Tages; mehr als 30 Monate Geltung macht sie unbrauchbar. (3) Die ‚anderen eigenen Aktien‘ rechnet der Aufrufer samt denen nach § 66 Abs 1 Satz 3 zusammen (`anteilEigen66`); sie gelten als zulässig erworben. (4) Ob die Rücklage gebildet werden kann, ist eine Wertung; `ruecklageAus65` rechnet sie wie bei der GmbH.

## Nicht modelliert

* Befugnis der Hauptversammlung, den Vorstand zur Einziehung zu ermächtigen; die Einziehung selbst rechnet `AktG/Einziehung192`.
* @nicht-modelliert p65/abs3: Berichtspflicht des Vorstands; keine Rechtsfolge.
* Die sinngemäße Anwendung der §§ 153 und 169 bis 171 bei anderer Veräußerung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 65 AktG, OGH RS0133131, RS0126930 | `erwerb_je_grund_ag65`, `grenze_zehn_prozent_ag65`, `wirksam_aber_unwirksames_geschaeft_ag65`, `keine_rechte_aus_eigenen_ag65`, `anschluss_ag65`, `schranken_je_ziffer_ag65`

namespace AustrianLawLean.AktG.ErwerbEigenerAktien65

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AktG.Kapitalbindung52 (gleichbehandlungVerletzt47a Leistung52)
open AustrianLawLean.AktG.EigeneAktien65a
  (ab51 zuVeraeussern65a Veraeusserung65a pfandnahmeErlaubt65b unwirksam66 Geschaeft66 erwerbErlaubt66 Erwerber66)
open AustrianLawLean.GmbHG.Teilung79 (Erwerb81 ruecklageBildbar81)

private def gelesen {α : Type} (tag : Datum) (x : α) : Option α := if Datum.lt tag ab51 then none else some x

/-! ## Die Erwerbsgründe (Abs 1) -/

/-- Die Ermächtigung der Hauptversammlung (Z 4, 7 und 8). -/
structure Ermaechtigung65 where
  /-- Tag des Beschlusses. -/
  beschlossen : Datum
  /-- Letzter Tag der Geltung. -/
  giltBis : Datum
  /-- Höchster Anteil am Grundkapital in Cent (`none`: nicht festgelegt; Abs 1a, nur bei Z 4 und 8 verlangt). -/
  anteilHoechstens : Option Nat
  /-- Niedrigster und höchster Gegenwert je Aktie (`none`: nicht festgelegt). -/
  gegenwert : Option (Nat × Nat)
  /-- Schon auf Grund dieser Ermächtigung erworbener Anteil in Cent. -/
  schonErworben : Nat
  deriving DecidableEq

/-- Der Grund des Erwerbs, je Ziffer mit seinen eigenen Angaben. -/
inductive Grund65 where
  /-- Z 1: Ist der Erwerb zur Abwendung eines schweren, unmittelbar bevorstehenden Schadens notwendig? -/
  | schadensabwehr (notwendig : Wertung)
  /-- Z 2: unentgeltlich. -/
  | unentgeltlich
  /-- Z 2: in Ausführung einer Einkaufskommission. -/
  | einkaufskommission (durchKreditinstitut : Bool)
  /-- Z 3. -/
  | gesamtrechtsnachfolge
  /-- Z 4: Angebot an Arbeitnehmer, leitende Angestellte, Vorstand oder Aufsichtsrat, auch verbundener Unternehmen. -/
  | angebotAnMitarbeiter (e : Ermaechtigung65) (sollenIhnenAngebotenWerden : Bool)
  /-- Z 5. -/
  | entschaedigung (gesetzlichVorgesehen : Wertung)
  /-- Z 6. -/
  | einziehung (beschlussDerHauptversammlung : Bool)
  /-- Z 7: `handelsbestandAmTagesende` ist der Anteil des Handelsbestands nach dem Erwerb in Cent; `grenzeImBeschluss` sagt,
      ob der Beschluss die fünf Prozent festlegt. -/
  | wertpapierhandel (kreditinstitut : Bool) (e : Ermaechtigung65) (grenzeImBeschluss : Bool) (handelsbestandAmTagesende : Nat)
  /-- Z 8. -/
  | boersenotierteAktien (e : Ermaechtigung65) (aktienBoersenotiert : Bool)
  deriving DecidableEq

/-- Die Ziffer des Abs 1. -/
def ziffer65 : Grund65 → Nat
  | .schadensabwehr _ => 1
  | .unentgeltlich => 2
  | .einkaufskommission _ => 2
  | .gesamtrechtsnachfolge => 3
  | .angebotAnMitarbeiter _ _ => 4
  | .entschaedigung _ => 5
  | .einziehung _ => 6
  | .wertpapierhandel _ _ _ _ => 7
  | .boersenotierteAktien _ _ => 8

/-- Wie erworben wird (Abs 1b Satz 1). -/
inductive Erwerbsweg65 where
  | boerse
  | oeffentlichesAngebot
  /-- Anders: Dann muss § 47a gewahrt sein. -/
  | sonst (gleicheVoraussetzungen ungleichBehandelt : Wertung)
  deriving DecidableEq

/-- Der Erwerb, um den es geht. -/
structure Erwerb65 where
  tag : Datum
  grund : Grund65
  /-- Ist der Handel in eigenen Aktien Zweck des Erwerbs? -/
  zweckHandel : Wertung
  weg : Erwerbsweg65
  /-- Die Gesellschaft ist börsenotiert. -/
  boersennotiert : Bool
  /-- Beschluss und Rückkaufprogramm sind veröffentlicht (Abs 1a Satz 2). -/
  veroeffentlicht : Bool
  /-- Gegenwert je Aktie in Cent. -/
  gegenwert : Nat
  /-- Grundkapital in Cent. -/
  grundkapital : Nat
  /-- Anteil der jetzt erworbenen Aktien in Cent. -/
  anteil : Nat
  /-- Anteil der anderen eigenen Aktien, die schon erworben sind und noch gehalten werden, in Cent. -/
  andereEigene : Nat
  /-- Können Abzug vom Nennkapital und Rücklage gebildet werden (Abs 2 Satz 2)? -/
  ruecklageBildbar : Wertung
  /-- Auf die Aktien ist der Ausgabebetrag voll geleistet (Abs 2 Satz 3). -/
  vollGeleistet : Bool
  deriving DecidableEq

/-- Abs 2 Satz 2 aus Bilanzzahlen, wie bei der GmbH (`ruecklageBildbar81`); was dort nicht gerechnet ist, ist offen. -/
def ruecklageAus65 (e : Erwerb81) : Wertung :=
  match ruecklageBildbar81 e with
  | some b => Wertung.ofBool b
  | none => .offen

/-- Ist die Ermächtigung an diesem Tag gültig und höchstens 30 Monate lang? -/
def ermaechtigungGilt65 (tag : Datum) (e : Ermaechtigung65) : Bool :=
  Datum.le e.beschlossen tag && Datum.le tag e.giltBis && Datum.le e.giltBis (Datum.plusMonate e.beschlossen 30)

private def imGegenwert (preis : Nat) : Option (Nat × Nat) → Bool
  | some (u, o) => decide (u ≤ preis ∧ preis ≤ o)
  | none => false

/-- Die eigenen Bedingungen der Ziffer (Abs 1 und Abs 1a Satz 1). -/
def grundErfuellt65 (e : Erwerb65) : Wertung :=
  match e.grund with
  | .schadensabwehr n => n
  | .unentgeltlich => .ja
  | .einkaufskommission kreditinstitut => Wertung.ofBool kreditinstitut
  | .gesamtrechtsnachfolge => .ja
  | .angebotAnMitarbeiter m angebot =>
    Wertung.ofBool (angebot && ermaechtigungGilt65 e.tag m && m.anteilHoechstens.isSome && imGegenwert e.gegenwert m.gegenwert)
  | .entschaedigung vorgesehen => vorgesehen
  | .einziehung beschluss => Wertung.ofBool beschluss
  | .wertpapierhandel kreditinstitut m grenze _ =>
    Wertung.ofBool (kreditinstitut && ermaechtigungGilt65 e.tag m && grenze && imGegenwert e.gegenwert m.gegenwert)
  | .boersenotierteAktien m notiert =>
    Wertung.ofBool (notiert && ermaechtigungGilt65 e.tag m && m.anteilHoechstens.isSome && imGegenwert e.gegenwert m.gegenwert)

/-- Die Voraussetzungen, deren Fehlen den ganzen Erwerb trifft: Grund, Zweck (Satz 2), Gleichbehandlung (Abs 1b),
    Veröffentlichung (Abs 1a Satz 2), Rücklage und volle Leistung (Abs 2 Satz 2 und 3). -/
private def grundlagen65 (e : Erwerb65) : Wertung :=
  let z := ziffer65 e.grund
  let gleich : Wertung := match e.weg with
    | .boerse | .oeffentlichesAngebot => .ja
    | .sonst g u => match gleichbehandlungVerletzt47a e.tag g u with
      | some w => Wertung.nicht w
      | none => .offen
  Wertung.und (grundErfuellt65 e)
    (Wertung.und (if z = 7 then .ja else Wertung.nicht e.zweckHandel)
      (Wertung.und gleich
        (Wertung.und (Wertung.ofBool (!(e.boersennotiert && decide (z = 4 ∨ z = 6 ∨ z = 8)) || e.veroeffentlicht))
          (Wertung.und (if z = 1 ∨ z = 4 ∨ z = 5 ∨ z = 7 ∨ z = 8 then e.ruecklageBildbar else .ja)
            (Wertung.ofBool (decide (z = 3 ∨ z = 6) || e.vollGeleistet))))))

/-- Der Teil der erworbenen Aktien über den Grenzen: zehn Prozent (Abs 2 Satz 1, Z 1, 4, 7, 8), fünf Prozent Handelsbestand
    (Z 7) und der Anteil des Beschlusses (Z 4 und 8). Höchstens der erworbene Anteil. -/
def ueberGrenze65 (e : Erwerb65) : Nat :=
  let z := ziffer65 e.grund
  let zehn := if z = 1 ∨ z = 4 ∨ z = 7 ∨ z = 8 then e.anteil + e.andereEigene - e.grundkapital / 10 else 0
  let fuenf := match e.grund with
    | .wertpapierhandel _ _ _ bestand => bestand - e.grundkapital / 20
    | _ => 0
  let beschluss := match e.grund with
    | .angebotAnMitarbeiter m _ | .boersenotierteAktien m _ =>
      match m.anteilHoechstens with
      | some h => m.schonErworben + e.anteil - h
      | none => 0
    | _ => 0
  min e.anteil (max zehn (max fuenf beschluss))

/-- **§ 65 Abs 1 bis 2:** Ist der Erwerb im Ganzen zulässig? Jede Ziffer mit ihren eigenen Bedingungen und den Schranken
    des Abs 2, die für sie gelten. `none`: vor dem 1. Jänner 2017 oder ohne Grundkapital.
    @key 10002070/p65/abs1/satz1
    @key 10002070/p65/abs1/z1
    @key 10002070/p65/abs1/z2
    @key 10002070/p65/abs1/z3
    @key 10002070/p65/abs1/z4
    @key 10002070/p65/abs1/z5
    @key 10002070/p65/abs1/z6
    @key 10002070/p65/abs1/z7
    @key 10002070/p65/abs1/z8
    @key 10002070/p65/abs1
    @key 10002070/p65/abs1a/satz1
    @key 10002070/p65/abs1a/satz2
    @key 10002070/p65/abs1b/satz1
    @key 10002070/p65/abs2/satz1
    @key 10002070/p65/abs2/satz2
    @key 10002070/p65/abs2/satz3 -/
def zulaessig65 (e : Erwerb65) : Option Wertung :=
  if e.grundkapital = 0 then none
  else gelesen e.tag
    (if ueberGrenze65 e = 0 then grundlagen65 e else .nein)

/-- **§ 65 Abs 4 Satz 2:** Für welchen Anteil ist das schuldrechtliche Geschäft unwirksam? Soweit der Erwerb verstößt: bei
    fehlenden Voraussetzungen der ganze Anteil, bei bloßem Überschreiten der Grenzen der Teil darüber. `none`: offen oder
    keine Antwort.
    @key 10002070/p65/abs4/satz2 -/
def unwirksamerAnteil65 (e : Erwerb65) : Option Nat :=
  if e.grundkapital = 0 then none
  else match gelesen e.tag (grundlagen65 e) with
    | some .ja => some (ueberGrenze65 e)
    | some .nein => some e.anteil
    | some .offen => if ueberGrenze65 e = e.anteil then some e.anteil else none
    | none => none

/-- **§ 65 Abs 4 Satz 1:** Bleibt der Erwerb als solcher trotz eines Verstoßes wirksam? Ja. Ohne Verstoß sagt der Satz
    nichts.
    @key 10002070/p65/abs4/satz1 -/
def wirksamTrotzVerstoss65 (e : Erwerb65) : Option Ausgang :=
  (zulaessig65 e).map fun w => match w with
    | .ja => .nichtGeregelt
    | .nein => .besteht
    | .offen => .offen

/-! ## Veräußerung (Abs 1a und 1b) -/

/-- Wie die Gesellschaft eigene Aktien veräußert. -/
inductive Veraeusserungsweg65 where
  | boerse
  | oeffentlichesAngebot
  /-- Zur Bedienung von Aktienoptionen des Personenkreises der Z 4. -/
  | aktienoptionen
  /-- Anders: mit Beschluss oder Ermächtigung der Hauptversammlung? -/
  | andere (beschlussOderErmaechtigung : Bool)
  deriving DecidableEq

/-- **§ 65 Abs 1a Satz 2 und Abs 1b:** Darf so veräußert werden? Börse, öffentliches Angebot und Aktienoptionen ja, anders
    nur mit Beschluss oder Ermächtigung. Eine börsenotierte Gesellschaft veröffentlicht außer bei Veräußerungen nach Z 7.
    @key 10002070/p65/abs1a/satz2
    @key 10002070/p65/abs1b/satz1
    @key 10002070/p65/abs1b/satz2
    @key 10002070/p65/abs1b/satz3
    @key 10002070/p65/abs1b/satz4 -/
def veraeusserungZulaessig65 (tag : Datum) (w : Veraeusserungsweg65) (boersennotiert veroeffentlicht nachZiffer7 : Bool) :
    Option Ausgang :=
  gelesen tag
    (if boersennotiert && !nachZiffer7 && !veroeffentlicht then .ausgeschlossen
     else match w with
       | .boerse | .oeffentlichesAngebot | .aktienoptionen => .besteht
       | .andere beschluss => if beschluss then .besteht else .ausgeschlossen)

/-! ## Keine Rechte (Abs 5) -/

/-- Wer die Aktie hält. -/
inductive Halter65 where
  | gesellschaft
  | tochterunternehmen
  | fuerRechnung
  | anderer
  deriving DecidableEq, Repr

/-- Welches Recht aus der Aktie ausgeübt werden soll. -/
inductive Recht65 where
  | stimmrecht
  | bezugsrecht
  | sonstiges
  deriving DecidableEq, Repr

/-- **§ 65 Abs 5:** Besteht das Recht? Die Gesellschaft hat keine Rechte aus eigenen Aktien; Tochterunternehmen und
    Treuhänder können nicht stimmen und nicht beziehen. Zu anderen Rechten und anderen Haltern sagt Abs 5 nichts.
    @key 10002070/p65/abs5/satz1
    @key 10002070/p65/abs5/satz2 -/
def rechteAusEigenen65 (tag : Datum) (h : Halter65) (r : Recht65) : Option Ausgang :=
  gelesen tag
    (match h, r with
      | .gesellschaft, _ => .ausgeschlossen
      | .tochterunternehmen, .stimmrecht | .tochterunternehmen, .bezugsrecht
      | .fuerRechnung, .stimmrecht | .fuerRechnung, .bezugsrecht => .ausgeschlossen
      | _, _ => .nichtGeregelt)

/-! ## Anschluss an die §§ 52, 65a, 65b und 66 -/

/-- Was nach § 65a zu veräußern ist: der verstoßende Teil binnen eines Jahres, vom zulässig erworbenen mit den anderen
    eigenen Aktien der Teil über zehn Prozent binnen drei Jahren. -/
def zuVeraeussernNach65 (e : Erwerb65) : Option Veraeusserung65a :=
  match unwirksamerAnteil65 e with
  | some u => zuVeraeussern65a e.tag e.grundkapital u (e.anteil - u + e.andereEigene)
  | none => none

/-- § 65b Abs 1: Die Pfandnahme ist so weit erlaubt wie der Erwerb, als der sie behandelt wird. -/
def pfandnahmeNach65 (e : Erwerb65) (kreditinstitut gewoehnlicherBetrieb : Bool) : Option Wertung :=
  match zulaessig65 e with
  | some w => pfandnahmeErlaubt65b e.tag w kreditinstitut gewoehnlicherBetrieb e.grundkapital e.anteil e.andereEigene
  | none => none

/-- § 66 Abs 2: Ist das Geschäft unwirksam, soweit der Erwerb gegen § 65 verstößt? -/
def verstossNach65 (e : Erwerb65) (g : Geschaeft66) : Option Ausgang :=
  match zulaessig65 e with
  | some w => unwirksam66 e.tag g (Wertung.nicht w)
  | none => none

/-- § 66 Abs 1: Darf Tochter oder Treuhänder so erwerben? -/
def erwerbDurchDrittenNach65 (e : Erwerb65) (wer : Erwerber66) : Option Ausgang :=
  match zulaessig65 e with
  | some w => erwerbErlaubt66 e.tag wer w
  | none => none

/-- § 52 Satz 2: Der Erwerbspreis für diese Aktien als Leistung an den Aktionär. -/
def leistungErwerbspreis52 (e : Erwerb65) : Option Leistung52 :=
  (zulaessig65 e).map .erwerbspreisEigeneAktien

/-! ## Sätze -/

/-- Kauf über die Börse am 1. Juni 2026, Grundkapital 1 000 000, Anteil 50 000, voll geleistet, Rücklage bildbar. -/
def beispiel65 : Erwerb65 :=
  { tag := ⟨2026, 6, 1⟩, grund := .schadensabwehr .ja, zweckHandel := .nein, weg := .boerse, boersennotiert := false,
    veroeffentlicht := false, gegenwert := 100, grundkapital := 1000000, anteil := 50000, andereEigene := 0,
    ruecklageBildbar := .ja, vollGeleistet := true }

/-- Ermächtigung vom 1. Juni 2024, 30 Monate bis 1. Dezember 2026, 10 Prozent, Gegenwert 90 bis 110. -/
def beispielErmaechtigung65 : Ermaechtigung65 :=
  { beschlossen := ⟨2024, 6, 1⟩, giltBis := ⟨2026, 12, 1⟩, anteilHoechstens := some 100000, gegenwert := some (90, 110),
    schonErworben := 0 }

theorem erwerb_je_grund_ag65 :
    zulaessig65 beispiel65 = some .ja ∧
    zulaessig65 { beispiel65 with grund := .schadensabwehr .offen } = some .offen ∧
    zulaessig65 { beispiel65 with grund := .schadensabwehr .nein } = some .nein ∧
    zulaessig65 { beispiel65 with grund := .einkaufskommission false } = some .nein ∧
    zulaessig65 { beispiel65 with grund := .einkaufskommission true } = some .ja ∧
    zulaessig65 { beispiel65 with grund := .unentgeltlich, vollGeleistet := false } = some .nein ∧
    zulaessig65 { beispiel65 with grund := .gesamtrechtsnachfolge, vollGeleistet := false, ruecklageBildbar := .nein } =
      some .ja ∧
    zulaessig65 { beispiel65 with grund := .unentgeltlich, ruecklageBildbar := .nein } = some .ja ∧
    zulaessig65 { beispiel65 with grund := .entschaedigung .ja, ruecklageBildbar := .nein } = some .nein ∧
    zulaessig65 { beispiel65 with grund := .einziehung true, vollGeleistet := false, ruecklageBildbar := .nein } = some .ja ∧
    zulaessig65 { beispiel65 with grund := .einziehung false } = some .nein ∧
    zulaessig65 { beispiel65 with grund := .angebotAnMitarbeiter beispielErmaechtigung65 true } = some .ja ∧
    zulaessig65 { beispiel65 with grund := .angebotAnMitarbeiter beispielErmaechtigung65 false } = some .nein ∧
    zulaessig65 { beispiel65 with grund := .boersenotierteAktien beispielErmaechtigung65 true } = some .ja ∧
    zulaessig65 { beispiel65 with grund := .boersenotierteAktien beispielErmaechtigung65 false } = some .nein ∧
    zulaessig65 { beispiel65 with zweckHandel := .ja } = some .nein ∧
    zulaessig65
      { beispiel65 with grund := .wertpapierhandel true beispielErmaechtigung65 true 50000, zweckHandel := .ja } = some .ja ∧
    zulaessig65 { beispiel65 with grund := .wertpapierhandel false beispielErmaechtigung65 true 50000 } = some .nein ∧
    zulaessig65 { beispiel65 with grund := .wertpapierhandel true beispielErmaechtigung65 false 50000 } = some .nein ∧
    zulaessig65 { beispiel65 with grund := .wertpapierhandel true beispielErmaechtigung65 true 50001 } = some .nein ∧
    zulaessig65 { beispiel65 with weg := .sonst .ja .ja } = some .nein ∧
    zulaessig65 { beispiel65 with weg := .sonst .ja .nein } = some .ja ∧
    zulaessig65 { beispiel65 with weg := .oeffentlichesAngebot } = some .ja := by
  decide +kernel

/-- Die Ermächtigung: 30 Monate mit Grenztag, ein Tag mehr ist zu lang; am letzten Geltungstag noch, am Tag danach nicht;
    am Tag des Beschlusses schon. Der Gegenwert genau an den Grenzen. Veröffentlichung nur bei börsenotierter Gesellschaft
    und Z 4, 6, 8. -/
theorem ermaechtigung_dreissig_monate_ag65 :
    ermaechtigungGilt65 ⟨2026, 6, 1⟩ beispielErmaechtigung65 = true ∧
    ermaechtigungGilt65 ⟨2026, 6, 1⟩ { beispielErmaechtigung65 with giltBis := ⟨2026, 12, 2⟩ } = false ∧
    ermaechtigungGilt65 ⟨2026, 12, 1⟩ beispielErmaechtigung65 = true ∧
    ermaechtigungGilt65 ⟨2026, 12, 2⟩ beispielErmaechtigung65 = false ∧
    ermaechtigungGilt65 ⟨2024, 6, 1⟩ beispielErmaechtigung65 = true ∧
    ermaechtigungGilt65 ⟨2024, 5, 31⟩ beispielErmaechtigung65 = false ∧
    zulaessig65 { beispiel65 with grund := .boersenotierteAktien beispielErmaechtigung65 true, gegenwert := 90 } = some .ja ∧
    zulaessig65 { beispiel65 with grund := .boersenotierteAktien beispielErmaechtigung65 true, gegenwert := 89 } = some .nein ∧
    zulaessig65 { beispiel65 with grund := .boersenotierteAktien beispielErmaechtigung65 true, gegenwert := 110 } = some .ja ∧
    zulaessig65 { beispiel65 with grund := .boersenotierteAktien beispielErmaechtigung65 true, gegenwert := 111 } = some .nein ∧
    zulaessig65 { beispiel65 with grund := .boersenotierteAktien { beispielErmaechtigung65 with anteilHoechstens := none } true }
      = some .nein ∧
    zulaessig65 { beispiel65 with grund := .boersenotierteAktien beispielErmaechtigung65 true, boersennotiert := true } =
      some .nein ∧
    zulaessig65 { beispiel65 with grund := .boersenotierteAktien beispielErmaechtigung65 true, boersennotiert := true,
                                  veroeffentlicht := true } = some .ja ∧
    zulaessig65 { beispiel65 with boersennotiert := true } = some .ja ∧
    zulaessig65 { beispiel65 with grund := .einziehung true, boersennotiert := true } = some .nein := by
  decide +kernel

/-- Zehn Prozent: genau 100 000 von 1 000 000 sind erlaubt, ein Cent mehr ist unwirksam, nur für diesen Cent. Z 3 und 5
    kennen die Grenze nicht. Der Anteil des Beschlusses begrenzt ebenso. -/
theorem grenze_zehn_prozent_ag65 :
    zulaessig65 { beispiel65 with andereEigene := 50000 } = some .ja ∧
    zulaessig65 { beispiel65 with andereEigene := 50001 } = some .nein ∧
    unwirksamerAnteil65 { beispiel65 with andereEigene := 50001 } = some 1 ∧
    unwirksamerAnteil65 { beispiel65 with andereEigene := 200000 } = some 50000 ∧
    unwirksamerAnteil65 beispiel65 = some 0 ∧
    unwirksamerAnteil65 { beispiel65 with vollGeleistet := false } = some 50000 ∧
    unwirksamerAnteil65 { beispiel65 with ruecklageBildbar := .offen } = none ∧
    unwirksamerAnteil65 { beispiel65 with ruecklageBildbar := .offen, andereEigene := 200000 } = some 50000 ∧
    zulaessig65 { beispiel65 with grund := .gesamtrechtsnachfolge, andereEigene := 500000 } = some .ja ∧
    zulaessig65 { beispiel65 with grund := .entschaedigung .ja, andereEigene := 500000 } = some .ja ∧
    unwirksamerAnteil65 { beispiel65 with grund := .angebotAnMitarbeiter { beispielErmaechtigung65 with schonErworben := 50001 } true }
      = some 1 ∧
    unwirksamerAnteil65 { beispiel65 with grund := .wertpapierhandel true beispielErmaechtigung65 true 50002 } = some 2 := by
  decide +kernel

theorem wirksam_aber_unwirksames_geschaeft_ag65 :
    wirksamTrotzVerstoss65 beispiel65 = some .nichtGeregelt ∧
    wirksamTrotzVerstoss65 { beispiel65 with vollGeleistet := false } = some .besteht ∧
    wirksamTrotzVerstoss65 { beispiel65 with ruecklageBildbar := .offen } = some .offen ∧
    veraeusserungZulaessig65 ⟨2026, 6, 1⟩ .boerse false false false = some .besteht ∧
    veraeusserungZulaessig65 ⟨2026, 6, 1⟩ (.andere false) false false false = some .ausgeschlossen ∧
    veraeusserungZulaessig65 ⟨2026, 6, 1⟩ (.andere true) false false false = some .besteht ∧
    veraeusserungZulaessig65 ⟨2026, 6, 1⟩ .aktienoptionen false false false = some .besteht ∧
    veraeusserungZulaessig65 ⟨2026, 6, 1⟩ .boerse true false false = some .ausgeschlossen ∧
    veraeusserungZulaessig65 ⟨2026, 6, 1⟩ .boerse true true false = some .besteht ∧
    veraeusserungZulaessig65 ⟨2026, 6, 1⟩ .boerse true false true = some .besteht := by
  decide +kernel

theorem keine_rechte_aus_eigenen_ag65 :
    rechteAusEigenen65 ⟨2026, 6, 1⟩ .gesellschaft .sonstiges = some .ausgeschlossen ∧
    rechteAusEigenen65 ⟨2026, 6, 1⟩ .tochterunternehmen .stimmrecht = some .ausgeschlossen ∧
    rechteAusEigenen65 ⟨2026, 6, 1⟩ .tochterunternehmen .bezugsrecht = some .ausgeschlossen ∧
    rechteAusEigenen65 ⟨2026, 6, 1⟩ .fuerRechnung .stimmrecht = some .ausgeschlossen ∧
    rechteAusEigenen65 ⟨2026, 6, 1⟩ .fuerRechnung .bezugsrecht = some .ausgeschlossen ∧
    rechteAusEigenen65 ⟨2026, 6, 1⟩ .tochterunternehmen .sonstiges = some .nichtGeregelt ∧
    rechteAusEigenen65 ⟨2026, 6, 1⟩ .anderer .stimmrecht = some .nichtGeregelt ∧
    rechteAusEigenen65 ⟨2016, 12, 31⟩ .gesellschaft .stimmrecht = none ∧
    zulaessig65 { beispiel65 with tag := ⟨2016, 12, 31⟩ } = none ∧
    zulaessig65 { beispiel65 with tag := ⟨2017, 1, 1⟩ } = some .ja ∧
    zulaessig65 { beispiel65 with grundkapital := 0 } = none ∧
    unwirksamerAnteil65 { beispiel65 with grundkapital := 0 } = none ∧
    unwirksamerAnteil65 { beispiel65 with tag := ⟨2016, 12, 31⟩ } = none := by
  decide +kernel

/-- Die Folgen: zulässig erworben und unter zehn Prozent ist nichts zu veräußern (RS0133131); ohne volle Leistung alles
    binnen eines Jahres; über zehn Prozent der Teil darüber. Pfandnahme, § 66 und § 52 bekommen dasselbe Ergebnis. -/
theorem anschluss_ag65 :
    zuVeraeussernNach65 beispiel65 = some { binnenEinemJahr := 0, binnenDreiJahren := 0 } ∧
    zuVeraeussernNach65 { beispiel65 with vollGeleistet := false } =
      some { binnenEinemJahr := 50000, binnenDreiJahren := 0 } ∧
    zuVeraeussernNach65 { beispiel65 with andereEigene := 60000 } =
      some { binnenEinemJahr := 10000, binnenDreiJahren := 0 } ∧
    zuVeraeussernNach65 { beispiel65 with grund := .gesamtrechtsnachfolge, andereEigene := 60000 } =
      some { binnenEinemJahr := 0, binnenDreiJahren := 10000 } ∧
    zuVeraeussernNach65 { beispiel65 with ruecklageBildbar := .offen } = none ∧
    pfandnahmeNach65 beispiel65 false false = some .ja ∧
    pfandnahmeNach65 { beispiel65 with vollGeleistet := false } false false = some .nein ∧
    pfandnahmeNach65 { beispiel65 with vollGeleistet := false } true true = some .ja ∧
    pfandnahmeNach65 { beispiel65 with vollGeleistet := false, andereEigene := 150000 } true true = some .offen ∧
    verstossNach65 beispiel65 .erwerbAufRechnung = some .nichtGeregelt ∧
    verstossNach65 { beispiel65 with vollGeleistet := false } .erwerbAufRechnung = some .besteht ∧
    erwerbDurchDrittenNach65 beispiel65 .tochterunternehmen = some .besteht ∧
    erwerbDurchDrittenNach65 { beispiel65 with vollGeleistet := false } .fuerRechnung = some .ausgeschlossen ∧
    leistungErwerbspreis52 beispiel65 = some (.erwerbspreisEigeneAktien .ja) ∧
    leistungErwerbspreis52 { beispiel65 with vollGeleistet := false } = some (.erwerbspreisEigeneAktien .nein) ∧
    pfandnahmeNach65 { beispiel65 with tag := ⟨2016, 12, 31⟩ } false false = none ∧
    verstossNach65 { beispiel65 with tag := ⟨2016, 12, 31⟩ } .sonstiges = none ∧
    erwerbDurchDrittenNach65 { beispiel65 with tag := ⟨2016, 12, 31⟩ } .anderer = none := by
  decide +kernel

/-- Welche Schranke welche Ziffer trifft: die Einkaufskommission braucht volle Leistung, aber weder Rücklage noch die
    zehn Prozent; Z 4, 7 und 8 unterliegen Rücklage und zehn Prozent, Z 4 und 8 der Veröffentlichung. Ohne Gegenwert in
    der Ermächtigung ist nichts zulässig; ohne Bilanzantwort bleibt die Rücklage offen. -/
theorem schranken_je_ziffer_ag65 :
    let k : Grund65 := .einkaufskommission true
    let z4 : Grund65 := .angebotAnMitarbeiter beispielErmaechtigung65 true
    let z7 : Grund65 := .wertpapierhandel true beispielErmaechtigung65 true 50000
    let z8 : Grund65 := .boersenotierteAktien beispielErmaechtigung65 true
    zulaessig65 { beispiel65 with grund := k, vollGeleistet := false } = some .nein ∧
    zulaessig65 { beispiel65 with grund := k, ruecklageBildbar := .nein, andereEigene := 500000 } = some .ja ∧
    zulaessig65 { beispiel65 with grund := z4, ruecklageBildbar := .nein } = some .nein ∧
    zulaessig65 { beispiel65 with grund := z7, ruecklageBildbar := .nein } = some .nein ∧
    zulaessig65 { beispiel65 with grund := z8, ruecklageBildbar := .nein } = some .nein ∧
    unwirksamerAnteil65 { beispiel65 with grund := z4, andereEigene := 50001 } = some 1 ∧
    unwirksamerAnteil65 { beispiel65 with grund := z7, andereEigene := 50001 } = some 1 ∧
    unwirksamerAnteil65 { beispiel65 with grund := z8, andereEigene := 50001 } = some 1 ∧
    zulaessig65 { beispiel65 with grund := z4, boersennotiert := true } = some .nein ∧
    zulaessig65 { beispiel65 with grund := z4, boersennotiert := true, veroeffentlicht := true } = some .ja ∧
    zulaessig65 { beispiel65 with grund := .boersenotierteAktien { beispielErmaechtigung65 with gegenwert := none } true } =
      some .nein ∧
    ruecklageAus65 { GmbHG.Teilung79.musterErwerb81 .entschaedigungVonMinderheitsgesellschaftern with
      nettoaktivvermoegen := 1500000 } = .ja ∧
    ruecklageAus65 { GmbHG.Teilung79.musterErwerb81 .entschaedigungVonMinderheitsgesellschaftern with
      nettoaktivvermoegen := 1499999 } = .nein ∧
    ruecklageAus65 { GmbHG.Teilung79.musterErwerb81 .entschaedigungVonMinderheitsgesellschaftern with
      anteile := ⟨1000001, 1000001, 0⟩ } = .offen := by
  decide +kernel

end AustrianLawLean.AktG.ErwerbEigenerAktien65
