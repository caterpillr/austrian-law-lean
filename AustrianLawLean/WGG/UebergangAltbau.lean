import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WGG.Wiedervermietung
import AustrianLawLean.WGG.Inkrafttreten

/-!
# Übergangsrecht für Altbauten (§ 39 Abs 8 bis 12 und 18 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 39 (`NOR40268886`).

Zitate:
* **§ 39 WGG (Auszug):**
  * § 39 Abs 8 Satz 1: „Auf Verträge im Sinne des § 13 Abs. 1, welche Baulichkeiten betreffen, die vor dem Inkrafttreten der Bestimmungen dieses Bundesgesetzes erstmalig bezogen wurden oder für die die baubehördliche Benützungsbewilligung vor diesem Zeitpunkt erteilt wurde, gelten die Bestimmungen dieses Bundesgesetzes, soweit in den folgenden Ziffern und Absätzen nicht anderes bestimmt wird; insoweit in den folgenden Ziffern und in den Abs. 9 bis 12 bestimmt wird, daß die Bestimmungen dieses Bundesgesetzes nicht gelten, sind § 7 Abs. 2 des Gesetzes über die Gemeinnützigkeit im Wohnungswesen und § 11 Abs. 3 erster bis dritter Satz der Verordnung zur Durchführung dieses Gesetzes weiter anzuwenden:“
  * § 39 Abs 8 Z 2: „§ 19 Abs. 1 zweiter Satz findet keine Anwendung; bei der nach dem Inkrafttreten dieses Bundesgesetzes erstmaligen Vorlage der jährlichen Abrechnungen im Sinne des § 19 ist der Saldo zum 31. Dezember 1978 auszuweisen und gilt als endgültig anerkannt;“
  * § 39 Abs 8 Z 4: „nach den Vorschriften des Gesetzes über die Gemeinnützigkeit im Wohnungswesen zulässige Berechnungen, die zur Senkung des Entgelts geführt haben, bleiben unberührt.“
  * § 39 Abs 9 Satz 3: „Soweit bis zum 1. Jänner 1979 Teile des Entgelts für die Überlassung von Einstellplätzen (Garagen) und Abstellplätzen zur Deckung von Betriebskosten der Baulichkeiten, der die Errichtungskosten der Einstellplätze (Garagen) oder Abstellplätze zugerechnet sind, verwendet wurdern (Anm.: richtig: wurden), bleiben diese Berechnungen unberührt.“
  * § 39 Abs 11: „Die Bestimmungen des Abs. 8 finden auch auf Baulichkeiten Anwendung, mit deren Bau vor dem Inkrafttreten der Bestimmungen dieses Bundesgesetzes begonnen wurde und für die nach dem 31. Dezember 1979 eine baubehördliche Benützungsbewilligung erteilt wird, sofern sie mit anderen Baulichkeiten eine wirtschaftliche Einheit bilden, für die im Zeitpunkt des Inkrafttretens der Bestimmungen dieses Bundesgesetzes bereits eine baubehördliche Benützungsbewilligung vorliegt. Der Erteilung der baubehördlichen Benützungsbewilligung ist ein früherer erstmaliger Bezug gleichzuhalten.“
  * § 39 Abs 12: „Unter erstmaligem Bezug ist der Bezug des Objektes durch einen hiezu berechtigten Vertragspartner (§ 13 Abs. 1) zu verstehen.“
  * § 39 Abs 18 Satz 1: „Für Baulichkeiten, welche gemäß dem Schillingeröffnungsbilanzgesetz neu zu bewerten waren und bis zum 31. Dezember 1981 den gemäß § 58 Abs. 3 Z 2 des Mietrechtsgesetzes außer Kraft getretenen Bindungen des Zinsstoppgesetzes, BGBl. Nr. 132/1954, unterlagen, gelten die Bestimmungen dieses Bundesgesetzes, insoweit in den folgenden Ziffern nichts anderes bestimmt wird:“
  * § 39 Abs 18 Z 1: „Der Berechnung des Entgelts sind für die Beträge nach § 14 Abs. 1 Z 1 und 3 jene Werte zugrundezulegen, die die Bauvereinigung nach den Bestimmungen des Schillingeröffnungsbilanzgesetzes ansetzen hatte müssen.“
  * § 39 Abs 18 Z 2 Satz 1: „Bei Überlassung von Wohnungen der Ausstattungskategorie A oder B gemäß § 15a Abs. 1 Z 1 und 2 des Mietrechtsgesetzes in der Fassung BGBl. Nr. 800/1993 kann abweichend von Abs. 1 und 2 für die Entgeltsbestandteile gemäß § 14 Abs. 1 Z 1 bis 3 in Summe ein jeweils höherer Betrag im Entgelt vereinbart werden, der je Quadratmeter der Nutzfläche und Monat jedoch nicht höher sein darf als 1,75 Euro.“
  * § 39 Abs 18 Z 3: „Beträge, die sich aus dem Entgeltbestandteil gemäß § 14 Abs. 1 Z 3 nach Maßgabe der Z 1 dieses Absatzes ergeben, sind gemäß § 14 Abs. 7 Z 3 und 4 zu verwenden.“
  * § 39 Abs 18 Z 4: „§ 13 Abs. 4 bleibt durch die Z 2 dieses Absatzes unberührt.“
  * § 39 Abs 18 Z 5: „Die Überlassung von Wohnungen in Miete oder sonstige Nutzung darf nur an einen begünstigten Personenkreis erfolgen. Dies gilt nicht für Bauvereinigungen, die auf die Überlassung von Wohnungen an einen bestimmten Personenkreis beschränkt sind (§ 8 Abs. 2 Z 2), solange die gewährten Finanzierungshilfen nicht getilgt sind.“
  * § 39 Abs 18 Z 7: „Z 5 ist in jenen Ländern nicht anzuwenden, in denen eine solche Verordnung nicht erlassen wurde.“
  * § 39 Abs 18 Z 9: „Die Landesregierung hat im Falle eines Verstoßes gegen Z 5 erster Satz dieses Absatzes unter sinngemäßer Anwendung des § 29 Abs. 3 die Abstellung mit Bescheid aufzutragen.“
  * § 39 Abs 18 Z 10: „Ist ein Bescheid nach Z 9 an die Bauvereinigung ergangen, so gilt dies als ein zur Kündigung berechtigender wichtiger Grund im Sinne des § 30 des Mietrechtsgesetzes, wenn der Mieter oder sonstige Nutzungsberechtigte schuldhaft unrichtige Angaben über seine Begünstigungswürdigkeit gemacht hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfrage „WGG §39“ (31 Treffer, die ersten 10 gelesen; die Einordnung der anderen Treffer steht in `WGG.UebergangStichtage`):
