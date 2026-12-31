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
  Anteile an dem Zielunternehmen und zählen im Bestand davor und danach.
* **Kleinstunternehmen (§ 2 Abs 2):** „oder“ zwischen Umsatz und Bilanzsumme wird inklusiv gelesen (eine der beiden
  Grenzen genügt), „unter zwei Millionen“ strikt.
* **Lit a ohne Zusatzbedingung:** § 2 Abs 1 Z 3 nennt Bedingungen nur für § 1 Z 3 lit b, c und d (dort als lit a bis c der
  Ziffer 3). Für den Erwerb des ganzen Unternehmens (lit a) gelten allein Z 1 und Z 2. Gegenlesart: lit a setzt einen
  Erwerb voraus, der genehmigungspflichtig ist (§ 6 Abs 3 Z 1 spricht vom ‚Erwerb des Unternehmens oder der
  Beteiligung‘), oder, am Wortlaut der Z 3, die nur lit b, c und d nennt: ein reiner Erwerb nach lit a erfüllt keinen
  ihrer Unterfälle und ist nicht pflichtig (dann wäre `unternehmen_ohne_zusatzbedingung` `nein`).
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

Übergangsbestimmungen gelesen: § 28 (Verweise), § 29 (Inkrafttreten, Abs 3 bis 5). Keine davon ändert die Schwellen.

## Nicht modelliert

* Anlage 1 (Bereiche): Eingabe, siehe oben.
* § 5 Abs 3 (Vereinbarung über gemeinsame Stimmrechtsausübung gilt als Erreichen; Beendigung einer solchen
  Vereinbarung): nicht eingegeben. Die Antwort gilt deshalb nur für Fälle ohne solche Vereinbarung; bei einer
  Vereinbarung ist sie nicht maßgeblich.
* § 1 Z 2 lit a und b (Staatsbürgerschaft, Sitz): Eingabe `auslaendisch` ersetzt sie.
* § 6 Abs 3 (Zeitpunkt des Antrags), §§ 7 bis 9 (Verfahren, Bescheide, Unbedenklichkeitsbescheinigung): Fristen mit
  Monats- und Arbeitstagen, nicht Teil dieses Moduls.
* § 7 Abs 7 (Durchführungsverbot vor Bescheid oder Fristablauf) und § 8 (amtswegiges Verfahren; Rückabwicklung).
* § 2 Abs 3 (Grundverkehrsgesetze der Länder bleiben unberührt): nur als Hinweis.
* §§ 10 bis 16 (Kooperation in der Europäischen Union; §§ 12 und 13 betreffen auch Direktinvestitionen in Österreich
  und wirken auf den Zeitpunkt der Entscheidung nach §§ 7 und 8): Verfahren, nicht modelliert.
* §§ 17 bis 24 (Daten, Überwachung, Komitee, vertrauliche Informationen): nicht modelliert.
* §§ 25 und 26 (Strafen) und § 27 (Rechtsgeschäfte über genehmigungspflichtige Vorgänge gelten unter der
  aufschiebenden Bedingung der Genehmigung): Rechtsfolgen der Pflicht, nicht modelliert.

## Rechtsprechung

* **OGH 27. 8. 2026, 1 Ob 87/26i** (`ECLI:AT:OGH0002:2026:0010OB00087.26I.0827.000`), Zurückweisungsbeschluss ohne
  Rechtssatz; der OGH hält fest, dass er in Verwaltungsmaterien keine Leitfunktion hat. Zur Frage, ob ein späterer Erwerb
  einen früheren unter der Schwelle genehmigungspflichtig macht: »Den Umstand allein, dass später ein den Schwellenwert
  von 25 % letztlich überschreitender Aktienkaufvertrag abgeschlossen wird, nicht auf eine Genehmigungspflicht eines
  Verpflichtungsgeschäfts zeitlich davor durchschlagen zu lassen, das diesen Schwellenwert nicht erreicht hat, ist nicht
  korrekturbedürftig.« Der spätere Vertrag, mit dem die Schwelle insgesamt überschritten wird, unterliegt der
  Genehmigungspflicht (ebenda). Satz `frueher_vertrag_bleibt_frei`.
