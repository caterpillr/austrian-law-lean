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

## Lesarten und Annahmen (nicht im Wortlaut entschieden)

* **Mindestanteil (§ 4):** Die Genehmigungspflicht setzt bei der niedrigsten Schwelle der Liste ein (10 Prozent in
  Teil 1, 25 Prozent sonst). Gegenlesart: nur die höhere Schwelle löst aus; das wäre bei 10 bis 25 Prozent in
  Teil 1 anders.
* **Anteile des Vorgangs (§ 2 Abs 1 Z 3 lit a):** Gezählt werden die Anteile, die mit dem einen Erwerbsvorgang
  übertragen werden (Eingabe `gemeinsam` und `andere`, nach § 5), nicht frühere Erwerbe. Die Rechtsprechung stützt das
  (OGH 1 Ob 87/26i, siehe `## Rechtsprechung`). Offen bleibt, ob ein Zuerwerb, der die Schwelle von einer Höhe darüber
  erreicht, einen eigenen Vorgang bildet; das Modell zählt dann nur die Anteile dieses Vorgangs.
* **Kleinstunternehmen (§ 2 Abs 2):** „oder“ zwischen Umsatz und Bilanzsumme wird inklusiv gelesen (eine der beiden
  Grenzen genügt), „unter zwei Millionen“ strikt.
* **Lit a ohne Zusatzbedingung:** § 2 Abs 1 Z 3 nennt Bedingungen nur für § 1 Z 3 lit b, c und d (dort als lit a bis c der Ziffer 3). Für den Erwerb des
  ganzen Unternehmens (lit a) gelten allein Z 1 und Z 2. Gegenlesart: lit a setzt einen Erwerb voraus, der
  genehmigungspflichtig ist (§ 6 Abs 3 Z 1 spricht vom „Erwerb des Unternehmens oder der Beteiligung“).
* **Ausländische Person (§ 1 Z 2):** Die Eigenschaft ist eine Eingabe (`auslaendisch`, Tatsache). Die Unterscheidung
  nach Staatsbürgerschaft oder Sitz ist nicht modelliert.
* **Österreichisches Unternehmen (§ 1 Z 1):** Annahme, dass das Zielunternehmen ein österreichisches Unternehmen ist.
  Das Modell prüft es nicht; es ist Voraussetzung jeder Antwort.
* **Beherrschender Einfluss (§ 1 Z 7, § 2 Abs 1 Z 3 lit b und c):** eine Wertung, vom Aufrufer zu entscheiden.

## Geltungsbeginn

Die geltenden Fassungen der §§ 1, 2, 4 und 5 gelten seit 25. Juli 2020 (RIS, Stand-Tabelle). Nach § 29 Abs 2 treten die
Bestimmungen mit Ablauf des Tages der Freigabe zur Abfrage im Bundesgesetzblatt in Kraft; nach § 29 Abs 4 gelten sie für
Direktinvestitionen, für die eine Genehmigungspflicht nach dem Inkrafttreten entsteht. Maßgeblich ist also der Tag,
an dem die Genehmigungspflicht entsteht (Feld `datum`), nicht der Tag des Vertrags. Lesart: Als Tag gilt hier der des Verpflichtungsgeschäfts (schuldrechtlicher Vertrag);
§ 6 Abs 3 Z 1 knüpft die Antragspflicht daran, § 29 Abs 4 sagt nur „entsteht“. Die Zuordnung trifft der Aufrufer. Vor diesem Tag gibt das Modell
`offen` aus, und zwar vor allen anderen Prüfungen: die Ausschlüsse der früheren Fassung sind nicht gelesen.

Anlage 1 Teil 1 Z 6 trat nach § 29 Abs 3 am 31. Dezember 2023 außer Kraft; die Anlage hat seit 1. Jänner 2024 eine
andere Fassung (RIS). Die Eingaben `teil1` und `anlageTaetig` müssen also für den Stichtag gelten; das Modell prüft das nicht.

Übergangsbestimmungen gelesen: § 28 (Verweise), § 29 (Inkrafttreten, Abs 3 bis 5). Keine davon ändert die Schwellen.

## Nicht modelliert

* Anlage 1 (Bereiche): Eingabe, siehe oben.
* § 5 Abs 3 (Vereinbarung über gemeinsame Stimmrechtsausübung gilt als Erreichen; Beendigung einer solchen
  Vereinbarung): nicht eingegeben. Die Antwort gilt deshalb nur für Fälle ohne solche Vereinbarung; bei einer
  Vereinbarung ist sie nicht maßgeblich.