* **OGH RS0083869** (`ECLI:AT:OGH0002:1987:RS0083869`): »Ist infolge der Übergangsbestimmung des § 39 Abs 8 WGG der § 14 Abs 1 WGG 1979 nicht anwendbar, gelten die Bestimmungen des WGG 1940« (Weitergeltung nach Abs 8 Satz 1 zweiter Halbsatz; die dort genannte Aufteilung nach Wohnflächen ist nicht gerechnet).
* **OGH RS0083864** (`ECLI:AT:OGH0002:1987:RS0083864`): »Die Übergangsbestimmung des § 39 Abs 8 WGG ist durch das MRG unberührt geblieben; sie geht auch der neuen Fassung des § 14 WGG 1979 vor.«
* **OGH RS0113374** (`ECLI:AT:OGH0002:2000:RS0113374`): »Bis zum Inkrafttreten des 2. WÄG mit 1. 3. 1991 galt die alte Rechtslage, wonach bei der Berechnung des Entgelts Werte nach der Schillingeröffnungsbilanz nicht zugrundegelegt werden dürfen« (Abs 18 Z 1; `ansatzwert18Z1`).

VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne Entscheidung im Gelesenen:**
* Abs 8 Satz 1 und Abs 11 nennen das ‚Inkrafttreten der Bestimmungen dieses Bundesgesetzes‘ ohne Tag. Art 4 Abs 1 Z 1 lässt das Gesetz am 31. März 1979, die §§ 13, 14, 15, 18, 19, 21 und 22 aber erst am 1. Jänner 1980 in Kraft treten. `altbau` rechnet beide Lesarten und antwortet nur, wenn sie übereinstimmen.
* Für Abs 8 spricht Abs 11 (‚nach dem 31. Dezember 1979‘) systematisch für den 1. Jänner 1980: Sonst bliebe zwischen den beiden
  Tagen eine Lücke, in der weder Abs 8 Satz 1 noch Abs 11 greift. Der Wortlaut sagt das nicht; `altbau` bleibt dort offen.
