import AustrianLawLean.ABGB.Miteigentum
import AustrianLawLean.WEG.Beschluss
import AustrianLawLean.Grundlagen.Fristende

/-!
# Verteilung der Erträgnisse und Abrechnung (§§ 33, 34 WEG 2002)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, WEG 2002 (Gesetzesnummer `20001921`): § 33 (`NOR40029918`), § 34 (`NOR40240621`).

Zitate:
* **§ 33 WEG 2002:**
  * § 33 Abs 1: „Erträgnisse aus Wohnungseigentumsobjekten stehen dem Wohnungseigentümer allein zu.“
  * § 33 Abs 2: „Erträgnisse aus den allgemeinen Teilen der Liegenschaft stehen allen Wohnungseigentümern nach dem Verhältnis ihrer Miteigentumsanteile zu.“
  * § 33 Abs 3 Satz 1: „Wenn für die Tragung der Kosten, die für die Errichtung allgemeiner Teile der Liegenschaft anfallen, ein vom Verhältnis der Miteigentumsanteile abweichender Schlüssel vereinbart wird, können sämtliche Wohnungseigentümer festlegen, dass die aus diesen allgemeinen Teilen erzielten Erträgnisse entsprechend diesem Schlüssel verteilt werden, soweit diese Festlegung dem § 38 Abs. 1 nicht widerspricht.“
  * § 33 Abs 3 Satz 2: „Für eine solche Festlegung gilt § 32 Abs. 2 zweiter Satz, 7 und 8 entsprechend.“
  * § 33 Abs 3 Satz 3: „Im Übrigen können die Regelungen der vorstehenden Absätze nicht vertraglich abbedungen werden.“
* **§ 34 WEG 2002:**
  * § 34 Abs 1 Satz 1: „Die Abrechnung ist innerhalb von sechs Monaten nach Ablauf der Abrechnungsperiode jedem Wohnungseigentümer auf die in § 24 Abs. 5 bestimmte Weise zu übersenden.“
  * § 34 Abs 1 Satz 2: „Sodann ist den Wohnungseigentümern in geeigneter Weise Einsicht in die Belege - bei Belegen auf Datenträgern Einsicht in Ausdrucke der Belege - zu gewähren.“
  * § 34 Abs 1 Satz 3: „Wenn ein Wohnungseigentümer dies verlangt, sind für ihn gegen Kostenersatz Kopien (weitere Ausdrucke) der Belege anzufertigen.“
  * § 34 Abs 1 Satz 4: „Der Anspruch der Wohnungseigentümer auf Rechnungslegung verjährt in drei Jahren ab dem Ende der Abrechnungsfrist.“
  * § 34 Abs 2 Satz 1: „Abrechnungsperiode ist das Kalenderjahr.“
  * § 34 Abs 2 Satz 2: „Eine davon abweichende Abrechnungsperiode kann entweder durch schriftliche Vereinbarung aller Wohnungseigentümer oder auf Antrag eines Wohnungseigentümers aus wichtigen Gründen durch das Gericht festgesetzt werden.“
  * § 34 Abs 2 Satz 3: „Die vereinbarte Festsetzung ist frühestens ab der der Vereinbarung, die gerichtliche ab der der Antragstellung nachfolgenden Abrechnungsperiode wirksam.“
  * § 34 Abs 2 Satz 4: „Durch den Wechsel eines Wohnungseigentümers wird die Abrechnungsperiode nicht berührt.“
  * § 34 Abs 2 Satz 5: „Die abweichende Abrechnungsperiode ist bei Festsetzung durch das Gericht von Amts wegen, sonst, sofern die Unterschrift auch nur eines Wohnungseigentümers öffentlich beglaubigt ist, auf Antrag dieses oder eines anderen Wohnungseigentümers im Grundbuch ersichtlich zu machen.“
  * § 34 Abs 3 Satz 1: „Wird die Abrechnung nicht gehörig gelegt oder die Einsicht in die Belege nicht gewährt oder werden die verlangten Kopien oder Ausdrucke der Belege trotz Kostenerlags nicht angefertigt, so ist der Verwalter auf Antrag eines Wohnungseigentümers vom Gericht unter Androhung einer Geldstrafe bis zu 6 000 Euro dazu zu verhalten.“
  * § 34 Abs 3 Satz 2: „Die Geldstrafe ist zu verhängen, wenn dem Auftrag ungerechtfertigterweise nicht entsprochen wird; eine solche Geldstrafe kann auch wiederholt verhängt werden.“
  * § 34 Abs 3 Satz 3: „Besteht der Mangel der Abrechnung nur in einer inhaltlichen Unrichtigkeit, so hat sich die gerichtliche Entscheidung auf die Feststellung der Unrichtigkeit sowie des sich aus der Richtigstellung ergebenden Überschuss- oder Fehlbetrags zu beschränken.“
  * § 34 Abs 4 Satz 1: „Soweit nichts anderes vereinbart oder beschlossen wird, ist ein sich aus der Abrechnung zu Gunsten eines Wohnungseigentümers ergebender Überschussbetrag auf dessen künftige Vorauszahlungen auf die Aufwendungen für die Liegenschaft gutzuschreiben.“
  * § 34 Abs 4 Satz 2: „Ergibt sich aus der Abrechnung ein Fehlbetrag zu Lasten eines Wohnungseigentümers, so hat dieser den Fehlbetrag innerhalb von zwei Monaten ab der Rechnungslegung nachzuzahlen.“
  * § 34 Abs 4 Satz 3: „Im Fall des Wechsels eines Wohnungseigentümers ist derjenige zur Nachzahlung verpflichtet, der im Zeitpunkt von deren Fälligkeit Wohnungseigentümer ist.“
  * § 34 Abs 5: „Der Bundesminister für Justiz kann durch Verordnung ÖNORMEN bezeichnen, die in besonderem Maß als Grund- und Vorlage für eine ordentliche Abrechnung geeignet sind.“