* **OLG Wien 30. 3. 2026, 15 R 108/25z** (Berufungsurteil im selben Verfahren): Kauft jemand 20 Prozent und später weitere
  10 Prozent, unterliegt allenfalls allein das zweite Geschäft der Genehmigungspflicht; die schon gehaltenen Anteile,
  auch aus bloßen Verpflichtungsgeschäften, sind mitzuzählen (Punkte 2.1.2 und 2.1.4.3). Nicht als Rechtssatz zitiert.
* Suche (31. 12. 2026): VwGH und VfGH ohne Treffer zum Investitionskontrollgesetz und zu „Direktinvestition“; Justiz zwei
  Treffer (die beiden Entscheidungen oben). Die Materialien (ErläutRV 240 BlgNR 27. GP) sind nicht selbst gelesen.

## Ausgewiesene Sätze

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

/-- Teil 1 ist in jedem Fall strenger: was außerhalb eine Stufe erreicht, erreicht in Teil 1 auch eine. -/
theorem teil1_strenger {vorher zugang : Nat} (h : ueberschreitet false vorher zugang = true) :
    ueberschreitet true vorher zugang = true := by
  simp only [ueberschreitet, List.any_eq_true] at h ⊢
  obtain ⟨s, hs, hp⟩ := h
  exact ⟨s, List.mem_cons_of_mem _ hs, hp⟩

example : ueberschreitet true 2000 1000 = true := teil1_strenger (by decide)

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

/-- Der Erwerb am Zielunternehmen. Alle Anteile in Basispunkten. -/
structure Erwerb where
  /-- Anteile, die die erwerbenden ausländischen Personen vor dem Vorgang schon halten, zusammen (§ 5 Abs 1). -/
  vorbestand : Nat
  /-- § 5 Abs 1: Anteile, die die gemeinsam erwerbenden ausländischen Personen mit diesem Vorgang erwerben. -/
  gemeinsam : List Nat
  /-- § 5 Abs 2: Anteile anderer ausländischer Personen an dem Zielunternehmen mit ihren Wertungen. -/
  andere : List Fremder
  deriving Repr

/-- Die Anteile, die mit dem Vorgang erworben werden. -/
def zugang (e : Erwerb) : Nat := e.gemeinsam.sum

/-- Alle Bestände vor dem Vorgang, die nach den offenen Zurechnungen in Frage kommen: der eigene Bestand, dazu jede
sicher zugerechnete Person und, je nach Entscheidung, jede offene. -/
def moeglicheBestaende (e : Erwerb) : List Nat :=
  e.andere.foldr (fun f l => match f.zugerechnet with
    | .ja => l.map (· + f.bp)
    | .nein => l
    | .offen => l ++ l.map (· + f.bp)) [e.vorbestand]

/-- Die Angaben sind möglich: zusammen höchstens alle Stimmrechte (10 000 Basispunkte). -/
def angabenMoeglich (e : Erwerb) : Bool :=
  decide (e.vorbestand + zugang e + (e.andere.map Fremder.bp).sum ≤ 10000)

/-- Erreichen oder Überschreiten eines Mindestanteils nach §§ 4 und 5: `ja`, wenn der Vorgang bei jeder Entscheidung
der offenen Zurechnungen eine Stufe erreicht; `nein`, wenn bei keiner; sonst `offen`. Unmögliche Angaben: `offen`. -/
def mindestanteilErreicht (teil1 : Bool) (e : Erwerb) : Wertung :=
  if !angabenMoeglich e then .offen
  else if (moeglicheBestaende e).all (fun v => ueberschreitet teil1 v (zugang e)) then .ja
  else if (moeglicheBestaende e).any (fun v => ueberschreitet teil1 v (zugang e)) then .offen
  else .nein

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

/-- Der Beitrag einer Art zum Tatbestand des § 2 Abs 1 Z 3. -/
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
weil die Vorgängerregelung nicht gelesen ist. Danach ergeben feststehende Ausschlüsse (Tätigkeit nicht
in der Anlage, Kleinstunternehmen, keine ausländische Person) `nein`, bevor offene Wertungen gelesen werden. -/
def genehmigungspflicht (f : Fall) : Wertung :=
  if Datum.lt f.datum geltungsbeginn then .offen
  else if !f.anlageTaetig || kleinstunternehmen f.groesse || !f.auslaendisch then .nein
  else und f.keinEntgegenstehen (tatbestand f)

