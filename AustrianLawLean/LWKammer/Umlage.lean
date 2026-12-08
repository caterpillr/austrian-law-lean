import AustrianLawLean.WFBG.Wohnbaufoerderungsbeitrag
import AustrianLawLean.GrStG.Steuer

/-!
# Kammerumlage der Landwirtschaftskammern: Grundbetrag und Hebesatz auf den Grundsteuermessbetrag (Landesrecht der neun Länder)

Fassung: RIS, Landesrecht in der geltenden Fassung am 7. Dezember 2026 (gleichlautend mit dem Abruf vom 8. Dezember), CC BY 4.0. Gelesen sind **alle neun Landwirtschaftskammergesetze** (jede Umlagebestimmung im Wortlaut); die Paragraphenfassungen der Länder lauten im RIS mit Stichtag
1. Jänner 2027 und 1. Jänner 2028 gleich (verglichen mit `ris.py ... --land ... --datum`). **Keine Vollständigkeitsbehauptung:** Gelesen ist je Land die Bestimmung über die Umlage der Eigentümer land- und forstwirtschaftlicher Betriebe; die Beiträge
anderer Mitgliedergruppen, die Bezirkskammerzuschläge und die Beitragsordnungen (soweit nicht im RIS) sind nicht gelesen. **Die Hebesätze beschließen die Vollversammlungen der Kammern; sie stehen nicht im RIS** und sind im Modell Eingaben, geprüft nur gegen die
gesetzliche Höchstgrenze. Die Länder und ihre RIS-Dokumentnummern der gelesenen Bestimmung:

| Land | Gesetz, Bestimmung | RIS-Dokument |
|---|---|---|
| Burgenland | Burgenländisches Landwirtschaftskammergesetz, § 25 Kammerumlagen; Verordnung LGBl. Nr. 100/2025 (Grundbetrag) | `LBG40015707`; `LBG40028894` |
| Kärnten | Kärntner Landwirtschaftskammergesetz 1991, § 32 Kammerumlage; Verordnung LGBl. Nr. 80/2026 (Grundbetrag ab 1. 1. 2027, nur im Landesgesetzblatt `LGBLA_KA_20261202_80`, noch nicht im konsolidierten Landesrecht) | `LKT40018533` |
| Niederösterreich | NÖ Landwirtschaftskammergesetz, § 29 Kammerumlagen | `LNO40032071` |
| Oberösterreich | Oö. Landwirtschaftskammergesetz 1967, § 40 Kammerumlage | `LOO40014317` |
| Salzburg | Salzburger Landwirtschaftskammergesetz 2000, § 38 Kammerumlage | `LSB40028412` |
| Steiermark | Landwirtschaftskammergesetz (Steiermark), § 32 Kammerumlage | `LST40013512` |
| Tirol | Tiroler Landwirtschaftskammer- und Landarbeiterkammergesetz, § 25 Umlage der Landwirtschaftskammer | `LTI40044712` |
| Vorarlberg | Landwirtschaftskammergesetz (Vorarlberg), § 27 Beiträge der Mitglieder | `LVB40008606` |
| Wien | Wiener Landwirtschaftskammergesetz, § 24 (Beiträge der Kammerzugehörigen) | `LWI40015064` |

Zitate:
* **Burgenland, § 25 Abs 2, 3 und 5 (`LBG40015707`):** „Die Kammerumlagen bestehen aus einem Grundbetrag (Abs. 3) und einem Betrag, der sich aus der Vervielfältigung der Beitragsgrundlage (Abs. 4) mit einem Hebesatz (Abs. 5) ergibt.“ „Der Grundbetrag ist
  mit Verordnung der Landesregierung unter Berücksichtigung der Lebenshaltungskosten, ausgehend von einem Betrag von 27 Euro zum 1. Jänner 2012, festzusetzen.“ „Der Hebesatz der Beitragsgrundlage wird alljährlich von der Vollversammlung festgesetzt.“
  Beitragsgrundlage (Abs 4) ist „der für Zwecke der Grundsteuer ermittelte Messbetrag“. Verordnung LGBl. Nr. 100/2025 (`LBG40028894`): „Der Grundbetrag der Kammerumlagen wird mit 40,16 Euro festgesetzt.“ In Kraft ab 1. Jänner 2026 (`LBG40028895`).
