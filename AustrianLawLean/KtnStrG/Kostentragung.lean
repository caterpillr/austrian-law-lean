import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Straßengesetz 2017: Kostentragung für Landesstraßen, Verbindungsstraßen und Unternehmen (§§ 16, 25, 26, 27, 33)

Fassung: RIS, Landesrecht Kärnten, Stichtag 28. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000303. § 16 `LKT40018180`, § 26
`LKT40018183`, § 27 `LKT40018184` und § 33 `LKT40018187` (ab 1. 7. 2023), § 25 `LKT40011359` (ab 10. 3. 2017). Frühere Fassungen
(10. 3. 2017 bis 30. 6. 2023): § 16 `LKT40011350`, § 26 `LKT40011358`, § 27 `LKT40011360`, § 33 `LKT40011367`.
Übergangsrecht (Art. II LGBl. Nr. 44/2023): Anlage 4 `LKT40019959`.
Zitate (RIS, Landesrecht Kärnten):
* **§ 16 Abs 1 Satz 2:** „Die Landesregierung kann mit Bescheid Gemeinden und sonstige Interessenten ausnahmsweise, wenn sie aus dem Bestand der Straße dauernd und in hervorragender Weise besonderen Nutzen ziehen, zur einmaligen angemessenen Beitragsleistung zu den Herstellungskosten verhalten, die insgesamt 30 vH der Gesamtkosten der Herstellung nicht übersteigen darf.“
* **§ 16 Abs 2 Satz 2:** „Kommt über die Höhe des Kostenbeitrags keine Einigung zwischen dem Land und der Gemeinde zu Stande, hat die Gemeinde ein Drittel der Errichtungskosten zu tragen.“
* **§ 16 Abs 4 Satz 2:** „Kommt über die Kostenteilung keine Einigung zwischen dem Land und der Gemeinde zu Stande, haben das Land und die Gemeinde die Kosten jeweils zur Hälfte zu tragen.“
* **§ 16 Abs 5:** „Werden Gehwege und Radwege, sofern es sich nicht um Radverkehrswege handelt, außerhalb des Ortsgebietes auf Verlangen der Gemeinde errichtet, sind die Kosten dafür von der Gemeinde zu tragen.“
* **§ 16 Abs 7 Satz 2:** „Sie tragen die dafür erforderlichen Kosten, sofern keine gesonderten zivilrechtlichen Vereinbarungen mit der Landesstraßenverwaltung getroffen werden.“
* **Art. II Abs 3 LGBl. Nr. 44/2023:** „Zum Zeitpunkt des Inkrafttretens dieses Gesetzes bestehende Kostentragungsschlüssel für Haltestellen (Art. I Z 14, betreffend § 16 Abs. 4) gelten als solche im Sinne dieses Gesetzes.“
* **§ 25 Abs 1 Satz 2:** „Die Gemeinde darf zur Tragung der Kosten der Herstellung und Erhaltung die aufgeschlossenen Liegenschaftsbesitzer und diejenigen, zu deren Benützung die Verbindungsstraße besteht, heranziehen, a) soweit deren Verkehrsbedürfnis das öffentliche Verkehrsinteresse übersteigt und b) dies im Interesse der Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit der Straßenverwaltung gelegen ist.“
* **§ 26 Abs 2:** „sind, einschließlich der damit verbundenen Nebenkosten, zu 50 vH von der Gemeinde, in deren Gebiet sie liegen, zu tragen.“
* **§ 26 Abs 3:** „Mehrkosten, die auf Verlangen einer Gemeinde durch besondere Bauausführung einer Landesstraße entstehen, sind von dieser Gemeinde zu tragen.“
* **§ 26 in der Fassung bis 30. 6. 2023:** „Zu den Mehrkosten darf das Land nach Maßgabe der für den Durchzugsverkehr erzielbaren Vorteile bzw. allfällig ersparter sonstiger Aufwendungen einen Beitrag bis zu höchstens 50 vH der Baukosten einer einfachen Bauausführung leisten.“
* **§ 27 Abs 1 Satz 3:** „Für die Durchführung der gesamten Erhaltungsarbeiten an den Landesstraßen im Ortsgebiet gebührt der Gemeinde die Vergütung in der Höhe der tatsächlich aufgelaufenen Erhaltungskosten, jedoch höchstens in dem Betrag, der sich aus dem durchschnittlichen Aufwand für die anschließenden Strecken der Straße ergibt.“
* **§ 33 Abs 6:** „Unternehmen, die dem öffentlichen Verkehr dienen, sind von der Leistung der Beiträge befreit.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 28. 12. 2026: `LStG Krnt 2017` §§ 16, 25, 26, 27 und 33 je 0 Treffer. Die Rechtsprechung zum
Vorgänger (`LStG Krnt 1991`) wurde nicht gelesen; OGH, VfGH und Entscheidungstexte nicht je Paragraph abgefragt.

