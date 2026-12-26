import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.HbG.Geltung

/-!
# Hausbesorgergesetz: Entgeltanteile, Materialkostenersatz, Sperrgeld, Tarif, Dienstwohnung (§§ 7, 8, 10 bis 13, 29, 31 HbG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. Hausbesorgergesetz – HbG, BGBl. Nr. 16/1970
(Gesetzesnummer `10008251`): § 7 (`NOR40124800`), § 8 (`NOR40124801`), § 10 (`NOR40124802`), § 11 (`NOR40124803`), § 12 (`NOR40124804`), alle in
Kraft seit 1. 7. 2011 (BGBl. I Nr. 111/2010), § 13 (`NOR12096149`), § 29 (`NOR12096167`), § 31 (`NOR40124809`). Frühere Fassungen
bis 30. Juni 2011: § 7 (`NOR12096143`), § 8 (`NOR12096144`), § 10 (`NOR12096146`), § 11 (`NOR12096147`), § 12 (`NOR12096148`),
gelesen als Fassung vom 1. Juni 2010.
Wien, Mindestlohntarif des Bundeseinigungsamtes für Hausbesorger: BGBl. II Nr. 255/2025 (ausgegeben am 27. 11. 2025, in Kraft seit
1. 1. 2026) und BGBl. II Nr. 353/2026 (ausgegeben am 3. 12. 2026, in Kraft ab 1. 1. 2027), https://www.ris.bka.gv.at, Stand
26. Dezember 2026; siehe „Sperrgeld in Wien“.

Zitate:
* **§ 7 Abs 3 HbG:** „Dem Hausbesorger ist eine Abrechnung, aus der die Berechnung und Höhe des monatlichen Bruttoentgeltes sowie
  die Abzüge zu ersehen sind, insbesondere dann auszuhändigen, wenn sich die Höhe des Brutto- oder Nettoentgelts ändert.“
* **§ 7 Abs 5 und 6 HbG:** „In diesem Mindestlohntarif ist festzusetzen, welche Beträge (Entgeltanteile) zu bezahlen sind: a) für
  Wohnungen und b) für andere Räumlichkeiten c) für das Reinigen der Gehsteige und deren Bestreuung bei Glatteis nach § 4 Abs. 1
  Z 1 lit. e.“ „Die Entgeltanteile für Wohnungen und für andere Räumlichkeiten sind nach deren Nutzflächenausmaß, der
  Entgeltanteil für das Reinigen der Gehsteige und deren Bestreuung bei Glatteis pro m 2 der zu reinigenden Flächen, in monatlich
  gleicher Höhe festzusetzen.“
* **§ 8 HbG:** „Als Ersatz für die Kosten der Beschaffung der zu den Reinigungsarbeiten gemäß § 4 Abs. 1 Z 1 lit. a bis d
  erforderlichen Materialien hat das Bundeseinigungsamt auf Antrag einer kollektivvertragsfähigen Körperschaft der Arbeitnehmer
  durch Mindestlohntarif eine angemessene Vergütung (Materialkostenersatz) in Form eines monatlichen Zuschlages zu dem Entgelt
  gemäß § 7 Abs. 5 lit. a und b festzusetzen, den der Hauseigentümer an den Hausbesorger monatlich im nachhinein zu leisten hat.
  Dieser Zuschlag ist kein Bestandteil des Entgeltes.“
* **§ 10 Abs 1 HbG:** „Wer in der vorgeschriebenen Sperrzeit die Dienste des Hausbesorgers oder des bestellten Vertreters zum
  Öffnen des Tores in Anspruch nimmt, hat hiefür an den Hausbesorger bzw. dessen Vertreter ein Sperrgeld zu entrichten.“
* **§ 11 HbG:** „Vor Erlassung von Mindestlohntarifen gemäß den §§ 7 Abs. 4, 8 und 10 sind die Interessenvertretungen der
  Hausbesorger, die Organisationen der Hauseigentümer und der auf Grund eines Vertrages mit diesen zur ständigen Nutzung von
  Teilen des Hauses berechtigten Personen (Mieter u. dgl.), sofern diesen Organisationen vermöge der Zahl ihrer Mitglieder und des
  Umfanges ihrer Tätigkeit eine maßgebende Bedeutung zukommt, zu hören.“
* **§ 12 Abs 2 HbG:** „In Ermangelung einer Vereinbarung oder Festsetzung durch Mindestlohntarif ist für das Ausmaß der
  Entlohnung der Ortsgebrauch maßgebend. Dies gilt auch für das Entgelt nach § 7, den Materialkostenersatz nach § 8 sowie das
  Sperrgeld nach § 10.“
* **§ 13 Abs 2 HbG:** „Die durch die normale Abnützung notwendige Instandhaltung der Dienstwohnung obliegt dem Hauseigentümer.“
* **§ 13 Abs 5 und 6 HbG:** „Steht dem Hausbesorger im Zeitpunkt der Begründung des Dienstverhältnisses eine der ihm sonst
  zustehenden Dienstwohnung (Abs. 1 und § 30) entsprechende Wohnung zur Verfügung, so kann er auf den Anspruch auf Dienstwohnung
  schriftlich verzichten.“ „Hat der Hausbesorger auf den Anspruch auf Dienstwohnung gemäß Abs. 5 verzichtet, so gebührt ihm an
  Stelle dieses Sachbezuges ein monatliches Entgelt in der Höhe der für die Zwecke der Sozialversicherung festgesetzten
  Bewertungssätze.“
* **§ 29 HbG:** „Durch das Inkrafttreten dieses Bundesgesetzes werden bestehende, für den Hausbesorger günstigere
  Entgeltansprüche nicht berührt.“
* **§ 31 Abs 6 bis 8 HbG:** „§ 7 Abs. 4 und 5, § 8, § 10 Abs. 2, § 11 und § 12 Abs. 2, in der Fassung des Budgetbegleitgesetzes
  2011, BGBl. I Nr. 111/2010, treten mit 1. Juli 2011 in Kraft.“ „Sie dürfen jedoch frühestens mit dem 1. Jänner 2012 in Kraft
  treten.“ „Die bestehenden aufgrund des § 7 Abs. 4 bis 7 sowie der §§ 8 und 10 Abs. 2 erlassenen Verordnungen der
  Landeshauptleute treten mit Inkrafttreten jener Änderungen der bestehenden Mindestlohntarife des Bundeseinigungsamtes außer
  Kraft, mit denen die Regelung des Entgelts nach § 7, des Materialkostenersatzes nach § 8 sowie des Sperrgelds nach § 10
  erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 im RIS (Justiz): Norm „HbG §7“ (16 Rechtssätze), „HbG §8“ und „HbG §10“ (keine Treffer), „HbG §11“
