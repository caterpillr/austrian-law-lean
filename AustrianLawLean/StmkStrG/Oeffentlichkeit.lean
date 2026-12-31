import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Landes-Straßenverwaltungsgesetz 1964: wann eine Straße öffentlich ist und wer sie benützen darf (§§ 2 bis 6 und 54)

Fassung: RIS, Landesrecht Steiermark, Stichtag 29. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000068.
Geltende Dokumente, alle seit 5. 7. 2008: § 2 `LST40000908`, § 3 `LST40000909`, § 4 `LST40000910`, § 5 `LST40000911`,
§ 6 `LST40000912`, § 54 `LST40000958`.

Zitate (RIS, Landesrecht Steiermark, Gesetzesnummer 20000068):
* **§ 2 Abs 1:** „Öffentliche Straßen sind im Sinne dieses Gesetzes alle Straßen, die entweder von den zuständigen Stellen bestimmungsgemäß dem öffentlichen Verkehr gewidmet worden sind oder die in langjähriger Übung allgemein, ohne Einschränkung und unabhängig vom Willen des Grundeigentümers und dritter Personen für ein dringendes Verkehrsbedürfnis benützt werden.“
* **§ 3:** „Bestehen Zweifel, ob eine Straße als öffentlich anzusehen ist oder in welchem Umfang sie der allgemeinen Benützung freisteht (Gemeingebrauch), entscheidet die Gemeinde auf Antrag oder von Amts wegen.“
* **§ 4 Abs 1:** „Der Entscheidung hat eine mündliche, mit einem Augenschein verbundene Verhandlung voranzugehen, deren Abhaltung ortsüblich zu verlautbaren ist und zu der sämtliche, dem Amt bekannte Beteiligte persönlich zu laden sind.“
* **§ 4 Abs 2:** „Parteien, die aus einem privatrechtlichen Titel Einwendungen erheben, sind vor die ordentlichen Gerichte zu verweisen, wenn hierüber ein gütliches Übereinkommen nicht erzielt wird.“
* **§ 4 Abs 3:** „Der Bescheid, mit dem die Öffentlichkeit ausgesprochen wird, muß zum Ausdruck bringen, für welche Arten des öffentlichen Verkehrs (Fahr-, Reit-, Radfahr-, Fußgeherverkehr usw.) die Straße benützt werden kann.“
* **§ 5:** „Die bestimmungsgemäße Benützung einer öffentlichen Straße zum Verkehr ist jedermann gestattet und darf von niemandem eigenmächtig behindert werden.“
* **§ 6 Abs 1:** „Läßt sich ein dringendes Verkehrsbedürfnis in anderer Weise ohne unverhältnismäßige Kosten nicht befriedigen oder wird die Umlegung einer öffentlichen Straße aus wichtigen Gründen notwendig, so kann auch eine bestehende Privatstraße auf Antrag einer oder mehrerer Gemeinden oder der Landesregierung von der Bezirksverwaltungsbehörde oder, wenn sich die Straße auf mehrere politische Bezirke erstreckt, von der Landesregierung nach Anhören der bisher Berechtigten und Feststellung des unabweislichen Bedürfnisses auf Grund eines Augenscheines durch Enteignung als öffentlich erklärt werden.“
* **§ 6 Abs 2:** „Handelt es sich um eine Privatstraße, die Zwecken einer öffentlichen Eisenbahn, eines öffentlichen Flughafens (Landungsplatzes) oder militärischen Zwecken dient, so ist im Einvernehmen mit der Eisenbahn- oder Luftfahrtbehörde oder der zuständigen Militärbehörde vorzugehen.“
* **§ 54 Abs 1:** „Jede Benützung von Straßen und der dazugehörigen Anlagen (§ 10) für einen anderen als den bestimmungsgemäßen Zweck bedarf der Zustimmung der Straßenverwaltung. Durch die besondere Inanspruchnahme der Straße auf Grund einer solchen Bewilligung kann ein dingliches Recht nicht ersessen werden.“
* **§ 54 Abs 2:** „Die mit der Bewilligung zur Straßenbenützung verbundenen Verpflichtungen gehen auf den jeweiligen Benützer der Liegenschaft oder Anlage, zu deren Gunsten sie erteilt wurde, über. Mehrere Verpflichtete haften zur ungeteilten Hand.“

Keine Rechtsauskunft. Siehe README.

