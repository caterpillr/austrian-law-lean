import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Genehmigungspflicht ausländischer Direktinvestitionen (§§ 1 Z 2, 1 Z 3, 2, 4, 5 IKG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 31. Dezember 2026. Investitionskontrollgesetz (IKG), Gesetzesnummer 20011250.
§ 1 (`NOR40225559`), § 2 (`NOR40225560`), § 4 (`NOR40225562`) und § 5 (`NOR40225563`) gelten in den
geltenden Fassungen seit 25. Juli 2020. Die Anlage 1 (Bereiche, Teil 1 und Teil 2) ist nicht als Liste
modelliert: ob ein Zielunternehmen in einem ihrer Bereiche tätig ist und ob es zu Teil 1 gehört, ist Eingabe.

Zitate (Wortlaut, RIS):
* § 2 Abs 1 Z 3 lit a: „ein Mindestanteil an den Stimmrechten gemäß den §§ 4 und 5 erreicht oder überschritten wird“
* § 2 Abs 2: „Keiner Genehmigungspflicht unterliegen ausländische Direktinvestitionen, bei denen das Zielunternehmen ein Kleinstunternehmen, einschließlich Start up-Unternehmen, mit weniger als zehn Beschäftigten und einem Jahresumsatz oder einer Jahresbilanzsumme von unter zwei Millionen Euro ist.“
* § 4 Z 1: „wenn das Zielunternehmen eine Tätigkeit in einem der in Teil 1 der Anlage genannten Bereiche ausübt: 10%, 25% und 50% und“
* § 4 Z 2: „in allen anderen Fällen: 25% und 50%.“

Ein Erwerb wird als Stimmrechtsanteil in Basispunkten geführt (1 Prozent = 100 Basispunkte), damit 24,99 Prozent
und 25 Prozent unterscheidbar bleiben. Beträge in Cent.

## Lesarten (nicht im Wortlaut entschieden)

* **Mindestanteil (§ 4):** Die Genehmigungspflicht setzt bei der niedrigsten Schwelle der Liste ein (10 Prozent in
  Teil 1, 25 Prozent sonst). Gegenlesart: nur die höhere Schwelle löst aus; das wäre bei 10 bis 25 Prozent in
  Teil 1 anders.
* **Kleinstunternehmen (§ 2 Abs 2):** „oder“ zwischen Umsatz und Bilanzsumme wird inklusiv gelesen (eine der beiden
  Grenzen genügt), „unter zwei Millionen“ strikt.
* **Ausländische Person (§ 1 Z 2 lit b):** Eine juristische Person gilt als ausländisch, wenn Sitz oder
  Hauptverwaltung außerhalb von EU, EWR und Schweiz liegt. Die Eingabe `sitzAusserhalb` ist Tatsache und ersetzt
  beide Fälle.
* **Beherrschender Einfluss (§ 1 Z 7, § 2 Abs 1 Z 3 lit b und c):** eine Wertung, vom Aufrufer zu entscheiden.

## Lücke im Wortlaut (Befund)

§ 2 Abs 1 Z 3 nennt für den Erwerb eines österreichischen Unternehmens im Ganzen (§ 1 Z 3 lit a) keine
Schwelle. Ob dieser Fall über den Stimmrechtsanteil (gegebenenfalls 100 Prozent) mitgeht, sagt der Wortlaut nicht.
Das Modell gibt deshalb für `Erwerbsart.unternehmen` `offen` zurück und entscheidet nicht.

## Geltungsbeginn

Die geltenden Fassungen der §§ 1, 2, 4 und 5 gelten seit 25. Juli 2020 (RIS, Stand-Tabelle). Nach § 29 Abs 2 treten die
Bestimmungen mit Ablauf des Tages der Freigabe zur Abfrage im Bundesgesetzblatt in Kraft; nach § 29 Abs 4 gelten sie für
Direktinvestitionen, für die eine Genehmigungspflicht nach dem Inkrafttreten entsteht. Maßgeblich ist also der Tag,
an dem die Genehmigungspflicht entsteht (Feld `datum`), nicht der Tag des Vertrags. Für einen früheren Tag gibt das
Modell `offen` aus: die Fassung vor 2020 ist nicht gelesen.

Anlage 1 Teil 1 Z 6 trat nach § 29 Abs 3 am 31. Dezember 2023 außer Kraft; die Anlage hat seit 1. Jänner 2024 eine
andere Fassung (RIS). Die Eingabe `teil1` und `anlageTaetig` müssen also für den Stichtag gelten; das Modell prüft das nicht.

Übergangsbestimmungen gelesen: § 28 (Verweise), § 29 (Inkrafttreten, Abs 3 bis 5). Keine davon ändert die Schwellen.

## Nicht modelliert

* Anlage 1 (Bereiche): Eingabe, siehe oben.
* § 5 Abs 3 (Vereinbarung über gemeinsame Stimmrechtsausübung gilt als Erreichen; Beendigung einer solchen
  Vereinbarung): nicht eingegeben; ohne Eingabe bleibt die Zurechnung bei den Bedingungen des § 5 Abs 1 und 2.
* § 6 Abs 3 (Zeitpunkt des Antrags), §§ 7 bis 9 und § 12 bis § 15 (Fristen, Bescheide, Unbedenklichkeitsbescheinigung,
  Kooperation mit der EU-Kommission): nicht Teil dieses Moduls; die Fristen rechnen Monats- und Arbeitstage und
  gehören zu einem eigenen Modul.
* § 7 Abs 7 (Durchführungsverbot vor Bescheid oder Fristablauf) und § 8 (amtswegiges Verfahren; Rückabwicklung).
* § 2 Abs 3 (Grundverkehrsgesetze der Länder bleiben unberührt): nur als Hinweis.

## Ausgewiesene Sätze

Die Sätze `schwelle_teil1` und `schwelle_sonst` entfalten nur die Liste des § 4 und sind als ausgewiesen gekennzeichnet.
-/

namespace AustrianLawLean.IKG.Genehmigungspflicht

abbrev Wertung := AustrianLawLean.Grundlagen.Wertung.Wertung

open AustrianLawLean.Grundlagen.Wertung.Wertung (und)

/-- Größe des Zielunternehmens (Tatsachen, Pflichtangaben). -/
structure Unternehmensgroesse where
  /-- Zahl der Beschäftigten. -/
  beschaeftigte : Nat
  /-- Jahresumsatz in Cent. -/
  umsatzCent : Nat
  /-- Jahresbilanzsumme in Cent. -/
  bilanzCent : Nat
  deriving DecidableEq, Repr

/-- § 2 Abs 2 IKG: Kleinstunternehmen mit weniger als zehn Beschäftigten und einem Jahresumsatz oder einer
Jahresbilanzsumme von unter zwei Millionen Euro (200 000 000 Cent). Lesart: „oder“ inklusiv, „unter“ strikt. -/
def kleinstunternehmen (g : Unternehmensgroesse) : Bool :=
  decide (g.beschaeftigte < 10) && (decide (g.umsatzCent < 200000000) || decide (g.bilanzCent < 200000000))

/-- § 4 Z 1 und Z 2 IKG: Stimmrechtsanteile in Basispunkten. Teil 1 der Anlage: 10, 25 und 50 Prozent. Sonst: 25 und 50 Prozent.
Die Genehmigungspflicht setzt bei der niedrigsten Schwelle ein (Lesart, siehe Dateikopf). -/
def niedrigsteSchwelle (teil1 : Bool) : Nat := if teil1 then 1000 else 2500

/-- Ausgewiesen: die Liste des § 4 Z 1 (Teil 1). -/
def schwellenTeil1 : List Nat := [1000, 2500, 5000]

/-- Ausgewiesen: die Liste des § 4 Z 2 (alle anderen Fälle). -/
def schwellenSonst : List Nat := [2500, 5000]

/-- Die niedrigste Schwelle ist in Teil 1 die kleinste Zahl der Liste des § 4 Z 1. -/
theorem schwelle_teil1 : ∀ s ∈ schwellenTeil1, niedrigsteSchwelle true ≤ s := by decide

/-- Die niedrigste Schwelle außerhalb von Teil 1 ist die kleinste Zahl der Liste des § 4 Z 2. -/
theorem schwelle_sonst : ∀ s ∈ schwellenSonst, niedrigsteSchwelle false ≤ s := by decide

/-- Ein zugerechneter oder nicht zugerechneter Stimmrechtsanteil einer anderen ausländischen Person (§ 5 Abs 2). -/
structure Fremder where
  /-- Stimmrechtsanteil in Basispunkten (Tatsache). -/
  bp : Nat
  /-- Ob eine der Bedingungen des § 5 Abs 2 Z 1 bis 4 erfüllt ist: `ja` zählt, `offen` zählt für das Mögliche,
  `nein` zählt nicht (Wertung, vom Aufrufer zu entscheiden). -/
  zugerechnet : Wertung
  deriving Repr

/-- Der Erwerb am Zielunternehmen. -/
structure Erwerb where
  /-- § 5 Abs 1: Anteile der gemeinsam erwerbenden ausländischen Personen, in Basispunkten. -/
  gemeinsam : List Nat
  /-- § 5 Abs 2: Anteile anderer ausländischer Personen mit ihrer Wertung. -/
  andere : List Fremder
  deriving Repr

/-- Summe der sicher zählenden Anteile. -/
def sicherSumme (e : Erwerb) : Nat :=
  e.gemeinsam.foldl (· + ·) 0 +
    e.andere.foldl (fun acc f => match f.zugerechnet with
      | .ja => acc + f.bp
      | _ => acc) 0

/-- Summe der möglicherweise zählenden Anteile (sicher oder offen). -/
def moeglichSumme (e : Erwerb) : Nat :=
  e.gemeinsam.foldl (· + ·) 0 +
    e.andere.foldl (fun acc f => match f.zugerechnet with
      | .nein => acc
      | _ => acc + f.bp) 0

/-- Ob ein Mindestanteil erreicht ist: `ja`, wenn schon die sicheren Anteile die Schwelle erreichen; `offen`, wenn erst
die möglichen Anteile sie erreichen; sonst `nein`. -/
def erreicht (sicher moeglich schwelle : Nat) : Wertung :=
  if schwelle ≤ sicher then .ja else if schwelle ≤ moeglich then .offen else .nein

/-- Erreichen des Mindestanteils nach §§ 4 und 5 für einen Erwerb. -/
def mindestanteilErreicht (teil1 : Bool) (e : Erwerb) : Wertung :=
  erreicht (sicherSumme e) (moeglichSumme e) (niedrigsteSchwelle teil1)

/-- Eine Bejahung bleibt bei mehr sicheren Anteilen bejaht. -/
theorem erreicht_ja_bleibt {s s' m m' t : Nat} (hs : s ≤ s') (h : erreicht s m t = .ja) :
    erreicht s' m' t = .ja := by
  unfold erreicht at h ⊢
  by_cases h1 : t ≤ s
  · simp [Nat.le_trans h1 hs]
  · simp only [h1, ite_false] at h
    split at h <;> cases h

/-- Art des Erwerbs nach § 1 Z 3 IKG. -/
inductive Erwerbsart where
  /-- § 1 Z 3 lit a: Erwerb eines österreichischen Unternehmens (im Ganzen). -/
  | unternehmen
  /-- § 1 Z 3 lit b: Erwerb von Stimmrechtsanteilen. -/
  | stimmrechte
  /-- § 1 Z 3 lit c: Erwerb eines beherrschenden Einflusses. -/
  | beherrschenderEinfluss
  /-- § 1 Z 3 lit d: Erwerb wesentlicher Vermögensbestandteile mit beherrschendem Einfluss. -/
  | vermoegensbestandteile
  deriving DecidableEq, Repr

/-- Tatsachen und Wertungen eines Falles. -/
structure Fall where
  /-- § 2 Abs 1 Z 1: Zielunternehmen ist in einem Bereich der Anlage 1 tätig (Tatsache, Anlage nicht modelliert). -/
  anlageTaetig : Bool
  /-- § 4 Z 1: Zielunternehmen ist in Teil 1 der Anlage 1 tätig (Tatsache). -/
  teil1 : Bool
  /-- § 1 Z 6: zumindest eine erwerbende Person ist eine ausländische Person (Tatsache). -/
  auslaendisch : Bool
  /-- Größe des Zielunternehmens (§ 2 Abs 2). -/
  groesse : Unternehmensgroesse
  /-- Art des Erwerbs (§ 1 Z 3). -/
  art : Erwerbsart
  /-- Stimmrechtsanteile am Zielunternehmen (§§ 4 und 5). -/
  erwerb : Erwerb
  /-- § 2 Abs 1 Z 2: unions- und völkerrechtliche Vorschriften stehen einer Genehmigungspflicht nicht entgegen (Wertung). -/
  unbedenklich : Wertung
  /-- § 1 Z 7 (lit c und lit d): beherrschender Einfluss ist gegeben (Wertung). -/
  beherrschend : Wertung
  /-- Tag, an dem die Genehmigungspflicht entsteht (§ 29 Abs 4). Vor dem 25. Juli 2020 ist die Fassung nicht gelesen. -/
  datum : Datum

/-- Der Tatbestand des § 2 Abs 1 Z 3 für die Art des Erwerbs. Der Erwerb des ganzen Unternehmens (lit a) hat im Wortlaut
keine Schwelle: `offen` (Lücke, siehe Dateikopf). -/
def tatbestand (f : Fall) : Wertung :=
  match f.art with
  | .unternehmen => .offen
  | .stimmrechte => mindestanteilErreicht f.teil1 f.erwerb
  | .beherrschenderEinfluss => f.beherrschend
  | .vermoegensbestandteile => f.beherrschend

/-- Beginn der geltenden Fassung der §§ 1, 2, 4 und 5 (§ 29 Abs 2, RIS). -/
def geltungsbeginn : Datum := ⟨2020, 7, 25⟩

/-- Genehmigungspflicht nach § 2 Abs 1 mit der Ausnahme des § 2 Abs 2. Feststehende Ausschlüsse (Tätigkeit nicht in der
Anlage, Kleinstunternehmen, keine ausländische Person) ergeben `nein`, bevor offene Wertungen gelesen werden. Vor dem
Geltungsbeginn ist die Antwort `offen`. -/
def genehmigungspflicht (f : Fall) : Wertung :=
  if !f.anlageTaetig || kleinstunternehmen f.groesse || !f.auslaendisch then .nein
  else if Datum.lt f.datum geltungsbeginn then .offen
  else und f.unbedenklich (tatbestand f)

/-! ## Beispiele und Sätze -/

/-- Beispiel: ein ausländischer Erwerber mit 30 Prozent (3000 Basispunkte) an einem Unternehmen mit 60 Beschäftigten
und 10 Millionen Euro Umsatz, nicht in Teil 1 der Anlage. -/
def beispielDreissig : Fall :=
  { anlageTaetig := true, teil1 := false, auslaendisch := true,
    groesse := ⟨60, 1000000000, 500000000⟩, art := .stimmrechte,
    erwerb := ⟨[3000], []⟩, unbedenklich := .ja, beherrschend := .nein, datum := ⟨2027, 1, 11⟩ }

/-- Beispiel: Genehmigungspflicht bei 30 Prozent außerhalb von Teil 1. -/
theorem beispiel_dreissig_pflichtig : genehmigungspflicht beispielDreissig = .ja := by decide

/-- Vor dem Geltungsbeginn (24. Juli 2020) ist die Antwort offen, am 25. Juli 2020 gilt die Fassung. -/
theorem ikg_geltungsbeginn_grenze :
    genehmigungspflicht { beispielDreissig with datum := ⟨2020, 7, 24⟩ } = .offen ∧
    genehmigungspflicht { beispielDreissig with datum := ⟨2020, 7, 25⟩ } = .ja := by
  decide

/-- Grenze in Teil 1: 999 Basispunkte (9,99 Prozent) erreichen die Schwelle nicht, 1000 (10 Prozent) erreichen sie. -/
theorem grenze_teil1 :
    mindestanteilErreicht true ⟨[999], []⟩ = .nein ∧ mindestanteilErreicht true ⟨[1000], []⟩ = .ja := by
  decide

/-- Grenze außerhalb von Teil 1: 2499 Basispunkte (24,99 Prozent) erreichen die Schwelle nicht, 2500 (25 Prozent) erreichen sie. -/
theorem grenze_sonst :
    mindestanteilErreicht false ⟨[2499], []⟩ = .nein ∧ mindestanteilErreicht false ⟨[2500], []⟩ = .ja := by
  decide

/-- Nicht-Leerheit des Unterschieds zwischen Teil 1 und den anderen Fällen: 10 Prozent lösen nur in Teil 1 aus. -/
theorem zehn_prozent_nur_teil1 :
    mindestanteilErreicht true ⟨[1000], []⟩ = .ja ∧ mindestanteilErreicht false ⟨[1000], []⟩ = .nein := by
  decide

/-- Zurechnung nach § 5 Abs 2: 600 Basispunkte einer anderen Person mit einer erfüllten Bedingung ergeben zusammen mit
400 Basispunkten die Schwelle von 10 Prozent in Teil 1. Ohne die Bedingung zählt sie nicht. -/
theorem zurechnung_ja :
    mindestanteilErreicht true ⟨[400], [⟨600, .ja⟩]⟩ = .ja ∧
    mindestanteilErreicht true ⟨[400], [⟨600, .nein⟩]⟩ = .nein := by
  decide

/-- Eine Bedingung, deren Erfüllung offen ist, macht die Zurechnung offen: sicher unter der Schwelle, möglich darüber. -/
theorem zurechnung_offen : mindestanteilErreicht true ⟨[400], [⟨600, .offen⟩]⟩ = .offen := by decide

/-- Kleinstunternehmen: neun Beschäftigte und Umsatz unter zwei Millionen Euro (1 999 999,99 Euro) sind ausgenommen. -/
theorem kleinst_grenze :
    kleinstunternehmen ⟨9, 199999999, 500000000⟩ = true ∧
    kleinstunternehmen ⟨10, 100, 100⟩ = false ∧
    kleinstunternehmen ⟨9, 200000000, 200000000⟩ = false := by
  decide

/-- Feststehend schlägt offen: ein Kleinstunternehmen ist ausgenommen, auch wenn die Lücke des Erwerbs des ganzen
Unternehmens (lit a) offen ist. -/
theorem kleinst_schlaegt_offen :
    genehmigungspflicht { beispielDreissig with
      groesse := ⟨9, 100000000, 100000000⟩, art := .unternehmen, unbedenklich := .offen } = .nein := by
  decide

/-- Lücke: der Erwerb des ganzen Unternehmens ist bei sonst erfüllten Voraussetzungen offen, nicht „nein“ und nicht „ja“. -/
theorem unternehmen_nicht_geregelt :
    genehmigungspflicht { beispielDreissig with art := .unternehmen } = .offen := by decide

end AustrianLawLean.IKG.Genehmigungspflicht
