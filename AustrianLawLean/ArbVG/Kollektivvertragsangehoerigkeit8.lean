import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Für wen gilt der Kollektivvertrag und wie lange: Angehörigkeit, Mischbetrieb, Wirkung, Nachwirkung (§§ 8 bis 13 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 8 (`NOR12113076`), § 9 (`NOR12096977`), § 10 (`NOR12096978`), § 11 (`NOR12096979`), § 12 (`NOR12096980`), § 13 (`NOR12096981`).

Zitate (wörtlich aus dem RIS, CC BY 4.0):
* **§ 8 ArbVG:**
  * § 8 Satz 1: „Kollektivvertragsangehörig sind, sofern der Kollektivvertrag nicht anderes bestimmt, innerhalb seines räumlichen, fachlichen und persönlichen Geltungsbereiches“
  * § 8 Z 1: „die Arbeitgeber und die Arbeitnehmer, die zur Zeit des Abschlusses des Kollektivvertrages Mitglieder der am Kollektivvertrag beteiligten Parteien waren oder später werden;“
  * § 8 Z 2: „die Arbeitgeber, auf die der Betrieb oder ein Teil des Betriebes eines der in Z 1 bezeichneten Arbeitgeber übergeht;“
  * § 8 Z 3: „die Arbeitgeber, die im Rahmen eines verbundenen Gewerbes fachübergreifende Leistungen erbringen, hinsichtlich der Kollektivverträge in den ausgeübten Wirtschaftsbereichen, in denen keine Kollektivvertragsangehörigkeit nach Z 1 oder 2 besteht.“
* **§ 9 ArbVG:**
  * § 9 Abs 1: „Verfügt ein mehrfach kollektivvertragsangehöriger Arbeitgeber über zwei oder mehrere Betriebe, so findet auf die Arbeitnehmer der jeweilige dem Betrieb in fachlicher und örtlicher Beziehung entsprechende Kollektivvertrag Anwendung.“
  * § 9 Abs 2: „Die Regelung des Abs. 1 findet sinngemäß Anwendung, wenn es sich um Haupt- und Nebenbetriebe oder um organisatorisch und fachlich abgegrenzte Betriebsabteilungen handelt.“
  * § 9 Abs 3: „Liegt eine organisatorische Trennung in Haupt- und Nebenbetriebe oder eine organisatorische Abgrenzung in Betriebsabteilungen nicht vor, so findet jener Kollektivvertrag Anwendung, welcher für den fachlichen Wirtschaftsbereich gilt, der für den Betrieb die maßgebliche wirtschaftliche Bedeutung hat; durch Betriebsvereinbarung kann festgestellt werden, welcher fachliche Wirtschaftsbereich für den Betrieb die maßgebliche wirtschaftliche Bedeutung hat.“
  * § 9 Abs 4: „Liegt weder eine organisatorische Trennung, eine organisatorische Abgrenzung noch die maßgebliche wirtschaftliche Bedeutung eines fachlichen Wirtschaftsbereiches im Sinne des Abs. 3 vor, so findet der Kollektivvertrag jenes fachlichen Wirtschaftsbereiches Anwendung, dessen Geltungsbereich unbeschadet der Verhältnisse im Betrieb die größere Anzahl von Arbeitnehmern erfaßt.“
* **§ 10 ArbVG:**
  * § 10 Abs 1: „Wird ein Arbeitnehmer in zwei oder mehreren Betrieben eines Arbeitgebers oder in organisatorisch abgegrenzten Betriebsabteilungen beschäftigt, für die verschiedene Kollektivverträge gelten, so findet auf ihn jener Kollektivvertrag Anwendung, der seiner überwiegend ausgeübten Beschäftigung entspricht.“
  * § 10 Abs 2: „Liegt eine überwiegende Beschäftigung im Sinne des Abs. 1 nicht vor, so findet jener Kollektivvertrag Anwendung, dessen Geltungsbereich unbeschadet der Verhältnisse im Betrieb die größere Zahl von Arbeitnehmern des fachlichen Wirtschaftsbereiches erfaßt.“
* **§ 11 ArbVG:**
  * § 11 Abs 1: „Die Bestimmungen des Kollektivvertrages sind, soweit sie nicht die Rechtsbeziehungen zwischen den Kollektivvertragsparteien regeln, innerhalb seines fachlichen, räumlichen und persönlichen Geltungsbereiches unmittelbar rechtsverbindlich.“
  * § 11 Abs 2: „Enthält der Kollektivvertrag keine Vorschrift über seinen Wirksamkeitsbeginn, so beginnt seine Wirkung mit dem auf die Kundmachung im … Amtsblatt zur Wiener Zeitung … folgenden Tag.“
* **§ 12 ArbVG:**
  * § 12 Abs 1: „Die Rechtswirkungen des Kollektivvertrages treten auch für Arbeitnehmer eines kollektivvertragsangehörigen Arbeitgebers ein, die nicht kollektivvertragsangehörig sind (Außenseiter).“
  * § 12 Abs 2: „Die gemäß Abs. 1 eingetretenen Rechtswirkungen werden durch einen späteren Kollektivvertrag für dessen Geltungsbereich aufgehoben.“
* **§ 13 ArbVG:**
  * § 13: „Die Rechtswirkungen des Kollektivvertrages bleiben nach seinem Erlöschen für Arbeitsverhältnisse, die unmittelbar vor seinem Erlöschen durch ihn erfaßt waren, so lange aufrecht, als für diese Arbeitsverhältnisse nicht ein neuer Kollektivvertrag wirksam oder mit den betroffenen Arbeitnehmern nicht eine neue Einzelvereinbarung abgeschlossen wird.“

## Rechtsprechung

Abgefragt am 26. Dezember 2026, Justiz (OGH und andere ordentliche Gerichte), erste 10 Treffer je Paragraph; VwGH und VfGH nicht abgefragt. Entscheidungen des Bundeseinigungsamts nicht abgefragt. § 8: 14 Treffer, § 9: 14, § 10: 4, § 11: 32, § 12: 3, § 13: 8.
* **OGH RS0050856** (ECLI:AT:OGH0002:1976:RS0050856): »Der Austritt des Arbeitgebers aus der Körperschaft, der er zur Zeit des Kollektivvertragsabschlusses angehörte, bewirkt noch nicht den Verlust der Kollektivangehörigkeit;« Der Austritt beendet die Angehörigkeit nicht; das Feld „mitglied“ bleibt wahr.
* **OGH RS0050871** (ECLI:AT:OGH0002:1988:RS0050871): »Für die Kollektivvertragsunterworfenheit ist die im § 8 Z 1 ArbVG erwähnte Mitgliedschaft in der Form maßgeblich, wie sie faktisch gehandhabt wird, also durch Zuordnung durch die Kammer zu einem bestimmten Fachverband oder eine Innung« Mitgliedschaft in der Form, wie sie faktisch gehandhabt wird.
* **OGH RS0050862** (ECLI:AT:OGH0002:1986:RS0050862): »Die Frage der Mitgliedschaft des Arbeitgebers zu einer bestimmten Fachgruppe im Rahmen seiner Handelskammermitgliedschaft und damit die nach dem anzuwendenden KollV unterliegt im Hinblick auf die Ausschließlichkeitskompetenz der Selbstverwaltung der Kammer nicht der Beurteilung durch das Gericht.« Die Fachgruppenzuordnung der Kammer bindet das Gericht; die Angehörigkeit ist hier Sachverhalt.
* **OGH RS0126546** (ECLI:AT:OGH0002:2010:RS0126546): »Übt der Arbeitgeber eine wirtschaftliche Tätigkeit aus, die in unterschiedlicher Form organisiert in den einen oder den anderen für die Kollektivvertragszugehörigkeit relevanten Wirtschaftsbereich fallen kann, ist ausschlaggebend, welche fachlichen und wirtschaftlichen Komponenten überwiegen, also dem Betrieb das "Gepräge" geben.« Maßgebliche Bedeutung: das Überwiegen, das „Gepräge“ (Wertung).
* **OGH RS0050908** (ECLI:AT:OGH0002:1977:RS0050908): »Lässt sich die unternehmerische Tätigkeit des Arbeitgebers nicht nur fachlich, sondern auch organisatorisch abgrenzen, dann kommt gemäß § 9 Abs 1 und 2 ArbVG der Grundsatz der Tarifvielfalt im Sinne der fachlichen Adäquanz der KollV zum Tragen; ist eine solche organisatorische Abgrenzung nicht möglich, dann gilt gemäß § 9 Abs 3 und 4 ArbVG der Grundsatz der Tarifeinheit.« Organisatorische Abgrenzung möglich: Tarifvielfalt (Abs 1, 2), sonst Tarifeinheit (Abs 3, 4).
* **OGH RS0050890** (ECLI:AT:OGH0002:1990:RS0050890): »Bestehen in einem "Mischbetrieb" nur ein KollV für die Arbeiter und ein KollV für die Angestellten, kommt es zu keiner echten Kollision von KollV im Sinne des § 9 Abs 3 ArbVG. In diesem Fall kann der KollV des maßgeblicheren Wirtschaftsbereiches, der nur für die Arbeiter gilt, den fachlich und persönlich anzuwendenden KollV für die Angestellten nicht verdrängen.« Zwei Verträge für verschiedene Gruppen kollidieren nicht; § 9 Abs 3 greift dann nicht.
* **OGH RS0050897** (ECLI:AT:OGH0002:1987:RS0050897): »Die §§ 9 und 10 ArbVG setzen eine mehrfache Kollektivvertragsangehörigkeit eines Arbeitgebers voraus; diese ist dann nicht gegeben, wenn nur ein Bereich des (teilbaren) Betriebes einem KollV unterliegt, für anderen Bereiche hingegen keine KollV bestehen.« §§ 9 und 10 setzen mehrfache Angehörigkeit voraus (Feld „mehrfach“).
* **OGH RS0129176** (ECLI:AT:OGH0002:2013:RS0129176): »Liegt ein Mischbetrieb im Sinne des § 9 Abs 3 ArbVG vor, dann verdrängt ein für die Arbeitnehmer des wirtschaftlich maßgeblichen Betriebsbereichs anzuwendender gesatzter Kollektivvertrag in analoger Anwendung des § 9 Abs 3 ArbVG einen für die Arbeitnehmer des wirtschaftlich untergeordneten Bereichs geltenden Kollektivvertrag.« Analogie für gesatzte Kollektivverträge im Mischbetrieb; nicht gesondert modelliert.
* **OGH RS0126333** (ECLI:AT:OGH0002:2010:RS0126333): »Liegt ein Mischbetrieb im Sinn des § 9 Abs 3 ArbVG vor, verdrängt ein für die Arbeitnehmer des wirtschaftlich maßgeblichen Betriebsbereichs anzuwendender Mindestlohntarif in analoger Anwendung des § 9 Abs 3 ArbVG einen für die Arbeitnehmer des wirtschaftlich untergeordneten Bereichs geltenden Kollektivvertrag.« Analogie für den Mindestlohntarif im Mischbetrieb; nicht gesondert modelliert.
* **OGH RS0050861** (ECLI:AT:OGH0002:1989:RS0050861): »Analoge Anwendung des § 9 Abs 3 ArbVG bei einem Zusammentreffen eines von einem Mindestlohntarifes erfassten Wirtschaftsbereichs von maßgeblicher Bedeutung mit einem von einem KollV erfassten untergeordneten Teilbereich.« Wie RS0126333.
* **OGH RS0102117** (ECLI:AT:OGH0002:1996:RS0102117): »Auch durch die Bestimmungen des § 2 Abs 13 GewO und § 7 AVRAG wird für die Arbeitgeberseite keine Außenseiterwirkung im Sinne des § 12 Abs 1 ArbVG begründet.« Keine Außenseiterwirkung auf der Arbeitgeberseite durch § 2 Abs 13 GewO oder § 7 AVRAG.
* **OGH RS0050873** (ECLI:AT:OGH0002:1985:RS0050873): »Eine dem § 12 Abs 1 ArbVG analoge Regelung für Außenseiter auf der Seite der Arbeitgeber ("Arbeitgeber - Außenseiter") ist dem Gesetz nicht zu entnehmen. Da ihnen gemäß § 8 Z 1 ArbVG die Kollektivvertragsangehörigkeit fehlt, unterliegen gemäß § 12 Abs 1 ArbVG auch ihre Arbeitnehmer nicht dem KollV.« Arbeitgeber-Außenseiter: keine analoge Wirkung.
* **OGH RS0075311** (ECLI:AT:OGH0002:1995:RS0075311): »1) Für die Normwirkung eines KollV ist gemäß § 11 Abs 2 ArbVG allein der auf die Kundmachung im "Amtsblatt der Wiener Zeitung" folgende Tag entscheidend. 2) Daraus folgt, daß ein später kundgemachter KollV einem später "abgeschlossenen", aber früher kundgemachten KollV materiell derogiert. (Posterioritätsprinzip bei KollV)« Ohne Bestimmung beginnt die Wirkung am Tag nach der Kundmachung (§ 11 Abs 2).
* **OGH RS0050914** (ECLI:AT:OGH0002:1980:RS0050914): »Der normative Teil des KollV hat die Wirkung eines Gesetzes im formellen Sinn und ist als Gesetz im materiellen Sinn zu qualifizieren. Er ist daher unmittelbare Rechtsquelle; die Bestimmungen bedürfen zu ihrer Geltung für den konkreten Fall nicht der Transformation in den Einzelarbeitsvertrag.« Normativer Teil als unmittelbare Rechtsquelle.
* **OGH RS0050925** (ECLI:AT:OGH0002:1988:RS0050925): »Wird der alte KollV durch einen neuen ersetzt, so endet die Nachwirkung des alten KollV und die volle Rechtswirkung des neuen beginnt ohne Rücksicht darauf, ob der neue KollV günstiger oder ungünstiger ist.« Die Nachwirkung endet mit dem neuen Vertrag, ob günstiger oder nicht.
* **OGH RS0050924** (ECLI:AT:OGH0002:1988:RS0050924): »In der Regel beendet das Wirksamwerden eines neuen allgemeinen KollV nicht die Nachwirkung eines außer Kraft getretenen speziellen KollV. Ob ein allgemeiner oder spezieller KollV vorliegt, ist eine Auslegungsfrage. Mit einem "neuen" KollV im Sinne des § 13 ArbVG ist immer ein KollV gemeint, der nach seinem Regelungscharakter (als allgemeiner oder spezieller KollV) dem außer Kraft getretenen, um dessen Nachwirkungen es geht, entspricht.« Nur ein Vertrag gleicher Art (allgemein oder speziell) beendet die Nachwirkung.
* **OGH RS0053033** (ECLI:AT:OGH0002:1995:RS0053033): »Wurde der die bisherige kollektivvertragliche Regelung ablösende Kollektivvertrag mangels Hinterlegung und Kundmachung nicht wirksam, gilt der bisherige Kollektivvertrag, auch wenn er gemäß § 17 ArbVG beendet worden sein sollte, jedenfalls gemäß § 13 ArbVG für die von ihm vor seinem Erlöschen erfaßten Arbeitsverhältnisse weiter.« Ohne Kundmachung wird der Nachfolgevertrag nicht wirksam; der alte wirkt nach.
* **EuGH 11. 9. 2014, C-328/13, Österreichischer Gewerkschaftsbund** (Volltext gelesen): Die nachwirkenden Bedingungen des § 13 sind ‚in einem Kollektivvertrag vereinbarte Arbeitsbedingungen‘ im Sinne des Art 3 Abs 3 der Richtlinie 2001/23/EG (Rn 31). Zum Betriebsübergang rechnet `AVRAG.Betriebsuebergang` (§ 4 AVRAG), nicht dieses Modul.
* Gericht Justiz, Suchworte ‚Nachwirkung Kollektivvertrag Erwerber Betriebsübergang‘ (nur Rechtssätze): 0 Treffer. Zwei Rechtssätze zum deutschen Recht (RS0104176, RS0104179, BAG) sind nicht verwendet.