## Geltungsbeginn

Jede Funktion nimmt den Tag, nach dem gefragt wird (`stichtag`): vor dem 10. 3. 2017 sagt sie `none`, für §§ 16 und 26 unterscheidet sie die
Fassung bis 30. 6. 2023 von der ab 1. 7. 2023. **Lesart:** Maßgeblich ist der Tag, an dem die Kosten entstehen; eine Übergangsregel für
laufende Vorhaben nennt Art. II LGBl. Nr. 44/2023 nur für die Haltestellen (Abs 3).

**Wortlautfrage (Haltestellen im Ortsgebiet):** § 26 Abs 2 nennt Haltestellen-Fahrflächen unter den Bedürfnissen der Ortsbewohner,
und § 27 Abs 3 legt die Erhaltung solcher Ausgestaltungen der Gemeinde auf. Neben der Hälfte nach § 16 Abs 4 ist daher offen, ob die
Gemeinde die Erhaltung im Ortsgebiet ganz trägt. `haltestelleGemeinde` ist für die Herstellung gemeint.

## Befunde

* **Ohne Einigung zahlt die Gemeinde beim überregionalen Radweg (nicht über Straßen anderer Kategorien) ein Drittel, bei der Herstellung der Haltestelle die Hälfte
  (`radweg_ohne_einigung`, `haltestelle_ohne_einigung`).**
* **Seit 1. Juli 2023 trägt die Gemeinde die Mehrkosten der Ortsbedürfnisse bei Herstellung und Grunderwerb zur Hälfte; vorher hatte sie
  für die Mehrkosten ganz aufzukommen, ohne dass der Text den Grunderwerb eigens nannte (ausgenommen schmale Brückengehsteige)
  (`ortsmehrkosten_vor_2023_ganz`, `ortsmehrkosten_seit_2023_halb`).** Wer die andere Hälfte trägt, sagt § 26 Abs 2 nicht ausdrücklich.

## Nicht modelliert

* § 32 (Verpflichtungen aus besonderen Rechtstiteln bleiben unberührt); § 27 Abs 3 in der Fassung bis 30. 6. 2023 (zweiter Satz:
  Straßenbeleuchtung im Ortsgebiet auf Kosten der Gemeinde).
* § 16 Abs 3 (Beitrag des Landes zu Gemeinderadwegen, „darf“ ohne Höhe), Abs 6 (Wiederinstandsetzung nach Maßgabe des Abs 2), Abs 7
  Satz 3 und 4 (Stand der Technik, Bescheid).
* § 25 Abs 2 (Feststellung und Aufteilung durch den Bürgermeister), Abs 3 (Verweis auf § 22 Abs 3 und 5).
* § 27 Abs 2 (Bauschbetrag), Abs 3 (Erhaltung der Ausgestaltungen); § 33 Abs 3 (Abschlagszahlungen).