(einer), „HbG §12“ (10), „HbG §13“ (8), „HbG §29“ (einer).

* **OGH RS0063029** (5 Ob 18/81; ECLI:AT:OGH0002:1981:RS0063029): Beim Nutzflächenausmaß nach § 7 Abs 5 und 6 »hat die
  Hausbesorgerwohnung außer Betracht zu bleiben.«
* **OGH RS0063018** (4 Ob 62/84; ECLI:AT:OGH0002:1984:RS0063018): Eine schlüssige Vereinbarung, die Balkonflächen in die
  Nutzflächen einzubeziehen, bleibt wirksam. Die Flächen sind daher Eingaben.
* **OGH RS0063007** (9 ObA 58/87, 9 ObA 4/07i; ECLI:AT:OGH0002:1987:RS0063007): Das Entgelt nach § 7 Abs 1 ist »bis zu einem
  gewissen Grad objektiviert und vom tatsächlichen Ausmaß der Arbeitsleistung unabhängig«; deshalb liest `entgeltanteile` keine
  Arbeitszeit.
* **OGH RS0105947** (9 ObA 2228/96d; ECLI:AT:OGH0002:1996:RS0105947): Der Hausbesorger hat Anspruch auf Abrechnung bzw auf die
  Berechnungsgrundlagen (Klage nach Art XLII EGZPO).
* **OGH RS0063266** (4 Ob 12/71; ECLI:AT:OGH0002:1971:RS0063266): Nach § 29 unberührt bleiben nur selbst getroffene
  Entgeltvereinbarungen; die Leistung eines durch Verordnung oder Mindestlohntarif festgelegten Entgelts belegt keine.
* **OGH RS0063068** (4 Ob 20/82 und weitere; ECLI:AT:OGH0002:1983:RS0063068): Ohne schriftliche Verzichtserklärung gelten die
  Kündigungsschutzbestimmungen der §§ 18 Abs 6 und 22 Abs 1, auch wenn die Wohnbedürfnisse anderweitig gedeckt sein mögen.
* **OGH RS0063059** (4 Ob 129/58 und weitere; ECLI:AT:OGH0002:1959:RS0063059): Der Anspruch auf die Dienstwohnung erlischt nicht
  mit der ersten Zuweisung, er bleibt ein dauernder. Ergangen zur Rechtslage vor diesem Gesetz (**nicht** modelliert).

* **VwGH 2004/08/0149** (21. 12. 2005): Auch für die Sozialversicherung ist das Entgelt nach § 7 Abs 1 bis zu einem gewissen Grad
  objektiviert und vom tatsächlichen Ausmaß der Arbeitsleistung unabhängig.
* **VwGH 97/08/0594** (3. 10. 2002; ECLI:AT:VWGH:2002:1997080594.X03 und .X05), **VwGH 83/13/0201** (29. 5. 1985;
  ECLI:AT:VWGH:1985:1983130201.X03), **VwGH 2003/08/0234** (26. 4. 2006; ECLI:AT:VWGH:2006:2003080234.X01): zum
  Materialkostenersatz siehe Spannungen; die Strompauschale des § 13 Abs 3 ist der Sache nach Entgelt und gebührt, ob der
  Hausbesorger in einer Dienstwohnung wohnt oder nicht (`HbG.Pflichten.stromPauschaleCent`).

## Spannungen

### Materialkostenersatz: nach dem HbG kein Entgelt, für Lohnsteuer und ASVG-Beitragsgrundlage schon
**Art:** Einschränkung

**Wortlaut:** § 8 HbG „Dieser Zuschlag ist kein Bestandteil des Entgeltes.“ (`NOR40124801`).

**Rechtsprechung:** VwGH 83/13/0201, 29. 5. 1985: »der Materialkostenersatz gemäß § 8 HausbesorgerG ist daher Bestandteil des
Arbeitslohnes (in steuerlicher Betrachtungsweise).« VwGH 97/08/0594, 3. 10. 2002: »dass auch der Materialkostenersatz schon deshalb
Entgelt im Sinne des § 49 Abs. 1 ASVG ist, weil er ohne Rücksicht darauf gebührt, ob dem Hausbesorger solche Aufwendungen
tatsächlich entstanden sind«.

**Modell:** `istEntgelt` und `entgeltSumme` gelten nur für das Entgelt im Sinne des HbG (§ 8), nicht für die
Beitragsgrundlage nach dem ASVG und nicht für die Lohnsteuer; `material_kein_entgelt` sagt darüber nichts. Anderes gilt für die
Geringfügigkeit nach § 12 Abs 6 lit a AlVG: Dort bleiben der Wert der Dienstwohnung und der pauschalierte Ersatz für Materialkosten
unberücksichtigt (`AlVG.Arbeitslosigkeit`).

## Geltungsbeginn

Nur Dienstverhältnisse, die vor dem 1. Juli 2000 abgeschlossen wurden (§ 31 Abs 5, `HbG.Geltung`); das Gesetz gilt seit 1. Juli
1970 (§ 31 Abs 1). Die §§ 7, 8, 10, 11 und 12 sind am 1. Juli 2011 geändert worden: Davor setzte der Landeshauptmann durch
Verordnung fest (`festsetzung`). Die Verordnungen bleiben, bis eine Änderung des Mindestlohntarifs sie ablöst, frühestens ab
1. Jänner 2012 (§ 31 Abs 7 und 8; dass jeder Gegenstand für sich abgelöst wird, ist Lesart); `festsetzung`, `massstab`, `sperrgeld`,
`tarifWien` und `anzuhoeren` führen einen Stichtag. Die Einstiegsfunktionen führen außerdem das Datum des Vertragsabschlusses
(`vertragsdatum`) und geben für Verträge ab dem 1. Juli 2000 `none`; `festsetzung`, `istEntgelt`, `auszahlung`, `entgeltSumme`,
`materialkostenErfasst`, `ersatzentgelt` und `anzuhoeren` sind Hilfsfunktionen ohne Vertragsdatum. § 13 führt das RIS in einer
Fassung seit 1. Juli 1970; `verzicht` gibt für davor begründete Dienstverhältnisse (§ 30 Abs 1) `offen`, weil Abs 5 auf den
Zeitpunkt der Begründung abstellt.

## Befunde

* **Alte Verordnungen wirken noch nach dem 30. Juni 2011** (`festsetzung_uebergang`): Ohne wirksam gewordene Änderung des
  Mindestlohntarifs gilt weiter die Verordnung des Landeshauptmanns.
* **Materialkostenersatz ist kein Entgelt** (`material_kein_entgelt`): Er erhöht die monatliche Auszahlung, aber nicht die
  Entgeltsumme, an die etwa Urlaubszuschuss und Weihnachtsremuneration anknüpfen.