§ 33 Abs 3 Satz 2 verweist auf § 32 Abs 2 zweiter Satz, Abs 7 und Abs 8 (`NOR40240620`, siehe `Verwaltung.schluessel`):
* **§ 32 Abs 2 WEG 2002:** „Solche Vereinbarungen bedürfen zu ihrer Rechtswirksamkeit der Schriftform; sie werden frühestens für die ihrem Abschluss nachfolgende Abrechnungsperiode wirksam.“
* **§ 32 Abs 7 WEG 2002:** „Durch den Wechsel eines Wohnungseigentümers werden der Aufteilungsschlüssel, die Abrechnungseinheit und die Abstimmungseinheit nicht berührt.“
* **§ 32 Abs 8 WEG 2002:** „Von der Regelung des Abs. 1 abweichende Aufteilungsschlüssel sowie von der Liegenschaft abweichende Abrechnungs- und Abstimmungseinheiten sind bei Festsetzung durch das Gericht von Amts wegen, sonst, sofern die Unterschrift auch nur eines Wohnungseigentümers öffentlich beglaubigt ist, auf Antrag dieses oder eines anderen Wohnungseigentümers im Grundbuch ersichtlich zu machen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz (RIS), mit Text, erste 10 Treffer: § 33 (0: unter dieser Norm nichts verzeichnet), § 34 (16). Nicht abgefragt: VwGH und VfGH. Gelesen und gerechnet (soweit zum früheren Recht, gekennzeichnet):

* § 34 Abs 1, OGH **RS0119057** (`ECLI:AT:OGH0002:2004:RS0119057`, 5Ob167/03z; 5Ob285/08k; 5Ob27/09w; 5Ob274/08t; 5Ob119/09z; 5Ob183/09m; 5Ob30/15w; 5Ob14/16v; 5Ob228/17s; 5Ob197/18h; 5Ob125/22a; 5Ob198/22m; 5Ob32/22z; 5Ob208/24k; 5Ob136/25y; 2025-12-18): »Durch ein bloß in sich schlüssiges, rechnerisch richtiges, vollständiges, plausibles Zahlenwerk wird der Verpflichtung zu einer richtigen Rechnungslegung nicht entsprochen.«
* § 34 Abs 3, OGH **RS0083417** (`ECLI:AT:OGH0002:1992:RS0083417`, 5Ob85/92; 5Ob167/03z; 5Ob274/08t; 5Ob232/09t; 5Ob14/16v; 5Ob163/16f; 5Ob208/24k; 2025-08-05): »Entscheidend für den Auftrag zur Legung neuer Abrechnungen ist es, ob die bisher gelegten Rechnungen nicht dem Gebot entsprechen, dem einzelnen Miteigentümer und Wohnungseigentümer die Prüfung der pflichtgemäßen Erfüllung der dem Verwalter obliegenden Aufgaben nach den Gesichtspunkten der Rechtmäßigkeit, Wirtschaftlichkeit und Zweckmäßigkeit zu ermöglichen« (zu früherem Recht).
* § 34 Abs 3, OGH **RS0121706** (`ECLI:AT:OGH0002:2007:RS0121706`, 5Ob285/06g; 5Ob42/24y; 2024-12-18): »Aufgrund der Einheit der Rechnungslegungspflicht (ordentliche und richtige Abrechnung einschließlich der Einsichtmöglichkeit in die Belege) ist die Fassung eines bloßen Teilsachbeschlusses (unter Vorbehalt der Richtigkeit) unzulässig.«
* § 34 Abs 3 Satz 3, OGH **RS0126486** (`ECLI:AT:OGH0002:2010:RS0126486`, 5Ob165/10s; 5Ob139/14y; 5Ob83/18v; 5Ob4/23h; 2023-10-05): »Seit der Neufassung des § 34 Abs 3 WEG durch die WRN 2006 hat das Gericht bei Überprüfung der Richtigkeit einer Abrechnung nicht mehr einen Auftrag an den Verwalter zur Richtigstellung der Abrechnung zu erlassen, sondern selbst die Unrichtigkeit der einzelnen Positionen der Abrechnung festzustellen. Ein derartiger „Feststellungssachbeschluss“, der mit seiner Rechtskraft die konkrete Unrichtigkeit der Abrechnung verbindlich iSd § 43 Abs 1 AußStrG feststellt, unterliegt daher keiner exekutiven Durchsetzung nach § 34 Abs 3 zweiter Satz WEG.«

