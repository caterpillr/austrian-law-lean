import AustrianLawLean.JN.Geltung
import AustrianLawLean.JN.Handelssachen
import AustrianLawLean.MRG.Uebergang1997

/-!
# Übergangsartikel der JN ab 1997 und § 16 aus BGBl. Nr. 20/1949

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): Art. 32 (`NOR12160346`), Art. 96 (`NOR40021756`),
Art. 31 (`NOR40046897`), Art. 32 § 3 (`NOR40047042`), Art. 16 (`NOR40057871`), Art. 32 (`NOR40071238`), Art. 16 (`NOR40106052`), Art. 18 § 1 (`NOR40109631`),
Art. 18 § 4 (`NOR40109632`), Art. 79 (`NOR40112861`), Art. 39 (`NOR40125462`), Art. 9 (`NOR40137600`), Art. 114 (`NOR40202971`), Art. 115 (`NOR40202972`),
Art. 5 (`NOR40216585`), Art. 12 (`NOR40229290`), § 16 (`NOR12160151`).
Art. 32 BGBl. I Nr. 140/1997 und Nr. 120/2005, Art. 96 BGBl. I Nr. 98/2001, Art. 31 und Art. 32 § 3 BGBl. I Nr. 112/2003, Art. 16 BGBl. I Nr. 128/2004 und
Nr. 52/2009, Art. 18 BGBl. I Nr. 75/2009, Art. 79 BGBl. I Nr. 135/2009, Art. 39 BGBl. I Nr. 111/2010, Art. 9 BGBl. I Nr. 35/2012, Art. 114 und 115 BGBl. I
Nr. 32/2018, Art. 5 BGBl. I Nr. 61/2019, Art. 12 BGBl. I Nr. 148/2020, § 16 aus BGBl. Nr. 20/1949.

Zitate (nur die hier gerechneten Sätze, die übrigen stehen bei den Modulen, die sie rechnen):
* **Art. XXXII BGBl. I Nr. 140/1997:**
  * Art. XXXII Z 14 Satz 1: „Die Art. II Z 1 bis 3 (§§ 13, 14, 14a, 14b und 16 AußStrG), VI Z 9 lit. b und c (§ 49 Abs. 2 Z 1 und 1a JN), VII Z 34 und 36 bis 42 (§§ 500, 502, 505 bis 508a ZPO), 43 lit. b (§ 510 Abs. 3 dritter Satz ZPO) und 46 bis 48 (§§ 521a, 527 und 528 ZPO), VIII Z 5 (§ 371 EO), XII Z 1 bis 4 (§§ 125 bis 127 und 129 GBG 1955), XXI (§ 26 WEG 1975), XXII (§ 22 WGG), XXIV Z 2 (§ 37 MRG), XXVI Z 4 lit. a (§ 44 Abs. 1 ASGG – soweit sich dieser auf den § 508 ZPO bezieht), 5 bis 7 (§§ 45, 46 und 47 ASGG), XXVII Z 1 (§ 15 Abs. 3 UVG 1985) und XXIX (§ 25 HeizKG) sind anzuwenden, wenn das Datum der Entscheidung der zweiten Instanz nach dem 31. Dezember 1997 liegt.“
* **Art. 9 Abs 1 BGBl. I Nr. 35/2012:** „Art. 8 (Änderung der Jurisdiktionsnorm) tritt mit 1. Jänner 2013 mit der Maßgabe in Kraft, dass sich die Betragshöhe danach richtet, ob die Klage oder der verfahrenseinleitende Antrag in dem jeweiligen in Z 1, 2 oder 3 genannten Zeitraum bei Gericht angebracht wird.“
  * Art. 9 Abs 2: „Die Gerichtstagsverordnung, BGBl. Nr. 174/1986, zuletzt geändert durch Verordnung BGBl. Nr. 757/1993, wird aufgehoben; sie tritt mit Ablauf des 30. September 2012 außer Kraft.“