* Abs 9 Satz 1 und 2 sind im RIS-Text nach ‚§ 13 Abs. 5‘ durch einen Punkt getrennt; gelesen wird ein Satz (Modul `WGG.Wiedervermietung`).

## Befunde

* **Altbau ist offen zwischen den zwei Inkrafttretenstagen (`altbau_grenzen`):** Eine erstmals zwischen dem 31. März und dem 31. Dezember 1979 bezogene Baulichkeit ist nach einer Lesart ein Altbau, nach der anderen nicht.
* **Die Pflicht zum begünstigten Personenkreis hängt an einer Landesverordnung (`abs18_beguenstigte_faelle`):** Ohne Verordnung gibt es sie nicht (Z 7).
* **Kündigungsgrund nur mit Bescheid und schuldhaft unrichtigen Angaben (`abs18_kuendigungsgrund`).**

**Annahmen:** (1) Unbekannte Tage (none) führen zu ‚offen‘, nie zu ‚nein‘. (2) Der Zeitraum in Abs 18 Z 1 ist nach RS0113374 ab dem 1. März 1991 der Zeitraum der Berechnung. (3) Die Beträge des Abs 18 Z 2 werden wie die des § 13 Abs 6 valorisiert (`WGG.Wertsicherung`); die Sätze 2 bis 8 sind dort verankert.

## Nicht modelliert

* @nicht-modelliert p39/abs15: Unberührtheit alter Ausnahmebewilligungen; keine prüfbare Voraussetzung außer dem Bestand der Bewilligung.
* @nicht-modelliert p39/abs18/z6/satz1: Verordnungsauftrag an die Länder; die Länderverordnungen sind nicht gelesen.
* @nicht-modelliert p39/abs18/z6/satz2: Vorgabe für den Inhalt der Länderverordnung (Wohnungsbedarf, Haushaltsgröße, Einkommen); die Wertung liegt bei der Verordnung.

## Mutationstest

Nach der Behebung der Review-Befunde (22. Dezember 2026, `tools/mutiere.py -j 1`, nur die geänderten Definitionen): 6 gültig, 2 getötet, 4 überlebt, gleichwertig (andere Paragraphennummer oder Schalter Art II mit demselben Inkrafttretenstag).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 39 Abs 8 bis 12 und 18 WGG, OGH RS0083869, RS0083864, RS0113374 | `altbau_grenzen`, `abs8_z4_rechnung`, `abs18_beguenstigte_faelle`, `abs18_kuendigungsgrund`

namespace AustrianLawLean.WGG.UebergangAltbau

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Abs 8, 11 und 12: Altbau -/

/-- Die beiden Lesarten für den Tag des ‚Inkrafttretens der Bestimmungen dieses Bundesgesetzes‘ (Art 4 Abs 1 Z 1). -/
def stichtagStammfassung : Datum := AustrianLawLean.WGG.Inkrafttreten.stammfassungBeginn 39 false

/-- Die Lesart des Inkrafttretens der §§ 13 ff. -/
def stichtagEntgeltregeln : Datum := AustrianLawLean.WGG.Inkrafttreten.stammfassungBeginn 13 false

/-- Abs 12: erstmaliger Bezug ist der erste Bezug durch einen hiezu berechtigten Vertragspartner. `bezuege`: Tage mit der Angabe,
    ob der Beziehende berechtigt war. `none`: kein berechtigter Bezug bekannt.

    @key p39/abs12 -/
def erstBezug (bezuege : List (Datum × Bool)) : Option Datum :=
  (bezuege.filter (·.2)).foldl (fun beste p => match beste with
    | none => some p.1
    | some d => some (if Datum.lt p.1 d then p.1 else d)) none

/-- Die Daten einer Baulichkeit. `none`: nicht bekannt. -/
structure Baudaten where
  /-- Erstmaliger Bezug im Sinn des Abs 12 (`erstBezug`). -/
  bezug : Option Datum
  /-- Erteilung der baubehördlichen Benützungsbewilligung. -/
  bewilligung : Option Datum
  /-- Beginn des Baus (nur für Abs 11). -/
  baubeginn : Option Datum
  /-- Abs 11: Bildet die Baulichkeit mit anderen eine wirtschaftliche Einheit, für die bei Inkrafttreten schon eine Bewilligung vorlag? -/
  wirtschaftlicheEinheit : Wertung
  deriving Repr