Zuordnung der übrigen Stellen:
* @nicht-modelliert 20000303/p16/abs3: Befugnis ohne Höhe
* @nicht-modelliert 20000303/p16/abs6: Verweis auf den Maßstab des Abs 2 ohne eigene Zahl
* @nicht-modelliert 20000303/p25/abs2: Feststellung und Aufteilung nach dem Ermessen des Bürgermeisters
* @nicht-modelliert 20000303/p25/abs3: Verweis auf § 22 Abs 3 und 5
* @nicht-modelliert 20000303/p27/abs2: Festsetzung eines Bauschbetrags aus einer Kostenrechnung
* @nicht-modelliert 20000303/p27/abs3: Erhaltungspflicht ohne Zahl
* @nicht-modelliert 20000303/p33/abs3: angemessene Abschlagszahlungen ohne Maß
* @nicht-modelliert 20000303/p16/abs1/satz1: Grundsatz, dass das Land die Landesstraßen trägt, unbeschadet der §§ 27, 28, 32, 33; ohne eigene Rechnung
* @nicht-modelliert 20000303/p16/abs1/satz3: Entwurfskosten trägt das Land, ohne Zahl
* @nicht-modelliert 20000303/p16/abs2/satz1: Bedingung des Landes für die Herstellung, ohne Betrag
* @nicht-modelliert 20000303/p16/abs2/satz3: Verweis auf das überwiegende Verkehrsinteresse ohne Maß
* @nicht-modelliert 20000303/p16/abs7/satz3: Stand der Technik ohne Maß
* @nicht-modelliert 20000303/p16/abs7/satz4: Befugnis der Straßenbehörde zur Anordnung
* @nicht-modelliert 20000303/p25/abs1/satz1: Grundsatz, dass die Gemeinde trägt, ohne eigene Rechnung
* @nicht-modelliert 20000303/p27/abs1/satz1: Befugnis zur Übertragung nach Anhörung
* @nicht-modelliert 20000303/p27/abs1/satz2: Widerruf der Übertragung bei mangelhafter Arbeit, ohne Zahl
* @nicht-modelliert 20000303/p33/abs2: Ersatz der höheren Erhaltungskosten folgt der Höhe, die nicht bestimmt ist
* @nicht-modelliert 20000303/p26/abs1: das Land trägt nur, was auf den anstoßenden Strecken notwendig wäre; diese Abgrenzung ist Tatfrage, das Modell nimmt die Mehrkosten als Eingabe
-/

-- Modultabelle: §§ 16, 25, 26, 27, 33 Kärntner Straßengesetz 2017 (Beiträge und Kostenteilung zwischen Land, Gemeinde, Anliegern und Unternehmen) | `radweg_ohne_einigung`, `ortsmehrkosten_seit_2023_halb`

namespace AustrianLawLean.KtnStrG.Kostentragung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Inkrafttreten K-StrG 2017. -/
def ab2017 : Datum := ⟨2017, 3, 10⟩
/-- Inkrafttreten der Fassung LGBl. Nr. 44/2023. -/
def abJuli2023 : Datum := ⟨2023, 7, 1⟩

/-- **§ 16 Abs 1 Satz 2:** Darf die Landesregierung Gemeinden und Interessenten zu diesen Beiträgen (in Cent, alle zusammen) verhalten?
    Vorausgesetzt sind ein dauernder und hervorragender besonderer Nutzen, ein Ausnahmefall („ausnahmsweise“), eine angemessene
    Höhe und eine Summe von höchstens 30 vH der Gesamtkosten.
    @key 20000303/p16/abs1/satz2 -/
def beitragSteht16 (stichtag : Datum) (nutzen ausnahmefall angemessen : Wertung) (beitraege : List Nat) (gesamtkosten : Nat) :
    Option Wertung :=
  if Datum.lt stichtag ab2017 then none
  else some (Wertung.und nutzen (Wertung.und ausnahmefall (Wertung.und angemessen
    (Wertung.ofBool (decide (10 * beitraege.sum ≤ 3 * gesamtkosten))))))

/-- **§ 16 Abs 2 Satz 2** (ab 1. 7. 2023): Anteil der Gemeinde an den Errichtungskosten eines überregionalen Radverkehrsweges in Cent.
    Mit Einigung der vereinbarte Betrag, sonst ein Drittel. Davor (`LKT40011350`) trug das Land, soweit sich niemand verpflichtete.
    Verläuft die Trasse über Straßen anderer Kategorien (Satz 3), richtet sich die Kostentragung nach dem überwiegenden
    Verkehrsinteresse: `none`.
    @key 20000303/p16/abs2/satz2 -/
def radwegGemeinde (stichtag : Datum) (andereStrassenkategorie : Bool) (einigung : Option Rat) (errichtungskosten : Rat) : Option Rat :=
  if Datum.lt stichtag ab2017 || (!Datum.lt stichtag abJuli2023 && andereStrassenkategorie) then none
  else some (match einigung with
    | some vereinbart => vereinbart
    | none => if Datum.lt stichtag abJuli2023 then 0 else errichtungskosten / 3)