Annahme aller Funktionen: Die Straße ist keine Bundesstraße (§ 1 Abs 1 nimmt Bundesstraßen aus).

## Geltungsbeginn

Die modellierte Fassung gilt seit 5. 7. 2008 (LGBl. Nr. 60/2008). `oeffentlichAm` nimmt den Stichtag der Beurteilung und sagt `none`
davor. Die früheren Fassungen (ab 16. 7. 1964) sind nicht gelesen. Die übrigen Funktionen geben den Inhalt der modellierten Fassung wieder.
Das Gesetz hat in diesen Bestimmungen keine Fristen; die COVID-Fristenunterbrechung 2020 berührt sie nicht.

## Lesarten

* **Zehn Jahre:** Das Gesetz sagt ‚langjährig‘. Das Modell verlangt nach der Rechtsprechung des VwGH mindestens 120 Monate
  ununterbrochener Übung unmittelbar vor der Einleitung des Feststellungsverfahrens.
* **Einzige Zufahrt:** Ist der Weg die einzige Zufahrt zu landwirtschaftlich genutzten oder zu bebauten Grundstücken, liegt das dringende
  Verkehrsbedürfnis vor. Die Benützung durch zivilrechtlich Berechtigte bleibt aber außer Betracht: Braucht den Weg so nur, wer ein
  privates Recht daran hat, trägt die einzige Zufahrt nichts bei. Dazu zählen auch Besucher, Handwerker, Ärzte, Post und
  Zustelldienste der Berechtigten (VwGH 2009/06/0092, zu einer liegenschaftsgebundenen Vereinbarung). Sonst ist das Bedürfnis eine Wertung der Eingabe, ebenfalls ohne die
  privatrechtlich Berechtigten.
* **Gehsteig:** VwGH 82/06/0159 stammt von 1985. Seit 20. 8. 2002 verlangt § 25a Abs 1 für das Anlegen und Abändern von Zu- und Abfahrten
  eine Zustimmung (`AustrianLawLean.StmkStrG.Anrainer`). `gehsteigUeberfahrenBestimmungsgemaess` betrifft deshalb nur das Ein- und
  Ausfahren mit dem PKW als Benützung nach § 54, nicht die Zufahrt selbst.
* **§ 6 Abs 1:** Das Wort ‚kann‘ gibt der Behörde Ermessen: Sind die Voraussetzungen erfüllt, ist das Ergebnis offen, fehlt eine, ist es
  nein.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 29. 12. 2026: § 2 91 Treffer (die 50 neuesten gelesen), § 6 7 Treffer (alle gelesen), § 54 5 Treffer
(alle gelesen). OGH, VfGH und LVwG nicht abgefragt.

* **VwGH 13. 10. 2010, 2007/06/0248** (`ECLI:AT:VWGH:2010:2007060248.X01`): Für den Gemeingebrauch müssen die langjährige Übung und das
  dringende Verkehrsbedürfnis beide vorliegen.
* **VwGH 21. 1. 1999, 97/06/0184** (`ECLI:AT:VWGH:1999:1997060184.X02`): »Unter "langjähriger Übung" gemäß § 2 Abs 1 c Stmk LStVwG 1964 ist
  ein mindestens zehnjähriger Gebrauch zu verstehen« und er muss in einem ununterbrochenen Zeitraum vor der Einleitung des
  Feststellungsverfahrens erfolgt sein.
* **VwGH 28. 11. 2014, 2011/06/0096** (`ECLI:AT:VWGH:2014:2011060096.X05`): Die einzige Zufahrt zu anrainenden bebauten Grundstücken
  begründet bereits ein dringendes Verkehrsbedürfnis.
* **VwGH 20. 9. 2012, 2009/06/0092** (`ECLI:AT:VWGH:2012:2009060092.X05`): Die einzige Zufahrt zu landwirtschaftlich genutzten oder
  bebauten Grundstücken genügt, »wobei aber die Benützung durch zivilrechtlich Berechtigte außer Betracht zu bleiben hat«.
* **VwGH 20. 9. 2012, 2009/06/0092** (`ECLI:AT:VWGH:2012:2009060092.X06`): Zu einer liegenschaftsgebundenen Vereinbarung: Auch
  Besucher, Professionisten, Ärzte, Versorgungsunternehmen und Zustelldienste benützen den Weg auf Grund dieser Vereinbarung, ihre
  Benützung begründet kein dringendes Verkehrsbedürfnis.