* **Art. 32 Abs 2 BGBl. I Nr. 120/2005:**
  * Art. 32 Abs 2 Satz 1: „§ 51 und § 87a JN in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, sind auf Klagen anzuwenden, die nach In-Kraft-Treten dieses Bundesgesetzes bei Gericht eingebracht werden.“
  * Art. 32 Abs 2 Satz 2: „Für Unternehmer wird der Gerichtsstand des Erfüllungsortes gemäß § 88 Abs. 2 JN in der Fassung des Handelsrechts-Änderungsgesetzes, BGBl. I Nr. 120/2005, begründet, wenn die Faktura nach In-Kraft-Treten des Handelsrechts-Änderungsgesetzes angenommen wurde.“
* **Art. 31 BGBl. I Nr. 112/2003:**
  * Art. 31 Satz 1: „Mit Rücksicht auf dieses Bundesgesetz dürfen bereits von dem seiner Kundmachung folgenden Tag an Verordnungen erlassen sowie sonstige organisatorische und personelle Maßnahmen getroffen werden.“
  * Art. 31 Satz 2: „Die Verordnungen dürfen frühestens mit dem 1. Jänner 2005 in Wirksamkeit gesetzt werden.“
* **Art. 18 § 4 BGBl. I Nr. 75/2009:** „Auf vor dem Inkrafttreten dieses Bundesgesetzes geschlossene Ehepakte sind die bisher geltenden Bestimmungen weiter anzuwenden.“
* **§ 16 (BGBl. Nr. 20/1949):**
  * § 16 Abs 1: „Die wegen Rechtsverletzungen nach den Bestimmungen des Gesetzes vom 12. Juli 1872, R. G. Bl. Nr. 112, bereits anhängigen Verfahren sind nach seinen Vorschriften zu Ende zu führen.“
  * § 16 Abs 2: „Auf Rechtsverletzungen nach den Bestimmungen des Gesetzes vom 12. Juli 1872, R. G. Bl. Nr. 112, die vor dem Wirksamkeitsbeginn dieses Gesetzes begangen wurden, wegen deren aber ein Verfahren noch nicht anhängig ist, finden die Bestimmungen dieses Bundesgesetzes Anwendung.“
  * § 16 Abs 3: „An Stelle der in anderen Gesetzen enthaltenen Hinweise auf das Gesetz vom 12. Juli 1872, R. G. Bl. Nr. 112, treten die entsprechenden Bestimmungen dieses Bundesgesetzes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Seit wann.** Das Handelsrechts-Änderungsgesetz trat mit
1. Jänner 2007 in Kraft (Art. XXXI). BGBl. I Nr. 75/2009 führt das RIS mit 1. Jänner 2010. § 16 gehört zu BGBl. Nr. 20/1949 (Amtshaftungsgesetz), in
Kraft 1. Februar 1949.

## Rechtsprechung

Nicht abgefragt: Unter einer Norm der JN führt das RIS keine dieser Übergangsbestimmungen; Ausnahme ‚JN §16‘ (0 Treffer). VwGH und VfGH: nicht abgefragt.

## Spannungen

**Wortlautfragen:** ‚Nach In-Kraft-Treten‘ (Art. 32 Abs 2) wird als ab dem 1. Jänner 2007 gelesen, wie ‚nach dem 31. Dezember 2006‘ in Abs 1.

## Befunde

Die Stufen 20 000 und 25 000 Euro des Art. 8 Z 2 und 3 BGBl. I Nr. 35/2012 gelten nie: BGBl. I Nr. 78/2014 ließ sie entfallen und setzte für Klagen
nach dem 31. Dezember 2014 weiter 15 000 Euro fest. Art. 9 Abs 1 steht unverändert im RIS.

## Annahmen

Ein Tag der Klage, Entscheidung, Faktura oder Verfügung ist ein Kalendertag; Postlauf und Zustellung sind nicht Teil der Stichtage.

