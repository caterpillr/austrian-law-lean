import AustrianLawLean.BKUVG.Beitraege
import AustrianLawLean.ASVG.Krankengeld
import AustrianLawLean.ASVG.Auszahlung104
import AustrianLawLean.Grundlagen.Datum

/-!
# Beamten-Kranken- und Unfallversicherung: Krankenbehandlung, Krankengeld und Fristen (§§ 43, 55 Abs 1a, 63 Abs 4, 85 B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG):
§ 43 (`NOR12095513`), § 55 (`NOR40125164`), § 63 (`NOR40276457`), § 85 (`NOR40167915`). Eine kundgemachte künftige Fassung dieser Paragraphen gibt es nicht
(Liste zum 1. Jänner 2030 abgefragt). Die Höhe des Behandlungsbeitrags setzt die Satzung der Versicherungsanstalt fest (Parameter).

Zitate:
* **§ 43 Abs 1:** „Der Anspruch auf Leistungen aus der Krankenversicherung, mit Ausnahme eines Anspruches auf Kostenerstattung (Kostenersatz) oder auf einen Kostenzuschuß, ist vom Anspruchsberechtigten bei sonstigem Verlust binnen zwei Jahren
  nach seinem Entstehen, bei nachträglicher Feststellung der Versicherungspflicht binnen zwei Jahren nach Rechtskraft dieser Feststellung geltend zu machen.“
* **§ 43 Abs 2:** „Der Anspruch auf Kostenerstattung (Kostenersatz) oder auf einen Kostenzuschuß ist vom Anspruchsberechtigten bei sonstigem Verlust binnen 42 Monaten nach Inanspruchnahme der Leistung geltend zu machen. Bei nachträglicher
  Feststellung der Versicherungspflicht verfällt der Anspruch frühestens nach Ablauf von zwei Jahren nach Rechtskraft dieser Feststellung.“
* **§ 43 Abs 3:** „Der Anspruch auf bereits fällig gewordene Raten zuerkannter Renten verfällt nach Ablauf eines Jahres seit der Fälligkeit. Diese Frist wird gehemmt, solange dem Anspruchsberechtigten die Inanspruchnahme der Leistungen durch ein
  unabwendbares Hindernis nicht möglich ist.“
* **§ 55 Abs 1a:** „Über die Bestimmungen des Abs. 1 hinaus sind weiters Leistungen aus dem Versicherungsfall der Krankheit sowie Leistungen der chirurgischen und konservierenden Zahnbehandlung zu gewähren, wenn Versicherungsschutz aufgrund einer
  Pflichtversicherung oder einer Anspruchsberechtigung als Angehörige/r bestanden hat, die Erkrankung innerhalb von sechs Wochen nach dem Ende der Anspruchsberechtigung eintritt und kein anderer Anspruch auf Leistungen einer gesetzlichen
  Krankenversicherung oder einer Krankenfürsorgeeinrichtung eines öffentlich-rechtlichen Dienstgebers gegeben ist.“
* **§ 63 Abs 4 (Auszug):** „In den durch die Satzung unter Bedachtnahme auf eine ökonomische Beistellung der ärztlichen Hilfe und auf die finanzielle Leistungsfähigkeit der Versicherungsanstalt festzusetzenden Fällen der Inanspruchnahme der ärztlichen Hilfe
  hat der Versicherte einen Behandlungsbeitrag zu entrichten. Die Höhe des Behandlungsbeitrags ist durch die Satzung unter Bedachtnahme auf die finanzielle Leistungsfähigkeit der Versicherungsanstalt festzusetzen, wobei der Kostenanteil 20 % der dem
  Versicherungsträger erwachsenden Kosten nicht überschreiten darf. […] Der Behandlungsbeitrag ist in der Regel nachträglich vorzuschreiben. Er ist längstens innerhalb eines Monates nach erfolgter Vorschreibung einzuzahlen. Erfolgt die Einzahlung nicht
  innerhalb dieser Zeit, erhöht sich der Behandlungsbeitrag um 10 v. H.“