## Spannungen


## Befunde

* **Angehörigkeit (`arbvg_angehoerigkeit`):** Nur im Geltungsbereich; Übernehmer eines Betriebs und das verbundene Gewerbe sind Arbeitgebergründe.
* **Mischbetrieb (`arbvg_kollision_reihenfolge`, `arbvg_mischbetrieb`):** Mehrere Betriebe oder abgegrenzte Teile haben je ihren Vertrag; der ungegliederte Betrieb hat einen.
* **Außenseiter (`arbvg_aussenseiter`):** Arbeitet man beim angehörigen Arbeitgeber und fällt man in den Geltungsbereich, gilt der Vertrag auch ohne Gewerkschaftsmitgliedschaft.
* **Nachwirkung ohne Ablauf (`arbvg_nachwirkung_ohne_zeitablauf`, `arbvg_nachwirkung_ende`):** Sie endet nicht nach einer Zeit, sondern erst durch neuen Vertrag gleicher Art oder neue Einzelvereinbarung. Ob eine Abrede, die schon vor dem Erlöschen getroffen wurde, eine „neue“ ist, sagt der Text nicht (offen). Eine Sperre gegen Kündigung steht nicht im Gesetz und ist nicht modelliert.

**Annahmen:** Kundmachung: § 11 Abs 2 nennt das „Amtsblatt zur Wiener Zeitung“; nach § 6 Abs 1 WZEVI-Gesetz (`NOR40252952`, BGBl. I Nr. 46/2023) ist „anstelle dieses Mediums auf EVI“ zu verlautbaren, seit 1. Juli 2023 (§ 12 Abs 2, `NOR40269681`); für die Rechnung zählt der Tag der Kundmachung. Geltungsbereiche, maßgebliche Bedeutung und die Überschneidung sind Sachverhalt oder Wertung. Am Tag des Wirksamwerdens ist der neue Vertrag wirksam (Folgetag-Rechnung in `wirksamAb`). Gleiche Arbeitnehmerzahl oder gleiche Stunden sagt das Gesetz nicht.