Nicht übernommen:
* RS0070610 (MRG-Abrechnung): Mietrecht.
* RS0019408 (formelle Anforderungen an die Rechnung nach § 17 Abs 2 Z 1 WEG 1975): Gliederung der Abrechnung; die inhaltliche Prüfung ist als Wertung geführt.
* RS0116821 (Übergang zur WRN 1999): Übergangsrecht.
* RS0117530 (Auftrag zur Abrechnung nicht nach der EO durchsetzbar): Verfahren.
* RS0111294 (HeizKG-Abrechnung trifft nur den Wärmeabgeber): HeizKG.
* RS0083562 (Außerstreitverfahren auch nach der Kündigung): Verfahren.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 34 Abs 2 Satz 2: Die gerichtliche Festsetzung ist eine Entscheidung (Eingabe); die wichtigen Gründe sind ihre Voraussetzung (`gerichtlichFestsetzbar34`).
* § 34 Abs 1 Satz 4 knüpft die Verjährung an das Ende der Abrechnungsfrist. Ob dieses Ende bei einem freien Tag verschoben ist und ob die Verjährungsfrist selbst verschoben wird, ist offen; beide Grenzen werden gerechnet.
* § 34 Abs 4 Satz 2 und 3 nennen die Fälligkeit nicht näher; der Fälligkeitstag ist Eingabe.
* § 34 Abs 3 Satz 1: Zu den Gründen sagt der Text nichts weiter, wenn keiner vorliegt.

## Befunde

* **Erträgnisse (`ertraege33_beispiele`, `festlegung33_beispiele`, `festlegung33Ersichtlich_beispiele`):** aus dem Objekt dem Eigentümer allein, aus allgemeinen Teilen nach Anteilen, bei festgelegter Verteilung nach dem vereinbarten Errichtungskostenschlüssel.
* **Fristen (`abrechnungsfrist_beispiele`, `verjaehrung34_beispiele`, `nachzahlung_beispiele`).**
* **Abrechnungsperiode (`periode_beispiele`).**
* **Gericht und Geldstrafe (`auftrag34_beispiele`, `strafe_beispiele`, `strafdrohung_grenze`).**
* **Überschuss und Fehlbetrag (`ueberschuss_summe`, `zahlungspflichtiger_beispiele`).**

**Annahmen:** Perioden als Kalenderjahre gezählt; Beträge in Cent; die Fristen für die Übersendung und die Nachzahlung sind Handlungsfristen (§§ 902, 903 ABGB, Art 5 EuFrÜb).

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 115 Mutanten, 99 gültig, 99 getötet, 0 überlebt, 16 ungültig. Ohne brechenden Mutanten nur die zwei Sätze über den Wechsel; `ErtraegnisseAbrechnung.periodeNachWechsel` und `verteilung33NachWechsel` fallen mit von Hand gesetzten Mutanten.

## Nicht modelliert

* @nicht-modelliert p34/abs5: Verordnungsermächtigung für ÖNORMEN ohne Voraussetzung, Zahl oder Frist.
* Die Rechnungsgrundlagen im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33, 34 WEG 2002, OGH RS0119057, RS0083417, RS0121706, RS0126486 | `ertraege33_beispiele`, `festlegung33_beispiele`, `verjaehrung34_beispiele`, `periode_beispiele`, `auftrag34_beispiele`, `ueberschuss_summe`

namespace AustrianLawLean.WEG.ErtraegnisseAbrechnung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel kalender2026)

/-! ## § 33: Erträgnisse -/

/-- § 33 Abs 1 und 2: Ein Erträgnis aus einem Wohnungseigentumsobjekt steht dessen Eigentümer (Stelle `eigentuemer`) allein zu; aus allgemeinen Teilen allen nach
    Miteigentumsanteilen.

    @key p33/abs1
    @key p33/abs2 -/
def ertraege33 (ausObjekt : Bool) (eigentuemer : Nat) (betrag : Nat) (anteile : List Nat) : List Nat :=
  if ausObjekt then (List.range anteile.length).map (fun i => if i = eigentuemer then betrag else 0)
  else ABGB.Miteigentum.verteile betrag anteile

/-- Aus dem Objekt nur einem, aus allgemeinen Teilen nach Anteilen 1 : 2 : 1. -/
theorem ertraege33_beispiele :
    ertraege33 true 1 800 [1, 2, 1] = [0, 800, 0] ∧ ertraege33 false 1 800 [1, 2, 1] = [200, 400, 200] := by decide