* **VwGH 5. 11. 2026, Ra 2026/06/0183** (`ECLI:AT:VWGH:2026:RA2026060183.L01`): Niemand hat einen Rechtsanspruch auf die Feststellung der
  Öffentlichkeit einer Straße, sofern das Gesetz nichts Abweichendes regelt.
* **VwGH 30. 6. 1994, 91/06/0244** (`ECLI:AT:VWGH:1994:1991060244.X02`): Das Feststellungsverfahren setzt voraus, dass die Frage nicht
  eindeutig beantwortet werden kann.
* **VwGH 19. 9. 1985, 82/06/0159** (`ECLI:AT:VWGH:1985:1982060159.X03`): Dem Anlieger steht grundsätzlich das Recht zu, Ein- und
  Ausfahrten herzustellen (Frontrecht), sofern nicht ein ausdrückliches Verbot besteht; das Überfahren des Gehsteiges zur Ein- und Ausfahrt
  mit einem PKW ist dann kein anderer als der bestimmungsgemäße Zweck.
* **VwGH 10. 4. 2025, Ra 2025/06/0084** (`ECLI:AT:VWGH:2025:RA2025060084.L02`): § 54 Abs 1 ist nach der Rechtsprechung des VfGH
  verfassungsrechtlich unbedenklich, weil die Straßenverwaltung zu einem grundrechtskonformen Vorgehen verpflichtet ist.

## Befunde

* **Benützung allein genügt nicht (`uebung_braucht_bedarf`):** Auch jahrzehntelange Benützung macht eine nicht gewidmete Straße nicht
  öffentlich, wenn kein dringendes Verkehrsbedürfnis besteht.
* **Wer ein privates Recht hat, zählt nicht (`privatberechtigte_zaehlen_nicht`):** Brauchen die einzige Zufahrt nur privatrechtlich
  Berechtigte und wer zu ihnen kommt, wirkt sie wie keine einzige Zufahrt.
* **Unter zehn Jahren hilft die Übung nicht (`unter_zehn_jahren`).**

## Nicht modelliert

* @nicht-modelliert 20000068/p2@LST40000908/abs2: Aufzählung der Bestandteile einer Straße (Katalog)
* @nicht-modelliert 20000068/p2@LST40000908/abs3: Verweis auf das Baugesetz für baurechtliche Begriffe, ohne eigene Rechtsfolge
* Nicht gerechnet ist, ob eine Öffentlichkeit nur für einen Längsteil einer Straße möglich ist (nach VwGH 87/17/0185 nicht).
* @nicht-modelliert 20000068/p54@LST40000958/abs2/satz3: Novellenvermerk des RIS, kein Normtext
* @nicht-modelliert 20000068/p6@LST40000912/abs1/satz2: entsprechende Anwendung der §§ 50 und 51 (die Regeln selbst stehen in
  `AustrianLawLean.StmkStrG.Enteignungsverfahren`; was ‚entsprechend‘ für Behörden und Verfahren heißt, ist nicht gerechnet)
-/

-- Modultabelle: §§ 2 bis 6, 54 Stmk. Landes-Straßenverwaltungsgesetz 1964 (Öffentlichkeit von Straßen, Gemeingebrauch, Öffentlicherklärung von Privatstraßen) | `uebung_braucht_bedarf`, `unter_zehn_jahren`, `privatberechtigte_zaehlen_nicht`

namespace AustrianLawLean.StmkStrG.Oeffentlichkeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ab diesem Tag gilt die modellierte Fassung (5. 7. 2008). -/
def giltAb : Datum := ⟨2008, 7, 5⟩

/-! ## § 2 Abs 1: öffentliche Straßen -/