## Nicht modelliert

* @nicht-modelliert 10001697/art32@NOR12160346/t1/satz1: Anmerkung des RIS zu Inkraft- und Außerkrafttreten sowie Übergangsrecht anderer Artikel der Sammelnovelle.
* @nicht-modelliert 10001697/art32@NOR12160346/z8/satz2: Anmerkung des RIS zu anderen Artikeln der Sammelnovelle.
* @nicht-modelliert 10001697/art32@NOR12160346/z14/satz2: Anmerkung des RIS zu anderen Artikeln der Sammelnovelle.
* @nicht-modelliert 10001697/art32@NOR40071238/t1/satz1: Einleitung ‚Soweit … keine besonderen Regelungen getroffen werden‘ mit RIS-Anmerkung zu Abs 1 (ABGB).
* Inkrafttreten des § 115 und weiter zuständige Gerichte (Art. 5 BGBl. I Nr. 61/2019): gerechnet in `JN.Kraftloserklaerung`.
* @nicht-modelliert 10001697/art96/z1/satz1: Allgemeines Inkrafttreten mit 1. Jänner 2002; für die JN ist Z 13 der Stichtag, gerechnet in `JN.Streitwert`.
* @nicht-modelliert 10001697/art96/z1/satz2: Anmerkung des RIS zu anderen Rechtsvorschriften.
* @nicht-modelliert 10001697/art96/z13/satz2: Anmerkung des RIS zu anderen Rechtsvorschriften.
* @nicht-modelliert 10001697/art16@NOR40057871/abs1: Inkrafttreten mit 1. Jänner 2005; für die JN ist Abs 2 der Stichtag nach dem Einlangen.
* @nicht-modelliert 10001697/art16@NOR40057871/abs2/satz2: Anmerkung des RIS zu anderen Rechtsvorschriften.
* @nicht-modelliert 10001697/art16@NOR40057871/abs6: Vollziehungsklausel.
* @nicht-modelliert 10001697/art16@NOR40106052/abs1/satz1: Inkrafttreten mit 1. Juli 2009; für die JN ist Abs 5 der Stichtag nach dem Anbringen.
* @nicht-modelliert 10001697/art16@NOR40106052/abs1/satz2: Anmerkung des RIS zu anderen Rechtsvorschriften.
* @nicht-modelliert 10001697/art16@NOR40106052/abs5/satz2: Anmerkung des RIS zu anderen Rechtsvorschriften.
* @nicht-modelliert 10001697/art18p1/t1: sprachliche Gleichbehandlung, keine Rechenregel.
* @nicht-modelliert 10001697/art39/abs1/satz1: Inkrafttreten mit 1. Mai 2011 ‚soweit im Folgenden nichts anderes angeordnet ist‘; für § 8a ordnet Abs 8 die Anwendung nach der Entscheidung erster Instanz an.
* @nicht-modelliert 10001697/art39/abs1/satz2: Anmerkung des RIS zu anderen Rechtsvorschriften.
* @nicht-modelliert 10001697/art39/abs8/satz2: Anmerkung des RIS zu anderen Rechtsvorschriften.
* @nicht-modelliert 10001697/art79/abs2/satz1: Übergangsregel für Strafbestimmungen anderer Gesetze, nicht für die JN.
* @nicht-modelliert 10001697/art79/abs2/satz2: Übergangsregel für Strafverfahren, nicht für die JN.
* @nicht-modelliert 10001697/art9/abs2: Aufhebung der Gerichtstagsverordnung, eine andere Vorschrift.
* @nicht-modelliert 10001697/art115/abs1/satz1: Umsetzungshinweis zur Datenschutz-Grundverordnung.
* @nicht-modelliert 10001697/art115/abs1/satz2: Anmerkung des RIS zu anderen Rechtsvorschriften.
* @nicht-modelliert 10001697/art12@NOR40229290/t1: Notifikationshinweis nach der Richtlinie (EU) 2015/1535.
* @nicht-modelliert 10001697/p16@NOR12160151/abs3: Ersatz alter Verweise in anderen Gesetzen; welche Bestimmung des Amtshaftungsgesetzes einem alten Hinweis entspricht, regelt der Text nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Übergangsartikel der JN und § 16 (BGBl. Nr. 20/1949) | `jnArt32_wgn1997_zwei_anker`, `jnArt9_stufen_entfallen`, `jnArt32_haraeg_und_handelssachen`, `jnPar16_syndikat`