/-- Die Festlegung eines abweichenden Schlüssels für Erträgnisse. -/
structure Festlegung33 where
  /-- Der für die Errichtungskosten dieser allgemeinen Teile vereinbarte, vom Verhältnis der Miteigentumsanteile abweichende Schlüssel; `none`: keiner. -/
  kostenschluessel : Option (List Nat)
  /-- Sämtliche Wohnungseigentümer legen fest. -/
  alle : Bool
  /-- Schriftform (§ 32 Abs 2 zweiter Satz). -/
  schriftlich : Bool
  /-- Die Festlegung widerspricht § 38 Abs 1 nicht (Wertung). -/
  vereinbarMit38 : Wertung
  /-- Jahr des Abschlusses. -/
  abschlussJahr : Nat

/-- § 33 Abs 3 Satz 1 mit § 32 Abs 2 zweiter Satz: Wirkt die Festlegung für die Abrechnungsperiode `jahr`? Die Voraussetzungen sind notwendig („soweit … nicht
    widerspricht“, Schriftform, „frühestens“ für die nachfolgende Periode).

    @key p33/abs3/satz1 -/
def festlegung33Wirkt (f : Festlegung33) (jahr : Nat) : Wertung :=
  if !(f.kostenschluessel.isSome && f.alle && f.schriftlich) || jahr ≤ f.abschlussJahr then .nein
  else f.vereinbarMit38

/-- § 33 Abs 3 Satz 1 bis 3: Die Verteilung der Erträgnisse aus den allgemeinen Teilen im Jahr `jahr`: „entsprechend diesem Schlüssel“, also nach dem für die
    Errichtungskosten vereinbarten, wenn die Festlegung wirkt, sonst nach
    den Anteilen; ist die Vereinbarkeit mit § 38 offen, keine Zahlen. Andere Abweichungen sind ausgeschlossen (`vertragsAbweichung33`).

    @key p33/abs3/satz2 -/
def verteilung33 (f : Festlegung33) (jahr betrag : Nat) (anteile : List Nat) : Option (List Nat) :=
  match festlegung33Wirkt f jahr with
  | .ja => some (ABGB.Miteigentum.verteile betrag (f.kostenschluessel.getD anteile))
  | .nein => some (ABGB.Miteigentum.verteile betrag anteile)
  | .offen => none

/-- Die Musterfestlegung 2026 mit Schlüssel 3 : 1 statt Anteilen 1 : 1. -/
def musterFestlegung : Festlegung33 :=
  { kostenschluessel := some [3, 1], alle := true, schriftlich := true, vereinbarMit38 := .ja, abschlussJahr := 2026 }

/-- Erst ab der folgenden Periode; jede Voraussetzung nötig; offen bei offener Vereinbarkeit. -/
theorem festlegung33_beispiele :
    verteilung33 musterFestlegung 2027 800 [1, 1] = some [600, 200] ∧ verteilung33 musterFestlegung 2026 800 [1, 1] = some [400, 400] ∧
    festlegung33Wirkt { musterFestlegung with alle := false } 2027 = .nein ∧
    festlegung33Wirkt { musterFestlegung with schriftlich := false } 2027 = .nein ∧
    festlegung33Wirkt { musterFestlegung with kostenschluessel := none } 2027 = .nein ∧
    verteilung33 { musterFestlegung with kostenschluessel := none } 2027 800 [1, 1] = some [400, 400] ∧
    verteilung33 { musterFestlegung with kostenschluessel := some [1, 3] } 2027 800 [1, 1] = some [200, 600] ∧
    festlegung33Wirkt { musterFestlegung with vereinbarMit38 := .nein } 2027 = .nein ∧
    verteilung33 { musterFestlegung with vereinbarMit38 := .offen } 2027 800 [1, 1] = none := by decide

/-- § 33 Abs 3 Satz 3: Im Übrigen können die Regelungen nicht vertraglich abbedungen werden: eine sonstige abweichende Klausel bindet nicht.

    @key p33/abs3/satz3 -/
def vertragsAbweichung33 (weichtAb festlegungNachSatz1 : Bool) : Wertung :=
  if weichtAb && !festlegungNachSatz1 then .nein else .offen

/-- Nur die Abweichung außerhalb der Festlegung ist unwirksam. -/
theorem abweichung33_beispiele :
    vertragsAbweichung33 true false = .nein ∧ vertragsAbweichung33 true true = .offen ∧ vertragsAbweichung33 false false = .offen := by decide

/-! ## § 34 Abs 1: Abrechnung und Verjährung -/

/-- § 34 Abs 1 Satz 1: Letzter Tag der Übersendung: sechs Monate nach Ablauf der Periode (Ende `periodenEnde`).

    @key p34/abs1/satz1 -/
def abrechnungsfrist (k : Fristkalender) (periodenEnde : Datum) : Ende :=
  Regel.zivilrecht.ende k (Datum.toTag (Datum.plusMonate periodenEnde 6))

/-- Ist die Übersendung in der Form nach § 24 Abs 5 rechtzeitig? -/
def uebersendungRechtzeitig (k : Fristkalender) (periodenEnde zugang : Datum) (aufWeise24 : Bool) : Wertung :=
  if aufWeise24 then (abrechnungsfrist k periodenEnde).rechtzeitig (Datum.toTag zugang) else .nein