/-- Tatsachen und Wertungen zu einer Straße. -/
structure Strasse where
  /-- Von den zuständigen Stellen dem öffentlichen Verkehr gewidmet. -/
  gewidmet : Bool
  /-- Ununterbrochene Übung unmittelbar vor der Einleitung des Feststellungsverfahrens, in vollen Monaten. -/
  uebungMonate : Nat
  /-- Die Benützung steht allgemein offen. -/
  allgemein : Wertung
  /-- Die Benützung erfolgt ohne Einschränkung. -/
  ohneEinschraenkung : Wertung
  /-- Die Benützung ist vom Willen des Grundeigentümers und dritter Personen unabhängig. -/
  unabhaengigVomWillen : Wertung
  /-- Die Straße ist die einzige Zufahrt zu landwirtschaftlich genutzten oder zu anrainenden bebauten Grundstücken. -/
  einzigeZufahrt : Bool
  /-- Als einzige Zufahrt brauchen sie nur Personen, die zivilrechtlich dazu berechtigt sind (etwa mit verbüchertem Wegerecht),
      und wer im Zusammenhang mit deren Wohnen oder Wirtschaften kommt: Besucher, Handwerker, Ärzte, Post und Zustelldienste. -/
  nurPrivatBerechtigte : Bool
  /-- Dringendes Verkehrsbedürfnis aus anderen Gründen, ohne die zivilrechtlich Berechtigten gemessen. -/
  dringenderBedarf : Wertung

/-- **§ 2 Abs 1**: Das dringende Verkehrsbedürfnis; die einzige Zufahrt genügt, wenn nicht nur zivilrechtlich Berechtigte sie brauchen
    (VwGH 2009/06/0092). -/
def bedarf (s : Strasse) : Wertung := oder (ofBool (s.einzigeZufahrt && !s.nurPrivatBerechtigte)) s.dringenderBedarf

/-- **§ 2 Abs 1 zweiter Fall**: öffentlich kraft langjähriger Übung.
    @key 20000068/p2@LST40000908/abs1 -/
def kraftUebung (s : Strasse) : Wertung :=
  und (ofBool (decide (120 ≤ s.uebungMonate)))
    (und s.allgemein (und s.ohneEinschraenkung (und s.unabhaengigVomWillen (bedarf s))))

/-- **§ 2 Abs 1**: öffentlich durch Widmung oder kraft Übung.
    @key 20000068/p2@LST40000908/abs1 -/
def oeffentlich (s : Strasse) : Wertung := oder (ofBool s.gewidmet) (kraftUebung s)

/-- `oeffentlich` zum Stichtag `tag`; `none` vor der modellierten Fassung. -/
def oeffentlichAm (tag : Datum) (s : Strasse) : Option Wertung :=
  if Datum.lt tag giltAb then none else some (oeffentlich s)

/-- Ein seit zwanzig Jahren von allen benützter Zufahrtsweg zu Häusern, nicht gewidmet. -/
def musterZufahrt : Strasse :=
  { gewidmet := false, uebungMonate := 240, allgemein := ja, ohneEinschraenkung := ja, unabhaengigVomWillen := ja,
    einzigeZufahrt := true, nurPrivatBerechtigte := false, dringenderBedarf := offen }

example : oeffentlich musterZufahrt = ja := by decide
example : oeffentlich { musterZufahrt with einzigeZufahrt := false, dringenderBedarf := nein } = nein := by decide
example : oeffentlich { musterZufahrt with einzigeZufahrt := false } = offen := by decide
example : oeffentlich { musterZufahrt with uebungMonate := 119 } = nein := by decide
example : oeffentlich { musterZufahrt with uebungMonate := 120 } = ja := by decide
example : oeffentlich { musterZufahrt with unabhaengigVomWillen := nein } = nein := by decide
example : oeffentlich { musterZufahrt with gewidmet := true, uebungMonate := 0 } = ja := by decide
example : oeffentlichAm ⟨2008, 7, 4⟩ musterZufahrt = none := by decide
example : oeffentlichAm ⟨2008, 7, 5⟩ musterZufahrt = some ja := by decide

/-- Ohne Widmung genügt die Benützung allein nie: Fehlt das dringende Verkehrsbedürfnis, ist die Straße nicht öffentlich
    (VwGH 2007/06/0248). -/
theorem uebung_braucht_bedarf (s : Strasse) (hw : s.gewidmet = false) (hz : s.einzigeZufahrt = false)
    (hb : s.dringenderBedarf = nein) : oeffentlich s = nein := by
  obtain ⟨g, m, a, e, u, z, p, b⟩ := s
  subst hw hz hb
  cases h : decide (120 ≤ m) <;> cases a <;> cases e <;> cases u <;> simp [oeffentlich, kraftUebung, bedarf, h, oder, und, ofBool]

example : oeffentlich { musterZufahrt with uebungMonate := 600, einzigeZufahrt := false, dringenderBedarf := nein } = nein :=
  uebung_braucht_bedarf _ rfl rfl rfl