/-- **§ 16 Abs 4** mit **Art. II Abs 3 LGBl. Nr. 44/2023:** Anteil der Gemeinde an den Kosten von Haltestellenflächen auf
    Landesstraßen. `schluessel` ist eine Einigung oder ein am 1. 7. 2023 bestehender Schlüssel (Anteil der Gemeinde in Cent); ohne
    ihn die Hälfte (gemeint für die Herstellung, siehe Wortlautfrage im Kopf). Vor dem 1. 7. 2023 regelt § 16 die Haltestellen nicht (`none`).
    @key 20000303/p16/abs4 -/
def haltestelleGemeinde (stichtag : Datum) (schluessel : Option Rat) (kosten : Rat) : Option Rat :=
  if Datum.lt stichtag abJuli2023 then none
  else some (schluessel.getD (kosten / 2))

/-- **§ 16 Abs 5:** Trägt die Gemeinde die Kosten eines Gehwegs oder Radwegs, der auf ihr Verlangen außerhalb des Ortsgebiets
    errichtet wird? Für Radverkehrswege, innerhalb des Ortsgebiets und ohne Verlangen sagt Abs 5 nichts (`offen`). Der Absatz gilt ab
    1. 7. 2023.
    @key 20000303/p16/abs5 -/
def gehwegZahltGemeinde (stichtag : Datum) (radverkehrsweg imOrtsgebiet aufVerlangen : Bool) : Option Wertung :=
  if Datum.lt stichtag abJuli2023 then none
  else some (if !radverkehrsweg && !imOrtsgebiet && aufVerlangen then .ja else .offen)

/-- Wer die Erhaltung des Teilstücks eines überregionalen Radwegs im Gemeindegebiet bezahlt. Die Pflicht zur Erhaltung bleibt bei der
    Gemeinde (§ 16 Abs 7 Satz 1); die Wiederinstandsetzung nach Abs 6 ist hier nicht erfasst. -/
inductive Erhaltungskosten where
  | gemeinde
  /-- Eine zivilrechtliche Vereinbarung mit der Landesstraßenverwaltung geht vor; ihr Inhalt entscheidet. -/
  | nachVereinbarung
  deriving DecidableEq, Repr

/-- **§ 16 Abs 7 Satz 2** (ab 1. 7. 2023) und **§ 16 Abs 3 alt** (`LKT40011350`, dort ohne Vorbehalt der Vereinbarung).
    @key 20000303/p16/abs7/satz1-2 -/
def radwegErhaltung (stichtag : Datum) (vereinbarung : Bool) : Option Erhaltungskosten :=
  if Datum.lt stichtag ab2017 then none
  else some (if !Datum.lt stichtag abJuli2023 && vereinbarung then .nachVereinbarung else .gemeinde)

/-- **§ 25 Abs 1 Satz 2:** Darf die Gemeinde Anlieger und Benützer zu den Kosten einer Verbindungsstraße heranziehen? Beide Voraussetzungen
    (lit a und b) sind nötig.
    @key 20000303/p25/abs1/satz2
    @key 20000303/p25/abs1/lita
    @key 20000303/p25/abs1/litb -/
def anliegerHeranziehbar (stichtag : Datum) (bedarfUebersteigtOeffentlichen wirtschaftlich : Wertung) : Option Wertung :=
  if Datum.lt stichtag ab2017 then none
  else some (Wertung.und bedarfUebersteigtOeffentlichen wirtschaftlich)

/-- **§ 26 Abs 2** (ab 1. 7. 2023): Anteil der Gemeinde an den Mehrkosten der Herstellung und des Grunderwerbes durch die besonderen
    Erfordernisse der Ortsbewohner einschließlich Nebenkosten (nicht der Erhaltung): die Hälfte. Die alte Fassung nimmt Gehsteige auf
    Brücken bis 1,5 m Breite aus (`schmalerBrueckengehsteig`, dann `none`). Davor (`LKT40011358`) hatte die Gemeinde für sie ganz aufzukommen (den Grunderwerb nennt jene Fassung nicht eigens); ein Beitrag
    des Landes war Ermessen
    (`landesbeitragAlt`).
    @key 20000303/p26/abs2 -/
def ortsMehrkostenGemeinde (stichtag : Datum) (schmalerBrueckengehsteig : Bool) (mehrkosten : Rat) : Option Rat :=
  if Datum.lt stichtag ab2017 || (Datum.lt stichtag abJuli2023 && schmalerBrueckengehsteig) then none
  else some (if Datum.lt stichtag abJuli2023 then mehrkosten else mehrkosten / 2)