/-- Kalenderjahr 2026: bis 30. 6. 2027 (Mittwoch); Periode bis 14. 5. 2026: 14. 11. ist ein Samstag, also der 16. -/
theorem abrechnungsfrist_beispiele :
    abrechnungsfrist kalender2026 ⟨2026, 12, 31⟩ = .am (Datum.toTag ⟨2027, 6, 30⟩) ∧
    abrechnungsfrist kalender2026 ⟨2026, 5, 14⟩ = .am (Datum.toTag ⟨2026, 11, 16⟩) ∧
    uebersendungRechtzeitig kalender2026 ⟨2026, 12, 31⟩ ⟨2027, 6, 30⟩ true = .ja ∧
    uebersendungRechtzeitig kalender2026 ⟨2026, 12, 31⟩ ⟨2027, 7, 1⟩ true = .nein ∧
    uebersendungRechtzeitig kalender2026 ⟨2026, 12, 31⟩ ⟨2027, 6, 30⟩ false = .nein := by decide +kernel

/-- § 34 Abs 1 Satz 2: Einsicht in Belege in geeigneter Weise (Wertung); bei Belegen auf Datenträgern in Ausdrucke.

    @key p34/abs1/satz2 -/
def einsichtErfuellt (datentraeger ausdrucke : Bool) (geeignet : Wertung) : Wertung :=
  if datentraeger && !ausdrucke then .nein else geeignet

/-- § 34 Abs 1 Satz 3: Auf Verlangen sind gegen Kostenersatz Kopien anzufertigen.

    @key p34/abs1/satz3 -/
def kopienPflicht (verlangt kostenersatzAngeboten : Bool) : Wertung := if verlangt && kostenersatzAngeboten then .ja else .offen

/-- Ausdrucke bei Datenträgern; Kopien nur auf Verlangen gegen Ersatz. -/
theorem belege_beispiele :
    einsichtErfuellt false false .ja = .ja ∧ einsichtErfuellt true false .ja = .nein ∧ einsichtErfuellt true true .ja = .ja ∧
    einsichtErfuellt false true .nein = .nein ∧ einsichtErfuellt true true .offen = .offen ∧ kopienPflicht true true = .ja ∧ kopienPflicht false true = .offen ∧
    kopienPflicht true false = .offen := by decide

/-- § 34 Abs 1 Satz 4: Verjährung des Anspruchs auf Rechnungslegung: drei Jahre ab dem Ende der Abrechnungsfrist. Die Grenzen: ohne jede Verschiebung und mit
    Verschiebung von Abrechnungsfrist und Verjährungsfrist.

    @key p34/abs1/satz4 -/
def verjaehrungsEnde34 (k : Fristkalender) (periodenEnde : Datum) : Ende :=
  Ende.aus (Datum.toTag (Datum.plusJahre (Datum.plusMonate periodenEnde 6) 3))
    (Regel.zivilrecht.ende k (Datum.toTag (Datum.plusJahre (Datum.ofTag (abrechnungsfrist k periodenEnde).spaet) 3))).spaet

/-- Periode 2023: Frist bis 30. 6. 2024 (Sonntag, also 1. 7.), Verjährung zwischen 30. 6. 2027 und 1. 7. 2027; Periode 2022: beide am 30. 6. 2026. -/
theorem verjaehrung34_beispiele :
    verjaehrungsEnde34 kalender2026 ⟨2023, 12, 31⟩ = .offen (Datum.toTag ⟨2027, 6, 30⟩) (Datum.toTag ⟨2027, 7, 1⟩) ∧
    verjaehrungsEnde34 kalender2026 ⟨2022, 12, 31⟩ = .am (Datum.toTag ⟨2026, 6, 30⟩) := by decide +kernel

/-! ## § 34 Abs 2: Abrechnungsperiode -/

/-- Wie eine abweichende Periode festgesetzt wird. -/
inductive Festsetzung34 where
  /-- Kein abweichender Weg: es bleibt beim Kalenderjahr. -/
  | keine
  | vereinbarung (alle schriftlich : Bool)
  | gericht (antragEinesEigentuemers entschieden : Bool)
  deriving Repr

/-- § 34 Abs 2 Satz 2: Das Gericht kann die abweichende Periode auf Antrag eines Eigentümers aus wichtigen Gründen festsetzen (Voraussetzungen, noch keine
    Festsetzung). -/
def gerichtlichFestsetzbar34 (antragEinesEigentuemers : Bool) (wichtigeGruende : Wertung) : Wertung :=
  if antragEinesEigentuemers then wichtigeGruende else .nein

/-- Nur auf Antrag und aus wichtigen Gründen. -/
theorem gerichtlichFestsetzbar34_beispiele :
    gerichtlichFestsetzbar34 true .ja = .ja ∧ gerichtlichFestsetzbar34 true .nein = .nein ∧ gerichtlichFestsetzbar34 true .offen = .offen ∧
    gerichtlichFestsetzbar34 false .ja = .nein := by decide

/-- § 34 Abs 2 Satz 1 und 2: Ist eine abweichende Periode wirksam festgesetzt? Beim Gericht nur durch seine Entscheidung auf Antrag. Sonst ist die Periode das
    Kalenderjahr.

    @key p34/abs2/satz1
    @key p34/abs2/satz2 -/