/-- Ohne Widmung und unter zehn Jahren Übung ist die Straße nicht öffentlich, wie immer die Wertungen ausgehen (VwGH 97/06/0184). -/
theorem unter_zehn_jahren (s : Strasse) (hw : s.gewidmet = false) (hm : s.uebungMonate < 120) : oeffentlich s = nein := by
  obtain ⟨g, m, a, e, u, z, p, b⟩ := s
  subst hw
  have h : decide (120 ≤ m) = false := decide_eq_false (Nat.not_le.mpr hm)
  cases a <;> cases e <;> cases u <;> cases z <;> cases p <;> cases b <;>
    simp [oeffentlich, kraftUebung, bedarf, h, oder, und, ofBool]

example : oeffentlich { musterZufahrt with uebungMonate := 60 } = nein := unter_zehn_jahren _ rfl (by decide)

/-- Brauchen die Zufahrt nur zivilrechtlich Berechtigte, ändert es nichts, dass sie die einzige ist (VwGH 2009/06/0092,
    `ECLI:AT:VWGH:2012:2009060092.X05`). -/
theorem privatberechtigte_zaehlen_nicht (s : Strasse) (h : s.nurPrivatBerechtigte = true) :
    oeffentlich s = oeffentlich { s with einzigeZufahrt := false } := by
  obtain ⟨g, m, a, e, u, z, p, b⟩ := s
  subst h
  simp [oeffentlich, kraftUebung, bedarf]

example : oeffentlich { musterZufahrt with nurPrivatBerechtigte := true, dringenderBedarf := nein } = nein := by decide
example : oeffentlich { musterZufahrt with nurPrivatBerechtigte := true } = offen := by decide

/-! ## §§ 3 und 4: Feststellung der Öffentlichkeit -/

/-- **§ 3**: Die Gemeinde entscheidet, wenn Zweifel bestehen, auf Antrag oder von Amts wegen; ohne Zweifel findet das Verfahren nicht statt
    (VwGH 91/06/0244). `true`: Ein Feststellungsverfahren kann geführt werden.
    @key 20000068/p3@LST40000909 -/
def feststellungsverfahrenMoeglich (zweifel antrag vonAmtsWegen : Bool) : Bool := zweifel && (antrag || vonAmtsWegen)

/-- **§ 3**: Hat jemand einen Anspruch darauf, dass die Gemeinde die Öffentlichkeit feststellt? Nein, ein Antrag ist nur eine Anregung
    (VwGH Ra 2026/06/0183); Gesetzestext: keine Regel über einen Anspruch.
    Ausgewiesen: gibt nur den Rechtssatz wieder, keine Rechnung. -/
def anspruchAufFeststellung : Bool := false

/-- **§ 4 Abs 1**: Ist das Verfahren vor der Entscheidung vollständig: Verhandlung mit Augenschein, ortsüblich verlautbart, alle bekannten
    Beteiligten persönlich geladen.
    @key 20000068/p4@LST40000910/abs1 -/
def verfahrenVollstaendig (verhandlungMitAugenschein verlautbart bekannteGeladen : Bool) : Bool :=
  verhandlungMitAugenschein && verlautbart && bekannteGeladen

/-- **§ 4 Abs 2**: Sind Parteien mit privatrechtlichen Einwendungen vor das Gericht zu verweisen? Nur wenn sie solche erheben und kein
    gütliches Übereinkommen zustande kommt.
    @key 20000068/p4@LST40000910/abs2 -/
def anDasGerichtZuVerweisen (privatrechtlicheEinwendung einigung : Bool) : Bool := privatrechtlicheEinwendung && !einigung

/-- Arten des öffentlichen Verkehrs nach § 4 Abs 3; `sonstige` steht für ‚usw‘. -/
inductive Verkehrsart where
  | fahr | reit | radfahr | fussgeher | sonstige
  deriving DecidableEq, Repr

/-- **§ 4 Abs 3**: Ein Bescheid, der die Öffentlichkeit ausspricht, muss die Verkehrsarten nennen.
    @key 20000068/p4@LST40000910/abs3 -/
def bescheidNenntVerkehrsarten (spricht_oeffentlich_aus : Bool) (arten : List Verkehrsart) : Bool :=
  !spricht_oeffentlich_aus || !arten.isEmpty