## Nicht modelliert

* Rückwirkende Kollektivverträge (RS0065002, RS0064938), Auslegung (RS0010088), Einstufung (RS0043547).
* Betriebsübergang (§ 4 AVRAG, `AVRAG.Betriebsuebergang`); Überlassung (§ 10 AÜG).
* Analogien zu § 9 Abs 3 für Satzung und Mindestlohntarif (RS0129176, RS0126333).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 bis 13 ArbVG, OGH RS0050856, RS0126546, RS0050873, RS0050925, EuGH C-328/13 | `arbvg_mischbetrieb`, `arbvg_aussenseiter`, `arbvg_nachwirkung_ohne_zeitablauf`, `arbvg_nachwirkung_ende`

namespace AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Angehörigkeit (§ 8) -/

/-- Räumlicher, fachlicher und persönlicher Geltungsbereich eines Kollektivvertrags, je als Wertung. -/
structure Bereich where
  raeumlich : Wertung
  fachlich : Wertung
  persoenlich : Wertung

/-- Alle drei Bereiche zusammen. -/
def Bereich.erfasst (b : Bereich) : Wertung := und b.raeumlich (und b.fachlich b.persoenlich)

/-- Gründe, aus denen ein Arbeitgeber angehören kann (§ 8 Z 1 bis 3). -/
structure ArbeitgeberGrund where
  /-- Z 1: war bei Abschluss Mitglied einer Vertragspartei oder ist es später geworden. Der Austritt ändert nichts (RS0050856). -/
  mitglied : Bool
  /-- Z 2: auf ihn ist der Betrieb (oder ein Teil) eines Arbeitgebers nach Z 1 übergegangen. -/
  uebernahm : Bool
  /-- Z 3: erbringt im verbundenen Gewerbe fachübergreifende Leistungen. -/
  verbundenesGewerbe : Bool
  /-- Besteht im Wirtschaftsbereich schon eine Angehörigkeit nach Z 1 oder 2? (dann greift Z 3 nicht). -/
  schonNachZ1Oder2 : Bool