/-- **§ 26 Fassung bis 30. 6. 2023, letzter Satz:** Durfte das Land diesen Beitrag zu den Mehrkosten leisten? Höchstens die Hälfte der
    Baukosten einer einfachen Bauausführung. Ab 1. 7. 2023 gibt es die Regel nicht mehr (`none`). -/
def landesbeitragAlt (stichtag : Datum) (beitrag baukostenEinfach : Nat) : Option Bool :=
  if Datum.lt stichtag ab2017 || !Datum.lt stichtag abJuli2023 then none
  else some (decide (2 * beitrag ≤ baukostenEinfach))

/-- **§ 26 Abs 3:** Mehrkosten durch eine besondere Bauausführung einer Landesstraße auf Verlangen einer Gemeinde trägt diese
    ganz. Außen `none` vor dem 1. 7. 2023; innen `none`, wenn § 26 Abs 3 nicht entscheidet (kein Verlangen, keine oder eine offene
    besondere Bauausführung).
    @key 20000303/p26/abs3 -/
def sonderausfuehrungGemeinde (stichtag : Datum) (aufVerlangen : Bool) (besondereAusfuehrung : Wertung) (mehrkosten : Rat) :
    Option (Option Rat) :=
  if Datum.lt stichtag abJuli2023 then none
  else some (if aufVerlangen && besondereAusfuehrung = .ja then some mehrkosten else none)

/-- **§ 26 Abs 4** (ab 1. 7. 2023): Anteil des Landes (der Landesstraßenverwaltung) an den Errichtungskosten einer Straßenbeleuchtung auf
    Landesstraßen: die Hälfte, wenn die Errichtung aufgrund der Verkehrssicherheit bei Ortseinfahrten und Querungen aus besonderem
    Interesse der Verwaltung erforderlich ist, sonst nichts; bei offener Wertung `none`. Betrieb und Erhaltung trägt die Gemeinde.
    @key 20000303/p26/abs4 -/
def beleuchtungLand (stichtag : Datum) (besonderesInteresse : Wertung) (errichtungskosten : Rat) : Option Rat :=
  if Datum.lt stichtag abJuli2023 then none
  else match besonderesInteresse with
    | .ja => some (errichtungskosten / 2)
    | .nein => some 0
    | .offen => none

/-- **§ 27 Abs 1 Satz 3:** Vergütung an die Gemeinde für die gesamte Erhaltung: die tatsächlichen Kosten, höchstens der Durchschnitt der
    anschließenden Strecken (beides in Cent).
    @key 20000303/p27/abs1/satz3 -/
def erhaltungsVerguetung (stichtag : Datum) (tatsaechlich durchschnitt : Nat) : Option Nat :=
  if Datum.lt stichtag ab2017 then none else some (Nat.min tatsaechlich durchschnitt)

/-- Zeitpunkt, bis zu dem ein Unternehmen Mehrkosten nach § 33 spätestens vergüten muss. -/
inductive Faellig where
  /-- § 33 Abs 1: spätestens bei Beginn der Benützung. -/
  | beiBeginn
  /-- § 33 Abs 4: spätestens nach Beendigung der besonderen Benützung. -/
  | nachEnde
  /-- § 33 Abs 6: befreit. -/
  | befreit
  /-- § 33 Abs 4: keine erhebliche Steigerung der Erhaltungskosten. -/
  | keinBeitrag
  deriving DecidableEq, Repr

/-- **§ 33 Abs 1 und 6:** Herstellungsmehrkosten wegen der besonderen Benützung durch ein Unternehmen (die Straße muss deshalb
    kostspieliger hergestellt werden).
    @key 20000303/p33/abs1
    @key 20000303/p33/abs6 -/
def herstellungsBeitrag (stichtag : Datum) (oeffentlicherVerkehr : Bool) : Option Faellig :=
  if Datum.lt stichtag ab2017 then none
  else some (if oeffentlicherVerkehr then .befreit else .beiBeginn)

/-- **§ 33 Abs 4 und 6:** Mehrkosten aus der (auch nur zeitweisen) Benützung einer bestehenden Straße: nur bei erheblicher Steigerung
    der Erhaltungskosten.
    @key 20000303/p33/abs4 -/