example : feststellungsverfahrenMoeglich true true false = true := by decide
example : feststellungsverfahrenMoeglich true false true = true := by decide
example : feststellungsverfahrenMoeglich true false false = false := by decide
example : feststellungsverfahrenMoeglich false true true = false := by decide
example : verfahrenVollstaendig true true true = true := by decide
example : verfahrenVollstaendig true false true = false := by decide
example : anDasGerichtZuVerweisen true false = true := by decide
example : anDasGerichtZuVerweisen true true = false := by decide
example : bescheidNenntVerkehrsarten true [] = false := by decide
example : bescheidNenntVerkehrsarten true [.fussgeher] = true := by decide

/-! ## §§ 5 und 54: Gemeingebrauch und besondere Benützung -/

/-- **§§ 5 und 54 Abs 1**: Darf man eine öffentliche Straße so benützen? Bestimmungsgemäß jedermann; zu anderem Zweck nur mit Zustimmung
    der Straßenverwaltung.
    @key 20000068/p5@LST40000911
    @key 20000068/p54@LST40000958/abs1/satz1 -/
def benuetzungGestattet (bestimmungsgemaess zustimmungStrassenverwaltung : Bool) : Bool :=
  bestimmungsgemaess || zustimmungStrassenverwaltung

/-- **§ 5**: Ist die Behinderung verboten? Eigenmächtige ja; zu anderen Behinderungen sagt § 5 nichts (`none`).
    @key 20000068/p5@LST40000911 -/
def behinderungVerboten (eigenmaechtig : Bool) : Option Bool := if eigenmaechtig then some true else none

/-- **§ 54 Abs 1 Satz 2**: Kann durch die Inanspruchnahme aufgrund der Bewilligung ein dingliches Recht ersessen werden? Nein; ohne
    Bewilligung sagt der Satz nichts (`none`).
    @key 20000068/p54@LST40000958/abs1/satz2 -/
def ersitzungDurchInanspruchnahme (aufGrundBewilligung : Bool) : Option Bool :=
  if aufGrundBewilligung then some false else none

/-- **§ 54 Abs 2 Satz 1**: Trifft die Verpflichtung die Person? Ja, wenn sie mit der Bewilligung verbunden ist und die Person jetzt die
    begünstigte Liegenschaft oder Anlage benützt.
    @key 20000068/p54@LST40000958/abs2/satz1 -/
def verpflichtet (mitBewilligungVerbunden benuetztBeguenstigteLiegenschaft : Bool) : Bool :=
  mitBewilligungVerbunden && benuetztBeguenstigteLiegenschaft

/-- **§ 54 Abs 2 Satz 2**: Von jeder von mehreren Verpflichteten kann der ganze offene Betrag (in Cent) verlangt werden. Ausgewiesen:
    gibt den offenen Betrag unverändert zurück; bei null Verpflichteten `none` (unmögliche Eingabe).
    @key 20000068/p54@LST40000958/abs2/satz2 -/
def vonEinemForderbar (offenCent verpflichtete : Nat) : Option Nat := if verpflichtete = 0 then none else some offenCent

/-- **§ 54 Abs 1** (VwGH 82/06/0159, vor § 25a; die Zufahrt selbst braucht die Zustimmung nach § 25a Abs 1): Ist das Überfahren des Gehsteigs zur Ein- und Ausfahrt des Anliegers mit einem PKW bestimmungsgemäß?
    Ohne ausdrückliches Verbot ja; mit einem solchen sagt der Rechtssatz nichts (`none`).
    @key 20000068/p54@LST40000958/abs1/satz1 -/
def gehsteigUeberfahrenBestimmungsgemaess (ausdruecklichesVerbot : Bool) : Option Bool :=
  if ausdruecklichesVerbot then none else some true

example : gehsteigUeberfahrenBestimmungsgemaess false = some true := by decide
example : gehsteigUeberfahrenBestimmungsgemaess true = none := by decide
example : benuetzungGestattet true false = true := by decide
example : benuetzungGestattet false false = false := by decide
example : benuetzungGestattet false true = true := by decide
example : behinderungVerboten true = some true := by decide
example : behinderungVerboten false = none := by decide
example : ersitzungDurchInanspruchnahme true = some false := by decide
example : ersitzungDurchInanspruchnahme false = none := by decide
example : verpflichtet true true = true := by decide
example : verpflichtet true false = false := by decide
example : verpflichtet false true = false := by decide
example : vonEinemForderbar 90000 3 = some 90000 := by decide
example : vonEinemForderbar 90000 0 = none := by decide