/-- Liegt der Tag vor dem Stichtag? Unbekannt ist offen. -/
def vorTag (d : Option Datum) (s : Datum) : Wertung :=
  match d with
  | some x => Wertung.ofBool (Datum.lt x s)
  | none => .offen

/-- Abs 11 Satz 2: Der Erteilung der Benützungsbewilligung ist ein früherer erstmaliger Bezug gleichzuhalten. Sind nicht beide Tage
    bekannt, ist der maßgebliche Tag offen (`none`).

    @key p39/abs11/satz2 -/
def bewilligungsTag (b : Baudaten) : Option Datum :=
  match b.bezug, b.bewilligung with
  | some z, some w => some (if Datum.lt z w then z else w)
  | _, _ => none

/-- Abs 11 Satz 1: Bau vor dem Stichtag begonnen, Bewilligung nach dem 31. Dezember 1979, wirtschaftliche Einheit mit bewilligten
    Baulichkeiten.

    @key p39/abs11/satz1 -/
def altbauNachAbs11 (s : Datum) (b : Baudaten) : Wertung :=
  Wertung.und (vorTag b.baubeginn s)
    (Wertung.und (match bewilligungsTag b with
      | some t => Wertung.ofBool (Datum.lt ⟨1979, 12, 31⟩ t)
      | none => .offen) b.wirtschaftlicheEinheit)

/-- Abs 8 Satz 1 mit Abs 11 für eine Lesart des Stichtags: vor dem Stichtag bezogen oder bewilligt, oder ein Fall des Abs 11.

    @key p39/abs8/satz1 -/
def altbauAm (s : Datum) (b : Baudaten) : Wertung :=
  Wertung.oder (Wertung.oder (vorTag b.bezug s) (vorTag b.bewilligung s)) (altbauNachAbs11 s b)

/-- **Die eine Funktion** zum zeitlichen Regime der Altbauten: ja oder nein nur, wenn beide Lesarten des Inkrafttretens
    übereinstimmen. -/
def altbau (b : Baudaten) : Wertung :=
  if altbauAm stichtagStammfassung b = altbauAm stichtagEntgeltregeln b then altbauAm stichtagStammfassung b else .offen

/-- Abs 8 Satz 1 zweiter Halbsatz: Gelten § 7 Abs 2 WGG 1940 und § 11 Abs 3 Satz 1 bis 3 der Durchführungsverordnung weiter? Nur
    soweit (`ausgeschlossenNachAbs8bis12`) die Ziffern des Abs 8 oder die Abs 9 bis 12 die Bestimmungen dieses Gesetzes
    ausschließen, und nur beim Altbau. Ohne Ausschluss gilt dieses Gesetz (nein).

    @key p39/abs8/satz1 -/
def altesRechtGiltWeiter (b : Baudaten) (ausgeschlossenNachAbs8bis12 : Bool) : Wertung :=
  if ausgeschlossenNachAbs8bis12 then altbau b else .nein

/-! ## Abs 8 Z 2 und 4, Abs 9 Satz 3 -/

/-- Abs 8 Z 2 erster Halbsatz: § 19 Abs 1 Satz 2 ist beim Altbau nicht anzuwenden.

    @key p39/abs8/z2 -/
def par19Abs1Satz2Anwendbar (b : Baudaten) : Wertung := Wertung.nicht (altbau b)

/-- Abs 8 Z 2 zweiter Halbsatz: Der Saldo zum 31. Dezember 1978 gilt als endgültig anerkannt, wenn er bei der erstmaligen
    Abrechnung nach dem Inkrafttreten ausgewiesen wurde. Ohne diese Vorlage oder Ausweisung sagt die Ziffer nichts.

    @key p39/abs8/z2 -/
def saldo1978Anerkannt (b : Baudaten) (erstmaligeVorlageNachInkrafttreten saldoAusgewiesen : Bool) : Wertung :=
  if erstmaligeVorlageNachInkrafttreten && saldoAusgewiesen then altbau b else .offen