/-! ## Beispiele und Sätze -/

/-- Beispiel: ein ausländischer Erwerber ohne Vorbestand kauft 30 Prozent (3000 Basispunkte) an einem Unternehmen mit 60
Beschäftigten und 10 Millionen Euro Umsatz, nicht in Teil 1 der Anlage. -/
def beispielDreissig : Fall :=
  { anlageTaetig := true, teil1 := false, auslaendisch := true,
    groesse := ⟨60, 1000000000, 500000000⟩, arten := [.stimmrechte],
    erwerb := ⟨0, [3000], []⟩, keinEntgegenstehen := .ja, beherrschendAufUnternehmen := .nein,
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
    mindestanteilErreicht true ⟨0, [999], []⟩ = .nein ∧ mindestanteilErreicht true ⟨0, [1000], []⟩ = .ja := by
  decide

/-- Grenze außerhalb von Teil 1 ohne Vorbestand: 24,99 Prozent nein, 25 Prozent ja. -/
theorem grenze_sonst :
    mindestanteilErreicht false ⟨0, [2499], []⟩ = .nein ∧ mindestanteilErreicht false ⟨0, [2500], []⟩ = .ja := by
  decide

/-- 10 Prozent lösen nur in Teil 1 aus. -/
theorem zehn_prozent_nur_teil1 :
    mindestanteilErreicht true ⟨0, [1000], []⟩ = .ja ∧ mindestanteilErreicht false ⟨0, [1000], []⟩ = .nein := by
  decide

/-- Der Vorbestand zählt: wer 22 Prozent hält und 4 Prozent dazukauft, überschreitet 25 Prozent. -/
theorem vorbestand_zaehlt :
    mindestanteilErreicht false ⟨2200, [400], []⟩ = .ja ∧ mindestanteilErreicht false ⟨0, [400], []⟩ = .nein := by
  decide

/-- Die Stufe 50 Prozent wirkt: von 30 auf 50 Prozent ist pflichtig, von 30 auf 49,99 Prozent nicht. -/
theorem stufe_fuenfzig :
    mindestanteilErreicht false ⟨3000, [2000], []⟩ = .ja ∧ mindestanteilErreicht false ⟨3000, [1999], []⟩ = .nein := by
  decide

/-- Die Stufe 25 Prozent wirkt auch in Teil 1: von 10 auf 25 Prozent ist pflichtig, von 10 auf 24,99 Prozent nicht. -/
theorem stufe_fuenfundzwanzig_teil1 :
    mindestanteilErreicht true ⟨1000, [1500], []⟩ = .ja ∧ mindestanteilErreicht true ⟨1000, [1499], []⟩ = .nein := by
  decide

/-- Lesart: zwischen zwei Stufen wird keine erreicht (30 auf 40 Prozent). -/
theorem zuerwerb_zwischen_stufen : mindestanteilErreicht false ⟨3000, [1000], []⟩ = .nein := by decide

/-- Rechtsprechung (OGH 1 Ob 87/26i, `ECLI:AT:OGH0002:2026:0010OB00087.26I.0827.000`; OLG Wien 15 R 108/25z):
Der frühere Kauf von 20 Prozent bleibt frei, der spätere von weiteren 10 Prozent ist pflichtig. -/
theorem frueher_vertrag_bleibt_frei :
    mindestanteilErreicht false ⟨0, [2000], []⟩ = .nein ∧ mindestanteilErreicht false ⟨2000, [1000], []⟩ = .ja := by
  decide

/-- Zurechnung nach § 5 Abs 2 Z 1: 600 Basispunkte, die eine kontrollierte andere Person schon hält, zählen mit; ein
Kauf von 400 führt dann auf die 10 Prozent von Teil 1. Ohne die Bedingung zählen sie nicht. -/
theorem zurechnung_ja :
    mindestanteilErreicht true ⟨0, [400], [⟨600, .ja, .nein, .nein, .nein⟩]⟩ = .ja ∧
    mindestanteilErreicht true ⟨0, [400], [⟨600, .nein, .nein, .nein, .nein⟩]⟩ = .nein := by
  decide

/-- Eine offene Zurechnung macht die Antwort offen. -/
theorem zurechnung_offen :
    mindestanteilErreicht true ⟨0, [400], [⟨600, .offen, .nein, .nein, .nein⟩]⟩ = .offen := by decide

/-- Eine offene Zurechnung kann in beide Richtungen wirken: Bei 20 Prozent eigenem Bestand und 10 Prozent Zukauf wäre mit
600 zugerechneten Basispunkten die Stufe 25 schon vorher erreicht. -/
theorem zurechnung_offen_nimmt_weg :
    mindestanteilErreicht false ⟨2000, [1000], [⟨600, .offen, .nein, .nein, .nein⟩]⟩ = .offen ∧
    mindestanteilErreicht false ⟨2000, [1000], [⟨600, .ja, .nein, .nein, .nein⟩]⟩ = .nein := by
  decide

/-- Zurechnung nach § 5 Abs 2 Z 4 (Vereinbarung über die gemeinsame Ausübung von Stimmrechten) reicht allein. -/
theorem zurechnung_vereinbarung :
    mindestanteilErreicht true ⟨0, [400], [⟨600, .nein, .nein, .nein, .ja⟩]⟩ = .ja := by decide

/-- Gemeinsamer Erwerb (§ 5 Abs 1): 4 und 6 Prozent zählen ohne weitere Bedingung zusammen. -/
theorem gemeinsamer_erwerb : mindestanteilErreicht true ⟨0, [400, 600], []⟩ = .ja := by decide

/-- Unmögliche Angaben (mehr als alle Stimmrechte) geben keine Antwort. -/
theorem unmoeglich_offen : mindestanteilErreicht false ⟨6000, [4001], []⟩ = .offen := by decide

/-- Kleinstunternehmen: neun Beschäftigte und Umsatz unter zwei Millionen Euro (1 999 999,99 Euro) sind ausgenommen. Liegt
nur die Bilanzsumme unter der Grenze, ist es ebenfalls ausgenommen; liegen beide darüber, nicht. -/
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

/-- Lit a braucht keine Schwelle (Lesart): der Erwerb des ganzen Unternehmens ist bei erfüllten Z 1 und Z 2 pflichtig. -/
theorem unternehmen_ohne_zusatzbedingung :
    genehmigungspflicht { beispielDreissig with arten := [.unternehmen], erwerb := ⟨0, [], []⟩ } = .ja := by
  decide

/-- Lit c allein: ein beherrschender Einfluss auf das Unternehmen ohne Stimmrechtsanteil ist pflichtig; ein Einfluss nur
auf Vermögensteile zählt dafür nicht. -/
theorem beherrschend_allein :
    genehmigungspflicht { beispielDreissig with
      arten := [.beherrschenderEinfluss], erwerb := ⟨0, [], []⟩, beherrschendAufUnternehmen := .ja } = .ja ∧
    genehmigungspflicht { beispielDreissig with
      arten := [.beherrschenderEinfluss], erwerb := ⟨0, [], []⟩, beherrschendAufTeile := .ja } = .nein := by
  decide

/-- Lit d allein: wesentliche Vermögensbestandteile mit beherrschendem Einfluss auf diese Teile. -/
theorem vermoegensbestandteile_allein :
    genehmigungspflicht { beispielDreissig with
      arten := [.vermoegensbestandteile], erwerb := ⟨0, [], []⟩, beherrschendAufTeile := .ja } = .ja := by
  decide

/-- Mehrere Arten: 20 Prozent außerhalb von Teil 1 reichen nicht (§ 4 Z 2), der beherrschende Einfluss nach lit c löst
trotzdem aus (§ 1 Z 3 verbindet die Arten mit „oder“). -/
theorem zwei_arten_eine_reicht :
    genehmigungspflicht { beispielDreissig with
      erwerb := ⟨0, [2000], []⟩, arten := [.stimmrechte, .beherrschenderEinfluss], beherrschendAufUnternehmen := .ja } = .ja ∧
    genehmigungspflicht { beispielDreissig with erwerb := ⟨0, [2000], []⟩, arten := [.stimmrechte] } = .nein := by
  decide

end AustrianLawLean.InvKG.Genehmigungspflicht
