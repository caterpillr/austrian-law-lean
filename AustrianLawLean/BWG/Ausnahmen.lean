import AustrianLawLean.BWG.Bankgeschaefte
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wer vom BWG ausgenommen ist, und wie weit (§ 3 BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 1. Jänner 2027, CC BY 4.0.
§ 3 (`NOR40278033`).

**„Ausgenommen“ heißt nie ohne Umfang.** Manche Ausnahmen nehmen das ganze BWG und die Verordnung (EU) Nr. 575/2013 (CRR) weg,
andere nur Teile davon, manche nur für die Geschäfte, die zu den eigentümlichen Geschäften des Unternehmens gehören.

Zitate:
* **§ 3 Abs 1 (Einleitung):** „Die Bestimmungen dieses Bundesgesetzes und der Verordnung (EU) Nr. 575/2013 finden keine Anwendung auf“.
* **§ 3 Abs 1 Z 1:** „die Oesterreichische Nationalbank, unbeschadet der ihr durch dieses Bundesgesetz übertragenen Aufgaben;“
* **§ 3 Abs 3 (Einleitung):** „Die Bestimmungen dieses Bundesgesetzes und der Verordnung (EU) Nr. 575/2013 finden für folgende
  Unternehmen insoweit keine Anwendung, als sie in § 1 Abs. 1 genannte Geschäfte betreiben, die zu den ihnen eigentümlichen
  Geschäften gehören:“.
* **§ 3 Abs 5 (Auszug):** „stellt diese Geschäftstätigkeit kein Bankgeschäft dar; jedoch hat die Verbriefungsspezialgesellschaft
  hinsichtlich Forderungen […], deren Originator ein Kreditinstitut ist, § 38 in gleicher Weise einzuhalten“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Künftige Fassung:** Nach § 107 Abs 122 (BGBl. I Nr. 88/2026) tritt § 3 Abs 7 mit Ablauf des 31. Dezember 2027 außer Kraft,
Abs 8 erhält mit 1. Jänner 2028 eine neue Fassung (abgefragt mit `--datum 2028-01-01`). § 3 Abs 9 ist ab
20. November 2026 anzuwenden (§ 107 Abs 121).

## Rechtsprechung

VwGH Ra 2021/02/0068 (ECLI:AT:VWGH:2023:RA2021020068.L04) zu § 3 Abs 3 Z 3: »sind gemeinnützige Bauvereinigungen für die ihnen eigentümlichen Geschäfte vom BWG 1993 eximiert.« Abgefragt: Justiz „BWG §3“ (0 Treffer); VwGH „BWG §3“ (1 Treffer, dieser), VfGH „BWG §3“ (0 Treffer).

## Befunde

* Auch eine Förderbank ist nicht immer ganz ausgenommen: Kreditinstitute nach Z 11 wenden die dort aufgezählten Vorschriften an
  (`bwg_teilausnahmen_mit_umfang`).
* Versicherer sind für ihre eigentümlichen Geschäfte ausgenommen, aber nicht von § 31 Abs 2, § 38 Abs 4 und § 41 Abs 1 bis 4, 6
  und 7 (`bwg_versicherer_gegenausnahmen`).

## Nicht modelliert

* @nicht-modelliert p3/abs7/litb: Berechnung der Kostenzahl nach § 69a Abs 2 für Vorsorgekassen; Gebührenrechnung.
* @nicht-modelliert p3/abs4: Bei Investmentfondsverwaltern gelten die §§ 4, 5 und die übrigen Bestimmungen nur, soweit das InvFG 2011 es anordnet; Inhalt dort.
* @nicht-modelliert p3/abs1/z9/satz2: Das Wort „Abschnitts“ ist der Rest des Satzes der Z 9 (Abtrennung nach „XIX.“), ohne eigenen Inhalt.
* @nicht-modelliert p3/abs8/satz1: Vor-Ort-Prüfungen durch die FMA bei Fondsverwaltern und Vorsorgekassen, Aufsichtsorganisation.
* @nicht-modelliert p3/abs8/satz2: Ausschluss einzelner Aufsichtsvorschriften, Aufsichtsorganisation.
* @nicht-modelliert p3/abs8/satz3: Maßgabe zu § 79 Abs 4a, Behördenpflicht.
* @nicht-modelliert p3/abs9: Vor-Ort-Prüfungen der FMA zu den Verbraucherkreditregeln.
* @nicht-modelliert p3/abs11: Mitteilung der FMA an die EBA.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 BWG: Ausnahmen mit ihrem Umfang, Eigenmittel und Grenzen | `bwg_teilausnahmen_mit_umfang`, `bwg_versicherer_gegenausnahmen`, `bwg_foerdergesellschaft`

namespace AustrianLawLean.BWG.Ausnahmen

open Grundlagen Grundlagen.Wertung

open Bankgeschaefte

/-- Welcher Teil bei einer Teilausnahme betroffen ist. -/
inductive TeilUmfang where
  /-- Abs 1 Z 7: nur die Ausfuhrförderungsgeschäfte, für die aufgezählten Vorschriften. -/
  | oekbAusfuhr
  /-- Abs 1 Z 8: nur die vergebenen Förderdarlehen. -/
  | foerderdarlehen
  /-- Abs 1 Z 9: Wechselstubengeschäft, nur hinsichtlich der aufgezählten Vorschriften. -/
  | wechselstube
  /-- Abs 1 Z 10: Kreditinstitute nach § 5 Z 3 KStG 1988, nur §§ 39a und 74, Teil 7a, Art 394 und 415, Teil 3 Titel III, Teil 8 CRR. -/
  | kstgInstitut
  /-- Abs 1 Z 11: Förder-Kreditinstitute, für die nur die in lit b aufgezählten Vorschriften gelten. -/
  | foerderKreditinstitut
  /-- Abs 1 Z 12 und 13: nur Teile 3 und 6 bis 7a CRR (ohne Art 430 Abs 1 lit c) und §§ 22 bis 24d. -/
  | bankartigeNebendienstleistung
  /-- Abs 2: Teil 6 CRR und §§ 27a, 39 Abs 2b Z 7, 39 Abs 3, 74 Abs 6 Z 3 lit a. -/
  | liquiditaet
  /-- Abs 2a: wie `liquiditaet`, zusätzlich Teil 7 CRR. -/
  | liquiditaetUndVerschuldung
  /-- Abs 6: § 1a Abs 2 und §§ 22 bis 24d. -/
  | ohneCrrGleichstellungUndPuffer
  /-- Abs 10: Teil 3 bis 8 CRR, §§ 22 bis 24d und § 39a für notarielle Treuhandgelder. -/
  | notarielleTreuhand
  /-- Abs 4a Z 1: die aufgezählten Vorschriften und Teile 3 bis 8 CRR (Immobilienfondsverwalter). -/
  | immobilienfonds
  /-- Abs 7 lit c: die aufgezählten Vorschriften und Teile 3 bis 8 CRR (Vorsorgekassen). -/
  | vorsorgekasse
  deriving DecidableEq, Repr

/-- Wie weit eine Ausnahme des § 3 reicht. -/
inductive Umfang where
  /-- Keine Ausnahme aus diesem Tatbestand. -/
  | keine
  /-- Weder BWG noch CRR anwendbar. -/
  | ganz
  /-- Weder BWG noch CRR, unbeschadet der durch das BWG übertragenen Aufgaben (OeNB). -/
  | ganzAusserUebertrageneAufgaben
  /-- Weder BWG noch CRR, soweit das Unternehmen die ihm eigentümlichen Geschäfte betreibt (Abs 3). -/
  | insoweitEigentuemlich
  /-- Wie `insoweitEigentuemlich`, aber § 31 Abs 2, § 38 Abs 4 und § 41 Abs 1 bis 4, 6 und 7 gelten doch (Versicherer). -/
  | insoweitMitGegenausnahmen
  /-- Nur bestimmte Vorschriften sind nicht anwendbar oder nur bestimmte anwendbar (`TeilUmfang`). -/
  | teilweise (teil : TeilUmfang)
  deriving DecidableEq, Repr

/-! ## Abs 1 -/

/-- Merkmale einer Fördergesellschaft nach § 3 Abs 1 Z 6. -/
structure Foerdergesellschaft where
  /-- Nimmt keine Gelder vom Publikum auf. -/
  keinePublikumsgelder : Bool
  /-- Wickelt die geförderte Finanzierung durch Kapitalfinanzierung, Garantie oder Kredit für Gebietskörperschaften ab. -/
  wickeltFuerGebietskoerperschaften : Bool
  /-- Beteiligung der Gebietskörperschaften und öffentlich-rechtlichen Körperschaften in Prozent. -/
  oeffentlicherAnteilProzent : Nat
  /-- Daneben nur Kreditinstitute und Versicherungsunternehmen beteiligt. -/
  nurKreditinstituteUndVersicherungenDaneben : Bool
  /-- Aufsichtsorgan entsprechend der öffentlichen Beteiligung von den Körperschaften nominiert besetzt. -/
  aufsichtsorganNominiert : Bool
  /-- FMA hat auf Antrag mit Bescheid festgestellt, dass Z 11 gilt. -/
  z11Festgestellt : Bool
  deriving DecidableEq, Repr

/-- Ein gewöhnliches Beispiel: alle Merkmale erfüllt, Anteil 20 Prozent. -/
def muster : Foerdergesellschaft := ⟨true, true, 20, true, true, false⟩

/-- § 3 Abs 1 Z 6. * @key p3/abs1/z6/satz1
    * @key p3/abs1/z6/lita
    * @key p3/abs1/z6/litb
    * @key p3/abs1/z6/litc
    * @key p3/abs1/z6/s1 -/
def foerdergesellschaft (g : Foerdergesellschaft) : Umfang :=
  if g.keinePublikumsgelder && g.wickeltFuerGebietskoerperschaften && decide (20 ≤ g.oeffentlicherAnteilProzent) &&
      g.nurKreditinstituteUndVersicherungenDaneben && g.aufsichtsorganNominiert && !g.z11Festgestellt then .ganz
  else .keine

/-- **Fördergesellschaft:** 20 Prozent öffentliche Beteiligung genügen, 19 nicht; jede andere Voraussetzung ist nötig, auch
    dass kein Bescheid nach Z 11 besteht. -/
theorem bwg_foerdergesellschaft :
    foerdergesellschaft muster = .ganz ∧ foerdergesellschaft { muster with oeffentlicherAnteilProzent := 19 } = .keine ∧
    foerdergesellschaft { muster with keinePublikumsgelder := false } = .keine ∧
    foerdergesellschaft { muster with wickeltFuerGebietskoerperschaften := false } = .keine ∧
    foerdergesellschaft { muster with nurKreditinstituteUndVersicherungenDaneben := false } = .keine ∧
    foerdergesellschaft { muster with aufsichtsorganNominiert := false } = .keine ∧
    foerdergesellschaft { muster with z11Festgestellt := true } = .keine := by
  decide

/-- Die Fälle des § 3 Abs 1, mit den Bedingungen, an denen die Ausnahme hängt. -/
inductive Einrichtung where
  /-- Z 1: Oesterreichische Nationalbank. -/
  | oenb
  /-- Z 2: Zentrale Gegenpartei; `erlaubteTaetigkeit`: nach Art 14, 15 VO (EU) Nr. 648/2012. -/
  | ccp (erlaubteTaetigkeit : Bool)
  /-- Z 3: Post; `geldverkehr`: hinsichtlich ihres Geldverkehrs. -/
  | post (geldverkehr : Bool)
  /-- Z 4: Gebietskörperschaft; `foerderkreditAufGesetz`: Förderkredite auf gesetzlicher Ermächtigung oder Abwicklung für Gebietskörperschaften. -/
  | gebietskoerperschaft (foerderkreditAufGesetz : Bool)
  /-- Z 5: Börsesensal; `erlaubtesGeschaeft`: nach § 64 BörseG 2018. -/
  | boersesensal (erlaubtesGeschaeft : Bool)
  /-- Z 6: Fördergesellschaft. -/
  | foerdergesellschaft6 (g : Foerdergesellschaft)
  /-- Z 7: OeKB oder OeEB; `ausfuhrfoerderungsGeschaeft`. -/
  | oekb (ausfuhrfoerderungsGeschaeft : Bool)
  /-- Z 8: FWF oder Forschungsförderungsgesellschaft; `foerderdarlehen`. -/
  | forschungsfoerderung (foerderdarlehen : Bool)
  /-- Z 9: Betrieb des Wechselstubengeschäfts. -/
  | wechselstubenbetrieb
  /-- Z 10: Kreditinstitut nach § 5 Z 3 KStG 1988. -/
  | kstg5Z3
  /-- Z 11: Förder-Kreditinstitut; Bedingungen und lit a (nur öffentlich-rechtliche Körperschaften, Kreditinstitute, Versicherer beteiligt). -/
  | foerderKreditinstitut (foerderGesellschaft keinePublikumsgelder nurFoerderGeschaefte beteiligungNachLitA : Bool)
  /-- Z 12: Zentralverwahrer; `nurErlaubteDienste`: Kern- und nicht bankartige Nebendienste; `bankartigeNebendienste`: zusätzlich nach Art 54, 56. -/
  | zentralverwahrer (erlaubteKerndienste bankartigeNebendienste : Bool)
  /-- Z 13: benanntes Kreditinstitut; `alsBenannt`: soweit es als benanntes die bankartigen Nebendienste erbringt. -/
  | benanntesKreditinstitut (alsBenannt : Bool)
  deriving DecidableEq, Repr

/-- § 3 Abs 1: die Ausnahme und ihr Umfang.
    * @key p3/abs1/satz1
    * @key p3/abs1/z1
    * @key p3/abs1/z2
    * @key p3/abs1/z3
    * @key p3/abs1/z4
    * @key p3/abs1/z5
    * @key p3/abs1/z7
    * @key p3/abs1/z8
    * @key p3/abs1/z9/satz1
    * @key p3/abs1/z10
    * @key p3/abs1/z11/satz1
    * @key p3/abs1/z11/lita
    * @key p3/abs1/z11/litb
    * @key p3/abs1/z12
    * @key p3/abs1/z13 -/
def abs1 : Einrichtung → Umfang
  | .oenb => .ganzAusserUebertrageneAufgaben
  | .ccp erlaubt => if erlaubt then .ganz else .keine
  | .post geld => if geld then .ganz else .keine
  | .gebietskoerperschaft foerder => if foerder then .ganz else .keine
  | .boersesensal erlaubt => if erlaubt then .ganz else .keine
  | .foerdergesellschaft6 g => foerdergesellschaft g
  | .oekb ausfuhr => if ausfuhr then .teilweise .oekbAusfuhr else .keine
  | .forschungsfoerderung darlehen => if darlehen then .teilweise .foerderdarlehen else .keine
  | .wechselstubenbetrieb => .teilweise .wechselstube
  | .kstg5Z3 => .teilweise .kstgInstitut
  | .foerderKreditinstitut foerder publikum geschaefte beteiligung =>
    if foerder && publikum && geschaefte && beteiligung then .teilweise .foerderKreditinstitut else .keine
  | .zentralverwahrer kern bankartig =>
    if !kern then .keine else if bankartig then .teilweise .bankartigeNebendienstleistung else .ganz
  | .benanntesKreditinstitut benannt => if benannt then .teilweise .bankartigeNebendienstleistung else .keine

/-- **Umfang statt Ja/Nein:** Die OeNB nur unbeschadet ihrer Aufgaben, Zentralverwahrer mit bankartigen Nebendiensten nur
    für Teile, Förder-Kreditinstitute behalten die aufgezählten Vorschriften; ohne die Bedingung greift nichts. -/
theorem bwg_teilausnahmen_mit_umfang :
    abs1 .oenb = .ganzAusserUebertrageneAufgaben ∧ abs1 (.post false) = .keine ∧ abs1 (.post true) = .ganz ∧
    abs1 (.zentralverwahrer true false) = .ganz ∧
    abs1 (.zentralverwahrer true true) = .teilweise .bankartigeNebendienstleistung ∧
    abs1 (.zentralverwahrer false false) = .keine ∧
    abs1 (.foerderKreditinstitut true true true true) = .teilweise .foerderKreditinstitut ∧
    abs1 (.foerderKreditinstitut true true true false) = .keine ∧ abs1 (.ccp false) = .keine ∧
    abs1 (.gebietskoerperschaft true) = .ganz ∧ abs1 (.boersesensal false) = .keine ∧
    abs1 (.oekb true) = .teilweise .oekbAusfuhr ∧ abs1 (.forschungsfoerderung false) = .keine ∧
    abs1 .wechselstubenbetrieb = .teilweise .wechselstube ∧ abs1 .kstg5Z3 = .teilweise .kstgInstitut ∧
    abs1 (.benanntesKreditinstitut true) = .teilweise .bankartigeNebendienstleistung := by
  decide

/-- **Jede Ziffer in beide Richtungen:** Mit der Bedingung greift die Ausnahme mit ihrem Umfang, ohne sie nicht. -/
theorem bwg_abs1_je_ziffer :
    abs1 (.ccp true) = .ganz ∧ abs1 (.ccp false) = .keine ∧ abs1 (.gebietskoerperschaft true) = .ganz ∧
    abs1 (.gebietskoerperschaft false) = .keine ∧ abs1 (.boersesensal true) = .ganz ∧ abs1 (.boersesensal false) = .keine ∧
    abs1 (.oekb true) = .teilweise .oekbAusfuhr ∧ abs1 (.oekb false) = .keine ∧
    abs1 (.forschungsfoerderung true) = .teilweise .foerderdarlehen ∧ abs1 (.forschungsfoerderung false) = .keine ∧
    abs1 (.benanntesKreditinstitut true) = .teilweise .bankartigeNebendienstleistung ∧
    abs1 (.benanntesKreditinstitut false) = .keine := by
  decide

/-! ## Abs 2 und 2a: Liquiditätsregeln -/

/-- Was § 3 Abs 2 je Ziffer verlangt; dass keine Spareinlagenkonzession bestehen darf, steht im Feld `keineSpareinlagenkonzession`. -/
inductive Spezialinstitut where
  /-- Z 1: laut Satzung ausschließlich oder überwiegend Geldmarkt-, Konsortial-, Treuhand- oder Auftragsgeschäfte. -/
  | geldmarktUndAuftrag (ausschliesslichOderUeberwiegend : Bool)
  /-- Z 2: laut Satzung ausschließlich oder überwiegend Garantie- oder Kapitalfinanzierungsgeschäft. -/
  | garantieUndBeteiligung (ausschliesslichOderUeberwiegend : Bool)
  /-- Z 3: ausschließlich oder überwiegend mittel- oder langfristige Investitionskredite und keine Kontokorrentkredite. -/
  | investitionskredite (ueberwiegend keineKontokorrentkredite : Bool)
  /-- Z 5: bereits bestehendes Institut, Bilanzsumme in Euro, nur Investitionskredite, Mittel überwiegend aus Schuldverschreibungen. -/
  | bestandsinstitut (bereitsBestehend : Bool) (bilanzsummeEuro : Nat) (nurInvestitionskredite mittelAusAnleihen : Bool)
  /-- Z 6: überwiegend Schuldverschreibungen für Institute desselben Sektors, die als Gesamtschuldner haften. -/
  | sektoremittent (ueberwiegend gesamtschuldnerischeHaftung : Bool)
  /-- Z 8: ausschließlich Kreditkarten (mit unmittelbar verbundenen Krediten und Garantien). -/
  | nurKreditkarten (ausschliesslich : Bool)
  /-- Z 9: laut Satzung ausschließlich fristenkongruent und nur im Zwischenbankverkehr refinanziert. -/
  | zwischenbankRefinanziert (nurFristenkongruentZwischenbank : Bool)
  deriving DecidableEq, Repr

/-- § 3 Abs 2: Sind Teil 6 CRR und die aufgezählten Vorschriften nicht anzuwenden? `keineSpareinlagenkonzession` ist die
    Konzession nach § 1 Abs 1 Z 1 (Spareinlagen); bei Z 9 ist es die Konzession für erstattungsfähige Einlagen.
    * @key p3/abs2/satz1
    * @key p3/abs2/z1
    * @key p3/abs2/z2
    * @key p3/abs2/z3
    * @key p3/abs2/z5
    * @key p3/abs2/z6
    * @key p3/abs2/z8
    * @key p3/abs2/z9 -/
def abs2 (keineSpareinlagenkonzession : Bool) : Spezialinstitut → Umfang
  | .geldmarktUndAuftrag u => if keineSpareinlagenkonzession && u then .teilweise .liquiditaet else .keine
  | .garantieUndBeteiligung u => if keineSpareinlagenkonzession && u then .teilweise .liquiditaet else .keine
  | .investitionskredite u kk => if keineSpareinlagenkonzession && u && kk then .teilweise .liquiditaet else .keine
  | .bestandsinstitut b bilanz nur anleihen =>
    if b && decide (bilanz ≤ 73000000) && keineSpareinlagenkonzession && nur && anleihen then .teilweise .liquiditaet
    else .keine
  | .sektoremittent u haftung => if keineSpareinlagenkonzession && u && haftung then .teilweise .liquiditaet else .keine
  | .nurKreditkarten a => if a then .teilweise .liquiditaet else .keine
  | .zwischenbankRefinanziert n => if keineSpareinlagenkonzession && n then .teilweise .liquiditaet else .keine

/-- **73 Millionen:** Das bestehende Institut ist mit genau 73 Millionen Euro Bilanzsumme erfasst, mit 73 000 001 nicht; mit
    Spareinlagenkonzession nur, wenn die Ziffer sie nicht verlangt (Kreditkarten). -/
theorem bwg_bestandsinstitut :
    abs2 true (.bestandsinstitut true 73000000 true true) = .teilweise .liquiditaet ∧
    abs2 true (.bestandsinstitut true 73000001 true true) = .keine ∧
    abs2 true (.bestandsinstitut false 1 true true) = .keine ∧ abs2 false (.bestandsinstitut true 1 true true) = .keine ∧
    abs2 true (.investitionskredite true false) = .keine ∧ abs2 true (.investitionskredite true true) = .teilweise .liquiditaet ∧
    abs2 true (.sektoremittent true false) = .keine ∧ abs2 false (.nurKreditkarten true) = .teilweise .liquiditaet ∧
    abs2 false (.geldmarktUndAuftrag true) = .keine ∧ abs2 true (.garantieUndBeteiligung true) = .teilweise .liquiditaet ∧
    abs2 true (.zwischenbankRefinanziert true) = .teilweise .liquiditaet := by
  decide

/-- **Jede Liquiditätsziffer:** Ohne Spareinlagenkonzession und mit allen Merkmalen greift die Ausnahme; fehlt eines, nicht. -/
theorem bwg_abs2_je_ziffer :
    abs2 true (.geldmarktUndAuftrag true) = .teilweise .liquiditaet ∧ abs2 true (.geldmarktUndAuftrag false) = .keine ∧
    abs2 true (.garantieUndBeteiligung false) = .keine ∧ abs2 false (.garantieUndBeteiligung true) = .keine ∧
    abs2 true (.sektoremittent true true) = .teilweise .liquiditaet ∧ abs2 false (.sektoremittent true true) = .keine ∧
    abs2 true (.sektoremittent false true) = .keine ∧ abs2 true (.nurKreditkarten false) = .keine ∧
    abs2 false (.zwischenbankRefinanziert true) = .keine ∧ abs2 true (.zwischenbankRefinanziert false) = .keine := by
  decide

/-- § 3 Abs 2a: Factoring-Institute. * @key p3/abs2a -/
def abs2a (ueberwiegendFactoring : Bool) : Umfang :=
  if ueberwiegendFactoring then .teilweise .liquiditaetUndVerschuldung else .keine

/-- **Factoring:** nur wer laut Satzung überwiegend Factoring betreibt. -/
theorem bwg_factoring_ausnahme :
    abs2a true = .teilweise .liquiditaetUndVerschuldung ∧ abs2a false = .keine := by
  decide

/-! ## Abs 3: nur für die eigentümlichen Geschäfte -/

/-- Die Unternehmen des § 3 Abs 3. -/
inductive Eigentuemlich where
  /-- Z 1: Unternehmen der Vertragsversicherung. -/
  | versicherung
  /-- Z 2: Pensionskasse. -/
  | pensionskasse
  /-- Z 3: anerkannte gemeinnützige Bauvereinigung. -/
  | bauvereinigung
  /-- Z 4: Sozialversicherungsträger. -/
  | sozialversicherung
  /-- Z 5: Pfandleihgewerbe. -/
  | pfandleihe
  /-- Z 6: anerkannte Drittland-Wertpapierfirma, lokale Firma oder Drittland-Börsemitglied; `boersengeschaeft`: Geschäft nach
      § 1 Abs 1 Z 7 lit b bis f oder Z 7a als Börsemitglied; `inlandBeschraenkt`: im Inland ausschließlich diese Geschäfte. -/
  | drittlandBoersemitglied (boersengeschaeft inlandBeschraenkt : Bool)
  /-- Z 7: AIFM; `imZulassungsumfang`. -/
  | aifm (imZulassungsumfang : Bool)
  deriving DecidableEq, Repr

/-- § 3 Abs 3: Ausnahme nur, soweit die Geschäfte zu den eigentümlichen gehören.
    * @key p3/abs3/satz1
    * @key p3/abs3/z1
    * @key p3/abs3/z2
    * @key p3/abs3/z3
    * @key p3/abs3/z4
    * @key p3/abs3/z5
    * @key p3/abs3/z6
    * @key p3/abs3/z7 -/
def abs3 (gehoertZuDenEigentuemlichen : Bool) : Eigentuemlich → Umfang
  | .versicherung => if gehoertZuDenEigentuemlichen then .insoweitMitGegenausnahmen else .keine
  | .pensionskasse => if gehoertZuDenEigentuemlichen then .insoweitEigentuemlich else .keine
  | .bauvereinigung => if gehoertZuDenEigentuemlichen then .insoweitEigentuemlich else .keine
  | .sozialversicherung => if gehoertZuDenEigentuemlichen then .insoweitEigentuemlich else .keine
  | .pfandleihe => if gehoertZuDenEigentuemlichen then .insoweitEigentuemlich else .keine
  | .drittlandBoersemitglied boerse beschraenkt =>
    if gehoertZuDenEigentuemlichen && boerse && beschraenkt then .insoweitEigentuemlich else .keine
  | .aifm umfang => if gehoertZuDenEigentuemlichen && umfang then .insoweitEigentuemlich else .keine

/-- **Versicherer:** ausgenommen für eigene Geschäfte, mit Gegenausnahmen; für fremde Geschäfte gar nicht. -/
theorem bwg_versicherer_gegenausnahmen :
    abs3 true .versicherung = .insoweitMitGegenausnahmen ∧ abs3 false .versicherung = .keine ∧
    abs3 true .bauvereinigung = .insoweitEigentuemlich ∧ abs3 true (.aifm false) = .keine ∧
    abs3 true (.drittlandBoersemitglied true false) = .keine ∧
    abs3 true (.drittlandBoersemitglied true true) = .insoweitEigentuemlich ∧ abs3 true .pensionskasse = .insoweitEigentuemlich ∧
    abs3 true .sozialversicherung = .insoweitEigentuemlich ∧ abs3 true .pfandleihe = .insoweitEigentuemlich := by
  decide

/-- **Eigentümliche Geschäfte:** Bei jeder Ziffer greift die Ausnahme nur für diese; AIFM und Drittland-Börsemitglied brauchen
    beide Merkmale. -/
theorem bwg_abs3_je_ziffer :
    abs3 false .versicherung = .keine ∧ abs3 true .versicherung = .insoweitMitGegenausnahmen ∧
    abs3 false .pensionskasse = .keine ∧ abs3 true .pensionskasse = .insoweitEigentuemlich ∧
    abs3 false .bauvereinigung = .keine ∧ abs3 true .bauvereinigung = .insoweitEigentuemlich ∧
    abs3 false .sozialversicherung = .keine ∧ abs3 true .sozialversicherung = .insoweitEigentuemlich ∧
    abs3 false .pfandleihe = .keine ∧ abs3 true .pfandleihe = .insoweitEigentuemlich ∧
    abs3 true (.aifm true) = .insoweitEigentuemlich ∧ abs3 false (.aifm true) = .keine ∧
    abs3 true (.aifm false) = .keine ∧ abs3 true (.drittlandBoersemitglied true true) = .insoweitEigentuemlich ∧
    abs3 true (.drittlandBoersemitglied false true) = .keine ∧ abs3 true (.drittlandBoersemitglied true false) = .keine ∧
    abs3 false (.drittlandBoersemitglied true true) = .keine := by
  decide

/-! ## Abs 4 bis 7 und 10 -/

/-- § 3 Abs 4a Z 2, Abs 7 lit d: Die Eigenmittel dürfen den nach Art 13 Abs 1 VO (EU) 2019/2033 ermittelten Betrag nie
    unterschreiten; der Betrag ist Eingabe (Cent). * @key p3/abs4a/z2
    * @key p3/abs7/litd -/
def eigenmittelUntergrenzeEingehalten (eigenmittelCent mindestbetragCent : Nat) : Bool :=
  decide (mindestbetragCent ≤ eigenmittelCent)

/-- § 3 Abs 4a Z 1: Immobilienfondsverwalter. * @key p3/abs4a/satz1
    * @key p3/abs4a/z1 -/
def abs4a (immobilienfondsgeschaeft : Bool) : Umfang :=
  if immobilienfondsgeschaeft then .teilweise .immobilienfonds else .keine

/-- § 3 Abs 5: Die Tätigkeit einer Verbriefungsspezialgesellschaft ist kein Bankgeschäft, wenn sie ausschließlich in den
    genannten Geschäften zum Erwerb der Forderungen besteht. Das Bankgeheimnis (§ 38) gilt aber, wenn der Originator ein
    Kreditinstitut ist. -/
structure Verbriefung where
  /-- Die ausschließliche Geschäftstätigkeit besteht in Anleiheausgabe, Kreditaufnahme, Sicherungs- und Hilfsgeschäften zum Erwerb der Forderungen. -/
  nurDieseGeschaefte : Bool
  /-- Der Originator der Forderungen ist ein Kreditinstitut. -/
  originatorKreditinstitut : Bool
  deriving DecidableEq, Repr

/-- Ist es kein Bankgeschäft? `ja`: die Ausnahme des Abs 5 greift; ohne die Ausschließlichkeit gilt die allgemeine Regel (`offen`).
    * @key p3/abs5 -/
def verbriefungKeinBankgeschaeft (v : Verbriefung) : Wertung :=
  if v.nurDieseGeschaefte then .ja else .offen

/-- Muss sie § 38 wie der Originator einhalten? -/
def verbriefungBankgeheimnis (v : Verbriefung) : Bool := v.nurDieseGeschaefte && v.originatorKreditinstitut

/-- § 3 Abs 6: Treuhandemissionsinstitute. * @key p3/abs6 -/
def abs6 (nurTreuhaendigeSchuldverschreibungenGestionsrisiko : Bool) : Umfang :=
  if nurTreuhaendigeSchuldverschreibungenGestionsrisiko then .teilweise .ohneCrrGleichstellungUndPuffer else .keine

/-- § 3 Abs 7 lit a, c, e: Vorsorgekassen. Anfangskapital 1,5 Millionen Euro statt 5 Millionen (lit a), bis Ende 2027. -/
def anfangskapitalEuro (vorsorgekasse : Bool) : Nat := if vorsorgekasse then 1500000 else 5000000

/-- § 3 Abs 7 lit c: Welche Vorschriften für Vorsorgekassen nicht anwendbar sind. * @key p3/abs7/satz1
    * @key p3/abs7/lita
    * @key p3/abs7/litc -/
def abs7 (vorsorgekasse : Bool) : Umfang := if vorsorgekasse then .teilweise .vorsorgekasse else .keine

/-- § 3 Abs 7 lit e: Bei der Bilanzsumme zählt das der Veranlagungsgemeinschaft zugeordnete Vermögen nicht mit; Beträge in Euro.
    * @key p3/abs7/lite -/
def bilanzsummeOhneVeranlagung (gesamt veranlagungsgemeinschaft : Nat) : Nat := gesamt - veranlagungsgemeinschaft

/-- § 3 Abs 10: Notarielle Treuhandgelder bei Instituten, die keine CRR-Kreditinstitute sind.
    * @key p3/abs10 -/
def abs10 (keinCrrKreditinstitut notarielleTreuhandgelder : Bool) : Umfang :=
  if keinCrrKreditinstitut && notarielleTreuhandgelder then .teilweise .notarielleTreuhand else .keine

/-- **Abs 4 bis 7, 10:** Untergrenze genau beim Betrag, Vorsorgekassen 1,5 Millionen, Verbriefung mit Bankgeheimnis nur bei
    Originator-Bank, Treuhandgelder nur bei Nicht-CRR-Instituten. -/
theorem bwg_weitere_ausnahmen :
    eigenmittelUntergrenzeEingehalten 100 100 = true ∧ eigenmittelUntergrenzeEingehalten 99 100 = false ∧
    anfangskapitalEuro true = 1500000 ∧ anfangskapitalEuro false = 5000000 ∧
    abs4a true = .teilweise .immobilienfonds ∧ abs4a false = .keine ∧
    verbriefungKeinBankgeschaeft ⟨false, true⟩ = .offen ∧ verbriefungKeinBankgeschaeft ⟨true, false⟩ = .ja ∧ verbriefungBankgeheimnis ⟨true, false⟩ = false ∧
    verbriefungBankgeheimnis ⟨true, true⟩ = true ∧ abs6 true = .teilweise .ohneCrrGleichstellungUndPuffer ∧
    abs6 false = .keine ∧ abs7 true = .teilweise .vorsorgekasse ∧ abs7 false = .keine ∧
    bilanzsummeOhneVeranlagung 100 60 = 40 ∧ abs10 true true = .teilweise .notarielleTreuhand ∧ abs10 false true = .keine ∧
    abs10 true false = .keine := by
  decide

end AustrianLawLean.BWG.Ausnahmen