* **Kärnten, § 32 Abs 2, 2a, 3 und 4 (`LKT40018533`):** „Die Kammerumlage ist jeweils für ein Kalenderjahr (Erhebungszeitraum) zu erheben und setzt sich aus einem Grundbetrag in der Höhe von 49,00 Euro und einem Hundertsatz (Hebesatz) der Beitragsgrundlage zusammen.“
  „Der in Abs. 2 festgesetzte Grundbetrag vermindert oder erhöht sich, beginnend mit dem 1. Jänner 2024, jährlich in dem Maß, das sich aus der Veränderung des von der Bundesanstalt Statistik Österreich verlautbarten Verbraucherpreisindex 2020 […] ergibt“ (Abs 2a; „Ändert sich der Grundbetrag, so ist dieser […] durch Verordnung der Landesregierung im Landesgesetzblatt kundzumachen“). Die Verordnung der Landesregierung vom 1. Dezember 2026, LGBl. Nr. 80/2026 (kundgemacht am 2. Dezember 2026): „Der Grundbetrag der Kammerumlage gemäß § 32 Abs. 2 Kärntner Landwirtschaftskammergesetz 1991 beträgt € 53,17.“ In Kraft ab 1. Jänner 2027. „Beitragsgrundlage ist
  a) hinsichtlich der im § 4 Abs. 1 lit. a und c angeführten Betriebe der für Zwecke der Grundsteuer ermittelte Meßbetrag“; „Der Hebesatz darf 1200 Prozent des Grundsteuermessbetrages nicht übersteigen.“
* **Niederösterreich, § 29 Abs 2, 3 und 4 (`LNO40032071`):** „Die Kammerumlagen werden jeweils für ein Kalenderjahr (Erhebungszeitraum) erhoben a) als Hundertsatz (Hebesatz) der Beitragsgrundlage von den in Abs. 1 lit.a) bis c) genannten Kammerumlagepflichtigen, b) als Grundbetrag von
  den in Abs. 1 lit.d) genannten Kammerumlagepflichtigen.“ „Der Grundbetrag wird zum 1. 1. 2000 mit einem Betrag von € 23,62 festgesetzt. Er ist von der Vollversammlung der Landes-Landwirtschaftskammer unter Berücksichtigung der Lebenshaltungskosten mit Wirkung ab 1. Jänner eines Folgejahres neu
  festzusetzen, wenn die Höhe der Lebenshaltungskosten mindestens um 5 % gestiegen oder gesunken ist.“ Abs 1 lit a: Eigentümer land- und forstwirtschaftlicher Betriebe „mit einem Ausmaß von mindestens einem Hektar“.
* **Oberösterreich, § 40 Abs 2 (`LOO40014317`):** „Die Kammerumlage für die Mitglieder gemäß § 3 Z 1 und § 3a besteht aus einem Grundbetrag von 14,50 Euro und einem Hundertsatz (Hebesatz) des Grundsteuermeßbetrages, der höchstens 750% erreichen darf. Der Hebesatz muß für alle Umlagepflichtigen gleich hoch sein.
  Der Grundbetrag darf bis zum Dreifachen erhöht werden. Eine Erhöhung des Grundbetrages ist erst dann zulässig, wenn der Hebesatz des Grundsteuermeßbetrages mit 750% festgelegt wurde.“