* **Ohne schriftlichen Verzicht bleibt die Dienstwohnung** (`kein_verzicht_ohne_schrift`): Wohnt der Hausbesorger anderswo, ändert
  das nichts, solange er nicht schriftlich verzichtet hat (für vom 1. Juli 1970 bis 30. Juni 2000 begründete Verhältnisse).
* **Eine Vereinbarung verdrängt Verordnung oder Tarif nicht nach unten** (`massstab_untergrenze`): Die Rechte aus §§ 7, 8 und 10
  sind nach § 28 zwingend. Bei Zusatzdiensten sagt § 12 nicht, ob Vereinbarung oder Tarif vorgeht.

## Nicht modelliert

* @nicht-modelliert p7/abs1: Grundpflicht zur Zahlung ohne Voraussetzung; die Höhe steht in `entgeltanteile`.
* @nicht-modelliert p7/abs2: Sonderzahlungen, gerechnet in `HbG.Entgelt` (`urlaubszuschuss`, `faelligUrlaubszuschuss`).
* @nicht-modelliert p7/abs3: Abrechnungspflicht ohne Voraussetzung und ohne Frist.
* @nicht-modelliert p7/abs4: Antragsrecht zur Festsetzung; welche Festsetzung am Stichtag gilt, steht in `festsetzung`.
* @nicht-modelliert p12/abs1/satz2: Vorbehalt zugunsten des ArbVG ohne eigene Rechtsfolge.
* @nicht-modelliert p13/abs1: Beschaffenheit der Dienstwohnung; die Mindestausstattung steht in `HbG.Pflichten.mindestausstattung`.
* @nicht-modelliert p13/abs3: Stromkostenpauschale, gerechnet in `HbG.Pflichten.stromPauschaleCent`.
* @nicht-modelliert p13/abs4: Änderungen an der Dienstwohnung, in `HbG.Pflichten.aenderungUntersagbar`.
* @nicht-modelliert p31/abs1a: Inkrafttreten der §§ 14b und 17 Abs 3, die dieses Modul nicht behandelt.
* @nicht-modelliert p31/abs1b: Inkrafttreten des § 14a, den dieses Modul nicht behandelt.
* @nicht-modelliert p31/abs1c: Inkrafttreten der Staffel des § 14 Abs 1, in `HbG.Entgelt` berücksichtigt.
* @nicht-modelliert p31/abs2: Ermächtigung zur Erlassung von Verordnungen vor dem Inkrafttreten, ohne Rechenregel.
* @nicht-modelliert p31/abs3: Aufhebung früherer Vorschriften.
* @nicht-modelliert p31/abs4: Vollziehungsklausel.
* @nicht-modelliert p31/abs5: Stichtag für neue Verträge, gerechnet in `HbG.Geltung.nachStichtag`.
* @nicht-modelliert p31/abs6/satz2: Außerkrafttreten des früheren § 7 Abs 7.
* Die Beträge der Mindestlohntarife und Verordnungen (§ 7 Abs 4, § 8, § 10 Abs 2) außerhalb Wiens und für andere Jahre als 2026
  und 2027 sowie die Bewertungssätze der Sozialversicherung (§ 13 Abs 6): Eingaben. Für Wien sind Sperrgeld und
  Materialkostensatz 2026 und 2027 erfasst (`tarifWien`), die Quadratmetersätze nicht. Ob ein Tarif wirksam geworden ist: Eingabe.
* Bei Zusatzdiensten das Verhältnis von Vereinbarung und Mindestlohntarif (§ 12, ArbVG); ob eine günstigere Vereinbarung über
  der Festsetzung gilt.
* Die Abrechnung nach § 7 Abs 3: eine Grundpflicht („insbesondere“ nennt den Änderungsfall nur als Beispiel; RS0105947), ohne
  Voraussetzung, daher keine Funktion.
* § 11 in der Fassung bis 30. Juni 2011 (Vorschläge der gesetzlichen Interessenvertretung an den Landeshauptmann) und die Folge
  einer unterlassenen Anhörung.
* Das Ruhen des Materialkostenersatzes bei Mutterschutz, Karenz und Freistellung (§ 14b): `HbG.Dienstverhinderung.entfaellt14b`.
* Die Rundung der Entgeltanteile (das Gesetz nennt keine): `entgeltanteile` rechnet exakt in Zehntausendstel Cent.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7 Abs 5 und 6, 8, 10 bis 12, 13 Abs 2, 5 und 6, 29, 31 Abs 6 bis 8 HbG | `festsetzung_uebergang`, `massstab_untergrenze`, `material_kein_entgelt`, `kein_verzicht_ohne_schrift`, `entgelt29_nie_weniger`

namespace AustrianLawLean.HbG.Verguetung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Wer setzt fest? (§§ 7 Abs 4, 8, 10 Abs 2, § 31 Abs 6 bis 8) -/

/-- Quelle der Festsetzung. -/
inductive Festsetzung where
  | verordnungLandeshauptmann
  | mindestlohntarif
  deriving DecidableEq, Repr

/-- @key p31/abs1
    @key p31/abs6/satz1
    @key p31/abs7
    @key p31/abs8
    § 31 Abs 6 bis 8: Welche Festsetzung gilt am `stichtag` für einen Gegenstand (Entgelt nach § 7, Materialkostenersatz oder
    Sperrgeld)? `tarifWirksamAb`: Tag, an dem die Änderung des Mindestlohntarifs in Kraft tritt, die diesen Gegenstand regelt
    (`none`: noch keine). Vor dem 1. Juli 1970 `none`; ein Tarif, der vor dem 1. Jänner 2012 in Kraft treten soll, ist nach Abs 7
    unzulässig, die Eingabe dann `none`. Dass jede Verordnung je Gegenstand abgelöst wird, ist eine **Lesart** des § 31 Abs 8
    („sowie“). Hilfsfunktion ohne Vertragsdatum. -/
def festsetzung (stichtag : Datum) (tarifWirksamAb : Option Datum) : Option Festsetzung :=
  if Datum.lt stichtag ⟨1970, 7, 1⟩ then none
  else match tarifWirksamAb with
    | none => some .verordnungLandeshauptmann
    | some t =>
      if Datum.lt t ⟨2012, 1, 1⟩ then none
      else if Datum.le t stichtag then some .mindestlohntarif
      else some .verordnungLandeshauptmann

set_option maxRecDepth 20000 in
/-- **Satz (Übergang, Grenzen):** Am 31. Dezember 2011 und am 1. Jänner 2013 ohne Tarif die Verordnung; ab dem Tag, an dem der Tarif
    in Kraft tritt, der Tarif; vor seinem Inkrafttreten noch die Verordnung; ein Tarif mit Beginn am 31. Dezember 2011 ist
    ausgeschlossen. -/
