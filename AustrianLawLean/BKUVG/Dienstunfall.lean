import AustrianLawLean.ASVG.Arbeitsunfall

/-!
# Beamten-Kranken- und Unfallversicherung: Wann ist ein Unfall ein Dienstunfall (§ 90 B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG):
§ 90 (`NOR40264459`). Personenkreis: nach diesem Gesetz Unfallversicherte; für § 1 Abs 1 Z 25 bis 37 gilt nach § 117 das ASVG (`BKUVG.UvAllgemein.regime`).

Zitate:
* **§ 90 Abs 1:** „Dienstunfälle sind Unfälle, die sich im örtlichen, zeitlichen und ursächlichen Zusammenhang mit dem die Versicherung begründenden Dienstverhältnis oder mit der die Versicherung begründenden Funktion ereignen.“
* **§ 90 Abs 1a Satz 1:** „Dienstunfälle sind auch Unfälle, die sich im zeitlichen und ursächlichen Zusammenhang mit dem die Versicherung begründenden Dienstverhältnis oder mit der die Versicherung begründenden Funktion bei Telearbeit im engeren Sinn oder
  bei Telearbeit im weiteren Sinn ereignen.“
* **§ 90 Abs 2 Z 1:** „auf einem mit dem Dienstverhältnis (mit der die Versicherung begründenden Funktion) zusammenhängenden Weg zur oder von der Dienststätte;“
* **§ 90 Abs 2 Z 2 (Auszug):** „auf einem Weg von der Dienststätte oder der Wohnung zu einer Untersuchungs- oder Behandlungsstelle (wie freiberuflich tätiger Arzt, Ambulatorium, Krankenanstalt) zur Inanspruchnahme ärztlicher Hilfe (§ 63), Zahnbehandlung (§ 69) oder der
  Durchführung einer Vorsorge(Gesunden)untersuchung (§ 61a) und anschließend auf dem Weg zurück zur Dienststätte oder zur Wohnung, sofern dem Dienstgeber oder einer sonst zur Entgegennahme von solchen Mitteilungen befugten Person der Arztbesuch vor Antritt des Weges bekanntgegeben wurde“