def benuetzungsBeitrag (stichtag : Datum) (oeffentlicherVerkehr : Bool) (erheblich : Wertung) : Option (Option Faellig) :=
  if Datum.lt stichtag ab2017 then none
  else some (if oeffentlicherVerkehr then some .befreit else match erheblich with
    | .ja => some .nachEnde
    | .nein => some .keinBeitrag
    | .offen => none)

/-- Wer über die Leistungspflicht entscheidet, wenn der Beitrag verweigert wird. -/
inductive Behoerde where
  | landesregierung
  | buergermeister
  deriving DecidableEq, Repr

/-- Straßengruppen, die § 33 Abs 5 unterscheidet. -/
inductive Gruppe where
  | landesstrasse
  | eisenbahnzufahrt
  | gemeindestrasse
  | verbindungsstrasse
  deriving DecidableEq, Repr

/-- **§ 33 Abs 5** (die Fassung bis 30. 6. 2023 nannte auch Bezirksstraßen, hier nicht geführt): Bei Landesstraßen und Eisenbahnzufahrtsstraßen die Landesregierung, bei Gemeinde- und
    Verbindungsstraßen der Bürgermeister.
    @key 20000303/p33/abs5 -/
def zustaendig33 (stichtag : Datum) (g : Gruppe) : Option Behoerde :=
  if Datum.lt stichtag ab2017 then none
  else some (match g with
    | .landesstrasse | .eisenbahnzufahrt => .landesregierung
    | .gemeindestrasse | .verbindungsstrasse => .buergermeister)

example : zustaendig33 ⟨2026, 6, 1⟩ .landesstrasse = some .landesregierung := by decide
example : zustaendig33 ⟨2026, 6, 1⟩ .eisenbahnzufahrt = some .landesregierung := by decide
example : zustaendig33 ⟨2026, 6, 1⟩ .gemeindestrasse = some .buergermeister := by decide
example : zustaendig33 ⟨2026, 6, 1⟩ .verbindungsstrasse = some .buergermeister := by decide
example : zustaendig33 ⟨2016, 6, 1⟩ .landesstrasse = none := by decide

/-! ## Sätze -/

/-- **Ausgewiesen:** Ohne Einigung trägt die Gemeinde am 1. 6. 2026 ein Drittel der Errichtungskosten eines Radverkehrswegs ohne andere Straßenkategorien. -/
theorem radweg_ohne_einigung (k : Rat) :
    radwegGemeinde ⟨2026, 6, 1⟩ false none k = some (k / 3) := by
  have h1 : Datum.lt ⟨2026, 6, 1⟩ ab2017 = false := by decide
  have h2 : Datum.lt ⟨2026, 6, 1⟩ abJuli2023 = false := by decide
  simp [radwegGemeinde, h1, h2]

/-- **Ausgewiesen:** Ohne Einigung und ohne alten Schlüssel trägt die Gemeinde am 1. 6. 2026 die Hälfte der Haltestellenfläche. -/
theorem haltestelle_ohne_einigung (k : Rat) :
    haltestelleGemeinde ⟨2026, 6, 1⟩ none k = some (k / 2) := by
  have h : Datum.lt ⟨2026, 6, 1⟩ abJuli2023 = false := by decide
  simp [haltestelleGemeinde, h]

/-- **Art. II Abs 3:** Ein bestehender Schlüssel geht der Hälfteregel vor. -/
theorem alter_schluessel_geht_vor (s k : Rat) :
    haltestelleGemeinde ⟨2026, 6, 1⟩ (some s) k = some s := by
  have h : Datum.lt ⟨2026, 6, 1⟩ abJuli2023 = false := by decide
  simp [haltestelleGemeinde, h]

/-- Die Gemeinde zahlt die Mehrkosten der Ortsbedürfnisse am 1. 7. 2023 zur Hälfte. -/
theorem ortsmehrkosten_seit_2023_halb (m : Rat) :
    ortsMehrkostenGemeinde ⟨2023, 7, 1⟩ false m = some (m / 2) := by
  have h1 : Datum.lt ⟨2023, 7, 1⟩ ab2017 = false := by decide
  have h2 : Datum.lt ⟨2023, 7, 1⟩ abJuli2023 = false := by decide
  simp [ortsMehrkostenGemeinde, h1, h2]