* **Salzburg, § 38 Abs 1, 2 und 4 (`LSB40028412`):** „Sie besteht aus einem Grundbetrag und einem Hebebetrag. Der Hebebetrag ergibt sich aus der Anwendung eines Hebesatzes (Hundertsatz) auf die Beitragsgrundlage.“ „Die Höhe des Grundbetrages sowie des Hebesatzes wird von der Vollversammlung der Landwirtschaftskammer festgesetzt.“
  Beitragsgrundlage ist „der für die Grundsteuer ermittelte Messbetrag“.
* **Steiermark, § 32 Abs 1 lit a, 2, 3 und 4 (`LST40013512`):** Die Kammerumlage ist zu entrichten „von den Eigentümern land- und forstwirtschaftlicher Betriebe im Sinne des § 1 Abs. 2 Z 1 des Grundsteuergesetzes 1955, BGBl. Nr. 149, sofern das Ausmaß des Betriebes mindestens 1 Hektar beträgt“.
  „Die Kammerumlage ist von der Vollversammlung der Landeskammer festzusetzen. Sie darf 3% des Einheitswertes der in Abs. 1 genannten Betriebe und Grundstücke nicht übersteigen.“ „Die Kammerumlage und etwaige Zuschläge werden jeweils für ein Kalenderjahr (Erhebungszeitraum) in einem Hundertsatz (Hebesatz) der Bemessungsgrundlage erhoben.“
  Grundlage ist „der für die Zwecke der Grundsteuer ermittelte Meßbetrag“.
* **Tirol, § 25 Abs 1 (`LTI40044712`):** „Die Kammerumlage besteht aus einem Grundbetrag von 40,– Euro für jedes Mitglied und einem mit Beschluss der Vollversammlung festzusetzenden Hundertsatz (Hebesatz) des Grundsteuermessbetrages, der 1.500 v. H. nicht übersteigen darf. Der Hebesatz muss für alle Umlagepflichtigen gleich hoch sein.
  Der Grundbetrag darf mit Beschluss der Vollversammlung bis zum Dreifachen erhöht werden, soweit dies zur Deckung des Aufwandes der Landwirtschaftskammer erforderlich ist, wobei jedoch auf die finanzielle Leistungsfähigkeit der Umlagepflichtigen Bedacht zu nehmen ist.“
* **Vorarlberg, § 27 Abs 1 (`LVB40008606`):** „Die Beiträge der Berufsangehörigen gemäß § 5 Abs. 1 lit. a und b sind als Zuschlag auf die jeweilige Bemessungsgrundlage der Grundsteuer zugleich mit der Grundsteuer einzuheben und an die Sektion der Land- und Forstwirte zu überweisen. […] Die Höhe des Zuschlages ist von der Sektion der Land- und Forstwirte
  alljährlich in Prozentsätzen der Grundsteuerbemessungsgrundlage festzusetzen. Der Zuschlag darf höchstens 1200 v.H. betragen. Für die Einhebung der Beiträge gebührt den Gemeinden eine Einhebungsvergütung von 4 v.H. der eingehobenen Beiträge.“