def abweichendFestgesetzt : Festsetzung34 → Wertung
  | .keine => .nein
  | .vereinbarung alle schriftlich => if alle && schriftlich then .ja else .nein
  | .gericht antrag entschieden => if antrag && entschieden then .ja else .nein

/-- § 34 Abs 2 Satz 3: Frühestens ab der Periode nach der Vereinbarung beziehungsweise nach der Antragstellung; früher geht nicht (`nein`).
    `ausloeserJahr` ist das Jahr der Vereinbarung oder des Antrags, `wunsch` die erste betroffene Periode.

    @key p34/abs2/satz3 -/
def wirksamAb (f : Festsetzung34) (ausloeserJahr wunsch : Nat) : Wertung :=
  if ausloeserJahr < wunsch then abweichendFestgesetzt f else .nein

/-- § 34 Abs 2 Satz 4: Der Wechsel eines Eigentümers berührt die Periode nicht. -/
structure Periodenlage34 where
  festsetzung : Festsetzung34
  eigentuemerGewechselt : Bool

/-- § 34 Abs 2 Satz 4.

    @key p34/abs2/satz4 -/
def periodeNachWechsel (l : Periodenlage34) : Wertung := abweichendFestgesetzt l.festsetzung

/-- Der Wechsel ändert nichts. -/
theorem wechsel34_unerheblich (f : Festsetzung34) : periodeNachWechsel ⟨f, true⟩ = periodeNachWechsel ⟨f, false⟩ := rfl

/-- § 34 Abs 2 Satz 5: Ersichtlichmachung: beim Gericht von Amts wegen, sonst bei beglaubigter Unterschrift eines Eigentümers auf Antrag.

    @key p34/abs2/satz5 -/
def periodeErsichtlich (durchGericht einerBeglaubigt antrag : Bool) : Wertung :=
  if durchGericht then .ja else if einerBeglaubigt && antrag then .ja else .offen

/-- Alle vereinbaren schriftlich oder das Gericht entscheidet auf Antrag; frühestens die Folgeperiode. -/
theorem periode_beispiele :
    abweichendFestgesetzt .keine = .nein ∧ abweichendFestgesetzt (.vereinbarung true true) = .ja ∧
    abweichendFestgesetzt (.vereinbarung false true) = .nein ∧ abweichendFestgesetzt (.vereinbarung true false) = .nein ∧
    abweichendFestgesetzt (.gericht true true) = .ja ∧ abweichendFestgesetzt (.gericht true false) = .nein ∧
    abweichendFestgesetzt (.gericht false true) = .nein ∧ wirksamAb (.vereinbarung true true) 2026 2027 = .ja ∧
    wirksamAb (.vereinbarung true true) 2026 2026 = .nein ∧ periodeNachWechsel ⟨.vereinbarung true true, true⟩ = .ja ∧
    periodeErsichtlich true false false = .ja ∧ periodeErsichtlich false true true = .ja ∧
    periodeErsichtlich false false true = .offen ∧ periodeErsichtlich false true false = .offen := by decide

/-! ## § 33 Abs 3 Satz 2: Wechsel und Ersichtlichmachung (§ 32 Abs 7 und 8 entsprechend) -/

/-- Die Festlegung nach einem Wechsel. -/
structure Festlegungslage33 where
  festlegung : Festlegung33
  eigentuemerGewechselt : Bool

/-- § 33 Abs 3 Satz 2 mit § 32 Abs 7: Der Wechsel eines Eigentümers berührt den festgelegten Schlüssel nicht.

    @key p33/abs3/satz2 -/
def verteilung33NachWechsel (l : Festlegungslage33) (jahr betrag : Nat) (anteile : List Nat) : Option (List Nat) :=
  verteilung33 l.festlegung jahr betrag anteile

/-- Der Wechsel ändert nichts. -/
theorem wechsel33_unerheblich (f : Festlegung33) (jahr betrag : Nat) (anteile : List Nat) :
    verteilung33NachWechsel ⟨f, true⟩ jahr betrag anteile = verteilung33NachWechsel ⟨f, false⟩ jahr betrag anteile := rfl

/-- § 33 Abs 3 Satz 2 mit § 32 Abs 8: Die Festlegung ist bei beglaubigter Unterschrift eines Eigentümers auf Antrag im Grundbuch ersichtlich zu machen, wie bei
    der Abrechnungsperiode (`periodeErsichtlich`); eine gerichtliche Festsetzung kennt § 33 Abs 3 nicht. -/
def festlegung33Ersichtlich (einerBeglaubigt antrag : Bool) : Wertung := periodeErsichtlich false einerBeglaubigt antrag

/-- Beglaubigung und Antrag; die Verteilung bleibt nach einem Wechsel. -/
theorem festlegung33Ersichtlich_beispiele :
    festlegung33Ersichtlich true true = .ja ∧ festlegung33Ersichtlich false true = .offen ∧ festlegung33Ersichtlich true false = .offen ∧
    verteilung33NachWechsel ⟨musterFestlegung, true⟩ 2027 800 [1, 1] = some [600, 200] := by decide