theorem festsetzung_uebergang :
    festsetzung ⟨2011, 12, 31⟩ none = some .verordnungLandeshauptmann ∧
    festsetzung ⟨2013, 1, 1⟩ none = some .verordnungLandeshauptmann ∧
    festsetzung ⟨2012, 1, 1⟩ (some ⟨2012, 1, 1⟩) = some .mindestlohntarif ∧
    festsetzung ⟨2011, 12, 31⟩ (some ⟨2012, 1, 1⟩) = some .verordnungLandeshauptmann ∧
    festsetzung ⟨2013, 1, 1⟩ (some ⟨2011, 12, 31⟩) = none ∧
    festsetzung ⟨1970, 6, 30⟩ none = none := by decide

/-! ## Welcher Maßstab gilt? (§ 12) -/

/-- Wofür das Ausmaß gesucht wird. -/
inductive Gegenstand where
  /-- Andere Dienstleistungen nach § 4 Abs 3. -/
  | zusatzdienst
  | entgelt7
  | materialkostenersatz8
  | sperrgeld10
  deriving DecidableEq, Repr

/-- Maßstab. -/
inductive Massstab where
  | vereinbarung
  | mindestlohntarif
  /-- Zusatzdienst mit Vereinbarung und Tarif; § 12 sagt nicht, was vorgeht. -/
  | vereinbarungUndTarif
  /-- Verordnung des Landeshauptmanns (bis zur Ablösung, § 31 Abs 8). -/
  | verordnungLandeshauptmann
  /-- Die Verordnung bzw. der Tarif ist zwingende Untergrenze (§ 28); ob die vorliegende Vereinbarung darüber hinaus gilt, sagt
      § 12 nicht. -/
  | festsetzungAlsUntergrenze
  | ortsgebrauch
  deriving DecidableEq, Repr

/-- @key p12/abs1/satz1
    @key p12/abs2
    § 12 Abs 1 und 2 (mit §§ 28 und 31 Abs 7 und 8): Maßstab für das Ausmaß der Entlohnung. `verordnungGilt`: Eine noch nicht
    abgelöste Verordnung des Landeshauptmanns regelt den Gegenstand; `tarif`: ein wirksamer Mindestlohntarif regelt ihn. Für das
    Entgelt, den Materialkostenersatz und das Sperrgeld: vor dem 1. Juli 2011 nur die Verordnung (sonst `none`, § 12 Abs 2 Satz 2
    gilt noch nicht); ein Tarif vor 2012 oder neben der Verordnung ist eine unmögliche Eingabe (`none`, § 31 Abs 7 und 8). -/
def massstab (vertragsdatum stichtag : Datum) (g : Gegenstand) (vereinbarung tarif verordnungGilt : Bool) : Option Massstab :=
  if Geltung.nachStichtag vertragsdatum || Datum.lt stichtag ⟨1970, 7, 1⟩ then none
  else if g == .zusatzdienst then
    some (if vereinbarung && tarif then .vereinbarungUndTarif
      else if vereinbarung then .vereinbarung
      else if tarif then .mindestlohntarif
      else .ortsgebrauch)
  else if tarif && (verordnungGilt || Datum.lt stichtag ⟨2012, 1, 1⟩) then none
  else if verordnungGilt then
    some (if vereinbarung then .festsetzungAlsUntergrenze else .verordnungLandeshauptmann)
  else if Datum.lt stichtag ⟨2011, 7, 1⟩ then none
  else some (if tarif then (if vereinbarung then .festsetzungAlsUntergrenze else .mindestlohntarif)
    else if vereinbarung then .vereinbarung else .ortsgebrauch)

set_option maxRecDepth 20000 in
/-- **Satz (Untergrenze):** Eine Vereinbarung neben Verordnung oder Tarif lässt die Festsetzung als Untergrenze stehen; bei
    Zusatzdiensten entscheidet § 12 nicht. -/
theorem massstab_untergrenze :
    massstab ⟨1990, 4, 1⟩ ⟨2026, 12, 26⟩ .entgelt7 true false true = some .festsetzungAlsUntergrenze ∧
    massstab ⟨1990, 4, 1⟩ ⟨2026, 12, 26⟩ .sperrgeld10 true true false = some .festsetzungAlsUntergrenze ∧
    massstab ⟨1990, 4, 1⟩ ⟨2026, 12, 26⟩ .zusatzdienst true true false = some .vereinbarungUndTarif := by decide

set_option maxRecDepth 20000 in
/-- **Beispiele (§ 12):** Ohne alles gilt der Ortsgebrauch; eine noch geltende Verordnung geht ihm beim Entgelt vor, für
    Zusatzdienste nicht; vor dem 1. Juli 2011 ohne Verordnung nichts für das Entgelt; ein Tarif vor 2012 ist unmöglich; Verträge ab
    dem 1. Juli 2000 fallen nicht darunter. -/
theorem hbg_massstab_beispiele :
    massstab ⟨1990, 4, 1⟩ ⟨2026, 12, 26⟩ .zusatzdienst false false false = some .ortsgebrauch ∧
    massstab ⟨1990, 4, 1⟩ ⟨2026, 12, 26⟩ .sperrgeld10 false false true = some .verordnungLandeshauptmann ∧
    massstab ⟨1990, 4, 1⟩ ⟨2026, 12, 26⟩ .zusatzdienst false false true = some .ortsgebrauch ∧
    massstab ⟨1990, 4, 1⟩ ⟨2011, 6, 30⟩ .entgelt7 false false false = none ∧
    massstab ⟨1990, 4, 1⟩ ⟨2011, 6, 30⟩ .entgelt7 false false true = some .verordnungLandeshauptmann ∧
    massstab ⟨1990, 4, 1⟩ ⟨2011, 7, 1⟩ .entgelt7 false false false = some .ortsgebrauch ∧
    massstab ⟨1990, 4, 1⟩ ⟨2011, 12, 31⟩ .entgelt7 false true false = none ∧
    massstab ⟨1990, 4, 1⟩ ⟨2012, 1, 1⟩ .entgelt7 false true false = some .mindestlohntarif ∧
    massstab ⟨1990, 4, 1⟩ ⟨2013, 1, 1⟩ .entgelt7 false true true = none ∧
    massstab ⟨1990, 4, 1⟩ ⟨2011, 6, 30⟩ .zusatzdienst false false false = some .ortsgebrauch ∧
    massstab ⟨1990, 4, 1⟩ ⟨2026, 12, 26⟩ .materialkostenersatz8 true false false = some .vereinbarung ∧
    massstab ⟨2000, 7, 1⟩ ⟨2026, 12, 26⟩ .entgelt7 false false true = none := by decide