/-- Am 30. 6. 2023 hatte die Gemeinde für sie noch ganz aufzukommen. -/
theorem ortsmehrkosten_vor_2023_ganz (m : Rat) :
    ortsMehrkostenGemeinde ⟨2023, 6, 30⟩ false m = some m := by
  have h1 : Datum.lt ⟨2023, 6, 30⟩ ab2017 = false := by decide
  have h2 : Datum.lt ⟨2023, 6, 30⟩ abJuli2023 = true := by decide
  simp [ortsMehrkostenGemeinde, h1, h2]

/-- Für jede Liste von Beiträgen über 30 vH der Gesamtkosten steht § 16 Abs 1 entgegen, auch wenn alles andere feststeht. -/
theorem beitrag_ueber_deckel (stichtag : Datum) (nutzen ausnahmefall angemessen : Wertung) (b : List Nat) (g : Nat)
    (ht : Datum.lt stichtag ab2017 = false) (h : 3 * g < 10 * b.sum) :
    beitragSteht16 stichtag nutzen ausnahmefall angemessen b g = some .nein := by
  have hn : decide (10 * b.sum ≤ 3 * g) = false := by simp; omega
  cases nutzen <;> cases ausnahmefall <;> cases angemessen <;> simp [beitragSteht16, ht, hn, Wertung.und, Wertung.ofBool]

/-- Anwendung: zwei Beiträge von zusammen 31 vH. -/
example : beitragSteht16 ⟨2026, 6, 1⟩ .ja .ja .ja [2_000, 1_100] 10_000 = some .nein :=
  beitrag_ueber_deckel _ _ _ _ _ _ (by decide) (by decide)

/-- Genau 30 vH sind noch zulässig. -/
example : beitragSteht16 ⟨2026, 6, 1⟩ .ja .ja .ja [2_000, 1_000] 10_000 = some .ja := by decide
/-- Nutzen und Deckel allein genügen nicht: Offene Angemessenheit oder fehlender Ausnahmefall. -/
example : beitragSteht16 ⟨2026, 6, 1⟩ .ja .ja .offen [2_000] 10_000 = some .offen := by decide
example : beitragSteht16 ⟨2026, 6, 1⟩ .ja .nein .ja [2_000] 10_000 = some .nein := by decide
example : beitragSteht16 ⟨2026, 6, 1⟩ .offen .ja .ja [2_000] 10_000 = some .offen := by decide
example : beitragSteht16 ⟨2026, 6, 1⟩ .nein .ja .ja [] 10_000 = some .nein := by decide
example : beitragSteht16 ⟨2017, 3, 9⟩ .ja .ja .ja [] 10_000 = none := by decide

/-- Die Erhaltungsvergütung übersteigt nie den Durchschnitt und nie die tatsächlichen Kosten. -/
theorem ktnstrg_verguetung_gedeckelt (stichtag : Datum) (t d v : Nat) (h : erhaltungsVerguetung stichtag t d = some v) : v ≤ t ∧ v ≤ d := by
  unfold erhaltungsVerguetung at h
  split at h
  · simp at h
  · cases h
    exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

example : erhaltungsVerguetung ⟨2026, 6, 1⟩ 900 700 = some 700 := by decide
example : erhaltungsVerguetung ⟨2026, 6, 1⟩ 500 700 = some 500 := by decide
example : erhaltungsVerguetung ⟨2016, 6, 1⟩ 500 700 = none := by decide

/-- Anwendung des Deckels auf einen Fall. -/
example : (700 : Nat) ≤ 900 ∧ (700 : Nat) ≤ 700 := ktnstrg_verguetung_gedeckelt ⟨2026, 6, 1⟩ 900 700 700 (by decide)

/-! ## Beispiele -/