/-! ## § 6: Öffentlicherklärung von Privatstraßen -/

/-- Tatsachen und Wertungen zur Öffentlicherklärung. -/
structure Erklaerung where
  /-- Es handelt sich um eine bestehende Privatstraße. -/
  privatstrasse : Bool
  /-- Ein dringendes Verkehrsbedürfnis lässt sich anders nicht ohne unverhältnismäßige Kosten befriedigen. -/
  anderweitigUnverhaeltnismaessig : Wertung
  /-- Eine öffentliche Straße muss aus wichtigen Gründen umgelegt werden. -/
  umlegungNotwendig : Wertung
  /-- Antrag einer oder mehrerer Gemeinden oder der Landesregierung. -/
  antragGemeindeOderLandesregierung : Bool
  /-- Die bisher Berechtigten wurden angehört. -/
  berechtigteAngehoert : Bool
  /-- Das unabweisliche Bedürfnis wurde auf Grund eines Augenscheines festgestellt. -/
  beduerfnisMitAugenschein : Bool

/-- **§ 6 Abs 1**: Darf die Behörde die Privatstraße durch Enteignung als öffentlich erklären? Fehlt eine Voraussetzung, nein; sonst offen
    (‚kann‘, Ermessen). Ein gesonderter Bescheid über das Bedürfnis ist nicht nötig (VwGH 81/06/0041).
    @key 20000068/p6@LST40000912/abs1/satz1 -/
def erklaerbar (e : Erklaerung) : Wertung :=
  und (ofBool (e.privatstrasse && e.antragGemeindeOderLandesregierung && e.berechtigteAngehoert && e.beduerfnisMitAugenschein))
    (und (oder e.anderweitigUnverhaeltnismaessig e.umlegungNotwendig) offen)

/-- Die zuständige Behörde nach § 6 Abs 1. -/
inductive Behoerde where
  | bezirksverwaltungsbehoerde | landesregierung
  deriving DecidableEq, Repr

/-- **§ 6 Abs 1**: zuständig ist die Bezirksverwaltungsbehörde, bei mehreren politischen Bezirken die Landesregierung.
    @key 20000068/p6@LST40000912/abs1/satz1 -/
def zustaendig (politischeBezirke : Nat) : Option Behoerde :=
  if politischeBezirke = 0 then none
  else if politischeBezirke = 1 then some .bezirksverwaltungsbehoerde else some .landesregierung

/-- Zwecke, denen eine Privatstraße nach § 6 Abs 2 dienen kann. -/
inductive Zweck where
  | eisenbahn | flughafen | militaer | sonstiger
  deriving DecidableEq, Repr

/-- **§ 6 Abs 2**: Mit welcher Behörde ist Einvernehmen herzustellen? `none`: Abs 2 verlangt keines.
    @key 20000068/p6@LST40000912/abs2 -/
def einvernehmenMit : Zweck → Option String
  | .eisenbahn => some "Eisenbahnbehörde"
  | .flughafen => some "Luftfahrtbehörde"
  | .militaer => some "Militärbehörde"
  | .sonstiger => none

/-- Muster: Privatstraße, Antrag der Gemeinde, alles eingehalten, Bedarf anders nicht zu decken. -/
def musterErklaerung : Erklaerung :=
  { privatstrasse := true, anderweitigUnverhaeltnismaessig := ja, umlegungNotwendig := nein,
    antragGemeindeOderLandesregierung := true, berechtigteAngehoert := true, beduerfnisMitAugenschein := true }

example : erklaerbar musterErklaerung = offen := by decide
example : erklaerbar { musterErklaerung with antragGemeindeOderLandesregierung := false } = nein := by decide
example : erklaerbar { musterErklaerung with privatstrasse := false } = nein := by decide
example : erklaerbar { musterErklaerung with anderweitigUnverhaeltnismaessig := nein } = nein := by decide
example : erklaerbar { musterErklaerung with anderweitigUnverhaeltnismaessig := nein, umlegungNotwendig := ja } = offen := by decide
example : zustaendig 1 = some .bezirksverwaltungsbehoerde := by decide
example : zustaendig 2 = some .landesregierung := by decide
example : zustaendig 0 = none := by decide
example : einvernehmenMit .flughafen = some "Luftfahrtbehörde" := by decide
example : einvernehmenMit .sonstiger = none := by decide

end AustrianLawLean.StmkStrG.Oeffentlichkeit