namespace AustrianLawLean.JN.Uebergangsartikel

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.ABGB.UebergangAnknuepfung (Anwendung)

/-! ## BGBl. I Nr. 140/1997: zwei Anker -/

/-- Die JN-Bestimmungen der WGN 1997, nach dem Anker ihrer Übergangsregel. -/
inductive Wgn1997Bestimmung where
  /-- §§ 7a, 27a, 28, 29, 32, 42 bis 44, 49 Abs 1, 51, 52, 56, 104: nach Klage oder verfahrenseinleitendem Antrag (Z 8). -/
  | nachKlage
  /-- § 49 Abs 2 Z 1 und 1a: nach der Entscheidung zweiter Instanz (Z 14). -/
  | par49Abs2Z1Und1a
  deriving DecidableEq, Repr

/-- Art. XXXII Z 8 und Z 14: Ist die neue Fassung anzuwenden? Der Klagetag zählt für die erste Gruppe, die Entscheidung zweiter Instanz für
§ 49 Abs 2 Z 1 und 1a.
@key 10001697/art32@NOR12160346/z14/satz1 -/
def wgn1997Anwendbar (b : Wgn1997Bestimmung) (klageAm entscheidungZweiteInstanz : Datum) : Bool :=
  match b with
  | .nachKlage => Geltung.angebrachtNachWgn1997 klageAm
  | .par49Abs2Z1Und1a => AustrianLawLean.MRG.Uebergang1997.bestimmungenAnzuwenden entscheidungZweiteInstanz == .neu

/-! ## BGBl. I Nr. 35/2012: Betragsstufen -/

/-- Art. 8 BGBl. I Nr. 35/2012 wie angekündigt: die Betragsgrenze der §§ 49, 51, 52 in Cent nach dem Tag des Anbringens. `none`: vor 2013. -/
def stufeArt9 (angebrachtAm : Datum) : Option Nat :=
  if Datum.lt angebrachtAm ⟨2013, 1, 1⟩ then none
  else if Datum.lt angebrachtAm ⟨2015, 1, 1⟩ then some 1500000
  else if Datum.lt angebrachtAm ⟨2016, 1, 1⟩ then some 2000000
  else some 2500000

/-- Art. 9 Abs 1 BGBl. I Nr. 35/2012 mit BGBl. I Nr. 78/2014: Die erste Stufe gilt (2013 und 2014), ab 2015 die Grenze aus `Handelssachen.grenze`
(15 000 Euro); die angekündigten Stufen kommen nicht.
@key 10001697/art9/abs1 -/
def geltendeGrenzeArt9 (angebrachtAm : Datum) : Option Nat :=
  if Datum.lt angebrachtAm ⟨2013, 1, 1⟩ then none else Handelssachen.grenze angebrachtAm

/-! ## BGBl. I Nr. 120/2005: Handelsrechts-Änderungsgesetz -/

/-- Inkrafttreten des HaRÄG. -/
def haraeg : Datum := ⟨2007, 1, 1⟩

/-- Art. 32 Abs 2 Satz 1: §§ 51 und 87a in der neuen Fassung für Klagen nach dem Inkrafttreten.
@key 10001697/art32@NOR40071238/abs2/satz1 -/
def par51Und87aNeu (klageAm : Datum) : Bool := Datum.le haraeg klageAm

