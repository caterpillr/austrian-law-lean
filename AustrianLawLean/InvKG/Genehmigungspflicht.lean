import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Genehmigungspflicht ausländischer Direktinvestitionen (§§ 1 Z 2, 1 Z 3, 2, 4, 5 InvKG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 31. Dezember 2026. Investitionskontrollgesetz (InvKG), Gesetzesnummer 20011250.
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

* **Erreichen oder Überschreiten (§ 2 Abs 1 Z 3 lit a, § 4):** Verglichen wird der Bestand vor dem Vorgang mit dem
  Bestand danach. Ein Vorgang löst die Pflicht aus, wenn er von unterhalb einer Stufe auf die Stufe oder darüber führt
  (10, 25, 50 Prozent in Teil 1, 25 und 50 Prozent sonst). Wer eine Stufe schon hält und darunter der nächsten bleibt,
  erreicht keine (Lesart: sonst hätte die höhere Stufe neben der niedrigeren keine Wirkung; Gegenlesart: „überschritten“
  erfasst jeden Zuerwerb oberhalb der Stufe, dann wäre ein Zuerwerb von 30 auf 40 Prozent pflichtig, Beispiel im Satz
  `zuerwerb_zwischen_stufen`).
* **Bestand (§ 5):** Eingabe `vorbestand` sind die Stimmrechtsanteile, die die erwerbenden ausländischen Personen vor dem
  Vorgang schon halten, zusammen; auch solche aus früheren, noch nicht durchgeführten Verpflichtungsgeschäften
  (OLG Wien 15 R 108/25z, Abschnitt Rechtsprechung). Die Anteile anderer Personen (`andere`, § 5 Abs 2) sind deren
  Anteile an dem Zielunternehmen.
* **Zurechnung vor und nach dem Vorgang (§ 2 Abs 1 Z 3 lit a mit § 5 Abs 2):** Was schon vor dem Vorgang zuzurechnen war,
  zählt im Bestand davor und danach. Entsteht die Zurechnung erst durch den Vorgang (mittelbarer Erwerb, § 1 Z 3, etwa
  Kauf der Gesellschaft, die die Anteile hält; Eingabe `neu`), zählt sie nur danach. Was eine zugerechnete Person mit dem
  Vorgang an die erwerbenden Personen überträgt (Eingabe `uebertraegt`), wird nicht doppelt gezählt.
* **Kleinstunternehmen (§ 2 Abs 2):** „oder“ zwischen Umsatz und Bilanzsumme wird inklusiv gelesen (eine der beiden
  Grenzen genügt), „unter zwei Millionen“ strikt.
* **Lit a ohne Zusatzbedingung:** § 2 Abs 1 Z 3 nennt Bedingungen nur für § 1 Z 3 lit b, c und d. Für den Erwerb des
  ganzen Unternehmens (lit a) gelten hier allein Z 1 und Z 2 (Satz `unternehmen_ohne_zusatzbedingung`). Gegenlesart am
  Wortlaut: Weil Z 3 lit a nicht nennt, wäre ein reiner Erwerb nach lit a nicht pflichtig; derselbe Fall ergäbe `nein`.
* **Ausländische Person (§ 1 Z 2):** Die Eigenschaft ist eine Eingabe (`auslaendisch`, Tatsache). Die Unterscheidung
  nach Staatsbürgerschaft oder Sitz ist nicht modelliert.
* **Österreichisches Unternehmen (§ 1 Z 1):** Annahme, dass das Zielunternehmen ein österreichisches Unternehmen ist.
  Das Modell prüft es nicht; es ist Voraussetzung jeder Antwort.
* **Beherrschender Einfluss (§ 1 Z 7, § 2 Abs 1 Z 3 lit b und c):** zwei Wertungen, vom Aufrufer zu entscheiden: auf das
  Unternehmen (§ 1 Z 3 lit c) und auf die erworbenen Vermögensbestandteile (lit d).

## Geltungsbeginn

Die geltenden Fassungen der §§ 1, 2, 4 und 5 gelten seit 25. Juli 2020 (RIS, Stand-Tabelle). Nach § 29 Abs 2 treten die
Bestimmungen mit Ablauf des Tages der Freigabe zur Abfrage im Bundesgesetzblatt in Kraft; nach § 29 Abs 4 gelten sie für
Direktinvestitionen, für die eine Genehmigungspflicht nach dem Inkrafttreten entsteht. Maßgeblich ist also der Tag,
an dem die Genehmigungspflicht entsteht (Feld `datum`), nicht der Tag des Vertrags. Lesart: Als Tag gilt hier der des
Verpflichtungsgeschäfts (schuldrechtlicher Vertrag); § 6 Abs 3 Z 1 knüpft die Antragspflicht daran, § 29 Abs 4 sagt nur
„entsteht“. Die Zuordnung trifft der Aufrufer. Vor diesem Tag gibt das Modell `offen` aus, und zwar vor allen anderen
Prüfungen: die Vorgängerregelung (§ 25a AußWG 2011) ist nicht gelesen.

Anlage 1 Teil 1 Z 6 trat nach § 29 Abs 3 am 31. Dezember 2023 außer Kraft; die Anlage hat seit 1. Jänner 2024 eine
andere Fassung (RIS). Die Eingaben `teil1` und `anlageTaetig` müssen also für den Stichtag gelten; das Modell prüft das
nicht.

Das Unionsrecht, auf das § 2 Abs 1 Z 2 und die §§ 10 ff verweisen, ändert sich: Die Verordnung (EU) 2019/452 wird durch die
Verordnung (EU) 2026/1386 mit Wirkung vom 17. Jänner 2028 aufgehoben, die neue gilt ab diesem Tag. Ihre Folgen für das InvKG
sind nicht gelesen und nicht modelliert; `keinEntgegenstehen` ist vom Aufrufer für den Stichtag zu beurteilen.

Übergangsbestimmungen gelesen: § 28 (Verweise), § 29 (Inkrafttreten, Abs 3 bis 5). Keine davon ändert die Schwellen.

## Nicht modelliert

* Anlage 1 (Bereiche): Eingabe, siehe oben.
* § 5 Abs 3 (eine Vereinbarung über die gemeinsame Stimmrechtsausübung wird geschlossen oder beendet): nur als Eingabe
  `vereinbarungNeuOderBeendet`; ergibt der Anteilsvergleich sonst `nein`, ist die Antwort dann `offen`. Der Bestand aus
  § 5 Abs 2 Z 4 ist dagegen erfasst (`z4`).
* § 1 Z 2 lit a und b (Staatsbürgerschaft, Sitz): Eingabe `auslaendisch` ersetzt sie.
* §§ 6, 7 und 25 bis 27 (Antrag, Durchführungsverbot, Fristablauf, Strafen, aufschiebende Bedingung) rechnet `InvKG.Folgen`.
* §§ 8 und 9 (amtswegiges Verfahren mit Rückabwicklung, Unbedenklichkeitsbescheinigung): nicht modelliert.
* § 2 Abs 3 (Grundverkehrsgesetze der Länder bleiben unberührt): nur als Hinweis.
* §§ 10 bis 16 (Kooperation in der Europäischen Union; §§ 12 und 13 betreffen auch Direktinvestitionen in Österreich
  und wirken auf den Zeitpunkt der Entscheidung nach §§ 7 und 8): Verfahren, nicht modelliert.
* §§ 17 bis 24 (Daten, Überwachung, Komitee, vertrauliche Informationen): nicht modelliert.

@nicht-modelliert 20011250/p1/t1: Einleitungssatz der Begriffsbestimmungen.
@nicht-modelliert 20011250/p1/z1: Begriff des österreichischen Unternehmens; Annahme, dass das Zielunternehmen eines ist.
@nicht-modelliert 20011250/p1/z2: Staatsbürgerschaft oder Sitz der ausländischen Person; Eingabe `auslaendisch`.
@key 20011250/p1/z3
@nicht-modelliert 20011250/p1/z4: Begriff der erwerbenden Person, ohne eigenes Ergebnis.
@nicht-modelliert 20011250/p1/z5: Begriff des Zielunternehmens, ohne eigenes Ergebnis.
@key 20011250/p1/z6
@nicht-modelliert 20011250/p1/z7: beherrschender Einfluss als Wertung des Aufrufers (`beherrschendAufUnternehmen`, `beherrschendAufTeile`).
@key 20011250/p2/abs1
@key 20011250/p2/abs2
@nicht-modelliert 20011250/p2/abs3: die Grundverkehrsgesetze der Länder bleiben unberührt, ohne eigenes Ergebnis.
@key 20011250/p4
@key 20011250/p5/abs1
@key 20011250/p5/abs2
@nicht-modelliert 20011250/p5/abs3: nur als Eingabe `vereinbarungNeuOderBeendet`; sie macht ein `nein` zu `offen`.

## Rechtsprechung

* **OGH 27. 8. 2026, 1 Ob 87/26i** (`ECLI:AT:OGH0002:2026:0010OB00087.26I.0827.000`), Zurückweisungsbeschluss ohne
  Rechtssatz; der OGH hält fest, dass er in Verwaltungsmaterien keine Leitfunktion hat. Zur Frage, ob ein späterer Erwerb
  einen früheren unter der Schwelle genehmigungspflichtig macht: »Den Umstand allein, dass später ein den Schwellenwert
  von 25 % letztlich überschreitender Aktienkaufvertrag abgeschlossen wird, nicht auf eine Genehmigungspflicht eines
  Verpflichtungsgeschäfts zeitlich davor durchschlagen zu lassen, das diesen Schwellenwert nicht erreicht hat, ist nicht
  korrekturbedürftig.« Der OGH hält fest, dass das Berufungsgericht ohnedies davon ausging, dass die Käufe, mit denen
  die Schwelle insgesamt überschritten wird, genehmigungspflichtig sind. Satz `frueher_vertrag_bleibt_frei`.
* **OLG Wien 30. 3. 2026, 15 R 108/25z** (Berufungsurteil im selben Verfahren): Kauft jemand 20 Prozent und später weitere
  10 Prozent, unterliegt allenfalls allein das zweite Geschäft der Genehmigungspflicht; die schon gehaltenen Anteile,
  auch aus bloßen Verpflichtungsgeschäften, sind mitzuzählen (Punkte 2.1.2 und 2.1.4.3). Nicht als Rechtssatz zitiert.
* Suche (31. 12. 2026): VwGH ohne Treffer zu ‚Investitionskontrollgesetz‘ und ‚Direktinvestition‘, VfGH ohne Treffer zu
  ‚Investitionskontrollgesetz‘ (dort nur danach gesucht); Justiz zwei Treffer (die beiden Entscheidungen oben). Die Materialien (ErläutRV 240 BlgNR 27. GP) sind nicht selbst gelesen.

## Befunde

* Wer schon mindestens 50 Prozent hält, erreicht durch keinen Zuerwerb mehr eine Stufe des § 4
  (`ab_fuenfzig_keine_stufe`); ein beherrschender Einfluss (lit c) bleibt davon unberührt.
* Bei gleichem Bestand davor und danach gilt: Was außerhalb von Teil 1 eine Stufe erreicht, erreicht auch in Teil 1 eine
  (`teil1_strenger`). Für die Pflicht selbst gilt das nicht: In Teil 1 ist die Zurechnungsschwelle des § 5 Abs 2 Z 1 bis 3
  niedriger, dadurch kann der Bestand davor schon höher sein (`teil1_nicht_immer_strenger`).

## Ausgewiesene Definitionen

Die Listen `schwellenTeil1` und `schwellenSonst` geben § 4 unverändert wieder.
-/

namespace AustrianLawLean.InvKG.Genehmigungspflicht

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

/-- § 2 Abs 2 InvKG: Kleinstunternehmen mit weniger als zehn Beschäftigten und einem Jahresumsatz oder einer
Jahresbilanzsumme von unter zwei Millionen Euro (200 000 000 Cent). Lesart: „oder“ inklusiv, „unter“ strikt. -/
def kleinstunternehmen (g : Unternehmensgroesse) : Bool :=
  decide (g.beschaeftigte < 10) && (decide (g.umsatzCent < 200000000) || decide (g.bilanzCent < 200000000))

/-- § 4 Z 1 InvKG: die maßgeblichen Stimmrechtsanteile in Basispunkten, wenn das Zielunternehmen in Teil 1 tätig ist. -/
def schwellenTeil1 : List Nat := [1000, 2500, 5000]

/-- § 4 Z 2 InvKG: alle anderen Fälle. -/
def schwellenSonst : List Nat := [2500, 5000]

/-- § 4 InvKG: die Liste nach Teil 1 oder nicht. -/
def schwellen (teil1 : Bool) : List Nat := if teil1 then schwellenTeil1 else schwellenSonst

/-- § 2 Abs 1 Z 3 lit a InvKG: der Vorgang, der den Bestand `vorher` um `zugang` (Basispunkte) erhöht, erreicht oder
überschreitet eine Stufe des § 4 (Lesart zum schon erreichten Stand, siehe Dateikopf). -/
def ueberschreitet (teil1 : Bool) (vorher zugang : Nat) : Bool :=
  (schwellen teil1).any fun s => decide (vorher < s) && decide (s ≤ vorher + zugang)

/-- Ohne Zugang wird keine Stufe erreicht, wie hoch der Bestand auch ist. -/
theorem ohne_zugang_keine_stufe (teil1 : Bool) (vorher : Nat) : ueberschreitet teil1 vorher 0 = false := by
  cases teil1 <;> simp [ueberschreitet, schwellen, schwellenTeil1, schwellenSonst] <;> omega

/-- Wer schon mindestens 50 Prozent hält, erreicht durch keinen Zuerwerb mehr eine Stufe des § 4. -/
theorem ab_fuenfzig_keine_stufe (teil1 : Bool) (vorher zugang : Nat) (h : 5000 ≤ vorher) :
    ueberschreitet teil1 vorher zugang = false := by
  cases teil1 <;> simp [ueberschreitet, schwellen, schwellenTeil1, schwellenSonst] <;> omega

example : ueberschreitet true 6000 3000 = false := ab_fuenfzig_keine_stufe true 6000 3000 (by decide)

/-- Ein größerer Zugang nimmt nichts weg: was eine Stufe erreicht, erreicht sie auch bei mehr Anteilen. -/
theorem mehr_zugang_bleibt {teil1 : Bool} {vorher z z' : Nat} (hz : z ≤ z') (h : ueberschreitet teil1 vorher z = true) :
    ueberschreitet teil1 vorher z' = true := by
  simp only [ueberschreitet, List.any_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨s, hs, h1, h2⟩ := h
  exact ⟨s, hs, h1, by omega⟩

example : ueberschreitet false 2000 1000 = true :=
  mehr_zugang_bleibt (z := 500) (by decide) (by decide)

/-- Teil 1 ist bei gleichem Bestand davor und danach strenger: was außerhalb eine Stufe erreicht, erreicht in Teil 1 auch
eine. -/
theorem teil1_strenger {vorher zugang : Nat} (h : ueberschreitet false vorher zugang = true) :
    ueberschreitet true vorher zugang = true := by
  simp only [ueberschreitet, List.any_eq_true] at h ⊢
  obtain ⟨s, hs, hp⟩ := h
  exact ⟨s, List.mem_cons_of_mem _ hs, hp⟩

example : ueberschreitet true 2000 1000 = true := teil1_strenger (by decide)

example : ueberschreitet true 6000 0 = false := ohne_zugang_keine_stufe true 6000

/-- Ein Stimmrechtsanteil einer anderen ausländischen Person (§ 5 Abs 2). Jede Ziffer des § 5 Abs 2 ist eine eigene
Wertung (`ja`, `nein` oder `offen`, vom Aufrufer zu entscheiden); zugerechnet wird, wenn eine davon zutrifft. -/
structure Fremder where
  /-- Stimmrechtsanteil dieser Person vor dem Vorgang, bei mittelbarem Erwerb ihr Anteil, der erst zugerechnet wird,
  in Basispunkten (Tatsache). -/
  bp : Nat
  /-- Die Voraussetzung der Zurechnung entsteht erst durch diesen Vorgang (Tatsache). -/
  neu : Bool
  /-- Davon überträgt diese Person mit dem Vorgang an die erwerbenden Personen (Basispunkte, in `gemeinsam` enthalten). -/
  uebertraegt : Nat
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

/-- Der Erwerb am Zielunternehmen. Alle Anteile in Basispunkten. -/
structure Erwerb where
  /-- Anteile, die die erwerbenden ausländischen Personen vor dem Vorgang schon halten, zusammen (§ 5 Abs 1). -/
  vorbestand : Nat
  /-- § 5 Abs 1: Anteile, die die gemeinsam erwerbenden ausländischen Personen mit diesem Vorgang erwerben. -/
  gemeinsam : List Nat
  /-- § 5 Abs 2: Anteile anderer ausländischer Personen an dem Zielunternehmen mit ihren Wertungen. -/
  andere : List Fremder
  /-- § 5 Abs 3: mit dem Vorgang wird eine Vereinbarung über die gemeinsame Ausübung von Stimmrechten geschlossen oder
  beendet (Tatsache). -/
  vereinbarungNeuOderBeendet : Bool
  deriving Repr

/-- Die Anteile, die mit dem Vorgang erworben werden. -/
def zugang (e : Erwerb) : Nat := e.gemeinsam.sum

/-- Alle Paare aus Bestand davor und danach, die nach den offenen Zurechnungen in Frage kommen. -/
def moeglicheBestaende (e : Erwerb) : List (Nat × Nat) :=
  e.andere.foldr (fun f l =>
    let mit := l.map fun p => (p.1 + if f.neu then 0 else f.bp, p.2 + (f.bp - f.uebertraegt))
    match f.zugerechnet with
    | .ja => mit
    | .nein => l
    | .offen => l ++ mit) [(e.vorbestand, e.vorbestand + zugang e)]

/-- Die Angaben sind möglich: niemand überträgt mehr, als er hält oder erworben wird, und weder davor noch danach sind es
mehr als alle Stimmrechte (10 000 Basispunkte). -/
def angabenMoeglich (e : Erwerb) : Bool :=
  e.andere.all (fun f => decide (f.uebertraegt ≤ f.bp)) &&
  decide ((e.andere.map Fremder.uebertraegt).sum ≤ zugang e) &&
  decide (e.vorbestand + (e.andere.map Fremder.bp).sum ≤ 10000) &&
  decide (e.vorbestand + zugang e + (e.andere.map fun f => f.bp - f.uebertraegt).sum ≤ 10000)

/-- Der Anteilsvergleich nach §§ 4 und 5 Abs 1 und 2: `ja`, wenn bei jeder Entscheidung der offenen Zurechnungen eine
Stufe erreicht wird; `nein`, wenn bei keiner; sonst `offen`. -/
def anteilsvergleich (teil1 : Bool) (e : Erwerb) : Wertung :=
  if (moeglicheBestaende e).all (fun p => ueberschreitet teil1 p.1 (p.2 - p.1)) then .ja
  else if (moeglicheBestaende e).any (fun p => ueberschreitet teil1 p.1 (p.2 - p.1)) then .offen
  else .nein

/-- Erreichen oder Überschreiten eines Mindestanteils. Unmögliche Angaben: `offen`. Ein `nein` des Anteilsvergleichs wird
`offen`, wenn § 5 Abs 3 in Frage kommt. -/
def mindestanteilErreicht (teil1 : Bool) (e : Erwerb) : Wertung :=
  if !angabenMoeglich e then .offen
  else match anteilsvergleich teil1 e with
    | .nein => if e.vereinbarungNeuOderBeendet then .offen else .nein
    | w => w

/-- Art des Erwerbs nach § 1 Z 3 InvKG. Die Arten sind Alternativen; ein Vorgang kann mehrere erfüllen. -/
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
  /-- § 1 Z 3 lit c, Z 7: ein beherrschender Einfluss auf das Unternehmen wird erlangt, auch unabhängig von
  Stimmrechtsanteilen (Wertung). -/
  beherrschendAufUnternehmen : Wertung
  /-- § 1 Z 3 lit d: durch den Erwerb wesentlicher Vermögensbestandteile wird ein beherrschender Einfluss auf diese Teile
  erworben (Wertung). -/
  beherrschendAufTeile : Wertung
  /-- Tag, an dem die Genehmigungspflicht entsteht (§ 29 Abs 4). Vor dem 25. Juli 2020 ist die Fassung nicht gelesen. -/
  datum : Datum

/-- Der Beitrag einer Art zum Tatbestand des § 2 Abs 1 Z 3. Für `unternehmen` (§ 1 Z 3 lit a) ist `ja` eine Lesart: Z 3
nennt für lit a keine Zusatzbedingung. Gegenlesart: lit a ist von Z 3 gar nicht erfasst, dann `nein` (Satz
`unternehmen_ohne_zusatzbedingung`). -/
def artWert (f : Fall) : Erwerbsart → Wertung
  | .unternehmen => .ja
  | .stimmrechte => mindestanteilErreicht f.teil1 f.erwerb
  | .beherrschenderEinfluss => f.beherrschendAufUnternehmen
  | .vermoegensbestandteile => f.beherrschendAufTeile

/-- Der Tatbestand des § 2 Abs 1 Z 3: eine der Arten erfüllt ist (Kleene-Oder über die Arten; leer ist `nein`). -/
def tatbestand (f : Fall) : Wertung :=
  f.arten.foldl (fun acc a => oder acc (artWert f a)) .nein

/-- Beginn der geltenden Fassung der §§ 1, 2, 4 und 5 (§ 29 Abs 2, RIS). -/
def geltungsbeginn : Datum := ⟨2020, 7, 25⟩

/-- Genehmigungspflicht nach § 2 Abs 1 mit der Ausnahme des § 2 Abs 2. Vor dem Geltungsbeginn ist die Antwort `offen`,
weil die Vorgängerregelung nicht gelesen ist, ebenso bei widersprüchlichen Angaben (Teil 1, aber nicht in der Anlage). Danach ergeben feststehende Ausschlüsse (Tätigkeit nicht
in der Anlage, Kleinstunternehmen, keine ausländische Person) `nein`, bevor offene Wertungen gelesen werden. -/
def genehmigungspflicht (f : Fall) : Wertung :=
  if Datum.lt f.datum geltungsbeginn then .offen
  else if f.teil1 && !f.anlageTaetig then .offen
  else if !f.anlageTaetig || kleinstunternehmen f.groesse || !f.auslaendisch then .nein
  else und f.keinEntgegenstehen (tatbestand f)

/-! ## Beispiele und Sätze -/

/-- Beispiel: ein ausländischer Erwerber ohne Vorbestand kauft 30 Prozent (3000 Basispunkte) an einem Unternehmen mit 60
Beschäftigten und 10 Millionen Euro Umsatz, nicht in Teil 1 der Anlage. -/
def beispielDreissig : Fall :=
  { anlageTaetig := true, teil1 := false, auslaendisch := true,
    groesse := ⟨60, 1000000000, 500000000⟩, arten := [.stimmrechte],
    erwerb := ⟨0, [3000], [], false⟩, keinEntgegenstehen := .ja, beherrschendAufUnternehmen := .nein,
    beherrschendAufTeile := .nein, datum := ⟨2027, 1, 11⟩ }

/-- Beispiel: Genehmigungspflicht bei 30 Prozent außerhalb von Teil 1. -/
theorem beispiel_dreissig_pflichtig : genehmigungspflicht beispielDreissig = .ja := by decide

/-- Vor dem Geltungsbeginn ist die Antwort offen, auch wenn ein Ausschluss feststünde; am 25. Juli 2020 gilt die Fassung. -/
theorem invkg_geltungsbeginn_grenze :
    genehmigungspflicht { beispielDreissig with datum := ⟨2020, 7, 24⟩ } = .offen ∧
    genehmigungspflicht { beispielDreissig with datum := ⟨2020, 7, 25⟩ } = .ja ∧
    genehmigungspflicht { beispielDreissig with datum := ⟨2020, 7, 24⟩, groesse := ⟨9, 100, 100⟩ } = .offen := by
  decide

/-- Grenze in Teil 1 ohne Vorbestand: 9,99 Prozent erreichen die Stufe nicht, 10 Prozent erreichen sie. -/
theorem grenze_teil1 :
    mindestanteilErreicht true ⟨0, [999], [], false⟩ = .nein ∧ mindestanteilErreicht true ⟨0, [1000], [], false⟩ = .ja := by
  decide

/-- Grenze außerhalb von Teil 1 ohne Vorbestand: 24,99 Prozent nein, 25 Prozent ja. -/
theorem grenze_sonst :
    mindestanteilErreicht false ⟨0, [2499], [], false⟩ = .nein ∧ mindestanteilErreicht false ⟨0, [2500], [], false⟩ = .ja := by
  decide

/-- 10 Prozent lösen nur in Teil 1 aus. -/
theorem zehn_prozent_nur_teil1 :
    mindestanteilErreicht true ⟨0, [1000], [], false⟩ = .ja ∧ mindestanteilErreicht false ⟨0, [1000], [], false⟩ = .nein := by
  decide

/-- Der Vorbestand zählt: wer 22 Prozent hält und 4 Prozent dazukauft, überschreitet 25 Prozent. -/
theorem vorbestand_zaehlt :
    mindestanteilErreicht false ⟨2200, [400], [], false⟩ = .ja ∧ mindestanteilErreicht false ⟨0, [400], [], false⟩ = .nein := by
  decide

/-- Die Stufe 50 Prozent wirkt: von 30 auf 50 Prozent ist pflichtig, von 30 auf 49,99 Prozent nicht. -/
theorem stufe_fuenfzig :
    mindestanteilErreicht false ⟨3000, [2000], [], false⟩ = .ja ∧ mindestanteilErreicht false ⟨3000, [1999], [], false⟩ = .nein := by
  decide

/-- Die Stufe 25 Prozent wirkt auch in Teil 1: von 10 auf 25 Prozent ist pflichtig, von 10 auf 24,99 Prozent nicht. -/
theorem stufe_fuenfundzwanzig_teil1 :
    mindestanteilErreicht true ⟨1000, [1500], [], false⟩ = .ja ∧ mindestanteilErreicht true ⟨1000, [1499], [], false⟩ = .nein := by
  decide

/-- Lesart: zwischen zwei Stufen wird keine erreicht (30 auf 40 Prozent). -/
theorem zuerwerb_zwischen_stufen : mindestanteilErreicht false ⟨3000, [1000], [], false⟩ = .nein := by decide

/-- Rechtsprechung (OGH 1 Ob 87/26i, `ECLI:AT:OGH0002:2026:0010OB00087.26I.0827.000`; OLG Wien 15 R 108/25z):
Der frühere Kauf von 20 Prozent bleibt frei; der spätere von weiteren 10 Prozent ist bei sonst erfüllten
Voraussetzungen (`beispielDreissig`) pflichtig. -/
theorem frueher_vertrag_bleibt_frei :
    genehmigungspflicht { beispielDreissig with erwerb := ⟨0, [2000], [], false⟩ } = .nein ∧
    genehmigungspflicht { beispielDreissig with erwerb := ⟨2000, [1000], [], false⟩ } = .ja := by
  decide

/-- Teil 1 ist nicht in jedem Fall strenger: 20 Prozent Bestand, 10 Prozent Zukauf, eine andere Person hält 6 Prozent, an
ihr hält der Erwerber 15 Prozent. Außerhalb von Teil 1 reicht das nach § 5 Abs 2 Z 1 nicht zur Zurechnung (20 auf 30
Prozent, Stufe 25 erreicht); in Teil 1 reicht es (26 auf 36 Prozent, keine Stufe). Die Zurechnung ist als Wertung
eingegeben. -/
theorem teil1_nicht_immer_strenger :
    mindestanteilErreicht false ⟨2000, [1000], [⟨600, false, 0, .nein, .nein, .nein, .nein⟩], false⟩ = .ja ∧
    mindestanteilErreicht true ⟨2000, [1000], [⟨600, false, 0, .ja, .nein, .nein, .nein⟩], false⟩ = .nein := by
  decide

/-- Zurechnung nach § 5 Abs 2 Z 1: 600 Basispunkte, die eine kontrollierte andere Person schon hält, zählen mit; ein
Kauf von 400 führt dann auf die 10 Prozent von Teil 1. Ohne die Bedingung zählen sie nicht. -/
theorem zurechnung_ja :
    mindestanteilErreicht true ⟨0, [400], [⟨600, false, 0, .ja, .nein, .nein, .nein⟩], false⟩ = .ja ∧
    mindestanteilErreicht true ⟨0, [400], [⟨600, false, 0, .nein, .nein, .nein, .nein⟩], false⟩ = .nein := by
  decide

/-- Eine offene Zurechnung macht die Antwort offen. -/
theorem zurechnung_offen :
    mindestanteilErreicht true ⟨0, [400], [⟨600, false, 0, .offen, .nein, .nein, .nein⟩], false⟩ = .offen := by decide

/-- Eine offene Zurechnung kann in beide Richtungen wirken: Bei 20 Prozent eigenem Bestand und 10 Prozent Zukauf wäre mit
600 zugerechneten Basispunkten die Stufe 25 schon vorher erreicht. -/
theorem zurechnung_offen_nimmt_weg :
    mindestanteilErreicht false ⟨2000, [1000], [⟨600, false, 0, .offen, .nein, .nein, .nein⟩], false⟩ = .offen ∧
    mindestanteilErreicht false ⟨2000, [1000], [⟨600, false, 0, .ja, .nein, .nein, .nein⟩], false⟩ = .nein := by
  decide

/-- Mittelbarer Erwerb: wer die Gesellschaft kauft, die schon 30 Prozent hält, erreicht die Stufe 25, obwohl am
Zielunternehmen selbst nichts übertragen wird. War sie schon vorher zuzurechnen, ändert sich nichts. -/
theorem mittelbarer_erwerb :
    mindestanteilErreicht false ⟨0, [], [⟨3000, true, 0, .ja, .nein, .nein, .nein⟩], false⟩ = .ja ∧
    mindestanteilErreicht false ⟨0, [], [⟨3000, false, 0, .ja, .nein, .nein, .nein⟩], false⟩ = .nein := by
  decide

/-- Übertragung innerhalb der zugerechneten Gruppe: 30 Prozent wechseln von der beherrschten Firma zur erwerbenden
Person, zusammen bleiben es 30. -/
theorem konzerninterne_uebertragung :
    mindestanteilErreicht false ⟨0, [3000], [⟨3000, false, 3000, .ja, .nein, .nein, .nein⟩], false⟩ = .nein := by
  decide

/-- § 5 Abs 3: Wird eine Vereinbarung geschlossen oder beendet, sagt das Modell nicht `nein`. -/
theorem vereinbarung_offen :
    mindestanteilErreicht false ⟨2000, [], [], true⟩ = .offen ∧
    mindestanteilErreicht false ⟨2000, [], [], false⟩ = .nein := by
  decide

/-- Zurechnung nach § 5 Abs 2 Z 4 (Vereinbarung über die gemeinsame Ausübung von Stimmrechten) reicht allein. -/
theorem zurechnung_vereinbarung :
    mindestanteilErreicht true ⟨0, [400], [⟨600, false, 0, .nein, .nein, .nein, .ja⟩], false⟩ = .ja := by decide

/-- Gemeinsamer Erwerb (§ 5 Abs 1): 4 und 6 Prozent zählen ohne weitere Bedingung zusammen. -/
theorem gemeinsamer_erwerb : mindestanteilErreicht true ⟨0, [400, 600], [], false⟩ = .ja := by decide

/-- Unmögliche Angaben (mehr als alle Stimmrechte) geben keine Antwort. -/
theorem unmoeglich_offen : mindestanteilErreicht false ⟨6000, [4001], [], false⟩ = .offen := by decide

/-- Unmöglich ist auch, mehr zu übertragen, als die andere Person hält, oder mehr, als mit dem Vorgang erworben wird. -/
theorem unmoegliche_uebertragung_offen :
    mindestanteilErreicht false ⟨0, [3000], [⟨100, false, 200, .nein, .nein, .nein, .nein⟩], false⟩ = .offen ∧
    mindestanteilErreicht false ⟨0, [1000], [⟨3000, false, 3000, .nein, .nein, .nein, .nein⟩], false⟩ = .offen := by
  decide

/-- Kleinstunternehmen: neun Beschäftigte und Umsatz unter zwei Millionen Euro (1 999 999,99 Euro) sind ausgenommen. Liegt
nur die Bilanzsumme unter der Grenze, ist es ebenfalls ausgenommen; erreichen beide die Grenze, nicht. -/
theorem kleinst_grenze :
    kleinstunternehmen ⟨9, 199999999, 500000000⟩ = true ∧
    kleinstunternehmen ⟨9, 500000000, 199999999⟩ = true ∧
    kleinstunternehmen ⟨10, 100, 100⟩ = false ∧
    kleinstunternehmen ⟨9, 200000000, 200000000⟩ = false := by
  decide

/-- Feststehend schlägt offen: ein Kleinstunternehmen ist ausgenommen, auch wenn die Vereinbarkeit mit Unions- und
Völkerrecht offen ist (ab dem Geltungsbeginn). -/
theorem kleinst_schlaegt_offen :
    genehmigungspflicht { beispielDreissig with
      groesse := ⟨9, 100000000, 100000000⟩, keinEntgegenstehen := .offen } = .nein := by
  decide

/-- Lit a braucht keine Schwelle (Lesart): der Erwerb des ganzen Unternehmens ist bei erfüllten Z 1 und Z 2 pflichtig.
Nach der Gegenlesart zählt lit a nicht; das entspricht dem Fall ohne Art, der `nein` ergibt. -/
theorem unternehmen_ohne_zusatzbedingung :
    genehmigungspflicht { beispielDreissig with arten := [.unternehmen], erwerb := ⟨0, [], [], false⟩ } = .ja ∧
    genehmigungspflicht { beispielDreissig with arten := [], erwerb := ⟨0, [], [], false⟩ } = .nein := by
  decide

/-- Feststehende Ausschlüsse: keine Tätigkeit in der Anlage und keine ausländische Person ergeben `nein`; Teil 1 ohne
Tätigkeit in der Anlage widerspricht sich (`offen`). -/
theorem invkg_ausschluesse :
    genehmigungspflicht { beispielDreissig with anlageTaetig := false } = .nein ∧
    genehmigungspflicht { beispielDreissig with auslaendisch := false } = .nein ∧
    genehmigungspflicht { beispielDreissig with anlageTaetig := false, teil1 := true } = .offen := by
  decide

/-- § 2 Abs 1 Z 2: Steht Unions- oder Völkerrecht entgegen, ist die Antwort `nein`; ist das offen, bleibt sie offen. -/
theorem entgegenstehen :
    genehmigungspflicht { beispielDreissig with keinEntgegenstehen := .nein } = .nein ∧
    genehmigungspflicht { beispielDreissig with keinEntgegenstehen := .offen } = .offen := by
  decide

/-- Lit c allein: ein beherrschender Einfluss auf das Unternehmen ohne Stimmrechtsanteil ist pflichtig; ein Einfluss nur
auf Vermögensteile zählt dafür nicht. -/
theorem beherrschend_allein :
    genehmigungspflicht { beispielDreissig with
      arten := [.beherrschenderEinfluss], erwerb := ⟨0, [], [], false⟩, beherrschendAufUnternehmen := .ja } = .ja ∧
    genehmigungspflicht { beispielDreissig with
      arten := [.beherrschenderEinfluss], erwerb := ⟨0, [], [], false⟩, beherrschendAufTeile := .ja } = .nein := by
  decide

/-- Lit d allein: wesentliche Vermögensbestandteile mit beherrschendem Einfluss auf diese Teile. -/
theorem vermoegensbestandteile_allein :
    genehmigungspflicht { beispielDreissig with
      arten := [.vermoegensbestandteile], erwerb := ⟨0, [], [], false⟩, beherrschendAufTeile := .ja } = .ja := by
  decide

/-- Mehrere Arten: 20 Prozent außerhalb von Teil 1 reichen nicht (§ 4 Z 2), der beherrschende Einfluss nach lit c löst
trotzdem aus (§ 1 Z 3 verbindet die Arten mit „oder“). -/
theorem zwei_arten_eine_reicht :
    genehmigungspflicht { beispielDreissig with
      erwerb := ⟨0, [2000], [], false⟩, arten := [.stimmrechte, .beherrschenderEinfluss], beherrschendAufUnternehmen := .ja } = .ja ∧
    genehmigungspflicht { beispielDreissig with erwerb := ⟨0, [2000], [], false⟩, arten := [.stimmrechte] } = .nein := by
  decide

end AustrianLawLean.InvKG.Genehmigungspflicht