* **§ 85:** „Abweichend von den Bestimmungen des ASVG ist Bemessungsgrundlage für das Krankengeld nach den §§ 138 ff. ASVG und für das Rehabilitationsgeld nach § 143a ASVG ein Dreißigstel der um ein Sechstel erhöhten Beitragsgrundlage im letzten Monat mit vollem
  Entgeltanspruch. Kommt ein solcher Monat nicht in Betracht, so ist der Monat des Eintrittes des Versicherungsfalles maßgebend.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "B-KUVG §43"`, `"B-KUVG §55"`, `"B-KUVG §63"`, `"B-KUVG §85"` beim OGH und beim VwGH: keine Treffer zu §§ 43 und 85, zu § 63 RS0112720 (unten), für § 55 siehe `BKUVG.Angehoerige` (RS0086022).
* **OGH RS0112720 (ECLI:AT:OGH0002:1999:RS0112720, 3 Ob 306/98s):** »Die gesetzliche Verpflichtung zur Zahlung des Behandlungsbeitrags an die Versicherungsanstalt öffentlich Bediensteter (BVA) trifft auch hinsichtlich der noch der Scheidung - sofern
  weiterhin Unterhalt zu leisten ist - den Versicherten, nicht den Angehörigen, der die ärztliche Hilfe in Anspruch genommen hat.« Das Modell rechnet den Behandlungsbeitrag deshalb dem Versicherten zu (`BehandlungsbeitragSchuldner`).
* **OGH RS0112721 und RS0112722 (3 Ob 306/98s):** zur Anrechnung des vom Unterhaltspflichtigen entrichteten Behandlungsbeitrags auf den Unterhalt; Unterhaltsrecht, nicht modelliert.

## Befunde

* **Der Behandlungsbeitrag ist durch ein Fünftel der Kosten gedeckelt (`zulaessig_iff`):** Ein Betrag ist zulässig, wenn er höchstens 20 % der dem Versicherungsträger erwachsenden Kosten beträgt.
* **Verspätete Zahlung kostet zehn Prozent (`verspaetet_zehn_prozent`, `verspaetet_nie_weniger`):** Wer den Behandlungsbeitrag nicht binnen eines Monats nach Vorschreibung zahlt, schuldet den um 10 v. H. erhöhten Betrag; der Zuschlag nach der Zahlung ist nie niedriger als der Beitrag.
* **Die Verfallsfrist für Kostenerstattung ist mit 42 Monaten länger als die der Sachleistung (`kostenerstattung_laenger_als_sachleistung`).**
* **Das Krankengeld der Vertragsbediensteten rechnet mit sieben Sechsteln (`tagesgrundlage_siebentel_sechstel`):** Ein Dreißigstel der um ein Sechstel erhöhten Beitragsgrundlage ergibt 7/180 der monatlichen Beitragsgrundlage; die Tagesrate folgt `ASVG.Krankengeld.tagessatz` (50 % bis zum 42. Tag, danach 60 %).

Als „ausgewiesen“ gekennzeichnete Befunde entfalten nur die Definition (`decide` oder Umformung der Definition); sie sind keine zusätzliche Aussage über das Gesetz. Die Beispiele rechnen Zahlen vor.

**Annahmen und Lesarten:**
* **Fristenden:** § 43 sagt „binnen zwei Jahren“, „binnen 42 Monaten“ und „nach Ablauf eines Jahres“. Der Wortlaut entspricht § 102 ASVG; `rechtzeitig` und `rentenrateRechtzeitig` rechnen wie `ASVG.Auszahlung104`: Liegt
  das rechnerische Ende an einem freien Tag, bleibt die Zeit bis zum nächsten Werktag offen. `verfallsende` und `rentenrateVerfallsende` nennen den rechnerisch letzten Tag. Für die Frist des § 63 Abs 4 („innerhalb eines Monates nach erfolgter Vorschreibung“) und für die sechs Wochen des § 55 Abs 1a gilt dasselbe.
* **Mehrere Verfallsregeln (Abs 2 Satz 2):** „frühestens nach Ablauf von zwei Jahren nach Rechtskraft“ liest das Modell als das Spätere von 42 Monaten nach Inanspruchnahme und zwei Jahren nach Rechtskraft.
* **Hemmung (Abs 3 Satz 2):** Das Modell verlängert die Frist um die Dauer des Hindernisses in Tagen (Parameter `hemmungTage`); der Wortlaut sagt „gehemmt“ und beschreibt die Wirkung nicht näher.
* **Rundung beim Krankengeld (Lesart):** Das Modell rundet die Tagesgrundlage auf ganze Cent ab, wie `ASVG.BemessungKrankengeld.bglTag`; der Wortlaut des § 85 sagt nichts zur Rundung. Es rechnet in einem Schritt (`bgl * 7 / 180`).
* **Geltungsbereich des § 85:** Er steht im 3. Unterabschnitt (Überschrift: Versicherte nach § 1 Abs 1 Z 17 bis 33 und 37 bis 39 sowie Abs 6 und bestimmte Selbstversicherte); das Modell wendet ihn nur auf Vertragsbedienstete (Z 17) an, nicht auf Beamte.
* **Zuschlag des Behandlungsbeitrags:** „erhöht sich … um 10 v. H.“ rechnet das Modell kaufmännisch gerundet in Cent (Lesart).

## Nicht modelliert

* Welche Fälle und welche Höhe die Satzung für den Behandlungsbeitrag vorsieht; Verzicht oder Rückerstattung bei besonderer sozialer Schutzbedürftigkeit; Eintreibung im Verwaltungsweg.
* Rezeptgebühr und Heilmittel (§ 64 Abs 3: der Betrag 2026 steht nicht in den Anmerkungen des Gesetzes), Zahnbehandlung, Anstaltspflege, Reisekosten.
* Das Ende des vollen Entgeltanspruchs und die Bestimmung des ‚letzten Monats mit vollem Entgeltanspruch‘ (der Aufrufer nennt die Beitragsgrundlage dieses Monats), Zuschläge für Sonderzahlungen nach dem ASVG, Rehabilitationsgeld.
* Beginn der Frist bei Rentenraten im Einzelnen (Fälligkeit), Hindernisse im Einzelnen (unabwendbares Hindernis).

## Mutationsprüfung

50 gültige Mutanten, 48 getötet. Beide Überlebende sind gleichbedeutend (`spaeter` mit echtem Kleiner, vertauschte Argumente des Späteren).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43, 55 Abs 1a, 63 Abs 4, 85 B-KUVG (Verfall, Nachwirkung, Behandlungsbeitrag, Krankengeld) | `kostenerstattung_laenger_als_sachleistung`, `zulaessig_iff`, `verspaetet_nie_weniger`, `tagesgrundlage_siebentel_sechstel`, `tagesgrundlage_monoton`

namespace AustrianLawLean.BKUVG.Leistungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.BKUVG.Beitraege
open AustrianLawLean.Grundlagen.Wertung

/-! ## Verfall von Leistungsansprüchen (§ 43) -/

/-- Die Art des geltend zu machenden Anspruchs nach § 43. -/
inductive Anspruchsart where
  /-- Anspruch auf eine Leistung der Krankenversicherung außer Kostenerstattung und Kostenzuschuss (§ 43 Abs 1). -/
  | leistung
  /-- Anspruch auf Kostenerstattung (Kostenersatz) oder Kostenzuschuss (§ 43 Abs 2). -/
  | kostenerstattung
  deriving DecidableEq, Repr

/-- Das Spätere von zwei Tagen (Lesart für „frühestens nach Ablauf“). -/
def spaeter (a b : Datum) : Datum := if Datum.le a b then b else a

/-- § 43 Abs 1 und 2: der letzte Tag, an dem der Anspruch geltend zu machen ist (Lesart zu den Fristenden, siehe Kopf). `ausgangstag` ist der Tag des Entstehens
    (Leistung) oder der Inanspruchnahme (Kostenerstattung); `rechtskraft` der Tag der Rechtskraft der nachträglichen Feststellung der Versicherungspflicht, falls es eine gibt.
    Abs 1: zwei Jahre nach dem Entstehen, bei nachträglicher Feststellung zwei Jahre nach Rechtskraft. Abs 2: 42 Monate nach der Inanspruchnahme, bei nachträglicher Feststellung frühestens
    zwei Jahre nach Rechtskraft. -/
def verfallsende (art : Anspruchsart) (ausgangstag : Datum) (rechtskraft : Option Datum) : Datum :=
  match art, rechtskraft with
  | .leistung, none => Datum.plusMonate ausgangstag 24
  | .leistung, some rk => Datum.plusMonate rk 24
  | .kostenerstattung, none => Datum.plusMonate ausgangstag 42
  | .kostenerstattung, some rk => spaeter (Datum.plusMonate ausgangstag 42) (Datum.plusMonate rk 24)

/-- § 43 Abs 1 und 2: Ist der Anspruch am Tag `geltendgemacht` noch rechtzeitig geltend gemacht (nicht verfallen)? Wie § 102 ASVG, mit und ohne Verschiebung an einem freien Tag, dazwischen offen.
    @key p43/abs1
    @key p43/abs2/satz1
    @key p43/abs2/satz2 -/
def rechtzeitig (art : Anspruchsart) (ausgangstag : Datum) (rechtskraft : Option Datum) (geltendgemacht : Datum) : Wertung :=
  match art with
  | .leistung => ASVG.Auszahlung104.kvRechtzeitig ausgangstag rechtskraft geltendgemacht
  | .kostenerstattung => ASVG.Auszahlung104.erstattungRechtzeitig ausgangstag rechtskraft geltendgemacht

/-- § 43 Abs 3: der letzte Tag, an dem eine bereits fällig gewordene Rate einer zuerkannten Rente geltend zu machen ist: ein Jahr nach der Fälligkeit, verlängert um die Tage
    eines unabwendbaren Hindernisses (`hemmungTage`, Lesart zur Hemmung). -/
def rentenrateVerfallsende (faellig : Datum) (hemmungTage : Nat) : Datum :=
  Datum.plusTage (Datum.plusJahre faellig 1) hemmungTage

/-- § 43 Abs 3: Ist die Rate am `tag` noch geltend zu machen? Wie § 102 Abs 3 ASVG.
    @key p43/abs3/satz1
    @key p43/abs3/satz2 -/
def rentenrateRechtzeitig (faellig : Datum) (hemmungTage : Nat) (tag : Datum) : Wertung := ASVG.Auszahlung104.rateNichtVerfallen faellig hemmungTage tag

/-- Befund: Ohne nachträgliche Feststellung der Versicherungspflicht endet die Frist für Kostenerstattung (42 Monate) stets nach der Frist für andere Leistungen (zwei Jahre), ausgehend
    vom selben Tag. -/
theorem kostenerstattung_laenger_als_sachleistung (d : Datum) :
    Datum.le (verfallsende .leistung d none) (verfallsende .kostenerstattung d none) = true := by
  simp only [verfallsende, Datum.plusMonate, Datum.le]
  have : d.jahr + (d.monat - 1 + 24) / 12 < d.jahr + (d.monat - 1 + 42) / 12 := by omega
  simp [this]

/-- Beispiel (Leistung): Entstanden am 15. März 2025, geltend gemacht am 15. März 2027 (letzter Tag): rechtzeitig; am 16. März 2027: verfallen. -/
theorem beispiel_leistung :
    rechtzeitig .leistung ⟨2025, 3, 15⟩ none ⟨2027, 3, 15⟩ = .ja ∧ rechtzeitig .leistung ⟨2025, 3, 15⟩ none ⟨2027, 3, 16⟩ = .nein := by
  decide +kernel

/-- Beispiel (Kostenerstattung): Arztrechnung bezahlt am 10. Jänner 2024; die 42 Monate enden am Samstag, dem 10. Juli 2027: Antrag am 10. Juli rechtzeitig, am Montag, dem 12. Juli, offen, am 13. Juli verfallen. -/
theorem beispiel_kostenerstattung :
    rechtzeitig .kostenerstattung ⟨2024, 1, 10⟩ none ⟨2027, 7, 10⟩ = .ja ∧ rechtzeitig .kostenerstattung ⟨2024, 1, 10⟩ none ⟨2027, 7, 12⟩ = .offen ∧
    rechtzeitig .kostenerstattung ⟨2024, 1, 10⟩ none ⟨2027, 7, 13⟩ = .nein := by
  decide +kernel

/-- Beispiel (nachträgliche Feststellung): Inanspruchnahme am 10. Jänner 2022 (42 Monate enden am 10. Juli 2025); wird die Versicherungspflicht am 1. März 2025 rechtskräftig festgestellt,
    verfällt der Anspruch frühestens am 1. März 2027: Ein Antrag am 20. Dezember 2026 ist rechtzeitig, am 2. März 2027 nicht mehr (bis dahin ist auch der 10. Juli 2025 verstrichen). -/
theorem beispiel_nachtraegliche_feststellung :
    verfallsende .kostenerstattung ⟨2022, 1, 10⟩ (some ⟨2025, 3, 1⟩) = ⟨2027, 3, 1⟩ ∧
    rechtzeitig .kostenerstattung ⟨2022, 1, 10⟩ (some ⟨2025, 3, 1⟩) ⟨2026, 12, 20⟩ = .ja ∧
    rechtzeitig .kostenerstattung ⟨2022, 1, 10⟩ (some ⟨2025, 3, 1⟩) ⟨2027, 3, 2⟩ = .nein := by
  decide +kernel

set_option maxRecDepth 20000 in
/-- Beispiel (Rentenrate): Fällig am 1. Februar 2026: letzter Tag der Geltendmachung ohne Hindernis ist der 1. Februar 2027; war die Inanspruchnahme 30 Tage durch ein unabwendbares
    Hindernis nicht möglich, der 3. März 2027. -/
theorem beispiel_rentenrate :
    rentenrateVerfallsende ⟨2026, 2, 1⟩ 0 = ⟨2027, 2, 1⟩ ∧ rentenrateVerfallsende ⟨2026, 2, 1⟩ 30 = ⟨2027, 3, 3⟩ ∧
    rentenrateRechtzeitig ⟨2026, 2, 1⟩ 0 ⟨2027, 2, 1⟩ = .ja ∧ rentenrateRechtzeitig ⟨2026, 2, 1⟩ 0 ⟨2027, 2, 2⟩ = .nein ∧
    rentenrateRechtzeitig ⟨2026, 2, 1⟩ 30 ⟨2027, 3, 3⟩ = .ja := by
  decide +kernel

/-- Bei nachträglicher Feststellung: Leistungen zwei Jahre ab Rechtskraft; die Kostenerstattung nie vor dem Ende der 42 Monate. -/
theorem bkuvg_verfallsende_rechtskraft :
    verfallsende .leistung ⟨2022, 1, 10⟩ (some ⟨2025, 3, 1⟩) = ⟨2027, 3, 1⟩ ∧
    verfallsende .kostenerstattung ⟨2024, 1, 10⟩ (some ⟨2025, 3, 1⟩) = ⟨2027, 7, 10⟩ := by
  decide +kernel

/-! ## Nachwirkung nach dem Ende der Anspruchsberechtigung (§ 55 Abs 1a) -/

/-- § 55 Abs 1a: Besteht Anspruch auf Leistungen aus dem Versicherungsfall der Krankheit, wenn die Erkrankung nach dem Ende der Anspruchsberechtigung (`ende`: letzter Tag) eintritt?
    Voraussetzungen: Versicherungsschutz hat bestanden (Parameter), die Erkrankung tritt höchstens sechs Wochen (42 Tage, Lesart) nach dem Ende ein, und es gibt keinen anderen Anspruch
    einer gesetzlichen Krankenversicherung oder Krankenfürsorgeeinrichtung (Parameter).
    @key p55/abs1a -/
def nachwirkungAnspruch (versicherungsschutzBestand : Bool) (ende erkrankung : Datum) (andererAnspruch : Bool) : Bool :=
  versicherungsschutzBestand && Datum.lt ende erkrankung && Datum.le erkrankung (Datum.plusTage ende 42) && !andererAnspruch

set_option maxRecDepth 20000 in
/-- Beispiel (Nachwirkung): Ende der Anspruchsberechtigung am 31. Dezember 2026 (Donnerstag): Erkrankung am 11. Februar 2027 (42. Tag danach) wird noch gedeckt, am 12. Februar 2027 nicht;
    mit anderem Anspruch gar nicht; ohne vorherigen Versicherungsschutz nicht. -/
theorem beispiel_nachwirkung :
    nachwirkungAnspruch true ⟨2026, 12, 31⟩ ⟨2027, 2, 11⟩ false = true ∧
    nachwirkungAnspruch true ⟨2026, 12, 31⟩ ⟨2027, 2, 12⟩ false = false ∧
    nachwirkungAnspruch true ⟨2026, 12, 31⟩ ⟨2027, 1, 15⟩ true = false ∧
    nachwirkungAnspruch false ⟨2026, 12, 31⟩ ⟨2027, 1, 15⟩ false = false ∧
    nachwirkungAnspruch true ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ false = false := by
  decide

/-! ## Behandlungsbeitrag (§ 63 Abs 4) -/

/-- Wer den Behandlungsbeitrag schuldet: der Versicherte, nicht der Angehörige, der die ärztliche Hilfe in Anspruch genommen hat (OGH RS0112720). -/
inductive BehandlungsbeitragSchuldner where
  /-- Der Versicherte. -/
  | versicherter
  deriving DecidableEq, Repr

/-- § 63 Abs 4: Ist der Betrag `beitrag` für Kosten `kosten` (beide in Cent) zulässig, das heißt höchstens 20 % der dem Versicherungsträger erwachsenden Kosten? -/
def zulaessig (beitrag kosten : Nat) : Bool := decide (5 * beitrag ≤ kosten)

/-- Befund: Die Zulässigkeit ist genau die Ungleichung ‚Beitrag mal fünf höchstens Kosten‘ (ausgewiesen: Das ist die Definition des Fünftels). -/
theorem zulaessig_iff (beitrag kosten : Nat) : zulaessig beitrag kosten = true ↔ 5 * beitrag ≤ kosten := by
  simp [zulaessig]

/-- § 63 Abs 4 letzter Satz: Der Behandlungsbeitrag nach Zahlung. Wird innerhalb eines Monats nach der Vorschreibung am `vorschreibung`-Tag (Lesart: bis zum Tag desselben Datums im Folgemonat)
    gezahlt, bleibt er `beitrag`; sonst erhöht er sich um 10 v. H., kaufmännisch gerundet (Lesart). -/
def behandlungsbeitragNachZahlung (beitrag : Nat) (vorschreibung zahlung : Datum) : Nat :=
  if Datum.le zahlung (Datum.plusMonate vorschreibung 1) then beitrag else beitrag + rundeKaufm (beitrag * 10) 100

/-- Befund (ausgewiesen: entfaltet die Definition): Der Behandlungsbeitrag nach verspäteter Zahlung ist nie niedriger als der vorgeschriebene. -/
theorem verspaetet_nie_weniger (beitrag : Nat) (v z : Datum) : beitrag ≤ behandlungsbeitragNachZahlung beitrag v z := by
  unfold behandlungsbeitragNachZahlung
  split <;> omega

/-- Befund (ausgewiesen: entfaltet die Definition): Bei Zahlung nach Ablauf der Monatsfrist ist der Betrag um ein Zehntel (kaufmännisch gerundet) höher, bei rechtzeitiger Zahlung unverändert. -/
theorem verspaetet_zehn_prozent (beitrag : Nat) (v z : Datum) (h : Datum.le z (Datum.plusMonate v 1) = false) :
    behandlungsbeitragNachZahlung beitrag v z = beitrag + rundeKaufm (beitrag * 10) 100 := by
  simp [behandlungsbeitragNachZahlung, h]

/-- Beispiel (Behandlungsbeitrag): Bei Kosten von 50 Euro (5 000 Cent) sind höchstens 10 Euro (1 000 Cent) zulässig, 1 001 Cent nicht. Vorschreibung am 5. Februar 2027: Zahlung am 5. März 2027
    rechtzeitig (10 Euro bleiben 10 Euro), am 6. März 2027 verspätet (11 Euro). -/
theorem beispiel_behandlungsbeitrag :
    zulaessig 1000 5000 = true ∧ zulaessig 1001 5000 = false ∧
    behandlungsbeitragNachZahlung 1000 ⟨2027, 2, 5⟩ ⟨2027, 3, 5⟩ = 1000 ∧
    behandlungsbeitragNachZahlung 1000 ⟨2027, 2, 5⟩ ⟨2027, 3, 6⟩ = 1100 := by
  decide

/-! ## Bemessungsgrundlage des Krankengeldes (§ 85) -/

/-- § 85: Die Bemessungsgrundlage je Kalendertag in Cent: ein Dreißigstel der um ein Sechstel erhöhten Beitragsgrundlage (Cent je Monat) des letzten Monats mit vollem Entgeltanspruch,
    in einem Schritt auf Cent abgerundet (Lesart zur Rundung). -/
def tagesgrundlage (beitragsgrundlageMonat : Nat) : Nat := beitragsgrundlageMonat * 7 / 180

/-- Befund: Die Tagesgrundlage ist genau ein Dreißigstel der um ein Sechstel erhöhten Beitragsgrundlage (ohne Rundung: `7/180`); bei durch sechs teilbarer Beitragsgrundlage
    stimmen beide Rechenwege überein. -/
theorem tagesgrundlage_siebentel_sechstel (b : Nat) (h : b % 6 = 0) : tagesgrundlage b = (b + b / 6) / 30 := by
  unfold tagesgrundlage
  omega

/-- Befund: Die Tagesgrundlage ist monoton in der Beitragsgrundlage. -/
theorem tagesgrundlage_monoton (b b' : Nat) (h : b ≤ b') : tagesgrundlage b ≤ tagesgrundlage b' := by
  unfold tagesgrundlage
  omega

/-- Krankengeld je Kalendertag in Cent am `tag` des Krankenstands für einen Vertragsbediensteten: § 85 B-KUVG für die Bemessungsgrundlage, danach 50 % bis zum 42. Tag und 60 % ab dem 43. Tag
    (§ 141 ASVG, `ASVG.Krankengeld.tagessatz`). -/
def krankengeldTag (beitragsgrundlageMonat tag : Nat) : Nat := ASVG.Krankengeld.tagessatz (tagesgrundlage beitragsgrundlageMonat) tag

/-- Beispiel (Krankengeld): Beitragsgrundlage im letzten Monat mit vollem Entgelt 3 000 Euro (300 000 Cent): Tagesgrundlage 11 666 Cent (300 000 mal 7/180 ist 11 666,67), Krankengeld am 10. Tag
    5 833 Cent (50 %), am 43. Tag 6 999 Cent (60 %). -/
theorem beispiel_krankengeld :
    tagesgrundlage 300000 = 11666 ∧ krankengeldTag 300000 10 = 5833 ∧ krankengeldTag 300000 43 = 6999 := by
  decide

end AustrianLawLean.BKUVG.Leistungen