/-- Art. 32 Abs 2 Satz 2: Ist für die angenommene Faktura die neue Fassung des § 88 Abs 2 anzuwenden (nur Unternehmer)? Die Antwort sagt nur, welche
Fassung gilt; ob die Faktura den Gerichtsstand begründet (Vermerk, Beanstandung, Zurückstellung), rechnet § 88 Abs 2 JN selbst.
`none`: kein Unternehmer, der Satz sagt nichts.
@key 10001697/art32@NOR40071238/abs2/satz2 -/
def fakturaNeueFassung (unternehmer : Bool) (fakturaAngenommenAm : Datum) : Option Bool :=
  if !unternehmer then none else some (Datum.le haraeg fakturaAngenommenAm)

/-! ## BGBl. I Nr. 112/2003 und Nr. 75/2009 -/

inductive Verordnungsakt where
  | zulaessig
  /-- Satz 2: nicht vor dem 1. Jänner 2005 in Wirksamkeit. -/
  | unzulaessig
  /-- Vor dem Tag nach der Kundmachung sagt Satz 1 nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Art. 31: Darf eine Verordnung an `erlassenAm` erlassen und mit `wirksamAb` in Wirksamkeit gesetzt werden? Erlassen ab dem Tag nach der
Kundmachung, wirksam frühestens am 1. Jänner 2005.
@key 10001697/art31/t1/satz1
@key 10001697/art31/t1/satz2 -/
def verordnung112_2003 (kundmachung erlassenAm wirksamAb : Datum) : Verordnungsakt :=
  if Datum.lt wirksamAb ⟨2005, 1, 1⟩ then .unzulaessig
  else if Datum.lt kundmachung erlassenAm then .zulaessig
  else .nichtGeregelt

/-- Art. 18 § 4 BGBl. I Nr. 75/2009: Ein vor dem 1. Jänner 2010 geschlossener Ehepakt folgt dem bisherigen Recht; sonst sagt die Bestimmung nichts.
@key 10001697/art18p4/t1 -/
def ehepaktBisherigesRecht (geschlossenAm : Datum) : Option Bool :=
  if Datum.lt geschlossenAm ⟨2010, 1, 1⟩ then some true else none

/-! ## § 16 (BGBl. Nr. 20/1949): Syndikatshaftung -/

/-- Wirksamkeitsbeginn des Amtshaftungsgesetzes. -/
def amtshaftungAb : Datum := ⟨1949, 2, 1⟩

inductive Syndikat where
  /-- Gesetz vom 12. Juli 1872 zu Ende führen (Abs 1). -/
  | gesetz1872
  /-- Die Bestimmungen des Bundesgesetzes von 1949 (Abs 2). -/
  | amtshaftungsgesetz
  | nichtNachParagraph16
  deriving DecidableEq, Repr

/-- § 16 Abs 1 und 2: Welches Recht gilt für eine Rechtsverletzung nach dem Gesetz von 1872? War das Verfahren schon anhängig, das alte; wurde die
Verletzung vorher begangen und ist kein Verfahren anhängig, das neue. Für spätere Verletzungen regelt § 16 nichts.
@key 10001697/p16@NOR12160151/abs1
@key 10001697/p16@NOR12160151/abs2 -/
def syndikatsrecht (begangenAm : Datum) (verfahrenAnhaengigBeiBeginn : Bool) : Syndikat :=
  if verfahrenAnhaengigBeiBeginn then .gesetz1872
  else if Datum.lt begangenAm amtshaftungAb then .amtshaftungsgesetz
  else .nichtNachParagraph16

/-- Die beiden Anker der WGN 1997 fallen auseinander: alte Klage, neue Entscheidung zweiter Instanz. -/
theorem jnArt32_wgn1997_zwei_anker :
    wgn1997Anwendbar .nachKlage ⟨1997, 12, 31⟩ ⟨1998, 1, 1⟩ = false ∧
      wgn1997Anwendbar .par49Abs2Z1Und1a ⟨1997, 12, 31⟩ ⟨1998, 1, 1⟩ = true ∧
      wgn1997Anwendbar .par49Abs2Z1Und1a ⟨1998, 1, 1⟩ ⟨1997, 12, 31⟩ = false ∧
      wgn1997Anwendbar .nachKlage ⟨1998, 1, 1⟩ ⟨1997, 12, 31⟩ = true := by decide

