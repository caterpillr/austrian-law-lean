/-!
# Beamten-Kranken- und Unfallversicherung: Wann ist ein Unfall ein Dienstunfall (§ 90 B-KUVG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG):
§ 90 (`NOR40264459`, in Kraft seit 1. Jänner 2025). Eine kundgemachte künftige Fassung gibt es nicht (Fassungen vom 2. Jänner 2027 und 1. Jänner 2030 abgefragt).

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
* **OGH RS0084686 (ECLI:AT:OGH0002:1988:RS0084686), zu § 175 Abs 1 ASVG und § 90 B-KUVG:** „Führt eine eigenwirtschaftliche Tätigkeit nach ihrer Art und Dauer bei natürlicher Betrachtungsweise nur zu einer geringfügigen Unterbrechung der versicherten Tätigkeit und besteht
  noch ein innerer Zusammenhang zwischen dem Unfallgeschehen und der betrieblichen Tätigkeit, entfällt der Versicherungsschutz noch nicht.“ Das Modell folgt ihr: Ist der Fall so, bleibt der Versicherungsschutz bestehen. Für den umgekehrten Fall (nicht geringfügige Unterbrechung) sagt der
  Rechtssatz nichts Ausdrückliches; das Modell liefert dann `offen`.
* **OGH RS0133633 (ECLI:AT:OGH0002:2021:RS0133633), zu § 175 ASVG und § 90 B-KUVG:** „Die bisherige Rechtsprechung des Abstellens auf ein Überwiegen der betrieblichen Nutzung des konkreten Unfallorts bei Unfällen während dienstlicher Tätigkeiten in den eigenen Wohnräumlichkeiten wird
  angesichts der zunehmenden Bedeutung von Homeoffice und der neueren deutschen Rechtsprechung nicht aufrecht erhalten. Entscheidendes Kriterium ist vielmehr, ob die objektivierte Handlungstendenz des Versicherten ausschließlich in Richtung einer dienstlichen Tätigkeit gerichtet ist.“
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
* Die übrigen Wege des Abs 2 (Z 3 bis 9) sind nicht modelliert.

## Nicht modelliert

* Abs 2 Z 3 bis 9 (Arbeitsgerät, andere Tätigkeiten auf Anweisung, gesetzliche Vertretung, lebenswichtige Bedürfnisse, Entgeltbehebung, Fahrgemeinschaft, Kinderbetreuungsweg), Abs 1b (Dienststätte bei Telearbeit), Abs 1a Z 1 und 2 im Einzelnen, Berufskrankheiten (§ 92), gleichgestellte Unfälle (§ 91).
* Die Bemessung der Leistungen (siehe `BKUVG.Versehrtenrente`).

Keine Rechtsauskunft. Siehe README.
-/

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
  zusammenhang : Bool := false
  /-- Der Unfall geschah in den eigenen Wohnräumen während einer dienstlichen Tätigkeit (OGH RS0133633). -/
  inWohnung : Bool := false
  /-- Die objektivierte Handlungstendenz war ausschließlich dienstlich (nur bei `inWohnung` erheblich). -/
  handlungstendenzDienstlich : Bool := false
  /-- Der Unfall ereignete sich auf dem mit dem Dienstverhältnis zusammenhängenden Weg zur oder von der Dienststätte (§ 90 Abs 2 Z 1). -/
  wegZurOderVonDienststaette : Bool := false
  /-- Der Unfall ereignete sich auf dem Weg zu oder von einer Untersuchungs- oder Behandlungsstelle (§ 90 Abs 2 Z 2). -/
  wegZuArzt : Bool := false
  /-- Der Arztbesuch wurde dem Dienstgeber oder einer befugten Person vor Antritt des Weges bekanntgegeben (§ 90 Abs 2 Z 2). -/
  arztbesuchBekanntgegeben : Bool := false
  /-- Eine eigenwirtschaftliche Tätigkeit hat die versicherte Tätigkeit unterbrochen (OGH RS0084686). -/
  eigenwirtschaftlichUnterbrochen : Bool := false
  /-- Die Unterbrechung war nach Art und Dauer geringfügig und der innere Zusammenhang besteht noch (OGH RS0084686). -/
  geringfuegigMitInneremZusammenhang : Bool := false
  /-- Verbotswidriges Handeln (§ 90 Abs 3: ohne Einfluss). -/
  verbotswidrig : Bool := false