* **Wien, § 24 Abs 1 lit a und e (`LWI40015064`):** „Die Beiträge der Kammerzugehörigen gemäß § 3 Abs. 1 lit. a und lit. b sind in Hundertteilen der Grundsteuermeßbeträge oder der jeweiligen Bemessungsgrundlage der Grundsteuer von land- und forstwirtschaftlichen Betrieben zu bemessen.“ „Neben den nach Maßgabe der lit. a bis d zu bemessenden
  Beiträgen kann von der Vollversammlung auch ein von allen Kammerzugehörigen, ausgenommen jenen gemäß § 3 Abs. 1 lit. d und e, in gleicher Höhe zu entrichtender jährlicher Grundbetrag festgesetzt werden. Dieser darf maximal 145,34 Euro betragen und ist gemeinsam mit den Beiträgen nach lit. a bis d einzuheben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "LKG §25"` (VwGH und VfGH) und die Suche nach den Landesnormen: 0 Treffer; keine Entscheidung gelesen. Die Berechnung folgt dem Wortlaut. Der Grundsteuermessbetrag selbst steht in `GrStG.Steuer` (`GrStG.Steuer.messbetrag`).

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt. Zwei Unstimmigkeiten im Wortlaut ändern das Modell nicht: Das Burgenländische Gesetz nennt als Ausgangswert 27 Euro zum 1. Jänner 2012, die Verordnung LGBl. Nr. 100/2025 setzt 40,16 Euro fest (das Modell nimmt den Verordnungswert); für Kärnten gilt 49,00 Euro bis 31. Dezember 2026 und nach der Verordnung LGBl. Nr. 80/2026 ab 1. Jänner 2027 53,17 Euro (`kaernten_grundbetrag_2027`). Die Verordnung steht im Landesgesetzblatt (Applikation `LgblAuth` der RIS-Schnittstelle), nicht im
konsolidierten Landesrecht, das die Titelsuche von `tools/ris.py` durchsucht.

## Befunde

* **Alle neun Länder erheben die Umlage vom Grundsteuermessbetrag, fünf nennen einen Grundbetrag mit Zahl (`rahmen`, `grundbetrag_tabelle`):** Burgenland 40,16 Euro (Verordnung 2026), Kärnten 49,00 Euro (bis 2026; 53,17 Euro ab 1. 1. 2027), Niederösterreich 23,62 Euro (Ausgangswert 2000, Neufestsetzung bei fünf Prozent Änderung der Lebenshaltungskosten),
  Oberösterreich 14,50 Euro (bis zum Dreifachen, aber erst bei 750 Prozent Hebesatz), Tirol 40,00 Euro (bis zum Dreifachen); in Wien höchstens 145,34 Euro; in Salzburg legt die Vollversammlung den Grundbetrag fest, ohne Betrag im Gesetz; die Steiermark und Vorarlberg haben in der gelesenen Bestimmung keinen Grundbetrag.
* **Gesetzliche Höchstgrenzen des Hebesatzes (`hebesatz_tabelle`):** Kärnten 1 200, Oberösterreich 750, Tirol 1 500 und Vorarlberg 1 200 Prozent des Messbetrags; in Burgenland, Niederösterreich (Anzeigepflicht ab 400 Prozent für die Landeskammer und 100 Prozent für die Bezirkskammern, § 29 Abs 5), Salzburg und Wien nennt das Gesetz keine Grenze; die Steiermark begrenzt die Umlage mit drei Prozent des Einheitswerts (`stmk_drei_prozent`).
* **Niederösterreich und Steiermark: Eigentümer erst ab einem Hektar (`unter_ein_hektar_frei`):** nur die Umlage der Eigentümer (Niederösterreich § 29 Abs 1 lit a und b, Steiermark § 32 Abs 1). Wer in Niederösterreich bewirtschaftet (lit c, Einheitswert(anteil) ab 150 Euro) oder als Betriebsführer nach dem BSVG zahlt (lit d, nur Grundbetrag), ist auch unter einem Hektar pflichtig; in der Steiermark zahlen Eigentümer unter einem Hektar statt der Umlage den Kammerbeitrag A (mindestens 7,00 Euro, § 33). Beides ist nicht modelliert; `pflichtig` sagt `false` nur für die Eigentümerumlage.
* **Oberösterreich bindet die Erhöhung des Grundbetrags an den Höchst-Hebesatz (`ooe_erhoehung_nur_bei_750`).**

**Annahmen:** (1) Beträge in Cent; der Hebesatz in Prozent des Messbetrags (wie `GrStG.Steuer.jahresbetragCent`), abgerundet. (2) Die Grundbeträge sind die im RIS gelesenen Werte; wo sie nach dem Gesetz fortgeschrieben werden (Kärnten, Niederösterreich), ist es der Ausgangswert
(`Rahmen.veraenderlich`), der nicht der heute geltende sein muss. (3) Salzburg, Steiermark und Vorarlberg: kein Grundbetrag im Gesetz, der Eingabewert ist frei (Salzburg) beziehungsweise fehlt (Steiermark, Vorarlberg: Grundbetrag null). Niederösterreich: Den Grundbetrag zahlen nur Betriebsführer nach dem BSVG (Abs 1 lit d, Abs 2 lit b), die Eigentümer nach lit a bis c nur den Hebesatz; `umlage` summiert beides für einen Eigentümer, der zugleich Betriebsführer ist, sonst ist der Grundbetrag null einzusetzen. Burgenland: Den Grundbetrag zahlen nur Mitglieder, die nach dem BSVG einen Betriebsbeitrag schulden (Abs 3 letzter Satz). (4) Die Mindestfläche von einem Hektar (Niederösterreich, Steiermark)
wird nach den Quadratmetern des Betriebs geprüft (10 000 Quadratmeter). (5) Die Steiermark-Grenze von drei Prozent des Einheitswerts bezieht sich auf die Umlage insgesamt (Wortlaut: „Sie darf 3% des Einheitswertes … nicht übersteigen“). (6) Zu den Eingaben: Messbetrag, Einheitswert, Hebesatz und Grundbetrag
sind Eingaben ohne Vorgabe.

## Nicht modelliert

* Die Umlage der Mitglieder ohne Grundsteuermessbetrag (Tirol § 26, Oberösterreich § 40 Abs 3 und 7: Umsatz- und Dienstnehmerumlagen; Steiermark Kammerbeiträge A und B nach § 33 und § 34; Wien Tierhalter, Genossenschaften), die Bezirkskammerumlagen und Bezirkskammerzuschläge (Niederösterreich, Steiermark § 31 Abs 2),
  die Eigentümer-Pächter-Rückerstattung, Mehrfachvorschreibung des Grundbetrags, die Kammerbeiträge der Betriebsführer nach dem BSVG (Niederösterreich lit d: nur als Grundbetrag), die Vergütung an den Bund (Burgenland vier Prozent; Kärnten, Niederösterreich, Salzburg, Tirol 1,5 Prozent; Oberösterreich und Steiermark bis 1,5 Prozent) und an die Gemeinden
  (Vorarlberg vier Prozent), die Einhebung, Fälligkeit und das Verfahren, die Beitragsordnungen (Wien). Die Landarbeiterkammern stehen in `LWKammer.Landarbeiterkammer`.
* Die tatsächlichen Hebesätze und die aktuellen Grundbeträge (Kärnten und Niederösterreich nach Indexierung): nicht im RIS.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LWKammer.Umlage

/-- Das Land (wie beim Wohnbauförderungsbeitrag, `WFBG.Wohnbaufoerderungsbeitrag.Land`). -/
abbrev Land := WFBG.Wohnbaufoerderungsbeitrag.Land

/-- Der gesetzliche Rahmen der Kammerumlage der Eigentümer land- und forstwirtschaftlicher Betriebe in einem Land. -/
structure Rahmen where
  /-- Der im RIS gelesene Grundbetrag in Cent (Gesetz oder Verordnung), `none`, wenn Gesetz und gelesene Verordnungen keinen Betrag nennen. -/
  ausgangswert : Option Nat
  /-- Der Grundbetrag kann vom Ausgangswert abweichen (Indexierung, Neufestsetzung durch Verordnung oder Vollversammlung, Erhöhung). -/
  veraenderlich : Bool
  /-- Der Grundbetrag darf nicht unter diesem Betrag liegen (Cent; 0, wenn das Gesetz keine Untergrenze nennt). -/
  grundbetragMin : Nat
  /-- Der Grundbetrag darf diesen Betrag nicht übersteigen (Cent), `none`, wenn das Gesetz keine Höchstgrenze nennt. -/
  grundbetragMax : Option Nat
  /-- Höchstgrenze des Hebesatzes in Prozent des Messbetrags, `none`, wenn das Gesetz keine nennt. -/
  hebesatzMax : Option Nat
  /-- Der Grundbetrag darf über den Ausgangswert nur erhöht werden, wenn der Hebesatz auf der Höchstgrenze liegt (Oberösterreich). -/
  erhoehungNurBeiHoechsthebesatz : Bool
  /-- Höchstgrenze der Umlage in Prozent des Einheitswerts (Steiermark), `none`, wenn das Gesetz keine nennt. -/
  einheitswertMaxProzent : Option Nat
  /-- Mindestfläche des Betriebs in Quadratmetern (Niederösterreich, Steiermark: ein Hektar), `none`, wenn das Gesetz keine nennt. -/
  mindestflaeche : Option Nat

/-- Der gelesene Rahmen je Land (Definition, die die Werte der oben genannten Bestimmungen einsetzt). -/
def rahmen : Land → Rahmen
  | .burgenland => ⟨some 4016, true, 0, none, none, false, none, none⟩
  | .kaernten => ⟨some 4900, true, 0, none, some 1200, false, none, none⟩
  | .niederoesterreich => ⟨some 2362, true, 0, none, none, false, none, some 10000⟩
  | .oberoesterreich => ⟨some 1450, true, 1450, some 4350, some 750, true, none, none⟩
  | .salzburg => ⟨none, true, 0, none, none, false, none, none⟩
  | .steiermark => ⟨none, false, 0, some 0, none, false, some 3, some 10000⟩
  | .tirol => ⟨some 4000, true, 4000, some 12000, some 1500, false, none, none⟩
  | .vorarlberg => ⟨none, false, 0, some 0, some 1200, false, none, none⟩
  | .wien => ⟨none, true, 0, some 14534, none, false, none, none⟩

/-- Die Umlage in Cent: Grundbetrag plus Messbetrag mal Hebesatz (Prozent), abgerundet (`GrStG.Steuer.jahresbetragCent`). -/
def umlage (messbetrag hebesatz grundbetrag : Nat) : Nat := grundbetrag + GrStG.Steuer.jahresbetragCent messbetrag hebesatz

/-- Ist der **Eigentümer** eines Betriebs mit `flaeche` Quadratmetern nach der Eigentümerbestimmung des Landes umlagepflichtig (Niederösterreich § 29 Abs 1 lit a und b, Steiermark § 32 Abs 1)? Eigentümer und mindestens die
    Mindestfläche des Landes, soweit es eine nennt. `false` heißt nur, dass die Eigentümerbestimmung nicht greift, nicht dass der Betrieb überhaupt frei ist: Bewirtschafter, Betriebsführer und der Kammerbeitrag A der Steiermark sind nicht modelliert. -/
def pflichtig (l : Land) (eigentuemer : Bool) (flaeche : Nat) : Bool :=
  eigentuemer && (match (rahmen l).mindestflaeche with
    | some m => decide (m ≤ flaeche)
    | none => true)

/-- Hält ein Beschluss (Hebesatz in Prozent, Grundbetrag in Cent) die gesetzlichen Grenzen des Landes ein? `einheitswert` und `messbetrag` in Cent. -/
def gueltig (l : Land) (messbetrag einheitswert hebesatz grundbetrag : Nat) : Bool :=
  let r := rahmen l
  (match r.hebesatzMax with
    | some m => decide (hebesatz ≤ m)
    | none => true) &&
  decide (r.grundbetragMin ≤ grundbetrag) &&
  (match r.grundbetragMax with
    | some m => decide (grundbetrag ≤ m)
    | none => true) &&
  (!r.erhoehungNurBeiHoechsthebesatz || decide (grundbetrag ≤ r.ausgangswert.getD 0) || decide (some hebesatz = r.hebesatzMax)) &&
  (match r.einheitswertMaxProzent with
    | some p => decide (umlage messbetrag hebesatz grundbetrag ≤ einheitswert * p / 100)
    | none => true)

/-! ## Sätze -/

/-- Die gelesenen Grundbeträge (Cent): Burgenland 40,16, Kärnten 49,00, Niederösterreich 23,62, Oberösterreich 14,50, Tirol 40,00 Euro; Wien höchstens 145,34 Euro (Definitionssatz, ausgewiesen: setzt die Tabelle ein). -/
theorem grundbetrag_tabelle :
    (rahmen .burgenland).ausgangswert = some 4016 ∧ (rahmen .kaernten).ausgangswert = some 4900 ∧
    (rahmen .niederoesterreich).ausgangswert = some 2362 ∧ (rahmen .oberoesterreich).ausgangswert = some 1450 ∧
    (rahmen .tirol).ausgangswert = some 4000 ∧ (rahmen .wien).grundbetragMax = some 14534 ∧
    (rahmen .salzburg).ausgangswert = none ∧ (rahmen .steiermark).ausgangswert = none := by
  decide

/-- Die gelesenen Höchstgrenzen des Hebesatzes: Kärnten 1 200, Oberösterreich 750, Tirol 1 500, Vorarlberg 1 200 Prozent; keine in Burgenland, Niederösterreich, Salzburg, Steiermark und Wien (Definitionssatz, ausgewiesen). -/
theorem hebesatz_tabelle :
    (rahmen .kaernten).hebesatzMax = some 1200 ∧ (rahmen .oberoesterreich).hebesatzMax = some 750 ∧
    (rahmen .tirol).hebesatzMax = some 1500 ∧ (rahmen .vorarlberg).hebesatzMax = some 1200 ∧
    (rahmen .burgenland).hebesatzMax = none ∧ (rahmen .niederoesterreich).hebesatzMax = none ∧
    (rahmen .salzburg).hebesatzMax = none ∧ (rahmen .steiermark).hebesatzMax = none ∧ (rahmen .wien).hebesatzMax = none := by
  decide

/-- Ohne Hebesatz (null Prozent) bleibt der Grundbetrag allein. -/
theorem hebesatz_null (m g : Nat) : umlage m 0 g = g := by
  simp [umlage, GrStG.Steuer.hebesatz_null]

/-- Die Umlage wächst mit dem Messbetrag (Monotonie). -/
theorem umlage_monoton_messbetrag (h g : Nat) {m1 m2 : Nat} (hm : m1 ≤ m2) : umlage m1 h g ≤ umlage m2 h g := by
  unfold umlage
  have := GrStG.Steuer.jahresbetrag_monoton_messbetrag h hm
  omega

/-- Die Umlage wächst mit dem Hebesatz (Monotonie). -/
theorem umlage_monoton_hebesatz (m g : Nat) {h1 h2 : Nat} (hh : h1 ≤ h2) : umlage m h1 g ≤ umlage m h2 g := by
  unfold umlage
  have := GrStG.Steuer.jahresbetrag_monoton_hebesatz m hh
  omega

/-- Salzburg nennt weder für den Hebesatz noch für den Grundbetrag eine Höchstgrenze (Definitionssatz, ausgewiesen): Jeder Beschluss ist im Rahmen des Modells gültig (Burgenland: Hebesatz ohne Grenze, der Grundbetrag steht in einer Verordnung). -/
theorem salzburg_keine_grenze (m e h g : Nat) : gueltig .salzburg m e h g = true := by
  simp [gueltig, rahmen]

/-- Der Grundbetrag Kärntens ab 1. Jänner 2027 in Cent (Verordnung der Landesregierung LGBl. Nr. 80/2026): 53,17 Euro. -/
def kaerntenGrundbetrag2027 : Nat := 5317

/-- Die Verordnung für 2027 ist mit dem Gesetz verträglich: 53,17 Euro liegen mehr als 5 Prozent über 49,00 Euro (Abs 2a: Änderungen bis 5 Prozent bleiben unberücksichtigt); `rahmen` behält den Wert des Gesetzes (bis 2026). -/
theorem kaernten_grundbetrag_2027 :
    kaerntenGrundbetrag2027 = 5317 ∧ 4900 * 105 / 100 < kaerntenGrundbetrag2027 ∧ (rahmen .kaernten).ausgangswert = some 4900 := by
  decide

/-- Kärnten: Hebesatz 1 200 Prozent ist erlaubt, 1 201 nicht. -/
theorem kaernten_1200 : gueltig .kaernten 10000 0 1200 4900 = true ∧ gueltig .kaernten 10000 0 1201 4900 = false := by
  decide

/-- Tirol: Hebesatz bis 1 500 Prozent; Grundbetrag mindestens 40 und höchstens 120 Euro (das Dreifache). -/
theorem tirol_grenzen :
    gueltig .tirol 10000 0 1500 12000 = true ∧ gueltig .tirol 10000 0 1501 4000 = false ∧
    gueltig .tirol 10000 0 800 12001 = false ∧ gueltig .tirol 10000 0 800 3999 = false := by
  decide

/-- Oberösterreich: Der Grundbetrag darf nur erhöht werden (hier auf 43,50 Euro, das Dreifache von 14,50 Euro), wenn der Hebesatz 750 Prozent beträgt; bei 700 Prozent ist der Betrag
    von 14,50 Euro zulässig, 14,51 Euro nicht. -/
theorem ooe_erhoehung_nur_bei_750 :
    gueltig .oberoesterreich 10000 0 750 4350 = true ∧ gueltig .oberoesterreich 10000 0 700 4350 = false ∧
    gueltig .oberoesterreich 10000 0 700 1450 = true ∧ gueltig .oberoesterreich 10000 0 700 1451 = false ∧
    gueltig .oberoesterreich 10000 0 751 1450 = false := by
  decide

/-- Wien: Der Grundbetrag darf höchstens 145,34 Euro betragen. -/
theorem wien_grundbetrag_max :
    gueltig .wien 10000 0 600 14534 = true ∧ gueltig .wien 10000 0 600 14535 = false := by
  decide

/-- Steiermark: Die Umlage darf 3 Prozent des Einheitswerts nicht übersteigen. Bei einem Einheitswert von 10 000 Euro (1 000 000 Cent) sind das 300 Euro; ein Messbetrag von 20 Euro bei 1 500 Prozent
    Hebesatz gibt 300 Euro (zulässig), bei 1 501 Prozent 300,20 Euro (nicht zulässig). -/
theorem stmk_drei_prozent :
    gueltig .steiermark 2000 1000000 1500 0 = true ∧ gueltig .steiermark 2000 1000000 1501 0 = false := by
  decide

/-- Niederösterreich und Steiermark: die Eigentümerumlage erst ab einem Hektar (10 000 Quadratmeter); Burgenland ohne Mindestfläche in § 25 (die Mitgliedschaft nach § 3 ist nicht geprüft); wer nicht Eigentümer ist, ist nicht nach der Eigentümerbestimmung pflichtig
    (Definitionssatz, ausgewiesen: wertet `pflichtig` aus). -/
theorem unter_ein_hektar_frei :
    pflichtig .niederoesterreich true 9999 = false ∧ pflichtig .niederoesterreich true 10000 = true ∧
    pflichtig .steiermark true 9999 = false ∧ pflichtig .steiermark true 10000 = true ∧
    pflichtig .burgenland true 100 = true ∧ pflichtig .burgenland false 100000 = false := by
  decide

/-- Beispiel (erfundene Eingaben, Hebesatz nicht im RIS): Burgenland, Messbetrag 100 Euro, Hebesatz 600 Prozent, Grundbetrag 40,16 Euro: 640,16 Euro im Jahr. Tirol, Messbetrag 100 Euro, Hebesatz 600 Prozent,
    Grundbetrag 40 Euro: 640,00 Euro. -/
theorem beispiele :
    umlage 10000 600 4016 = 64016 ∧ umlage 10000 600 4000 = 64000 ∧ gueltig .burgenland 10000 0 600 4016 = true := by
  decide

end AustrianLawLean.LWKammer.Umlage