/-- Ab 2015 weicht die angekündigte Stufe von der geltenden Grenze ab; 2013 und 2014 stimmen sie überein. -/
theorem jnArt9_stufen_entfallen :
    stufeArt9 ⟨2012, 12, 31⟩ = none ∧ geltendeGrenzeArt9 ⟨2012, 12, 31⟩ = none ∧
      stufeArt9 ⟨2014, 12, 31⟩ = geltendeGrenzeArt9 ⟨2014, 12, 31⟩ ∧ geltendeGrenzeArt9 ⟨2015, 1, 1⟩ = some 1500000 ∧
      stufeArt9 ⟨2015, 1, 1⟩ = some 2000000 ∧ stufeArt9 ⟨2016, 1, 1⟩ = some 2500000 ∧ geltendeGrenzeArt9 ⟨2016, 1, 1⟩ = some 1500000 ∧
      stufeArt9 ⟨2013, 1, 1⟩ = some 1500000 ∧ geltendeGrenzeArt9 ⟨2013, 1, 1⟩ = some 1500000 ∧ stufeArt9 ⟨2015, 12, 31⟩ = some 2000000 := by
  decide

/-- Die Klagen nach dem HaRÄG-Inkrafttreten sind genau die, für die `Handelssachen` rechnet. -/
theorem jnArt32_haraeg_und_handelssachen :
    par51Und87aNeu ⟨2006, 12, 31⟩ = false ∧ par51Und87aNeu ⟨2007, 1, 1⟩ = true ∧ Handelssachen.grenze ⟨2006, 12, 31⟩ = none ∧
      Handelssachen.grenze ⟨2007, 1, 1⟩ = some 1000000 ∧ fakturaNeueFassung true ⟨2006, 12, 31⟩ = some false ∧
      fakturaNeueFassung true ⟨2007, 1, 1⟩ = some true ∧ fakturaNeueFassung false ⟨2007, 1, 1⟩ = none := by decide

/-- Verordnung: erlassen ab dem Tag nach der Kundmachung, wirksam frühestens 2005. -/
theorem jnArt31_verordnung_grenzen :
    verordnung112_2003 ⟨2003, 12, 1⟩ ⟨2003, 12, 1⟩ ⟨2005, 1, 1⟩ = .nichtGeregelt ∧
      verordnung112_2003 ⟨2003, 12, 1⟩ ⟨2003, 12, 2⟩ ⟨2005, 1, 1⟩ = .zulaessig ∧
      verordnung112_2003 ⟨2003, 12, 1⟩ ⟨2003, 12, 2⟩ ⟨2004, 12, 31⟩ = .unzulaessig := by decide

/-- Ehepakt: vor dem 1. Jänner 2010 das bisherige Recht, sonst keine Aussage. -/
theorem jnArt18_ehepakt :
    ehepaktBisherigesRecht ⟨2009, 12, 31⟩ = some true ∧ ehepaktBisherigesRecht ⟨2010, 1, 1⟩ = none := by decide

/-- Anhängige Verfahren bleiben beim alten Gesetz, frühere Verletzungen ohne Verfahren gehen auf das neue über. -/
theorem jnPar16_syndikat :
    syndikatsrecht ⟨1948, 1, 1⟩ true = .gesetz1872 ∧ syndikatsrecht ⟨1949, 1, 31⟩ false = .amtshaftungsgesetz ∧
      syndikatsrecht ⟨1949, 2, 1⟩ false = .nichtNachParagraph16 := by decide

end AustrianLawLean.JN.Uebergangsartikel