/-! ## Entgeltanteile (§ 7 Abs 5 und 6) -/

/-- Flächen eines Hauses in Hundertstel m². Die Hausbesorgerwohnung zählt nicht (RS0063029). -/
structure Flaechen where
  wohnungen : Nat
  andereRaeume : Nat
  gehsteig : Nat
  /-- Fläche der Hausbesorgerwohnung, soweit in `wohnungen` enthalten. -/
  hausbesorgerWohnung : Nat

/-- Tarifsätze je m² und Monat in Hundertstel Cent. -/
structure Saetze where
  wohnungen : Nat
  andereRaeume : Nat
  gehsteig : Nat

/-- @key p7/abs5
    @key p7/abs6
    § 7 Abs 5 und 6: Monatliches Entgelt aus den Entgeltanteilen, exakt in Zehntausendstel Cent (Fläche in Hundertstel m² mal Satz
    in Hundertstel Cent). `none` bei unmöglicher Eingabe: die Hausbesorgerwohnung größer als die Wohnfläche, in der sie enthalten
    sein soll. Auch `none` für Verträge ab dem 1. Juli 2000. -/
def entgeltanteile (vertragsdatum : Datum) (f : Flaechen) (s : Saetze) : Option Nat :=
  if Geltung.nachStichtag vertragsdatum || decide (f.wohnungen < f.hausbesorgerWohnung) then none
  else some ((f.wohnungen - f.hausbesorgerWohnung) * s.wohnungen + f.andereRaeume * s.andereRaeume + f.gehsteig * s.gehsteig)

/-- **Satz (Hausbesorgerwohnung außer Betracht, RS0063029):** Wird zur Wohnfläche die Wohnung des Hausbesorgers hinzugefügt und
    zugleich als solche ausgewiesen, ändert sich das Entgelt nicht. -/
theorem hausbesorgerwohnung_zaehlt_nicht (d : Datum) (f : Flaechen) (s : Saetze) (h : Nat) :
    entgeltanteile d { f with wohnungen := f.wohnungen + h, hausbesorgerWohnung := f.hausbesorgerWohnung + h } s
      = entgeltanteile d f s := by
  unfold entgeltanteile
  simp only [Nat.add_lt_add_iff_right]
  have : f.wohnungen + h - (f.hausbesorgerWohnung + h) = f.wohnungen - f.hausbesorgerWohnung := by omega
  rw [this]

/-- **Satz (Monotonie in der Fläche):** Mehr Fläche anderer Räume bringt nie weniger Entgelt. -/
theorem entgeltanteile_mono (d : Datum) (f : Flaechen) (s : Saetze) (a x y : Nat) (h : f.andereRaeume ≤ a)
    (hx : entgeltanteile d f s = some x) (hy : entgeltanteile d { f with andereRaeume := a } s = some y) : x ≤ y := by
  unfold entgeltanteile at hx hy
  simp only at hy
  split at hx
  · cases hx
  · rename_i hw
    rw [ite_eq_right hw] at hy
    have := Nat.mul_le_mul_right s.andereRaeume h
    injection hx with hx
    injection hy with hy
    omega

/-- **Beispiel:** 500 m² Wohnungen (davon 60 m² Hausbesorgerwohnung) zu 45 Cent je m², 100 m² andere Räume zu 30 Cent und 40 m²
    Gehsteig zu 80 Cent: 440 × 45 + 100 × 30 + 40 × 80 Cent = 260 Euro. Eine Hausbesorgerwohnung, die größer ist als die
    Wohnfläche, ist keine zulässige Eingabe, und ein Vertrag ab dem 1. Juli 2000 fällt nicht darunter. -/
theorem entgeltanteile_beispiel :
    entgeltanteile ⟨1990, 4, 1⟩ ⟨50000, 10000, 4000, 6000⟩ ⟨4500, 3000, 8000⟩ = some 260000000 ∧
    entgeltanteile ⟨1990, 4, 1⟩ ⟨5000, 0, 0, 6000⟩ ⟨4500, 3000, 8000⟩ = none ∧
    entgeltanteile ⟨2000, 7, 1⟩ ⟨50000, 10000, 4000, 6000⟩ ⟨4500, 3000, 8000⟩ = none := by decide

example : entgeltanteile ⟨1990, 4, 1⟩ ⟨56000, 10000, 4000, 12000⟩ ⟨4500, 3000, 8000⟩
    = entgeltanteile ⟨1990, 4, 1⟩ ⟨50000, 10000, 4000, 6000⟩ ⟨4500, 3000, 8000⟩ :=
  hausbesorgerwohnung_zaehlt_nicht ⟨1990, 4, 1⟩ ⟨50000, 10000, 4000, 6000⟩ ⟨4500, 3000, 8000⟩ 6000

example : (260000000 : Nat) ≤ 290000000 :=
  entgeltanteile_mono ⟨1990, 4, 1⟩ ⟨50000, 10000, 4000, 6000⟩ ⟨4500, 3000, 8000⟩ 20000 260000000 290000000 (by decide) (by decide)
    (by decide)

/-! ## Materialkostenersatz (§ 8) -/

/-- Bestandteile der monatlichen Zahlung des Hauseigentümers. -/
inductive Posten where
  /-- Entgeltanteile für Wohnungen, andere Räume oder Gehsteige (§ 7 Abs 5 lit a bis c). -/
  | entgeltanteil
  /-- Zuschlag zum Entgelt nach § 7 Abs 5 lit a und b (§ 8). -/
  | materialkostenersatz
  deriving DecidableEq, Repr

/-- @key p8/t1/satz2
    § 8 letzter Satz: Ist der Posten Bestandteil des Entgelts? Hilfsfunktion ohne Vertragsdatum. -/
def istEntgelt : Posten → Bool
  | .entgeltanteil => true
  | .materialkostenersatz => false

/-- Summe aller Posten, in Cent. Hilfsfunktion ohne Vertragsdatum. -/
def auszahlung (l : List (Posten × Nat)) : Nat := (l.map (·.2)).sum

/-- Summe der Posten, die Entgelt sind (etwa Grundlage für Urlaubszuschuss und Weihnachtsremuneration nach § 7 Abs 2). Hilfsfunktion ohne Vertragsdatum. -/
def entgeltSumme (l : List (Posten × Nat)) : Nat := ((l.filter (fun p => istEntgelt p.1)).map (·.2)).sum

/-- **Satz (Zuschlag ist kein Entgelt):** Ein Materialkostenersatz erhöht die Auszahlung um seinen Betrag, die Entgeltsumme
    nicht. -/