/-- **Arbeitgeber (§ 8):** innerhalb des Geltungsbereichs angehörig nach Z 1, 2 oder 3. Sagt der Kollektivvertrag „anderes“, ist es offen, auch außerhalb der Bereiche
(**Lesart**: was der Vertrag anderes bestimmt, ist nicht modelliert und kann auch den Kreis nach Bereichen anders ziehen).
@key p8/t1/satz1
@key p8/z1
@key p8/z2
@key p8/z3 -/
def arbeitgeberAngehoerig (kvBestimmtAnderes : Bool) (b : Bereich) (g : ArbeitgeberGrund) : Wertung :=
  if kvBestimmtAnderes then offen else
    und b.erfasst (ofBool (g.mitglied || g.uebernahm || (g.verbundenesGewerbe && !g.schonNachZ1Oder2)))

/-- **Arbeitnehmer (§ 8 Z 1):** innerhalb des Geltungsbereichs angehörig als Mitglied; Z 2 und 3 betreffen nur Arbeitgeber. Zu `kvBestimmtAnderes` siehe `arbeitgeberAngehoerig`. -/
def arbeitnehmerAngehoerig (kvBestimmtAnderes : Bool) (b : Bereich) (mitglied : Bool) : Wertung :=
  if kvBestimmtAnderes then offen else und b.erfasst (ofBool mitglied)