/-- § 90 Abs 1, 1a, 2 Z 1, 2, 3 mit OGH RS0084686 und RS0133633. -/
def beurteilung (u : Unfall) : Beurteilung :=
  if u.inWohnung then
    (if u.handlungstendenzDienstlich then .dienstunfall .wohnungDienstlich else .keinDienstunfall)
  else if u.eigenwirtschaftlichUnterbrochen && !u.geringfuegigMitInneremZusammenhang then .offen
  else if u.zusammenhang then .dienstunfall .abs1
  else if u.wegZurOderVonDienststaette then .dienstunfall .wegAbs2Z1
  else if u.wegZuArzt && u.arztbesuchBekanntgegeben then .dienstunfall .arztwegAbs2Z2
  else .keinDienstunfall

/-- Befund (ausgewiesen, weil das Feld nicht gelesen wird): Verbotswidriges Handeln ändert die Beurteilung nicht (§ 90 Abs 3). -/
theorem verbotswidrig_aendert_nichts (u : Unfall) (b : Bool) : beurteilung { u with verbotswidrig := b } = beurteilung u := by
  rfl

/-- Befund (ausgewiesen: entfaltet die Definition): Bei einem Unfall in den eigenen Wohnräumen entscheidet allein die Handlungstendenz (OGH RS0133633): Dienstunfall genau dann, wenn sie ausschließlich dienstlich war. -/
theorem wohnung_handlungstendenz (u : Unfall) (h : u.inWohnung = true) :
    beurteilung u = .dienstunfall .wohnungDienstlich ↔ u.handlungstendenzDienstlich = true := by
  unfold beurteilung
  simp [h]

/-- Befund (ausgewiesen: entfaltet die Definition): Der Weg zum Arzt ohne Bekanntgabe des Arztbesuchs ist, wenn weder Abs 1 noch Abs 2 Z 1 vorliegt, kein Dienstunfall (§ 90 Abs 2 Z 2). -/
theorem arztweg_ohne_bekanntgabe (u : Unfall) (h1 : u.zusammenhang = false) (h2 : u.wegZurOderVonDienststaette = false) (h3 : u.inWohnung = false)
    (h4 : u.eigenwirtschaftlichUnterbrochen = false) (h5 : u.wegZuArzt = true) (h6 : u.arztbesuchBekanntgegeben = false) :
    beurteilung u = .keinDienstunfall := by
  simp [beurteilung, h1, h2, h3, h4, h5, h6]

/-- Befund (ausgewiesen: entfaltet die Definition): Eine nicht geringfügige eigenwirtschaftliche Unterbrechung (außerhalb der Wohnung) lässt das Modell offen. -/
theorem eigenwirtschaftlich_ohne_geringfuegigkeit_offen (u : Unfall) (h1 : u.inWohnung = false) (h2 : u.eigenwirtschaftlichUnterbrochen = true)
    (h3 : u.geringfuegigMitInneremZusammenhang = false) : beurteilung u = .offen := by
  simp [beurteilung, h1, h2, h3]

/-- Beispiele (jeder Ausgang): Unfall mit Zusammenhang (Dienstunfall nach Abs 1); Weg von der Dienststätte nach Hause (Abs 2 Z 1); Weg zum Arzt mit Bekanntgabe (Abs 2 Z 2); Sturz zu Hause beim Telefonieren
    für den Dienst bei ausschließlich dienstlicher Handlungstendenz; derselbe Sturz beim privaten Essen (kein Dienstunfall); geringfügige Unterbrechung des Wegs (Zigarettenkauf) mit Zusammenhang (bleibt Dienstunfall);
    längere private Besorgung (offen); Unfall ohne jeden Zusammenhang (kein Dienstunfall). -/
theorem beispiele_alle_ausgaenge :
    beurteilung { zusammenhang := true } = .dienstunfall .abs1 ∧
    beurteilung { wegZurOderVonDienststaette := true } = .dienstunfall .wegAbs2Z1 ∧
    beurteilung { wegZuArzt := true, arztbesuchBekanntgegeben := true } = .dienstunfall .arztwegAbs2Z2 ∧
    beurteilung { inWohnung := true, handlungstendenzDienstlich := true } = .dienstunfall .wohnungDienstlich ∧
    beurteilung { inWohnung := true } = .keinDienstunfall ∧
    beurteilung { wegZurOderVonDienststaette := true, eigenwirtschaftlichUnterbrochen := true, geringfuegigMitInneremZusammenhang := true } = .dienstunfall .wegAbs2Z1 ∧
    beurteilung { wegZurOderVonDienststaette := true, eigenwirtschaftlichUnterbrochen := true } = .offen ∧
    beurteilung {} = .keinDienstunfall := by
  decide

end AustrianLawLean.BKUVG.Dienstunfall