theorem material_kein_entgelt (l : List (Posten × Nat)) (m : Nat) :
    entgeltSumme ((.materialkostenersatz, m) :: l) = entgeltSumme l ∧
    auszahlung ((.materialkostenersatz, m) :: l) = auszahlung l + m := by
  unfold entgeltSumme auszahlung
  constructor
  · simp [istEntgelt]
  · simp [Nat.add_comm]

example : entgeltSumme [(.materialkostenersatz, 1200), (.entgeltanteil, 30000)] = 30000 :=
  (material_kein_entgelt [(.entgeltanteil, 30000)] 1200).1.trans (by decide)

/-- Die Reinigungsarbeiten des § 4 Abs 1 Z 1. -/
inductive LitZ1 where
  | a | b | c | d | e
  deriving DecidableEq, Repr

/-- @key p8/t1/satz1
    § 8: Gehören die Materialkosten dieser Arbeit zum Ersatz? Nur lit a bis d, also nicht die Gehsteige (lit e). Hilfsfunktion
    ohne Vertragsdatum. -/
def materialkostenErfasst : LitZ1 → Bool
  | .e => false
  | _ => true

/-- **Beispiele (§ 8):** Stiegen ja, Gehsteig nein. -/
theorem material_beispiele :
    materialkostenErfasst .a = true ∧ materialkostenErfasst .d = true ∧ materialkostenErfasst .e = false := by decide

/-! ## Sperrgeld (§ 10) -/

/-- Ergebnis zum Sperrgeld nach § 10. -/
inductive Sperrgeld where
  /-- Geschuldet, in dieser Höhe (Cent), an den Hausbesorger oder den Vertreter, der öffnet. -/
  | geschuldet (cent : Nat)
  /-- § 10 begründet in diesem Fall keine Pflicht. -/
  | keinesNach10
  deriving DecidableEq, Repr

/-- @key p10/abs1
    § 10 Abs 1 und 2: Sperrgeld für das Öffnen in der Sperrzeit. `satzVorCent`, `satzNachCent`: die festgesetzten Beträge vor und
    nach Mitternacht (Eingaben aus der Festsetzung, siehe `festsetzung`). Vor dem 1. Juli 1970 und für Verträge
    ab dem 1. Juli 2000 `none`. -/
def sperrgeld (vertragsdatum stichtag : Datum) (inSperrzeit dienstInAnspruchGenommen nachMitternacht : Bool) (satzVorCent satzNachCent : Nat) :
    Option Sperrgeld :=
  if Geltung.nachStichtag vertragsdatum || Datum.lt stichtag ⟨1970, 7, 1⟩ then none
  else some <|
    if inSperrzeit && dienstInAnspruchGenommen then
      .geschuldet (if nachMitternacht then satzNachCent else satzVorCent)
    else .keinesNach10

/-- **Satz (Zeitpunkt):** Ist der Betrag vor und nach Mitternacht gleich, kommt es auf die Uhrzeit nicht an. -/
theorem sperrgeld_gleicher_satz (v d : Datum) (s b n : Bool) (c : Nat) :
    sperrgeld v d s b n c c = sperrgeld v d s b false c c := by
  unfold sperrgeld
  cases n <;> simp

example : sperrgeld ⟨1990, 4, 1⟩ ⟨2026, 12, 26⟩ true true true 250 250
    = sperrgeld ⟨1990, 4, 1⟩ ⟨2026, 12, 26⟩ true true false 250 250 :=
  sperrgeld_gleicher_satz _ _ _ _ _ _

set_option maxRecDepth 20000 in
/-- **Beispiele (§ 10):** Nach Mitternacht der höhere Satz, außerhalb der Sperrzeit keines, ohne Inanspruchnahme keines. -/
theorem sperrgeld_beispiele :
    sperrgeld ⟨1990, 4, 1⟩ ⟨2026, 12, 26⟩ true true true 200 350 = some (.geschuldet 350) ∧
    sperrgeld ⟨1990, 4, 1⟩ ⟨2026, 12, 26⟩ true true false 200 350 = some (.geschuldet 200) ∧
    sperrgeld ⟨1990, 4, 1⟩ ⟨2026, 12, 26⟩ false true true 200 350 = some .keinesNach10 ∧
    sperrgeld ⟨1990, 4, 1⟩ ⟨2026, 12, 26⟩ true false true 200 350 = some .keinesNach10 ∧
    sperrgeld ⟨1969, 4, 1⟩ ⟨1970, 6, 30⟩ true true true 200 350 = none ∧
    sperrgeld ⟨2000, 7, 1⟩ ⟨2026, 12, 26⟩ true true true 200 350 = none := by decide

/-! ## Sperrgeld in Wien (Mindestlohntarif des Bundeseinigungsamtes) -/

/-- Sätze des Wiener Mindestlohntarifs für Hausbesorger. -/
structure TarifWien where
  /-- Sperrgeld vor Mitternacht in Cent (§ 2 Abs 3). -/
  sperrgeldVorCent : Nat
  /-- Sperrgeld nach Mitternacht in Cent (§ 2 Abs 3). -/
  sperrgeldNachCent : Nat
  /-- Materialkostenersatz in Prozent des Entgelts für Wohnungen und andere Räume (§ 2 Abs 2). -/
  materialProzent : Nat
  deriving DecidableEq, Repr

/-- @key p10/abs2
    § 10 Abs 2: die für Wien festgesetzten Beträge. 2026: BGBl. II Nr. 255/2025 (6,23 und 7,27 Euro, 15 %); 2027: BGBl. II
    Nr. 353/2026, in Kraft ab 1. 1. 2027 (6,46 und 7,54 Euro, 15 %). Der Tarif gilt für Dienstgeber, die keiner
    kollektivvertragsfähigen Körperschaft angehören (§ 1); `dienstgeberOhneKollektivvertrag`. `none`: anderes Jahr (nicht
    gelesen), Dienstgeber nicht erfasst oder Vertrag ab dem 1. Juli 2000. -/
def tarifWien (vertragsdatum stichtag : Datum) (dienstgeberOhneKollektivvertrag : Bool) : Option TarifWien :=
  if Geltung.nachStichtag vertragsdatum || !dienstgeberOhneKollektivvertrag then none
  else if Datum.lt stichtag ⟨2026, 1, 1⟩ || Datum.lt ⟨2027, 12, 31⟩ stichtag then none
  else if Datum.lt stichtag ⟨2027, 1, 1⟩ then some ⟨623, 727, 15⟩
  else some ⟨646, 754, 15⟩