/-! ## Mehrfache Angehörigkeit (§§ 9 und 10) -/

/-- Organisation beim mehrfach angehörigen Arbeitgeber. -/
inductive Gliederung where
  /-- Zwei oder mehr Betriebe. -/
  | mehrereBetriebe
  /-- Haupt- und Nebenbetriebe oder organisatorisch und fachlich abgegrenzte Abteilungen. -/
  | abgegrenzteTeile
  /-- Weder noch. -/
  | ungegliedert
  deriving DecidableEq, Repr

/-- Welche Regel des § 9 gilt. -/
inductive Regel9 where
  /-- Nicht mehrfach angehörig: § 9 greift nicht (RS0050897). -/
  | keineKollision
  /-- Abs 1: jeder Betrieb nach seinem Kollektivvertrag. -/
  | jeBetrieb
  /-- Abs 2: jede abgegrenzte Einheit nach ihrem Kollektivvertrag. -/
  | jeTeil
  /-- Abs 3: ein Kollektivvertrag, der des Bereichs mit maßgeblicher wirtschaftlicher Bedeutung. -/
  | massgeblicherBereich
  /-- Abs 4: der Kollektivvertrag, dessen Bereich (unabhängig vom Betrieb) mehr Arbeitnehmer erfasst. -/
  | groessereArbeitnehmerzahl
  | offen
  deriving DecidableEq, Repr

/-- **Kollision (§ 9 Abs 1 bis 4).** `massgeblich`: Hat ein Wirtschaftsbereich die maßgebliche Bedeutung für den Betrieb (Wertung, „Gepräge“, RS0126546);
`betriebsvereinbarungStelltFest`: eine Betriebsvereinbarung hat ihn festgestellt (§ 9 Abs 3); `dieselbenGruppen`: die Verträge erfassen dieselben Arbeitnehmergruppen.
Erfassen sie verschiedene (je ein Vertrag für Arbeiter und Angestellte), kommt es im ungegliederten Betrieb zu keiner Kollision und beide gelten (RS0050890).
@key p9/abs1
@key p9/abs2
@key p9/abs3
@key p9/abs4 -/
def kollision (mehrfach : Wertung) (g : Gliederung) (dieselbenGruppen massgeblich : Wertung) (betriebsvereinbarungStelltFest : Bool) : Regel9 :=
  match mehrfach with
  | nein => .keineKollision
  | offen => .offen
  | ja =>
    match g with
    | .mehrereBetriebe => .jeBetrieb
    | .abgegrenzteTeile => .jeTeil
    | .ungegliedert =>
      match dieselbenGruppen with
      | nein => .keineKollision
      | offen => .offen
      | ja =>
        if betriebsvereinbarungStelltFest then .massgeblicherBereich else
        match massgeblich with
        | ja => .massgeblicherBereich
        | nein => .groessereArbeitnehmerzahl
        | offen => .offen

/-- Zwei in Betracht kommende Kollektivverträge. -/
inductive Wahl where
  | ersterKv
  | zweiterKv
  /-- Die Voraussetzungen der Norm liegen nicht vor. -/
  | nichtAnwendbar
  | offen
  deriving DecidableEq, Repr