/-- Ergebnis nach Abs 8 Z 4. -/
inductive Senkung where
  /-- Die frühere, niedrigere Berechnung bleibt: dieser Betrag in Cent gilt. -/
  | bleibt (cent : Nat)
  /-- Die Ziffer sagt zu diesem Fall nichts. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- Abs 8 Z 4: Eine nach dem Gesetz von 1940 zulässige Berechnung, die zu einem niedrigeren Entgelt geführt hat, bleibt beim
    Altbau unberührt. `alteBerechnungCent` ist der nach ihr berechnete, `neuCent` der nach diesem Gesetz berechnete Betrag.

    @key p39/abs8/z4 -/
def entgeltNachAbs8Z4 (b : Baudaten) (zulaessigNach1940 : Wertung) (alteBerechnungCent neuCent : Nat) : Senkung :=
  if alteBerechnungCent < neuCent then
    match Wertung.und (altbau b) zulaessigNach1940 with
    | .ja => .bleibt alteBerechnungCent
    | .nein => .nichtGeregelt
    | .offen => .offen
  else .nichtGeregelt

/-- Abs 9 Satz 3: Der Teil des Stellplatzentgelts, der bis zum 1. Jänner 1979 zur Deckung der Betriebskosten verwendet wurde, bleibt
    unberührt (‚soweit‘): Summe der Teile (`verwendungen`: Tag, Cent) bis zum Stichtag. Nur beim Altbau; sonst `none`.

    @key p39/abs9/satz3 -/
def unberuehrtStellplatzCent (b : Baudaten) (verwendungen : List (Datum × Nat)) : Option Nat :=
  match altbau b with
  | .ja => some (((verwendungen.filter (fun v => Datum.le v.1 ⟨1979, 1, 1⟩)).map (·.2)).sum)
  | _ => none

/-! ## Abs 18 -/

/-- Abs 18 Satz 1: Gilt der Absatz für die Baulichkeit? Sie war nach dem Schillingeröffnungsbilanzgesetz neu zu bewerten und
    unterlag bis 31. Dezember 1981 den Bindungen des Zinsstoppgesetzes.

    @key p39/abs18/satz1 -/
def abs18Gilt (neuZuBewerten zinsstoppBis1981 : Wertung) : Wertung := Wertung.und neuZuBewerten zinsstoppBis1981

/-- Abs 18 Z 1: der Ansatzwert für die Z 1 und 3 des § 14 Abs 1: ab dem 1. März 1991 (RS0113374) der Wert nach dem
    Schillingeröffnungsbilanzgesetz, davor der bisherige Ansatz. Außerhalb des Abs 18 sagt die Ziffer nichts (`none`).

    @key p39/abs18/z1 -/
def ansatzwert18Z1 (gilt : Wertung) (berechnungsTag : Datum) (bisherCent schillingCent : Nat) : Option Nat :=
  match gilt with
  | .ja => some (if Datum.le ⟨1991, 3, 1⟩ berechnungsTag then schillingCent else bisherCent)
  | _ => none

/-- Abs 18 Z 2 Satz 1 und 9: der höhere Betrag bei Kategorie A oder B, gleich gebaut wie § 13 Abs 6 (`WGG.Wiedervermietung`), mit dem
    Zuschlag der Grundstückszinsen (Satz 9). Außerhalb des Abs 18 offen.

    @key p39/abs18/z2/satz1 p39/abs18/z2/satz9 -/
def abs18HoeherZulaessig (gilt : Wertung) (kategorie : WGG.Wiedervermietung.Kategorie) (vereinbartCent flaecheM2 grundzinsCent : Nat)
    (deckelCent : Option Nat) : Wertung :=
  match gilt with
  | .ja => WGG.Wiedervermietung.wiedervermietungZulaessig kategorie vereinbartCent flaecheM2 grundzinsCent deckelCent
  | _ => .offen

/-- Abs 18 Z 3: Die Beträge aus der Z 3 nach der Bewertung der Z 1 sind nach § 14 Abs 7 Z 3 und 4 zu verwenden; die Ziffern der
    Verwendung. Außerhalb des Abs 18 nennt Z 3 keine.

    @key p39/abs18/z3 -/