set_option maxRecDepth 20000 in
/-- **Beispiele (Wien):** 2026 und 2027 die Beträge des jeweiligen Tarifs; davor und danach nichts. -/
theorem tarifWien_beispiele :
    tarifWien ⟨1990, 4, 1⟩ ⟨2026, 1, 1⟩ true = some ⟨623, 727, 15⟩ ∧
    tarifWien ⟨1990, 4, 1⟩ ⟨2026, 12, 31⟩ true = some ⟨623, 727, 15⟩ ∧
    tarifWien ⟨1990, 4, 1⟩ ⟨2027, 1, 1⟩ true = some ⟨646, 754, 15⟩ ∧
    tarifWien ⟨1990, 4, 1⟩ ⟨2027, 12, 31⟩ true = some ⟨646, 754, 15⟩ ∧
    tarifWien ⟨1990, 4, 1⟩ ⟨2025, 12, 31⟩ true = none ∧ tarifWien ⟨1990, 4, 1⟩ ⟨2028, 1, 1⟩ true = none ∧
    tarifWien ⟨1990, 4, 1⟩ ⟨2026, 12, 26⟩ false = none ∧ tarifWien ⟨2000, 7, 1⟩ ⟨2026, 12, 26⟩ true = none := by decide

/-! ## Anhörung vor einem Mindestlohntarif (§ 11) -/

/-- Wer nach § 11 gehört werden soll. -/
inductive Gruppe where
  | interessenvertretungHausbesorger
  | organisationHauseigentuemer
  | organisationNutzungsberechtigte
  deriving DecidableEq, Repr

/-- @key p11
    § 11 (Fassung seit 1. Juli 2011): Ist die Gruppe vor Erlassung eines Mindestlohntarifs zu hören? `massgebend`: ihr kommt
    nach Zahl der Mitglieder und Umfang der Tätigkeit maßgebende Bedeutung zu (Wertung). Bei den Organisationen ist das
    Voraussetzung; ob es auch für die Interessenvertretungen der Hausbesorger gilt („diesen Organisationen“), lässt der Satzbau
    offen. `stichtag`: Tag der Erlassung; vor dem 1. Juli 2011 `none` (andere Fassung, nicht modelliert). -/
def anzuhoeren (stichtag : Datum) (g : Gruppe) (massgebend : Wertung) : Option Wertung :=
  if Datum.lt stichtag ⟨2011, 7, 1⟩ then none
  else some <| match g, massgebend with
  | .interessenvertretungHausbesorger, .ja => .ja
  | .interessenvertretungHausbesorger, _ => .offen
  | _, m => m

/-- **Satz (Organisationen):** Bei den beiden Organisationen entscheidet die maßgebende Bedeutung allein. -/
theorem anhoerung_organisationen (w : Wertung) :
    anzuhoeren ⟨2026, 12, 26⟩ .organisationHauseigentuemer w = some w ∧
    anzuhoeren ⟨2026, 12, 26⟩ .organisationNutzungsberechtigte w = some w := by
  cases w <;> decide

set_option maxRecDepth 20000 in
/-- **Beispiele (§ 11):** Eine unbedeutende Mieterorganisation ist nicht zu hören, eine unbedeutende Vertretung der Hausbesorger
    ist offen; vor dem 1. Juli 2011 nichts. -/
theorem hbg_anhoerung_beispiele :
    anzuhoeren ⟨2012, 1, 1⟩ .organisationNutzungsberechtigte .nein = some .nein ∧
    anzuhoeren ⟨2012, 1, 1⟩ .interessenvertretungHausbesorger .nein = some .offen ∧
    anzuhoeren ⟨2011, 7, 1⟩ .interessenvertretungHausbesorger .ja = some .ja ∧
    anzuhoeren ⟨2011, 6, 30⟩ .organisationHauseigentuemer .ja = none := by decide

/-! ## Günstigere alte Entgeltansprüche (§ 29) -/

/-- @key p29/t1
    § 29 (mit RS0063266): Höhe des Entgelts, wenn bei Inkrafttreten ein günstigerer Anspruch bestand. `bestandBeiInkrafttreten`:
    der Anspruch bestand am 1. Juli 1970; `selbstGetroffen`: er beruht auf einer selbst getroffenen Vereinbarung, nicht nur auf
    einem festgesetzten Entgelt. `none` für Verträge ab dem 1. Juli 2000. -/
def entgelt29 (vertragsdatum : Datum) (bestandBeiInkrafttreten selbstGetroffen : Bool) (altCent neuCent : Nat) : Option Nat :=
  if Geltung.nachStichtag vertragsdatum then none
  else some (if bestandBeiInkrafttreten && selbstGetroffen then max altCent neuCent else neuCent)

/-- **Satz (nie weniger):** § 29 senkt das Entgelt nie. -/
theorem entgelt29_nie_weniger (v : Datum) (b s : Bool) (a n x : Nat) (h : entgelt29 v b s a n = some x) : n ≤ x := by
  unfold entgelt29 at h
  split at h
  · cases h
  · injection h with h
    split at h
    · exact h ▸ Nat.le_max_right _ _
    · exact h ▸ Nat.le_refl _

example : (30000 : Nat) ≤ 35000 := entgelt29_nie_weniger ⟨1969, 4, 1⟩ true true 35000 30000 35000 (by decide)

/-- **Beispiele (§ 29, RS0063266):** Eine selbst vereinbarte höhere Zahl bleibt; die bloße Zahlung des festgesetzten Entgelts, ein
    später entstandener Anspruch und ein niedrigerer alter Betrag nicht. -/
theorem entgelt29_beispiele :
    entgelt29 ⟨1969, 4, 1⟩ true true 35000 30000 = some 35000 ∧ entgelt29 ⟨1969, 4, 1⟩ true false 35000 30000 = some 30000 ∧
    entgelt29 ⟨1969, 4, 1⟩ false true 35000 30000 = some 30000 ∧ entgelt29 ⟨1969, 4, 1⟩ true true 20000 30000 = some 30000 ∧
    entgelt29 ⟨2000, 7, 1⟩ true true 35000 30000 = none := by decide

/-! ## Dienstwohnung (§ 13 Abs 2, 5 und 6) -/

/-- @key p13/abs2
    § 13 Abs 2: Obliegt die Instandhaltung dem Hauseigentümer? Ja für die durch normale Abnützung notwendige; zu anderen Fällen
    sagt Abs 2 nichts (`offen`). `none` für Verträge ab dem 1. Juli 2000. -/
def instandhaltungEigentuemer (vertragsdatum : Datum) (durchNormaleAbnuetzung : Wertung) : Option Wertung :=
  if Geltung.nachStichtag vertragsdatum then none
  else some <| match durchNormaleAbnuetzung with
  | .ja => .ja
  | _ => .offen