* § 1 Z 2 lit a und b (Staatsbürgerschaft, Sitz): Eingabe `auslaendisch` ersetzt sie.
* § 6 Abs 3 (Zeitpunkt des Antrags), §§ 7 bis 9 und § 12 bis § 15 (Fristen, Bescheide, Unbedenklichkeitsbescheinigung,
  Kooperation mit der EU-Kommission): nicht Teil dieses Moduls; die Fristen rechnen Monats- und Arbeitstage und
  gehören zu einem eigenen Modul.
* § 7 Abs 7 (Durchführungsverbot vor Bescheid oder Fristablauf) und § 8 (amtswegiges Verfahren; Rückabwicklung).
* § 2 Abs 3 (Grundverkehrsgesetze der Länder bleiben unberührt): nur als Hinweis.
* §§ 17 bis 27 sind nicht gelesen.

## Rechtsprechung

* **OGH 27. 8. 2026, 1 Ob 87/26i** (Entscheidungstext, RIS): Zur Frage, ob spätere Erwerbe frühere Erwerbe, die die
  Schwelle nicht erreichen, zur Genehmigungspflicht machen. Wörtlich: »Den Umstand allein, dass später ein den Schwellenwert
  von 25 % letztlich überschreitender Aktienkaufvertrag abgeschlossen wird, nicht auf eine Genehmigungspflicht eines
  Verpflichtungsgeschäfts zeitlich davor durchschlagen zu lassen, das diesen Schwellenwert nicht erreicht hat, ist nicht
  korrekturbedürftig.« Das ist Auslegung über den Wortlaut hinaus: keine konsolidierte Betrachtung mehrerer Erwerbe
  (Rechtssatz, nicht Gesetzessatz). Die Begründung des Berufungsgerichts (`15 R 108/25z`) stellt auf § 2 Abs 1 Z 3 lit a ab.
* **OLG Wien 30. 3. 2026, 15 R 108/25z** (Entscheidungstext): gleiche Streitfrage, Berufung vom Gericht
  zugunsten der Klägerin entschieden; Begründung zu Anmeldung und Verpflichtungsgeschäft. Nicht als Rechtssatz zitiert.
* Suche (30. 12. 2026, und Nachfrage am 31. 12. 2026): VwGH, VfGH ohne Treffer zum Investitionskontrollgesetz; Justiz zwei
  Treffer (die beiden Entscheidungen oben). Die Materialien (ErläutRV 240 BlgNR 27. GP, wie die OGH-Entscheidung sie anführt)
  sind nicht selbst gelesen.

## Ausgewiesene Sätze

Die Sätze `schwelle_teil1` und `schwelle_sonst` entfalten nur die Liste des § 4 und sind als ausgewiesen gekennzeichnet.
-/

namespace AustrianLawLean.IKG.Genehmigungspflicht

abbrev Wertung := AustrianLawLean.Grundlagen.Wertung.Wertung

open AustrianLawLean.Grundlagen (Datum)

open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder)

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

/-- Ein Stimmrechtsanteil einer anderen ausländischen Person (§ 5 Abs 2). Jede Ziffer des § 5 Abs 2 ist eine eigene
Wertung (`ja`, `nein` oder `offen`, vom Aufrufer zu entscheiden); zugerechnet wird, wenn eine davon zutrifft. -/
structure Fremder where
  /-- Stimmrechtsanteil in Basispunkten (Tatsache). -/
  bp : Nat
  /-- § 5 Abs 2 Z 1: eine erwerbende Person hält mindestens den maßgeblichen Anteil an dieser Person oder übt auf sie
  beherrschenden Einfluss aus. -/
  z1 : Wertung
  /-- § 5 Abs 2 Z 2: diese Person hält mindestens den maßgeblichen Anteil an einer erwerbenden Person oder übt auf sie
  beherrschenden Einfluss aus. -/
  z2 : Wertung
  /-- § 5 Abs 2 Z 3: eine dritte ausländische Person hält an einer erwerbenden und an dieser Person mindestens den
  maßgeblichen Anteil. -/
  z3 : Wertung
  /-- § 5 Abs 2 Z 4: eine erwerbende Person hat mit dieser Person eine Vereinbarung über die gemeinsame Ausübung von
  Stimmrechten abgeschlossen. -/
  z4 : Wertung
  deriving Repr

/-- Zurechnung nach § 5 Abs 2: eine der vier Ziffern trifft zu (Kleene-Oder). -/
def Fremder.zugerechnet (f : Fremder) : Wertung :=
  oder (oder f.z1 f.z2) (oder f.z3 f.z4)