example : radwegGemeinde ⟨2026, 6, 1⟩ false none 90 = some 30 := by decide +kernel
example : radwegGemeinde ⟨2026, 6, 1⟩ false (some 10) 90 = some 10 := by decide
example : radwegGemeinde ⟨2023, 6, 30⟩ false none 90 = some 0 := by decide
example : radwegGemeinde ⟨2026, 6, 1⟩ true none 90 = none := by decide +kernel
example : radwegGemeinde ⟨2016, 1, 1⟩ false none 90 = none := by decide
example : haltestelleGemeinde ⟨2023, 7, 1⟩ none 90 = some 45 := by decide +kernel
example : haltestelleGemeinde ⟨2023, 6, 30⟩ none 90 = none := by decide
example : gehwegZahltGemeinde ⟨2026, 6, 1⟩ false false true = some .ja := by decide
/-- Radverkehrsweg, Ortsgebiet oder fehlendes Verlangen: Abs 5 entscheidet nichts. -/
example : gehwegZahltGemeinde ⟨2026, 6, 1⟩ true false true = some .offen := by decide
example : gehwegZahltGemeinde ⟨2026, 6, 1⟩ false true true = some .offen := by decide
example : gehwegZahltGemeinde ⟨2026, 6, 1⟩ false false false = some .offen := by decide
example : gehwegZahltGemeinde ⟨2023, 7, 1⟩ false false true = some .ja := by decide
example : gehwegZahltGemeinde ⟨2022, 6, 1⟩ false false true = none := by decide
example : radwegErhaltung ⟨2026, 6, 1⟩ true = some .nachVereinbarung := by decide
example : radwegErhaltung ⟨2026, 6, 1⟩ false = some .gemeinde := by decide
example : radwegErhaltung ⟨2022, 6, 1⟩ true = some .gemeinde := by decide
example : radwegErhaltung ⟨2016, 6, 1⟩ true = none := by decide
example : anliegerHeranziehbar ⟨2026, 6, 1⟩ .ja .ja = some .ja := by decide
example : anliegerHeranziehbar ⟨2026, 6, 1⟩ .ja .nein = some .nein := by decide
example : anliegerHeranziehbar ⟨2026, 6, 1⟩ .nein .offen = some .nein := by decide
example : anliegerHeranziehbar ⟨2017, 3, 9⟩ .ja .ja = none := by decide
example : ortsMehrkostenGemeinde ⟨2017, 3, 9⟩ false 100 = none := by decide
example : ortsMehrkostenGemeinde ⟨2023, 6, 30⟩ true 100 = none := by decide
example : landesbeitragAlt ⟨2023, 6, 30⟩ 50 100 = some true := by decide
example : landesbeitragAlt ⟨2023, 6, 30⟩ 51 100 = some false := by decide
example : landesbeitragAlt ⟨2023, 7, 1⟩ 50 100 = none := by decide
example : sonderausfuehrungGemeinde ⟨2026, 6, 1⟩ true .ja 100 = some (some 100) := by decide
example : sonderausfuehrungGemeinde ⟨2026, 6, 1⟩ false .ja 100 = some none := by decide
example : sonderausfuehrungGemeinde ⟨2026, 6, 1⟩ true .offen 100 = some none := by decide
example : sonderausfuehrungGemeinde ⟨2023, 7, 1⟩ true .ja 100 = some (some 100) := by decide
example : sonderausfuehrungGemeinde ⟨2023, 6, 30⟩ true .ja 100 = none := by decide
example : beleuchtungLand ⟨2026, 6, 1⟩ .ja 100 = some 50 := by decide +kernel
example : beleuchtungLand ⟨2026, 6, 1⟩ .nein 100 = some 0 := by decide
example : beleuchtungLand ⟨2026, 6, 1⟩ .offen 100 = none := by decide
example : beleuchtungLand ⟨2023, 6, 30⟩ .ja 100 = none := by decide
example : herstellungsBeitrag ⟨2026, 6, 1⟩ false = some .beiBeginn := by decide
example : herstellungsBeitrag ⟨2026, 6, 1⟩ true = some .befreit := by decide
example : herstellungsBeitrag ⟨2016, 6, 1⟩ true = none := by decide
example : benuetzungsBeitrag ⟨2026, 6, 1⟩ false .ja = some (some .nachEnde) := by decide
example : benuetzungsBeitrag ⟨2026, 6, 1⟩ false .nein = some (some .keinBeitrag) := by decide
example : benuetzungsBeitrag ⟨2026, 6, 1⟩ false .offen = some none := by decide
example : benuetzungsBeitrag ⟨2026, 6, 1⟩ true .nein = some (some .befreit) := by decide
example : benuetzungsBeitrag ⟨2016, 6, 1⟩ true .nein = none := by decide

end AustrianLawLean.KtnStrG.Kostentragung