/-- **Beispiele (§ 13 Abs 2):** Normale Abnützung beim Eigentümer; ein mutwilliger Schaden ist nach Abs 2 offen. -/
theorem instandhaltung_beispiele :
    instandhaltungEigentuemer ⟨1990, 4, 1⟩ .ja = some .ja ∧ instandhaltungEigentuemer ⟨1990, 4, 1⟩ .nein = some .offen ∧
    instandhaltungEigentuemer ⟨1990, 4, 1⟩ .offen = some .offen ∧ instandhaltungEigentuemer ⟨2000, 7, 1⟩ .ja = none := by
  decide

/-- @key p13/abs5
    § 13 Abs 5: Ist der Verzicht auf die Dienstwohnung wirksam? `begruendet`: Tag der Begründung des Dienstverhältnisses;
    `entsprechendeWohnung`: in diesem Zeitpunkt stand eine der sonst zustehenden Dienstwohnung entsprechende Wohnung zur Verfügung
    (Wertung); `schriftlich`: schriftlich erklärt. Vor dem 1. Juli 1970 begründete Verhältnisse: `offen` (§ 30 Abs 1 wendet das Gesetz
    auf sie an, Abs 5 stellt aber auf den Zeitpunkt der Begründung ab). Nach dem 30. Juni 2000 begründete Verhältnisse: `offen`,
    das HbG ist auf sie nicht anzuwenden (§ 31 Abs 5) und sagt dazu nichts. Dazwischen ohne Schrift nie. -/
def verzicht (begruendet : Datum) (entsprechendeWohnung : Wertung) (schriftlich : Bool) : Wertung :=
  if Datum.lt begruendet ⟨1970, 7, 1⟩ || !Datum.lt begruendet ⟨2000, 7, 1⟩ then .offen
  else if !schriftlich then .nein
  else entsprechendeWohnung

/-- **Satz (Schriftform):** Für vom 1. Juli 1970 bis 30. Juni 2000 begründete Verhältnisse gibt es ohne schriftliche Erklärung keinen wirksamen Verzicht,
    auch wenn der Hausbesorger eine passende Wohnung hat (§ 13 Abs 5; zur Folge für den Kündigungsschutz RS0063068). -/
theorem kein_verzicht_ohne_schrift (d : Datum) (w : Wertung) (h : Datum.lt d ⟨1970, 7, 1⟩ = false)
    (h2 : Datum.lt d ⟨2000, 7, 1⟩ = true) : verzicht d w false = .nein := by
  unfold verzicht
  simp [h, h2]

example : verzicht ⟨1990, 4, 1⟩ .ja false = .nein := kein_verzicht_ohne_schrift _ _ (by decide) (by decide)

set_option maxRecDepth 20000 in
/-- **Beispiele (§ 13 Abs 5):** Mit Schrift und passender Wohnung wirksam; ohne passende Wohnung nicht; vor dem 1. Juli 1970
    begründet offen. -/
theorem hbg_verzicht_beispiele :
    verzicht ⟨1990, 4, 1⟩ .ja true = .ja ∧ verzicht ⟨1990, 4, 1⟩ .nein true = .nein ∧
    verzicht ⟨1990, 4, 1⟩ .offen true = .offen ∧ verzicht ⟨1970, 6, 30⟩ .ja true = .offen ∧
    verzicht ⟨1970, 7, 1⟩ .ja true = .ja ∧ verzicht ⟨1970, 6, 30⟩ .ja false = .offen ∧
    verzicht ⟨2000, 6, 30⟩ .ja true = .ja ∧ verzicht ⟨2000, 7, 1⟩ .ja true = .offen ∧
    verzicht ⟨2000, 7, 1⟩ .nein false = .offen := by decide

/-- Anspruch nach § 13 Abs 6. -/
inductive Ersatzentgelt where
  /-- Monatlich in Höhe des Bewertungssatzes der Sozialversicherung (Cent). -/
  | monatlich (cent : Nat)
  /-- § 13 Abs 6 greift nicht: kein wirksamer Verzicht, es bleibt die Dienstwohnung. -/
  | keines
  | offen
  deriving DecidableEq, Repr

/-- @key p13/abs6
    § 13 Abs 6: Entgelt anstelle des Sachbezugs nach wirksamem Verzicht (`verzichtet`); `bewertungssatzCent` ist der für die
    Sozialversicherung festgesetzte Satz (Eingabe). Hilfsfunktion: Das Vertragsdatum steckt in `verzicht`. -/
def ersatzentgelt (verzichtet : Wertung) (bewertungssatzCent : Nat) : Ersatzentgelt :=
  match verzichtet with
  | .ja => .monatlich bewertungssatzCent
  | .nein => .keines
  | .offen => .offen

instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Ersatzentgelt :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Ersatzentgelt.offen

/-- **Satz (Monotonie):** Entscheidet man die Wertung, bleibt jedes entschiedene Ergebnis. -/
theorem ersatzentgelt_monoton (c : Nat) :
    Grundlagen.WertungSchnittstelle.Monoton (fun w : Wertung => ersatzentgelt w c) := by
  intro a a' h
  have h' : a = .offen ∨ a = a' := h
  show ersatzentgelt a c = Ersatzentgelt.offen ∨ ersatzentgelt a c = ersatzentgelt a' c
  rcases h' with rfl | rfl
  · exact Or.inl rfl
  · exact Or.inr rfl

/-- **Beispiele (§ 13 Abs 6):** Mit wirksamem Verzicht der Bewertungssatz, ohne keines. -/
theorem ersatzentgelt_beispiele :
    ersatzentgelt .ja 19600 = .monatlich 19600 ∧ ersatzentgelt .nein 19600 = .keines ∧
    ersatzentgelt .offen 19600 = .offen := by decide

set_option maxRecDepth 20000 in
/-- Der erste Tag des Gesetzes und die Zusatzdienste mit nur einer Grundlage. -/
theorem hbg_erster_tag :
    massstab ⟨1969, 4, 1⟩ ⟨1970, 6, 30⟩ .zusatzdienst false false false = none ∧
    massstab ⟨1969, 4, 1⟩ ⟨1970, 7, 1⟩ .zusatzdienst false false false = some .ortsgebrauch ∧
    massstab ⟨1990, 4, 1⟩ ⟨2026, 12, 26⟩ .zusatzdienst true false false = some .vereinbarung ∧
    massstab ⟨1990, 4, 1⟩ ⟨2026, 12, 26⟩ .zusatzdienst false true false = some .mindestlohntarif ∧
    sperrgeld ⟨1969, 4, 1⟩ ⟨1970, 7, 1⟩ true true true 200 350 = some (.geschuldet 350) := by decide

end AustrianLawLean.HbG.Verguetung