/-- Der Erwerb am Zielunternehmen. -/
structure Erwerb where
  /-- § 5 Abs 1: Anteile der gemeinsam erwerbenden ausländischen Personen, in Basispunkten. -/
  gemeinsam : List Nat
  /-- § 5 Abs 2: Anteile anderer ausländischer Personen mit ihren Wertungen. -/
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

/-- Art des Erwerbs nach § 1 Z 3 IKG. Die Arten sind Alternativen; ein Vorgang kann mehrere erfüllen. -/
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
  /-- § 1 Z 6: zumindest eine erwerbende Person ist eine ausländische Person (Tatsache, § 1 Z 2 nicht geprüft). -/
  auslaendisch : Bool
  /-- Größe des Zielunternehmens (§ 2 Abs 2). -/
  groesse : Unternehmensgroesse
  /-- Arten des Erwerbs nach § 1 Z 3, die der Vorgang erfüllt. Leer heißt: keine Direktinvestition. -/
  arten : List Erwerbsart
  /-- Stimmrechtsanteile am Zielunternehmen (§§ 4 und 5). -/
  erwerb : Erwerb
  /-- § 2 Abs 1 Z 2: unions- und völkerrechtliche Vorschriften stehen einer Genehmigungspflicht nicht entgegen (Wertung). -/
  keinEntgegenstehen : Wertung
  /-- § 1 Z 7 (für lit c und lit d): beherrschender Einfluss ist gegeben, auch unabhängig von Stimmrechtsanteilen
  (Wertung). Auf das Unternehmen (lit c) oder auf die übertragenen Teile (lit d). -/
  beherrschend : Wertung
  /-- Tag, an dem die Genehmigungspflicht entsteht (§ 29 Abs 4). Vor dem 25. Juli 2020 ist die Fassung nicht gelesen. -/
  datum : Datum

/-- Der Beitrag einer Art zum Tatbestand des § 2 Abs 1 Z 3. -/
def artWert (f : Fall) : Erwerbsart → Wertung
  | .unternehmen => .ja
  | .stimmrechte => mindestanteilErreicht f.teil1 f.erwerb
  | .beherrschenderEinfluss => f.beherrschend
  | .vermoegensbestandteile => f.beherrschend

/-- Der Tatbestand des § 2 Abs 1 Z 3: eine der Arten erfüllt ist (Kleene-Oder über die Arten; leer ist `nein`). -/
def tatbestand (f : Fall) : Wertung :=
  f.arten.foldl (fun acc a => oder acc (artWert f a)) .nein

/-- Beginn der geltenden Fassung der §§ 1, 2, 4 und 5 (§ 29 Abs 2, RIS). -/
def geltungsbeginn : Datum := ⟨2020, 7, 25⟩

/-- Genehmigungspflicht nach § 2 Abs 1 mit der Ausnahme des § 2 Abs 2. Vor dem Geltungsbeginn ist die Antwort `offen`,
weil die Ausschlüsse der früheren Fassung nicht gelesen sind. Danach ergeben feststehende Ausschlüsse (Tätigkeit nicht
in der Anlage, Kleinstunternehmen, keine ausländische Person) `nein`, bevor offene Wertungen gelesen werden. -/
def genehmigungspflicht (f : Fall) : Wertung :=
  if Datum.lt f.datum geltungsbeginn then .offen
  else if !f.anlageTaetig || kleinstunternehmen f.groesse || !f.auslaendisch then .nein
  else und f.keinEntgegenstehen (tatbestand f)

/-! ## Beispiele und Sätze -/

/-- Beispiel: ein ausländischer Erwerber mit 30 Prozent (3000 Basispunkte) an einem Unternehmen mit 60 Beschäftigten
und 10 Millionen Euro Umsatz, nicht in Teil 1 der Anlage. -/
def beispielDreissig : Fall :=
  { anlageTaetig := true, teil1 := false, auslaendisch := true,
    groesse := ⟨60, 1000000000, 500000000⟩, arten := [.stimmrechte],
    erwerb := ⟨[3000], []⟩, keinEntgegenstehen := .ja, beherrschend := .nein, datum := ⟨2027, 1, 11⟩ }

/-- Beispiel: Genehmigungspflicht bei 30 Prozent außerhalb von Teil 1. -/
theorem beispiel_dreissig_pflichtig : genehmigungspflicht beispielDreissig = .ja := by decide