/-! ## § 34 Abs 3: Gericht und Geldstrafe -/

/-- Die Lage vor Gericht. -/
structure Mangellage34 where
  antragEinesEigentuemers : Bool
  /-- Ermöglicht die Abrechnung die Prüfung nach Rechtmäßigkeit, Wirtschaftlichkeit und Zweckmäßigkeit (RS0083417; Wertung)? -/
  gehoerig : Wertung
  einsichtGewaehrt : Bool
  kopienVerlangtUndBezahlt : Bool
  kopienAngefertigt : Bool

/-- Ergebnis des Antrags. -/
inductive Antragsergebnis34 where
  /-- Der Verwalter ist unter Androhung einer Geldstrafe dazu zu verhalten. -/
  | auftrag
  | ohneAntrag
  | keinGrundGenannt
  | offen
  deriving DecidableEq, Repr

/-- § 34 Abs 3 Satz 1: Nicht gehörige Abrechnung, verweigerte Einsicht oder trotz Kostenerlags nicht angefertigte Kopien auf Antrag eines Eigentümers.

    @key p34/abs3/satz1 -/
def auftrag34 (m : Mangellage34) : Antragsergebnis34 :=
  if !m.antragEinesEigentuemers then .ohneAntrag
  else if !m.einsichtGewaehrt || (m.kopienVerlangtUndBezahlt && !m.kopienAngefertigt) then .auftrag
  else match m.gehoerig with
    | .nein => .auftrag
    | .ja => .keinGrundGenannt
    | .offen => .offen

/-- Ordnungsgemäß abgerechnet, alles gewährt. -/
def musterMangel : Mangellage34 :=
  { antragEinesEigentuemers := true, gehoerig := .ja, einsichtGewaehrt := true, kopienVerlangtUndBezahlt := false,
    kopienAngefertigt := false }

/-- Jeder der drei Gründe; ohne Antrag nie. -/
theorem auftrag34_beispiele :
    auftrag34 musterMangel = .keinGrundGenannt ∧ auftrag34 { musterMangel with gehoerig := .nein } = .auftrag ∧
    auftrag34 { musterMangel with einsichtGewaehrt := false } = .auftrag ∧
    auftrag34 { musterMangel with kopienVerlangtUndBezahlt := true } = .auftrag ∧
    auftrag34 { musterMangel with kopienVerlangtUndBezahlt := true, kopienAngefertigt := true } = .keinGrundGenannt ∧
    auftrag34 { musterMangel with gehoerig := .offen } = .offen ∧
    auftrag34 { musterMangel with antragEinesEigentuemers := false, gehoerig := .nein } = .ohneAntrag := by decide

/-- RS0119057: Ein schlüssiges, rechnerisch richtiges Zahlenwerk reicht nicht; die Abrechnung muss den Grundlagen des Rechtsverhältnisses entsprechen (Wertung). -/
def abrechnungRichtig (schluessig : Bool) (entsprichtGrundlagen : Wertung) : Wertung :=
  if schluessig then entsprichtGrundlagen else .nein

/-- Schlüssig allein genügt nicht. -/
theorem richtig_beispiele :
    abrechnungRichtig true .ja = .ja ∧ abrechnungRichtig true .nein = .nein ∧ abrechnungRichtig true .offen = .offen ∧
    abrechnungRichtig false .ja = .nein := by decide

/-- § 34 Abs 3 Satz 1: „bis zu 6 000 Euro“ (in Cent). -/
def strafdrohungZulaessig (cent : Nat) : Bool := decide (cent ≤ 600000)

/-- Genau 6 000 Euro ja, ein Cent mehr nein. -/
theorem strafdrohung_grenze : strafdrohungZulaessig 600000 = true ∧ strafdrohungZulaessig 600001 = false := by decide

/-- § 34 Abs 3 Satz 2: Die Geldstrafe ist zu verhängen, wenn dem Auftrag ungerechtfertigterweise nicht entsprochen wird; auch wiederholt.

    @key p34/abs3/satz2 -/
def strafeZuVerhaengen (entsprochen : Bool) (ungerechtfertigt : Wertung) : Wertung :=
  if entsprochen then .nein else ungerechtfertigt

/-- Nur bei ungerechtfertigter Nichtbefolgung. -/
theorem strafe_beispiele :
    strafeZuVerhaengen false .ja = .ja ∧ strafeZuVerhaengen false .offen = .offen ∧ strafeZuVerhaengen false .nein = .nein ∧
    strafeZuVerhaengen true .ja = .nein := by decide

/-- § 34 Abs 3 Satz 3: Bei bloß inhaltlicher Unrichtigkeit nur Feststellung. -/
inductive Entscheidung34 where
  /-- Feststellung der Unrichtigkeit und des Überschuss- oder Fehlbetrags; nach RS0126486 nicht nach Satz 2 durchsetzbar. -/
  | feststellung (saldo : Int)
  | auftrag
  deriving DecidableEq, Repr