def verwendung18Z3 (gilt : Wertung) : List Nat :=
  match gilt with
  | .ja => [3, 4]
  | _ => []

/-- Abs 18 Z 5 mit Z 7: Besteht die Pflicht, Wohnungen nur an einen begünstigten Personenkreis zu überlassen? Nur beim Fall des
    Abs 18, wenn das Land eine Verordnung nach Z 6 erlassen hat; ausgenommen Bauvereinigungen mit Beschränkung nach § 8 Abs 2 Z 2,
    solange die Finanzierungshilfen nicht getilgt sind (Satz 2).

    @key p39/abs18/z5/satz1 p39/abs18/z5/satz2 p39/abs18/z7 -/
def pflichtBeguenstigte (gilt : Wertung) (verordnungImLand beschraenktNach8Abs2Z2 finanzierungshilfenGetilgt : Bool) : Wertung :=
  Wertung.und gilt (Wertung.ofBool (verordnungImLand && !(beschraenktNach8Abs2Z2 && !finanzierungshilfenGetilgt)))

/-- Abs 18 Z 5 Satz 1: Darf an diese Person überlassen werden? Ohne Pflicht sagt die Ziffer nichts (offen).

    @key p39/abs18/z5/satz1 -/
def ueberlassungNachZ5 (pflicht beguenstigt : Wertung) : Wertung :=
  match pflicht with
  | .ja => beguenstigt
  | _ => .offen

/-- Abs 18 Z 9: Hat die Landesregierung die Abstellung mit Bescheid aufzutragen? Bei Pflicht nach Z 5 und Verstoß; sonst nicht.

    @key p39/abs18/z9 -/
def abstellungsauftragNoetig (pflicht verstoss : Wertung) : Wertung := Wertung.und pflicht verstoss

/-- Abs 18 Z 10: Liegt der Kündigungsgrund nach dieser Ziffer vor? Ein Bescheid nach Z 9 ist an die Bauvereinigung ergangen und der
    Mieter hat schuldhaft unrichtige Angaben über seine Begünstigung gemacht. Sonst sagt die Ziffer nichts (andere Gründe nach § 30
    MRG bleiben offen).

    @key p39/abs18/z10 -/
def kuendigungsgrundZ10 (bescheidAnBauvereinigung : Bool) (unrichtigeAngaben schuldhaft : Wertung) : Wertung :=
  match Wertung.und (Wertung.ofBool bescheidAnBauvereinigung) (Wertung.und unrichtigeAngaben schuldhaft) with
  | .ja => .ja
  | _ => .offen

/-! ## Sätze -/

/-- Baudaten eines Gebäudes mit Bezug und Bewilligung an denselben Tagen. -/
def musterBau (tag : Datum) : Baudaten := ⟨some tag, some tag, some tag, .nein⟩

/-- Abs 12: nur berechtigte Bezüge zählen, der früheste. -/
theorem erstBezug_faelle :
    erstBezug [] = none ∧ erstBezug [(⟨1975, 1, 1⟩, false)] = none ∧
    erstBezug [(⟨1981, 1, 1⟩, true), (⟨1975, 1, 1⟩, false), (⟨1980, 5, 1⟩, true)] = some ⟨1980, 5, 1⟩ := by decide +kernel

/-- Vor dem 31. März 1979: Altbau nach beiden Lesarten; zwischen den beiden Tagen offen; ab 1. Jänner 1980 keiner. -/
theorem altbau_grenzen :
    altbau (musterBau ⟨1979, 3, 30⟩) = .ja ∧ altbau (musterBau ⟨1979, 3, 31⟩) = .offen ∧
    altbau (musterBau ⟨1979, 12, 31⟩) = .offen ∧ altbau (musterBau ⟨1980, 1, 1⟩) = .nein ∧
    altbau ⟨none, some ⟨1990, 1, 1⟩, none, .nein⟩ = .offen ∧
    altbau ⟨some ⟨1970, 1, 1⟩, none, none, .offen⟩ = .ja ∧
    altbau ⟨none, some ⟨1970, 1, 1⟩, none, .offen⟩ = .ja := by decide +kernel

/-- Abs 11: Bau vor dem Stichtag begonnen und Bewilligung 1981 in wirtschaftlicher Einheit: Altbau; ohne Einheit nicht; am
    31. Dezember 1979 bewilligt greift Abs 11 nicht; ein früherer Bezug ersetzt die Bewilligung. -/