/-- **Größere Zahl (§ 9 Abs 4 und § 10 Abs 2):** Der Vertrag, dessen Geltungsbereich die größere Zahl von Arbeitnehmern erfasst. Bei Gleichstand sagt das Gesetz
nichts (`offen`). -/
def nachArbeitnehmerzahl (erster zweiter : Nat) : Wahl :=
  if zweiter < erster then .ersterKv else if erster < zweiter then .zweiterKv else .offen

/-- **Beschäftigung in mehreren Bereichen (§ 10):** nur bei Beschäftigung in zwei oder mehr Betrieben oder abgegrenzten Abteilungen eines Arbeitgebers, für die verschiedene
Kollektivverträge gelten (`verschiedeneKv`); sonst `nichtAnwendbar`. Maßgeblich ist die überwiegend ausgeübte Beschäftigung (Stunden); gibt es keine, die größere
Arbeitnehmerzahl.
@key p10/abs1
@key p10/abs2 -/
def personKv (g : Gliederung) (verschiedeneKv : Bool) (stundenErster stundenZweiter arbeitnehmerErster arbeitnehmerZweiter : Nat) : Wahl :=
  if g = .ungegliedert || !verschiedeneKv then .nichtAnwendbar
  else if stundenZweiter < stundenErster then .ersterKv
  else if stundenErster < stundenZweiter then .zweiterKv
  else nachArbeitnehmerzahl arbeitnehmerErster arbeitnehmerZweiter

/-! ## Wirkung (§§ 11 und 12) -/

/-- **Normwirkung (§ 11 Abs 1):** Außer den Regeln zwischen den Parteien sind die Bestimmungen im Geltungsbereich unmittelbar verbindlich.
@key p11/abs1 -/
def unmittelbarVerbindlich (regeltNurParteien : Bool) (b : Bereich) : Wertung := und (ofBool (!regeltNurParteien)) b.erfasst

/-- **Wirksamkeitsbeginn (§ 11 Abs 2):** die Vorschrift des Kollektivvertrags, sonst der Tag nach der Kundmachung im Amtsblatt (RS0075311).
@key p11/abs2 -/
def wirksamAb (vereinbart : Option Datum) (kundgemacht : Datum) : Datum := vereinbart.getD kundgemacht.folgetag

/-- **Außenseiterwirkung (§ 12 Abs 1):** Wer beim angehörigen Arbeitgeber arbeitet, aber nicht Mitglied ist, wird erfasst, sofern die Person in den räumlichen,
fachlichen und persönlichen Geltungsbereich fällt (§ 11 Abs 1: nur „innerhalb seines fachlichen, räumlichen und persönlichen Geltungsbereiches“). Ist der
Arbeitgeber nicht angehörig, gibt es keine (RS0050873).
@key p12/abs1 -/
def aussenseiterWirkung (arbeitgeberAngehoerig : Wertung) (b : Bereich) (mitglied : Bool) : Wertung :=
  und b.erfasst (und arbeitgeberAngehoerig (ofBool (!mitglied)))

/-- **Ablösung der Außenseiterwirkung (§ 12 Abs 2):** Die nach Abs 1 eingetretenen Wirkungen (`eingetreten`) sind am `tag` aufgehoben, wenn ein späterer Kollektivvertrag
bis dahin wirkt (`beginnSpaeter`) und die Person in dessen Geltungsbereich (`b`) fällt.
@key p12/abs2 -/
def durchSpaeterenAufgehoben (eingetreten : Wertung) (b : Bereich) (beginnSpaeter tag : Datum) : Wertung :=
  und eingetreten (und (ofBool (Datum.le beginnSpaeter tag)) b.erfasst)

/-! ## Nachwirkung (§ 13) -/

/-- Lage nach dem Erlöschen eines Kollektivvertrags. -/
structure Nachwirkung where
  /-- Tag, ab dem der Vertrag erloschen ist. -/
  erloschenAb : Datum
  /-- War das Arbeitsverhältnis unmittelbar vor dem Erlöschen von ihm erfasst? -/
  erfasstDavor : Bool
  /-- Wirksamkeitsbeginn eines neuen Kollektivvertrags für diese Arbeitsverhältnisse, falls es einen gibt. -/
  neuerKvAb : Option Datum
  /-- Entspricht er dem alten nach seinem Regelungscharakter (allgemein oder speziell, RS0050924)? -/
  neuerKvGleichartig : Wertung
  /-- Tag einer neuen Einzelvereinbarung mit diesem Arbeitnehmer, falls abgeschlossen. -/
  einzelvereinbarungAm : Option Datum

/-- Ist ein neuer Vertrag an diesem Tag wirksam? -/
def schonWirksam (beginn : Option Datum) (tag : Datum) : Bool := beginn.any (fun b => Datum.le b tag)