/-- § 34 Abs 3 Satz 1 und 3: Ist der Mangel nur inhaltlich, wird festgestellt, mit dem Saldo aus Vorauszahlungen und richtiggestelltem Aufwand; sonst ergeht der
    Auftrag. RS0126486: Die Feststellung ist nicht nach Satz 2 durchsetzbar.

    @key p34/abs3/satz3 -/
def entscheidung34 (nurInhaltlich : Bool) (vorauszahlungen aufwand : Nat) : Entscheidung34 :=
  if nurInhaltlich then .feststellung ((vorauszahlungen : Int) - (aufwand : Int)) else .auftrag

/-- RS0126486: Nur ein Auftrag kann nach Satz 2 mit Geldstrafe durchgesetzt werden. -/
def durchsetzbar (e : Entscheidung34) : Bool :=
  match e with
  | .auftrag => true
  | .feststellung _ => false

/-- RS0121706: Ein Teilsachbeschluss über einen Teil der Rechnungslegungspflicht ist unzulässig. -/
def teilEntscheidung34 (nurTeil : Bool) : Wertung := if nurTeil then .nein else .offen

/-- Überschuss und Fehlbetrag; die Feststellung wird nicht durchgesetzt; keine Teilentscheidung. -/
theorem entscheidung34_beispiele :
    entscheidung34 true 100 80 = .feststellung 20 ∧ entscheidung34 true 80 100 = .feststellung (-20) ∧
    entscheidung34 false 80 100 = .auftrag ∧ durchsetzbar .auftrag = true ∧ durchsetzbar (.feststellung 0) = false ∧
    teilEntscheidung34 true = .nein ∧ teilEntscheidung34 false = .offen := by decide

/-! ## § 34 Abs 4: Überschuss und Fehlbetrag -/

/-- § 34 Abs 4 Satz 1: Soweit nichts anderes vereinbart oder beschlossen ist, wird der Überschuss auf künftige Vorauszahlungen gutgeschrieben.
    `anders` ist der Teilbetrag, für den etwas anderes gilt. Ergebnis: (gutgeschrieben, anders).

    @key p34/abs4/satz1 -/
def ueberschuss34 (ueberschuss anders : Nat) : Nat × Nat := (ueberschuss - anders, min anders ueberschuss)

/-- Beide Teile ergeben den Überschuss. -/
theorem ueberschuss_summe (u a : Nat) : (ueberschuss34 u a).1 + (ueberschuss34 u a).2 = u := by
  unfold ueberschuss34; simp only; omega

/-- Ohne Vereinbarung alles gutgeschrieben, sonst der Rest. -/
theorem ueberschuss_beispiele : ueberschuss34 100 0 = (100, 0) ∧ ueberschuss34 100 30 = (70, 30) ∧ ueberschuss34 100 200 = (0, 100) := by
  decide

/-- § 34 Abs 4 Satz 2: Die Nachzahlung innerhalb von zwei Monaten ab der Rechnungslegung.

    @key p34/abs4/satz2 -/
def nachzahlungsfrist (k : Fristkalender) (rechnungslegung : Datum) : Ende :=
  Regel.zivilrecht.ende k (Datum.toTag (Datum.plusMonate rechnungslegung 2))

/-- 15. 4. 2027 plus zwei Monate: 15. 6.; 31. 8. 2026 plus zwei Monate: 31. 10. ist ein Samstag, also der 2. 11. -/
theorem nachzahlung_beispiele :
    nachzahlungsfrist kalender2026 ⟨2027, 4, 15⟩ = .am (Datum.toTag ⟨2027, 6, 15⟩) ∧
    nachzahlungsfrist kalender2026 ⟨2026, 8, 31⟩ = .am (Datum.toTag ⟨2026, 11, 2⟩) := by decide +kernel

/-- Wer nachzahlen muss. -/
inductive Zahler34 where
  | bisherigerEigentuemer
  | neuerEigentuemer
  deriving DecidableEq, Repr

/-- § 34 Abs 4 Satz 3: Beim Wechsel zahlt, wer im Zeitpunkt der Fälligkeit Wohnungseigentümer ist (`wechsel`: Tag, ab dem der neue Eigentümer ist).

    @key p34/abs4/satz3 -/
def zahlungspflichtiger (wechsel : Option Datum) (faelligkeit : Datum) : Zahler34 :=
  match wechsel with
  | some w => if Datum.le w faelligkeit then .neuerEigentuemer else .bisherigerEigentuemer
  | none => .bisherigerEigentuemer

/-- Am Tag des Wechsels der neue, danach bei früherer Fälligkeit der bisherige. -/
theorem zahlungspflichtiger_beispiele :
    zahlungspflichtiger (some ⟨2027, 5, 1⟩) ⟨2027, 5, 1⟩ = .neuerEigentuemer ∧
    zahlungspflichtiger (some ⟨2027, 5, 2⟩) ⟨2027, 5, 1⟩ = .bisherigerEigentuemer ∧
    zahlungspflichtiger none ⟨2027, 5, 1⟩ = .bisherigerEigentuemer := by decide

end AustrianLawLean.WEG.ErtraegnisseAbrechnung