/-- Vor dem Geltungsbeginn ist die Antwort offen, auch wenn ein Ausschluss feststünde; am 25. Juli 2020 gilt die Fassung. -/
theorem ikg_geltungsbeginn_grenze :
    genehmigungspflicht { beispielDreissig with datum := ⟨2020, 7, 24⟩ } = .offen ∧
    genehmigungspflicht { beispielDreissig with datum := ⟨2020, 7, 25⟩ } = .ja ∧
    genehmigungspflicht { beispielDreissig with datum := ⟨2020, 7, 24⟩, groesse := ⟨9, 100, 100⟩ } = .offen := by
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

/-- Zurechnung nach § 5 Abs 2 Z 1: 600 Basispunkte einer anderen Person, die die erwerbende Person kontrolliert, zählen
zusammen mit 400 Basispunkten für die Schwelle von 10 Prozent in Teil 1. Ohne die Bedingung zählt sie nicht. -/
theorem zurechnung_ja :
    mindestanteilErreicht true ⟨[400], [⟨600, .ja, .nein, .nein, .nein⟩]⟩ = .ja ∧
    mindestanteilErreicht true ⟨[400], [⟨600, .nein, .nein, .nein, .nein⟩]⟩ = .nein := by
  decide

/-- Eine Bedingung, deren Erfüllung offen ist, macht die Zurechnung offen: sicher unter der Schwelle, möglich darüber. -/
theorem zurechnung_offen :
    mindestanteilErreicht true ⟨[400], [⟨600, .offen, .nein, .nein, .nein⟩]⟩ = .offen := by decide

/-- Zurechnung nach § 5 Abs 2 Z 4 (Vereinbarung über die gemeinsame Ausübung von Stimmrechten) reicht allein. -/
theorem zurechnung_vereinbarung :
    mindestanteilErreicht true ⟨[400], [⟨600, .nein, .nein, .nein, .ja⟩]⟩ = .ja := by decide

/-- Kleinstunternehmen: neun Beschäftigte und Umsatz unter zwei Millionen Euro (1 999 999,99 Euro) sind ausgenommen. Liegt
nur die Bilanzsumme unter der Grenze, ist es ebenfalls ausgenommen; liegen beide darüber, nicht. -/
theorem kleinst_grenze :
    kleinstunternehmen ⟨9, 199999999, 500000000⟩ = true ∧
    kleinstunternehmen ⟨9, 500000000, 199999999⟩ = true ∧
    kleinstunternehmen ⟨10, 100, 100⟩ = false ∧
    kleinstunternehmen ⟨9, 200000000, 200000000⟩ = false := by
  decide

/-- Feststehend schlägt offen: ein Kleinstunternehmen ist ausgenommen, auch wenn die Wertung der Unbedenklichkeit offen
ist (ab dem Geltungsbeginn). -/
theorem kleinst_schlaegt_offen :
    genehmigungspflicht { beispielDreissig with
      groesse := ⟨9, 100000000, 100000000⟩, keinEntgegenstehen := .offen } = .nein := by
  decide

/-- Lit a braucht keine Schwelle: der Erwerb des ganzen Unternehmens ist bei erfüllten Z 1 und Z 2 pflichtig. -/
theorem unternehmen_ohne_zusatzbedingung :
    genehmigungspflicht { beispielDreissig with arten := [.unternehmen], erwerb := ⟨[], []⟩ } = .ja := by
  decide

/-- Lit c allein: ein beherrschender Einfluss ohne Stimmrechtsanteil ist pflichtig, auch unter 10 Prozent. -/
theorem beherrschend_allein :
    genehmigungspflicht { beispielDreissig with arten := [.beherrschenderEinfluss], erwerb := ⟨[], []⟩, beherrschend := .ja } = .ja := by
  decide

/-- Mehrere Arten: 20 Prozent außerhalb von Teil 1 reichen nicht (§ 4 Z 2: 25 Prozent), der beherrschende Einfluss nach
lit c löst trotzdem aus (§ 1 Z 3 verbindet die Arten mit „oder“). -/
theorem zwei_arten_eine_reicht :
    genehmigungspflicht { beispielDreissig with erwerb := ⟨[2000], []⟩, arten := [.stimmrechte, .beherrschenderEinfluss], beherrschend := .ja } = .ja ∧
    genehmigungspflicht { beispielDreissig with erwerb := ⟨[2000], []⟩, arten := [.stimmrechte] } = .nein := by
  decide

end AustrianLawLean.IKG.Genehmigungspflicht