/-- **Nachwirkung (§ 13):** Wirkt der Vertrag am `tag` nach? Vor dem Erlöschen `nein` (dann wirkt er selbst, nicht nach), ebenso für Arbeitsverhältnisse, die
unmittelbar vorher nicht erfasst waren. Sie endet durch eine neue Einzelvereinbarung ab dem Erlöschen oder einen gleichartigen neuen Kollektivvertrag. Eine Abrede,
die schon vor dem Erlöschen getroffen wurde, ist nach dem Text nicht sicher „neu“: offen. Eine zeitliche Grenze nennt das Gesetz nicht. Beim Betriebsübergang
gilt `AVRAG.Betriebsuebergang` (§ 4 AVRAG).
@key p13/t1 -/
def nachwirktAm (n : Nachwirkung) (tag : Datum) : Wertung :=
  if Datum.lt tag n.erloschenAb || !n.erfasstDavor then nein
  else
    let kv : Wertung := if schonWirksam n.neuerKvAb tag then nicht n.neuerKvGleichartig else ja
    match n.einzelvereinbarungAm with
    | none => kv
    | some e =>
      if !Datum.le e tag then kv
      else if Datum.le n.erloschenAb e then nein
      else und kv offen

/-! ## Sätze -/

/-- **Satz (Angehörigkeit):** Außerhalb des Geltungsbereichs niemand; Z 2 und 3 gelten nur für Arbeitgeber, Z 3 nicht neben Z 1 oder 2. -/
theorem arbvg_angehoerigkeit :
    arbeitgeberAngehoerig false ⟨ja, ja, ja⟩ ⟨false, true, false, false⟩ = ja ∧
    arbeitgeberAngehoerig false ⟨ja, nein, ja⟩ ⟨true, true, true, false⟩ = nein ∧
    arbeitgeberAngehoerig false ⟨ja, ja, ja⟩ ⟨false, false, true, true⟩ = nein ∧
    arbeitnehmerAngehoerig false ⟨ja, ja, ja⟩ false = nein ∧ arbeitgeberAngehoerig true ⟨ja, ja, ja⟩ ⟨true, false, false, true⟩ = offen ∧
    arbeitnehmerAngehoerig true ⟨ja, ja, ja⟩ true = offen ∧ arbeitnehmerAngehoerig true ⟨ja, nein, ja⟩ true = offen := by decide

/-- **Satz (Reihenfolge § 9):** Mehrere Betriebe und abgegrenzte Teile gehen der Frage nach der Bedeutung vor; nur im ungegliederten Betrieb entscheidet sie. -/
theorem arbvg_kollision_reihenfolge (d m : Wertung) (bv : Bool) :
    kollision ja .mehrereBetriebe d m bv = .jeBetrieb ∧ kollision ja .abgegrenzteTeile d m bv = .jeTeil ∧
    kollision nein .ungegliedert d m bv = .keineKollision := by
  cases d <;> cases m <;> cases bv <;> decide

/-- **Satz (ungegliederter Betrieb):** Erfassen die Verträge dieselben Gruppen: mit maßgeblichem Bereich dessen Vertrag (auch bei Feststellung durch
Betriebsvereinbarung), sonst der nach der größeren Arbeitnehmerzahl. Bei je einem Vertrag für verschiedene Gruppen keine Kollision. -/
theorem arbvg_mischbetrieb :
    kollision ja .ungegliedert ja ja false = .massgeblicherBereich ∧ kollision ja .ungegliedert ja offen true = .massgeblicherBereich ∧
    kollision ja .ungegliedert ja nein false = .groessereArbeitnehmerzahl ∧ kollision ja .ungegliedert ja offen false = .offen ∧
    kollision ja .ungegliedert nein ja false = .keineKollision ∧ kollision ja .ungegliedert offen ja false = .offen := by decide

/-- **Satz (überwiegende Beschäftigung, Grenze beidseitig):** Eine Stunde mehr entscheidet; bei Gleichstand die Arbeitnehmerzahl; bei zweimal Gleichstand offen;
ohne abgegrenzte Einheiten oder ohne verschiedene Verträge nicht anwendbar. -/
theorem arbvg_ueberwiegende_beschaeftigung :
    personKv .mehrereBetriebe true 20 19 1 9 = .ersterKv ∧ personKv .abgegrenzteTeile true 19 20 9 1 = .zweiterKv ∧
    personKv .mehrereBetriebe true 20 20 500 499 = .ersterKv ∧ personKv .mehrereBetriebe true 20 20 499 500 = .zweiterKv ∧
    personKv .mehrereBetriebe true 20 20 500 500 = .offen ∧ personKv .ungegliedert true 30 1 1 1 = .nichtAnwendbar ∧
    personKv .mehrereBetriebe false 30 1 1 1 = .nichtAnwendbar := by decide

/-- **Satz (Wirksamkeitsbeginn):** Ohne Bestimmung der Folgetag der Kundmachung, auch über den Jahreswechsel; die Bestimmung geht vor. -/
theorem arbvg_wirksamkeitsbeginn :
    wirksamAb none ⟨2026, 12, 31⟩ = ⟨2027, 1, 1⟩ ∧ wirksamAb (some ⟨2026, 1, 1⟩) ⟨2026, 3, 4⟩ = ⟨2026, 1, 1⟩ := by decide