theorem altbau_abs11 :
    let b : Baudaten := ⟨some ⟨1981, 1, 1⟩, some ⟨1981, 1, 1⟩, some ⟨1978, 1, 1⟩, .ja⟩
    altbau b = .ja ∧ altbau { b with wirtschaftlicheEinheit := .nein } = .nein ∧
    altbau { b with wirtschaftlicheEinheit := .offen } = .offen ∧ altbau { b with baubeginn := some ⟨1979, 3, 31⟩ } = .offen ∧
    altbau { b with baubeginn := some ⟨1980, 1, 1⟩ } = .nein ∧
    bewilligungsTag ⟨some ⟨1980, 1, 1⟩, some ⟨1981, 1, 1⟩, none, .ja⟩ = some ⟨1980, 1, 1⟩ ∧
    bewilligungsTag ⟨some ⟨1982, 1, 1⟩, some ⟨1981, 1, 1⟩, none, .ja⟩ = some ⟨1981, 1, 1⟩ ∧
    bewilligungsTag ⟨none, some ⟨1981, 1, 1⟩, none, .ja⟩ = none ∧
    altbauNachAbs11 stichtagStammfassung ⟨some ⟨1979, 12, 31⟩, some ⟨1981, 1, 1⟩, some ⟨1978, 1, 1⟩, .ja⟩ = .nein ∧
    altbauNachAbs11 stichtagStammfassung ⟨some ⟨1980, 1, 1⟩, some ⟨1980, 1, 1⟩, some ⟨1978, 1, 1⟩, .ja⟩ = .ja ∧
    altbauNachAbs11 stichtagStammfassung ⟨none, some ⟨1981, 1, 1⟩, some ⟨1978, 1, 1⟩, .ja⟩ = .offen := by
  decide +kernel

/-- Abs 8: ohne Ausschluss gilt dieses Gesetz; mit Ausschluss das alte Recht, soweit der Altbau feststeht. -/
theorem altesRecht_faelle :
    altesRechtGiltWeiter (musterBau ⟨1975, 1, 1⟩) true = .ja ∧ altesRechtGiltWeiter (musterBau ⟨1975, 1, 1⟩) false = .nein ∧
    altesRechtGiltWeiter (musterBau ⟨1990, 1, 1⟩) true = .nein ∧ par19Abs1Satz2Anwendbar (musterBau ⟨1975, 1, 1⟩) = .nein ∧
    par19Abs1Satz2Anwendbar (musterBau ⟨1990, 1, 1⟩) = .ja ∧ saldo1978Anerkannt (musterBau ⟨1975, 1, 1⟩) true true = .ja ∧
    saldo1978Anerkannt (musterBau ⟨1975, 1, 1⟩) true false = .offen ∧
    saldo1978Anerkannt (musterBau ⟨1975, 1, 1⟩) false true = .offen ∧
    saldo1978Anerkannt (musterBau ⟨1990, 1, 1⟩) true true = .nein := by decide +kernel

/-- Abs 8 Z 4: nur die zulässige, niedrigere Berechnung beim Altbau bleibt. -/
theorem abs8_z4_rechnung :
    entgeltNachAbs8Z4 (musterBau ⟨1975, 1, 1⟩) .ja 900 1000 = .bleibt 900 ∧
    entgeltNachAbs8Z4 (musterBau ⟨1975, 1, 1⟩) .ja 1000 1000 = .nichtGeregelt ∧
    entgeltNachAbs8Z4 (musterBau ⟨1975, 1, 1⟩) .nein 900 1000 = .nichtGeregelt ∧
    entgeltNachAbs8Z4 (musterBau ⟨1975, 1, 1⟩) .offen 900 1000 = .offen ∧
    entgeltNachAbs8Z4 (musterBau ⟨1990, 1, 1⟩) .ja 900 1000 = .nichtGeregelt := by decide +kernel