* **§ 90 Abs 3:** „Verbotswidriges Handeln schließt die Annahme eines Dienstunfalles nicht aus.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "B-KUVG §90" --gericht Justiz` (42 Treffer, die ersten zehn gelesen; beim VwGH 0 Treffer).
* **OGH RS0084686 (ECLI:AT:OGH0002:1988:RS0084686), zu § 175 Abs 1 ASVG und § 90 B-KUVG:** »Führt eine eigenwirtschaftliche Tätigkeit nach ihrer Art und Dauer bei natürlicher Betrachtungsweise nur zu einer geringfügigen Unterbrechung der versicherten Tätigkeit und besteht
  noch ein innerer Zusammenhang zwischen dem Unfallgeschehen und der betrieblichen Tätigkeit, entfällt der Versicherungsschutz noch nicht.« Das Modell folgt ihr: Ist der Fall so, bleibt der Versicherungsschutz bestehen. Für den umgekehrten Fall (nicht geringfügige Unterbrechung) sagt der
  Rechtssatz nichts Ausdrückliches; das Modell liefert dann `offen`.
* **OGH RS0133633 (ECLI:AT:OGH0002:2021:RS0133633), zu § 175 ASVG und § 90 B-KUVG:** »Die bisherige Rechtsprechung des Abstellens auf ein Überwiegen der betrieblichen Nutzung des konkreten Unfallorts bei Unfällen während dienstlicher Tätigkeiten in den eigenen Wohnräumlichkeiten wird
  angesichts der zunehmenden Bedeutung von Homeoffice und der neueren deutschen Rechtsprechung nicht aufrecht erhalten. Entscheidendes Kriterium ist vielmehr, ob die objektivierte Handlungstendenz des Versicherten ausschließlich in Richtung einer dienstlichen Tätigkeit gerichtet ist.«
  Das Modell wendet das auf Unfälle in der eigenen Wohnung an (`inWohnung`); ob die Handlungstendenz ausschließlich dienstlich war, ist Eingabe.

## Befunde

* **In der Wohnung zählt die Handlungstendenz, nicht der Raum (`wohnung_handlungstendenz`):** Bei einem Unfall während dienstlicher Tätigkeit in den eigenen Wohnräumen ist er ein Dienstunfall genau dann, wenn die Handlungstendenz ausschließlich dienstlich war.
* **Verbotswidriges Handeln ändert nichts (`verbotswidrig_aendert_nichts`):** § 90 Abs 3; ausgewiesen, weil das Feld im Modell nicht gelesen wird.
* **Der Arztweg braucht die Bekanntgabe (`arztweg_ohne_bekanntgabe`):** Ohne Bekanntgabe des Arztbesuchs vor Antritt des Weges ist der Weg zum Arzt kein Dienstunfall nach Abs 2 Z 2 (für die Rückkehr gilt dasselbe, Teil der Wertung des Aufrufers).
* **Unterbrechung durch Eigenwirtschaftliches (`eigenwirtschaftlich_ohne_geringfuegigkeit_offen`):** Wer den Weg oder die Arbeit nicht nur geringfügig für eigene Zwecke unterbricht, bekommt `offen`; der Rechtssatz nennt nur, wann der Schutz „noch nicht“ entfällt.

Als „ausgewiesen“ gekennzeichnete Befunde entfalten nur die Definition (`decide` oder Umformung der Definition); sie sind keine zusätzliche Aussage über das Gesetz. Die Beispiele rechnen Zahlen vor.

**Annahmen und Lesarten:**
* Ob ein örtlicher, zeitlicher und ursächlicher Zusammenhang besteht (Abs 1), ist Wertung des Aufrufers (`zusammenhang`); das Modell prüft keine Tatsachen.
* Telearbeit nach Abs 1a wird in der Wohnung nach der Handlungstendenz beurteilt (Rechtssatz RS0133633 betrifft die Zeit vor oder neben Abs 1a; das Modell verbindet beides als Lesart).
* Bei den Tatbeständen des Abs 2 Z 3 bis 9 sind die Voraussetzungen im Einzelnen (etwa Nähe zur Dienststätte, Zusammenhang mit der Überweisung) Wertungen des Aufrufers.

## Nicht modelliert

* Die nahen Angehörigen, Coworking-Space und Nähe der Örtlichkeiten (§ 90 Abs 1a Z 1) rechnet `ASVG.Arbeitsunfall`, derselbe Wortlaut (`telearbeitsortEngerenSinn`).
* Private Lebensrisiken, Alkoholisierung und Verbindung mit dem Herzinfarkt (Rechtsprechung zur Kausalität), die Berufskrankheiten (§ 92, `BKUVG.UvAllgemein`) und gleichgestellte Unfälle (§ 91).
* Beweislast und Prüfung der ‚objektivierten Handlungstendenz‘ im Einzelfall: Eingabe des Aufrufers.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 90 B-KUVG (Dienstunfall, Homeoffice, eigenwirtschaftliche Unterbrechung) | `verbotswidrig_aendert_nichts`, `wohnung_handlungstendenz`, `arztweg_ohne_bekanntgabe`, `eigenwirtschaftlich_ohne_geringfuegigkeit_offen`, `bkuvg_90_wege`

namespace AustrianLawLean.BKUVG.Dienstunfall

/-- Auf welchem Tatbestand des § 90 ein Dienstunfall beruht. -/
inductive Tatbestand where
  /-- § 90 Abs 1: Zusammenhang mit dem Dienstverhältnis. -/
  | abs1
  /-- § 90 Abs 2 Z 1: Weg zur oder von der Dienststätte. -/
  | wegAbs2Z1
  /-- § 90 Abs 2 Z 2: Weg zu einer ärztlichen Untersuchungs- oder Behandlungsstelle, mit Bekanntgabe. -/
  | arztwegAbs2Z2
  /-- Unfall in den eigenen Wohnräumen bei ausschließlich dienstlicher Handlungstendenz (OGH RS0133633; § 90 Abs 1a). -/
  | wohnungDienstlich
  /-- § 90 Abs 1a: Telearbeit im weiteren Sinn, zeitlicher und ursächlicher Zusammenhang. -/
  | telearbeitAbs1a
  /-- § 90 Abs 2 Z 3: Verwahrung, Beförderung, Instandhaltung oder Erneuerung des Arbeitsgeräts. -/
  | arbeitsgeraetAbs2Z3
  /-- § 90 Abs 2 Z 4: andere Tätigkeit auf Weisung des Dienstgebers. -/
  | herangezogenAbs2Z4
  /-- § 90 Abs 2 Z 5: Inanspruchnahme einer gesetzlichen Vertretung des Personals. -/
  | vertretungAbs2Z5
  /-- § 90 Abs 2 Z 6: Weg zur Befriedigung lebenswichtiger Bedürfnisse oder diese selbst in der Nähe der Dienststätte (außerhalb der Wohnung). -/
  | beduerfnisAbs2Z6
  /-- § 90 Abs 2 Z 7: Weg zum Geldinstitut zur Behebung des Entgelts. -/
  | geldinstitutAbs2Z7
  /-- § 90 Abs 2 Z 8: Fahrgemeinschaft. -/
  | fahrgemeinschaftAbs2Z8
  /-- § 90 Abs 2 Z 9: Kind bringen oder abholen bei Aufsichtspflicht. -/
  | kinderwegAbs2Z9
  deriving DecidableEq, Repr

/-- Beurteilung eines Unfalls. -/
inductive Beurteilung where
  /-- Der Unfall ist ein Dienstunfall; der Tatbestand ist genannt. -/
  | dienstunfall (grund : Tatbestand)
  /-- Der Unfall ist nach dem Modell kein Dienstunfall. -/
  | keinDienstunfall
  /-- Das Modell entscheidet nicht (nicht geringfügige eigenwirtschaftliche Unterbrechung: der Rechtssatz sagt nur, wann der Schutz noch nicht entfällt). -/
  | offen
  deriving DecidableEq, Repr

/-- Sachverhalt eines Unfalls (Wertungen als Eingabe des Aufrufers). -/
structure Unfall where
  /-- Örtlicher, zeitlicher und ursächlicher Zusammenhang mit dem Dienstverhältnis (§ 90 Abs 1). -/
  zusammenhang : Bool
  /-- Der Unfall geschah in den eigenen Wohnräumen während einer dienstlichen Tätigkeit (OGH RS0133633). -/
  inWohnung : Bool
  /-- Die objektivierte Handlungstendenz war ausschließlich dienstlich (nur bei `inWohnung` erheblich). -/
  handlungstendenzDienstlich : Bool
  /-- Der Unfall ereignete sich auf dem mit dem Dienstverhältnis zusammenhängenden Weg zur oder von der Dienststätte (§ 90 Abs 2 Z 1). -/
  wegZurOderVonDienststaette : Bool
  /-- Der Unfall ereignete sich auf dem Weg zu oder von einer Untersuchungs- oder Behandlungsstelle (§ 90 Abs 2 Z 2). -/
  wegZuArzt : Bool
  /-- Der Arztbesuch wurde dem Dienstgeber oder einer befugten Person vor Antritt des Weges bekanntgegeben (§ 90 Abs 2 Z 2). -/
  arztbesuchBekanntgegeben : Bool
  /-- Eine eigenwirtschaftliche Tätigkeit hat die versicherte Tätigkeit unterbrochen (OGH RS0084686). -/
  eigenwirtschaftlichUnterbrochen : Bool
  /-- Die Unterbrechung war nach Art und Dauer geringfügig und der innere Zusammenhang besteht noch (OGH RS0084686). -/
  geringfuegigMitInneremZusammenhang : Bool
  /-- Telearbeit im weiteren Sinn (§ 90 Abs 1a Z 2, Abs 1b Satz 2): Abs 2 gilt dann nicht; `zusammenhang` meint hier zeitlich und ursächlich. -/
  telearbeitWeitererSinn : Bool
  /-- Untersuchung auf Grund gesetzlicher Vorschrift oder Anordnung der Versicherungsanstalt oder des Dienstgebers (§ 90 Abs 2 Z 2, zweiter Fall): Bekanntgabe nicht nötig. -/
  pflichtUntersuchung : Bool
  /-- Verwahrung, Beförderung, Instandhaltung oder Erneuerung des Arbeitsgeräts (§ 90 Abs 2 Z 3). -/
  arbeitsgeraet : Bool
  /-- Zu anderer Tätigkeit durch den Dienstgeber oder dessen Beauftragte herangezogen (§ 90 Abs 2 Z 4; gilt nicht kraft Homeoffice). -/
  herangezogen : Bool
  /-- Inanspruchnahme einer gesetzlichen Vertretung des Personals (§ 90 Abs 2 Z 5). -/
  vertretung : Bool
  /-- Weg zur oder von der Befriedigung lebenswichtiger persönlicher Bedürfnisse, oder diese selbst außerhalb der Wohnung in der Nähe der Dienststätte (§ 90 Abs 2 Z 6). -/
  beduerfnisZ6 : Bool
  /-- Weg zum oder vom Geldinstitut zur Behebung des Entgelts, mit unbarer Überweisung zusammenhängend (§ 90 Abs 2 Z 7). -/
  geldinstitut : Bool
  /-- Weg in einer Fahrgemeinschaft von Dienststättenangehörigen oder Versicherten, die auf einem Weg der Z 1 sind (§ 90 Abs 2 Z 8). -/
  fahrgemeinschaft : Bool
  /-- Weg zur oder von der Dienststätte mit dem Zweck, ein Kind zu Betreuung oder Schule zu bringen oder von dort abzuholen (§ 90 Abs 2 Z 9). Ein Weg, der nicht zur oder von der Dienststätte führt, zählt nicht. -/
  kinderweg : Bool
  /-- Für das Kind besteht eine Aufsichtspflicht. -/
  aufsichtspflicht : Bool
  /-- Verbotswidriges Handeln (§ 90 Abs 3: ohne Einfluss). -/
  verbotswidrig : Bool

/-- Ausgangswert nur für Beispiele, keine Voreinstellung für echte Fälle: kein Merkmal trifft zu. Wer einen Fall beurteilt, gibt alle Merkmale an. -/
def musterUnfall : Unfall :=
  { zusammenhang := false, inWohnung := false, handlungstendenzDienstlich := false, wegZurOderVonDienststaette := false,
    wegZuArzt := false, arztbesuchBekanntgegeben := false, eigenwirtschaftlichUnterbrochen := false, geringfuegigMitInneremZusammenhang := false,
    telearbeitWeitererSinn := false, pflichtUntersuchung := false, arbeitsgeraet := false, herangezogen := false,
    vertretung := false, beduerfnisZ6 := false, geldinstitut := false, fahrgemeinschaft := false,
    kinderweg := false, aufsichtspflicht := false, verbotswidrig := false }

/-- § 90 mit OGH RS0084686 und RS0133633. Personenkreis: nach diesem Gesetz Unfallversicherte (§ 117). `wegZurOderVonDienststaette` schließt den Weg zum ständigen Aufenthaltsort bei einer Unterkunft wegen
    der Entfernung ein (Z 1 zweiter Halbsatz). Bei Telearbeit im engeren Sinn (Homeoffice) gilt die Örtlichkeit für Z 1 bis 3 und 5 bis 9 als Dienststätte.
    @key p90/abs1 @key p90/abs1a/satz1 @key p90/abs1b/satz2 @key p90/abs2/satz1 @key p90/abs2/z1 @key p90/abs2/z2 @key p90/abs2/z3 @key p90/abs2/z4 @key p90/abs2/z5 @key p90/abs2/z6 @key p90/abs2/z7 @key p90/abs2/z8 @key p90/abs2/z9 @key p90/abs3 -/
def beurteilung (u : Unfall) : Beurteilung :=
  if u.telearbeitWeitererSinn then
    (if !u.zusammenhang then .keinDienstunfall
     else if u.eigenwirtschaftlichUnterbrochen && !u.geringfuegigMitInneremZusammenhang then .offen
     else .dienstunfall .telearbeitAbs1a)
  else if u.inWohnung then
    (if u.handlungstendenzDienstlich then .dienstunfall .wohnungDienstlich
     else if u.beduerfnisZ6 then .dienstunfall .beduerfnisAbs2Z6 else .keinDienstunfall)
  else if u.beduerfnisZ6 then .dienstunfall .beduerfnisAbs2Z6
  else if u.eigenwirtschaftlichUnterbrochen && !u.geringfuegigMitInneremZusammenhang then .offen
  else if u.zusammenhang then .dienstunfall .abs1
  else if u.wegZurOderVonDienststaette then .dienstunfall .wegAbs2Z1
  else if u.wegZuArzt && (u.arztbesuchBekanntgegeben || u.pflichtUntersuchung) then .dienstunfall .arztwegAbs2Z2
  else if u.arbeitsgeraet then .dienstunfall .arbeitsgeraetAbs2Z3
  else if u.herangezogen then .dienstunfall .herangezogenAbs2Z4
  else if u.vertretung then .dienstunfall .vertretungAbs2Z5
  else if u.geldinstitut then .dienstunfall .geldinstitutAbs2Z7
  else if u.fahrgemeinschaft then .dienstunfall .fahrgemeinschaftAbs2Z8
  else if u.kinderweg && u.aufsichtspflicht then .dienstunfall .kinderwegAbs2Z9
  else .keinDienstunfall

/-- § 90 Abs 1a Z 1 und 2, Abs 1b: Zählt der Ort der Telearbeit als Telearbeit im engeren Sinn (und damit als Dienststätte)? Wohnung des Versicherten immer; Wohnung eines nahen Angehörigen und Coworking-Space nur in der Nähe oder beim üblichen Arbeitsweg.
    @key p90/abs1a/z1/satz1 @key p90/abs1a/z1/lita @key p90/abs1a/z1/litb @key p90/abs1a/z1/litc @key p90/abs1a/z1/s1 @key p90/abs1a/z2 @key p90/abs1b/satz1 -/
def telearbeitsortEngerenSinn (o : ASVG.Arbeitsunfall.Telearbeitsort) (naheOderUeblich : Bool) : Bool := ASVG.Arbeitsunfall.engerenSinn o naheOderUeblich

/-- Befund (ausgewiesen, weil das Feld nicht gelesen wird): Verbotswidriges Handeln ändert die Beurteilung nicht (§ 90 Abs 3). -/
theorem verbotswidrig_aendert_nichts (u : Unfall) (b : Bool) : beurteilung { u with verbotswidrig := b } = beurteilung u := by
  rfl

/-- Befund (ausgewiesen: entfaltet die Definition): Bei einem Unfall in den eigenen Wohnräumen entscheidet die Handlungstendenz (OGH RS0133633), außer beim Weg zur Befriedigung eines Bedürfnisses (Z 6) oder bei Telearbeit im weiteren Sinn. -/
theorem wohnung_handlungstendenz (u : Unfall) (h : u.inWohnung = true) (ht : u.telearbeitWeitererSinn = false) (hz : u.beduerfnisZ6 = false) :
    beurteilung u = .dienstunfall .wohnungDienstlich ↔ u.handlungstendenzDienstlich = true := by
  unfold beurteilung
  simp [h, ht, hz]

/-- Befund (ausgewiesen: entfaltet die Definition): Der Weg zum Arzt ohne Bekanntgabe und ohne Pflicht zur Untersuchung ist für sich kein Dienstunfall (§ 90 Abs 2 Z 2), auch nicht bei verbotswidrigem Handeln. -/
theorem arztweg_ohne_bekanntgabe (b : Bool) : beurteilung { musterUnfall with wegZuArzt := true, verbotswidrig := b } = .keinDienstunfall := by
  rfl

/-- Befund (ausgewiesen: entfaltet die Definition): Eine nicht geringfügige eigenwirtschaftliche Unterbrechung (außerhalb der Wohnung, nicht Z 6) lässt das Modell offen. -/
theorem eigenwirtschaftlich_ohne_geringfuegigkeit_offen (u : Unfall) (h1 : u.inWohnung = false) (h2 : u.eigenwirtschaftlichUnterbrochen = true)
    (h3 : u.geringfuegigMitInneremZusammenhang = false) (ht : u.telearbeitWeitererSinn = false) (hz : u.beduerfnisZ6 = false) : beurteilung u = .offen := by
  simp [beurteilung, h1, h2, h3, ht, hz]

/-- Beispiele (jeder Ausgang): Unfall mit Zusammenhang (Dienstunfall nach Abs 1); Weg von der Dienststätte nach Hause (Abs 2 Z 1); Weg zum Arzt mit Bekanntgabe (Abs 2 Z 2); Sturz zu Hause beim Telefonieren
    für den Dienst bei ausschließlich dienstlicher Handlungstendenz; derselbe Sturz beim privaten Essen (kein Dienstunfall); geringfügige Unterbrechung des Wegs (Zigarettenkauf) mit Zusammenhang (bleibt Dienstunfall);
    längere private Besorgung (offen); Unfall ohne jeden Zusammenhang (kein Dienstunfall). -/
theorem beispiele_alle_ausgaenge :
    beurteilung { musterUnfall with zusammenhang := true } = .dienstunfall .abs1 ∧
    beurteilung { musterUnfall with wegZurOderVonDienststaette := true } = .dienstunfall .wegAbs2Z1 ∧
    beurteilung { musterUnfall with wegZuArzt := true, arztbesuchBekanntgegeben := true } = .dienstunfall .arztwegAbs2Z2 ∧
    beurteilung { musterUnfall with inWohnung := true, handlungstendenzDienstlich := true } = .dienstunfall .wohnungDienstlich ∧
    beurteilung { musterUnfall with inWohnung := true } = .keinDienstunfall ∧
    beurteilung { musterUnfall with wegZurOderVonDienststaette := true, eigenwirtschaftlichUnterbrochen := true, geringfuegigMitInneremZusammenhang := true } = .dienstunfall .wegAbs2Z1 ∧
    beurteilung { musterUnfall with wegZurOderVonDienststaette := true, eigenwirtschaftlichUnterbrochen := true } = .offen ∧
    beurteilung musterUnfall = .keinDienstunfall := by
  decide

/-- Befund: Die Tatbestände der Z 3 bis 9 sind Dienstunfälle; die Pflichtuntersuchung braucht keine Bekanntgabe; bei Telearbeit im weiteren Sinn helfen die Wegregeln nicht. -/
theorem bkuvg_90_wege :
    beurteilung { musterUnfall with arbeitsgeraet := true } = .dienstunfall .arbeitsgeraetAbs2Z3 ∧ beurteilung { musterUnfall with herangezogen := true } = .dienstunfall .herangezogenAbs2Z4 ∧
    beurteilung { musterUnfall with vertretung := true } = .dienstunfall .vertretungAbs2Z5 ∧ beurteilung { musterUnfall with beduerfnisZ6 := true } = .dienstunfall .beduerfnisAbs2Z6 ∧
    beurteilung { musterUnfall with geldinstitut := true } = .dienstunfall .geldinstitutAbs2Z7 ∧ beurteilung { musterUnfall with fahrgemeinschaft := true } = .dienstunfall .fahrgemeinschaftAbs2Z8 ∧
    beurteilung { musterUnfall with kinderweg := true, aufsichtspflicht := true } = .dienstunfall .kinderwegAbs2Z9 ∧ beurteilung { musterUnfall with kinderweg := true } = .keinDienstunfall ∧
    beurteilung { musterUnfall with wegZuArzt := true, pflichtUntersuchung := true } = .dienstunfall .arztwegAbs2Z2 ∧ beurteilung { musterUnfall with wegZuArzt := true } = .keinDienstunfall ∧
    beurteilung { musterUnfall with inWohnung := true, beduerfnisZ6 := true } = .dienstunfall .beduerfnisAbs2Z6 ∧
    beurteilung { musterUnfall with telearbeitWeitererSinn := true, zusammenhang := true } = .dienstunfall .telearbeitAbs1a ∧
    beurteilung { musterUnfall with telearbeitWeitererSinn := true, wegZurOderVonDienststaette := true } = .keinDienstunfall ∧
    beurteilung { musterUnfall with telearbeitWeitererSinn := true, zusammenhang := true, eigenwirtschaftlichUnterbrochen := true } = .offen ∧
    beurteilung { musterUnfall with telearbeitWeitererSinn := true, zusammenhang := true, eigenwirtschaftlichUnterbrochen := true, geringfuegigMitInneremZusammenhang := true } = .dienstunfall .telearbeitAbs1a ∧
    telearbeitsortEngerenSinn .eigeneWohnung false = true ∧ telearbeitsortEngerenSinn .coworking false = false ∧
    telearbeitsortEngerenSinn .coworking true = true ∧ telearbeitsortEngerenSinn .wohnungAngehoeriger true = true ∧
    telearbeitsortEngerenSinn .sonstiger true = false := by decide

end AustrianLawLean.BKUVG.Dienstunfall