/-- **Satz (Außenseiter):** Ohne angehörigen Arbeitgeber keine Wirkung; mit ihm erfasst der Vertrag auch Nichtmitglieder, aber nur im Geltungsbereich: Wer
außerhalb steht (eine Angestellte beim Vertrag für Arbeiter), ist nicht erfasst; Mitglieder sind nicht Außenseiter. -/
theorem arbvg_aussenseiter (b : Bereich) :
    aussenseiterWirkung nein b false = nein ∧ aussenseiterWirkung ja ⟨ja, ja, ja⟩ false = ja ∧ aussenseiterWirkung ja ⟨ja, ja, ja⟩ true = nein ∧
    aussenseiterWirkung ja ⟨ja, ja, nein⟩ false = nein := by
  cases b with
  | mk r f p => cases r <;> cases f <;> cases p <;> decide

/-- **Satz (Ablösung):** Erfasst der spätere Vertrag die Person und wirkt er schon, hebt er die Außenseiterwirkung auf, am Vortag seines Beginns noch nicht. -/
theorem arbvg_aussenseiter_abloesung :
    durchSpaeterenAufgehoben ja ⟨ja, ja, ja⟩ ⟨2026, 5, 1⟩ ⟨2026, 5, 1⟩ = ja ∧ durchSpaeterenAufgehoben ja ⟨ja, ja, ja⟩ ⟨2026, 5, 1⟩ ⟨2026, 4, 30⟩ = nein ∧
    durchSpaeterenAufgehoben ja ⟨ja, ja, nein⟩ ⟨2026, 5, 1⟩ ⟨2026, 6, 1⟩ = nein ∧ durchSpaeterenAufgehoben nein ⟨ja, ja, ja⟩ ⟨2026, 5, 1⟩ ⟨2026, 6, 1⟩ = nein := by
  decide

/-- **Satz (Normwirkung):** Regeln nur zwischen den Parteien wirken nicht unmittelbar. -/
theorem arbvg_normwirkung (b : Bereich) : unmittelbarVerbindlich true b = nein := by
  cases b with
  | mk r f p => cases r <;> cases f <;> cases p <;> decide

/-- **Satz (keine Frist):** Liegt weder neuer Vertrag noch Einzelvereinbarung vor, gilt die Nachwirkung an jedem Tag ab dem Erlöschen. -/
theorem arbvg_nachwirkung_ohne_zeitablauf (e tag : Datum) (w : Wertung) (h : Datum.lt tag e = false) :
    nachwirktAm ⟨e, true, none, w, none⟩ tag = ja := by
  simp [nachwirktAm, schonWirksam, h]

/-- **Satz (Ende und Grenztag):** Ab dem Wirksamkeitsbeginn des gleichartigen neuen Vertrags oder der Einzelvereinbarung endet sie, am Vortag noch nicht;
ein Vertrag anderer Art lässt sie bestehen. -/
theorem arbvg_nachwirkung_ende :
    nachwirktAm ⟨⟨2026, 1, 1⟩, true, some ⟨2026, 5, 1⟩, ja, none⟩ ⟨2026, 4, 30⟩ = ja ∧
    nachwirktAm ⟨⟨2026, 1, 1⟩, true, some ⟨2026, 5, 1⟩, ja, none⟩ ⟨2026, 5, 1⟩ = nein ∧
    nachwirktAm ⟨⟨2026, 1, 1⟩, true, some ⟨2026, 5, 1⟩, nein, none⟩ ⟨2026, 5, 1⟩ = ja ∧
    nachwirktAm ⟨⟨2026, 1, 1⟩, true, some ⟨2026, 5, 1⟩, offen, none⟩ ⟨2026, 5, 1⟩ = offen ∧
    nachwirktAm ⟨⟨2026, 1, 1⟩, true, none, offen, some ⟨2026, 3, 1⟩⟩ ⟨2026, 3, 1⟩ = nein ∧
    nachwirktAm ⟨⟨2026, 1, 1⟩, true, none, offen, some ⟨2026, 3, 1⟩⟩ ⟨2026, 2, 28⟩ = ja ∧
    nachwirktAm ⟨⟨2026, 1, 1⟩, true, none, offen, some ⟨2026, 1, 1⟩⟩ ⟨2026, 1, 1⟩ = nein ∧
    nachwirktAm ⟨⟨2026, 1, 1⟩, true, none, offen, some ⟨2025, 12, 31⟩⟩ ⟨2026, 2, 1⟩ = offen ∧
    nachwirktAm ⟨⟨2026, 1, 1⟩, true, some ⟨2026, 1, 15⟩, ja, some ⟨2025, 12, 31⟩⟩ ⟨2026, 2, 1⟩ = nein ∧
    nachwirktAm ⟨⟨2026, 1, 1⟩, false, none, offen, none⟩ ⟨2026, 2, 1⟩ = nein ∧
    nachwirktAm ⟨⟨2026, 1, 1⟩, true, none, offen, none⟩ ⟨2025, 12, 31⟩ = nein := by decide

end AustrianLawLean.ArbVG.Kollektivvertragsangehoerigkeit8