/-- Abs 9 Satz 3: nur die bis zum 1. Jänner 1979 verwendeten Teile, nur beim Altbau. -/
theorem abs9_stellplatz :
    unberuehrtStellplatzCent (musterBau ⟨1975, 1, 1⟩) [(⟨1979, 1, 1⟩, 100), (⟨1979, 1, 2⟩, 50), (⟨1978, 6, 1⟩, 20)] = some 120 ∧
    unberuehrtStellplatzCent (musterBau ⟨1975, 1, 1⟩) [] = some 0 ∧
    unberuehrtStellplatzCent (musterBau ⟨1990, 1, 1⟩) [(⟨1978, 6, 1⟩, 20)] = none ∧
    unberuehrtStellplatzCent (musterBau ⟨1979, 6, 1⟩) [(⟨1978, 6, 1⟩, 20)] = none := by decide +kernel

/-- Abs 18 Satz 1 und Z 1: der Wert nach dem Schillingeröffnungsbilanzgesetz erst ab dem 1. März 1991 und nur im Fall des Abs 18. -/
theorem abs18_wert :
    abs18Gilt .ja .ja = .ja ∧ abs18Gilt .ja .nein = .nein ∧ abs18Gilt .offen .ja = .offen ∧
    ansatzwert18Z1 .ja ⟨1991, 2, 28⟩ 10 20 = some 10 ∧ ansatzwert18Z1 .ja ⟨1991, 3, 1⟩ 10 20 = some 20 ∧
    ansatzwert18Z1 .nein ⟨2020, 1, 1⟩ 10 20 = none ∧ ansatzwert18Z1 .offen ⟨2020, 1, 1⟩ 10 20 = none ∧
    verwendung18Z3 .ja = [3, 4] ∧ verwendung18Z3 .nein = [] := by decide +kernel

/-- Abs 18 Z 2: der Deckel gilt nur im Fall des Abs 18 und nur für Kategorie A oder B. -/
theorem abs18_hoeher :
    abs18HoeherZulaessig .ja .a 17500 100 0 (some 175) = .ja ∧ abs18HoeherZulaessig .ja .a 17501 100 0 (some 175) = .nein ∧
    abs18HoeherZulaessig .ja .a 17501 100 1 (some 175) = .ja ∧ abs18HoeherZulaessig .ja .andere 1 100 0 (some 175) = .offen ∧
    abs18HoeherZulaessig .nein .a 1 100 0 (some 175) = .offen := by decide

/-- Abs 18 Z 4: § 13 Abs 4 (Vergleichsentgelt bei begünstigter Rückzahlung) bleibt, unabhängig von den übrigen Angaben.

    @key p39/abs18/z4 -/
theorem abs18_z4_abs4_unberuehrt (stellplatz : Bool) (art : WGG.Wiedervermietung.Objektart) :
    WGG.Wiedervermietung.vergleichsentgeltZulaessig true stellplatz art = .ja := by
  cases art <;> simp [WGG.Wiedervermietung.vergleichsentgeltZulaessig]

/-- Abs 18 Z 5 bis 7 und 9: die Pflicht braucht die Verordnung, die Ausnahme endet mit der Tilgung, der Auftrag braucht den Verstoß. -/
theorem abs18_beguenstigte_faelle :
    pflichtBeguenstigte .ja true false false = .ja ∧ pflichtBeguenstigte .ja false false false = .nein ∧
    pflichtBeguenstigte .ja true true false = .nein ∧ pflichtBeguenstigte .ja true true true = .ja ∧
    pflichtBeguenstigte .ja true false true = .ja ∧ pflichtBeguenstigte .nein true false false = .nein ∧
    pflichtBeguenstigte .offen true false false = .offen ∧ ueberlassungNachZ5 .ja .nein = .nein ∧
    ueberlassungNachZ5 .ja .ja = .ja ∧ ueberlassungNachZ5 .nein .nein = .offen ∧
    abstellungsauftragNoetig .ja .ja = .ja ∧ abstellungsauftragNoetig .ja .nein = .nein ∧
    abstellungsauftragNoetig .nein .ja = .nein := by decide

/-- Abs 18 Z 10. -/
theorem abs18_kuendigungsgrund :
    kuendigungsgrundZ10 true .ja .ja = .ja ∧ kuendigungsgrundZ10 false .ja .ja = .offen ∧
    kuendigungsgrundZ10 true .ja .nein = .offen ∧ kuendigungsgrundZ10 true .nein .ja = .offen ∧
    kuendigungsgrundZ10 true .offen .ja = .offen := by decide

end AustrianLawLean.WGG.UebergangAltbau
